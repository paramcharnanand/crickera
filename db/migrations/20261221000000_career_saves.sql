-- migrate:up

-- A career save: one player's career and the fixtures played in it.
-- Teams, venues, tournaments, eras, awards and shop items stay shared.
CREATE TABLE career_save (
    save_id    INTEGER GENERATED ALWAYS AS IDENTITY,
    name       VARCHAR(100) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT pk_career_save_save_id PRIMARY KEY (save_id),
    CONSTRAINT ck_career_save_name_nonblank CHECK (btrim(name) <> '')
);

-- Every player and every match belongs to exactly one save.
-- RESTRICT: deleting a save with history would collide with BR-05,
-- so save deletion is designed separately later.
ALTER TABLE player
    ADD COLUMN save_id INTEGER NOT NULL,
    ADD CONSTRAINT fk_player_save_id FOREIGN KEY (save_id)
        REFERENCES career_save (save_id) ON DELETE RESTRICT ON UPDATE CASCADE;

-- First version: one career player per save (opponents are team ratings).
CREATE UNIQUE INDEX uq_player_save_id ON player (save_id);

ALTER TABLE match
    ADD COLUMN save_id INTEGER NOT NULL,
    ADD CONSTRAINT fk_match_save_id FOREIGN KEY (save_id)
        REFERENCES career_save (save_id) ON DELETE RESTRICT ON UPDATE CASCADE;

-- BR-02: a fixture is unique within its save, not across all saves.
DROP INDEX IF EXISTS uq_match_fixture_identity;
CREATE UNIQUE INDEX uq_match_fixture_identity
    ON match (
        save_id,
        tournament_id,
        year,
        match_date,
        venue_id,
        LEAST(home_team_id, away_team_id),
        GREATEST(home_team_id, away_team_id)
    );

-- Upcoming fixtures are always read for one save.
DROP INDEX IF EXISTS ix_match_scheduled_date;
CREATE INDEX ix_match_scheduled_date
    ON match (save_id, match_date)
    WHERE match_status = 'SCHEDULED';

-- BR-01: the player must also belong to the match's save.
CREATE OR REPLACE FUNCTION fn_br01_violation(p_player_id INTEGER, p_match_id INTEGER)
RETURNS TEXT
LANGUAGE sql
STABLE
AS $$
    SELECT CASE
        WHEN p.save_id IS DISTINCT FROM m.save_id
            THEN 'player belongs to a different career save'
        WHEN c.team_id IS NULL
            THEN 'no active contract on ' || m.match_date
        WHEN c.team_id NOT IN (m.home_team_id, m.away_team_id)
            THEN 'contract team ' || c.team_id || ' did not play this match'
        ELSE NULL
    END
    FROM match m
    JOIN player p ON p.player_id = p_player_id
    LEFT JOIN contract c
           ON c.player_id = p_player_id
          AND m.match_date BETWEEN c.start_date AND COALESCE(c.end_date, DATE 'infinity')
    WHERE m.match_id = p_match_id;
$$;

-- BR-04: only career players in the match's own save are required.
CREATE OR REPLACE FUNCTION fn_br04_violation(p_match_id INTEGER)
RETURNS TEXT
LANGUAGE sql
STABLE
AS $$
    SELECT CASE
        WHEN m.match_status = 'COMPLETED' AND m.result_summary IS NULL
            THEN 'completed without result'
        WHEN m.match_status = 'COMPLETED'
             AND NOT EXISTS (SELECT 1 FROM innings i WHERE i.match_id = m.match_id)
            THEN 'completed without innings'
        WHEN m.match_status = 'COMPLETED'
             AND EXISTS (
                 SELECT 1
                 FROM contract c
                 JOIN player cp ON cp.player_id = c.player_id
                 WHERE cp.save_id = m.save_id
                   AND c.team_id IN (m.home_team_id, m.away_team_id)
                   AND m.match_date BETWEEN c.start_date AND COALESCE(c.end_date, DATE 'infinity')
                   AND NOT EXISTS (
                       SELECT 1
                       FROM performance pf
                       WHERE pf.match_id  = m.match_id
                         AND pf.player_id = c.player_id
                   )
             )
            THEN 'completed without career player performance'
        WHEN m.match_status IN ('SCHEDULED', 'CANCELLED')
             AND (m.result_summary IS NOT NULL
                  OR EXISTS (SELECT 1 FROM innings i WHERE i.match_id = m.match_id)
                  OR EXISTS (SELECT 1 FROM performance pf WHERE pf.match_id = m.match_id))
            THEN 'not played but holds results'
        ELSE NULL
    END
    FROM match m
    WHERE m.match_id = p_match_id;
$$;


-- migrate:down

CREATE OR REPLACE FUNCTION fn_br04_violation(p_match_id INTEGER)
RETURNS TEXT
LANGUAGE sql
STABLE
AS $$
    SELECT CASE
        WHEN m.match_status = 'COMPLETED' AND m.result_summary IS NULL
            THEN 'completed without result'
        WHEN m.match_status = 'COMPLETED'
             AND NOT EXISTS (SELECT 1 FROM innings i WHERE i.match_id = m.match_id)
            THEN 'completed without innings'
        WHEN m.match_status = 'COMPLETED'
             AND EXISTS (
                 SELECT 1
                 FROM contract c
                 WHERE c.team_id IN (m.home_team_id, m.away_team_id)
                   AND m.match_date BETWEEN c.start_date AND COALESCE(c.end_date, DATE 'infinity')
                   AND NOT EXISTS (
                       SELECT 1
                       FROM performance pf
                       WHERE pf.match_id  = m.match_id
                         AND pf.player_id = c.player_id
                   )
             )
            THEN 'completed without career player performance'
        WHEN m.match_status IN ('SCHEDULED', 'CANCELLED')
             AND (m.result_summary IS NOT NULL
                  OR EXISTS (SELECT 1 FROM innings i WHERE i.match_id = m.match_id)
                  OR EXISTS (SELECT 1 FROM performance pf WHERE pf.match_id = m.match_id))
            THEN 'not played but holds results'
        ELSE NULL
    END
    FROM match m
    WHERE m.match_id = p_match_id;
$$;

CREATE OR REPLACE FUNCTION fn_br01_violation(p_player_id INTEGER, p_match_id INTEGER)
RETURNS TEXT
LANGUAGE sql
STABLE
AS $$
    SELECT CASE
        WHEN c.team_id IS NULL
            THEN 'no active contract on ' || m.match_date
        WHEN c.team_id NOT IN (m.home_team_id, m.away_team_id)
            THEN 'contract team ' || c.team_id || ' did not play this match'
        ELSE NULL
    END
    FROM match m
    LEFT JOIN contract c
           ON c.player_id = p_player_id
          AND m.match_date BETWEEN c.start_date AND COALESCE(c.end_date, DATE 'infinity')
    WHERE m.match_id = p_match_id;
$$;

DROP INDEX IF EXISTS ix_match_scheduled_date;
CREATE INDEX ix_match_scheduled_date ON match (match_date) WHERE match_status = 'SCHEDULED';

DROP INDEX IF EXISTS uq_match_fixture_identity;
CREATE UNIQUE INDEX uq_match_fixture_identity
    ON match (tournament_id, year, match_date, venue_id,
              LEAST(home_team_id, away_team_id), GREATEST(home_team_id, away_team_id));

ALTER TABLE match DROP CONSTRAINT fk_match_save_id, DROP COLUMN save_id;
DROP INDEX IF EXISTS uq_player_save_id;
ALTER TABLE player DROP CONSTRAINT fk_player_save_id, DROP COLUMN save_id;
DROP TABLE career_save;
