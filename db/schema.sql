\restrict dbmate

-- Dumped from database version 18.6 (Postgres.app)
-- Dumped by pg_dump version 18.6 (Postgres.app)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: btree_gist; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA public;


--
-- Name: EXTENSION btree_gist; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION btree_gist IS 'support for indexing common datatypes in GiST';


--
-- Name: award_categories; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.award_categories AS ENUM (
    'BATTING',
    'BOWLING',
    'FIELDING',
    'OVERALL'
);


--
-- Name: award_levels; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.award_levels AS ENUM (
    'MATCH',
    'SERIES',
    'SEASON',
    'CAREER'
);


--
-- Name: career_statuses; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.career_statuses AS ENUM (
    'ACTIVE',
    'RETIRED'
);


--
-- Name: coaching_specialties; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.coaching_specialties AS ENUM (
    'BATTING',
    'BOWLING',
    'FIELDING',
    'FITNESS',
    'MENTAL'
);


--
-- Name: contract_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.contract_types AS ENUM (
    'ACADEMY',
    'DOMESTIC',
    'FRANCHISE',
    'INTERNATIONAL',
    'CENTRAL'
);


--
-- Name: corruption_outcomes; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.corruption_outcomes AS ENUM (
    'UNDETECTED',
    'INVESTIGATED',
    'BANNED',
    'CLEARED',
    'FINED'
);


--
-- Name: injury_severities; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.injury_severities AS ENUM (
    'MINOR',
    'MODERATE',
    'SEVERE',
    'CAREER-THREATENING'
);


--
-- Name: legacy_verdict_labels; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.legacy_verdict_labels AS ENUM (
    'JOURNEYMAN',
    'SOLID PRO',
    'STAR',
    'LEGEND',
    'GOAT'
);


--
-- Name: life_event_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.life_event_types AS ENUM (
    'MARRIAGE',
    'ENGAGEMENT',
    'CHILD BORN',
    'RETIREMENT ANNOUNCEMENT',
    'PUBLIC CONTROVERSY',
    'CAREER MILESTONE',
    'ENDORSEMENT DEAL'
);


--
-- Name: medical_specialties; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.medical_specialties AS ENUM (
    'SPORTS MEDICINE',
    'PHYSIOTHERAPY',
    'REHABILITATION'
);


--
-- Name: playing_roles; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.playing_roles AS ENUM (
    'BATSMAN',
    'BOWLER',
    'ALL-ROUNDER',
    'WICKET-KEEPER'
);


--
-- Name: scouting_confidence_levels; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.scouting_confidence_levels AS ENUM (
    'LOW',
    'MEDIUM',
    'HIGH'
);


--
-- Name: scouting_regions; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.scouting_regions AS ENUM (
    'SOUTH ASIA',
    'AUSTRALASIA AND PACIFIC',
    'EAST AND SOUTHEAST ASIA',
    'EUROPE',
    'AFRICA',
    'CARIBBEAN',
    'AMERICAS (NON-CARIBBEAN)',
    'MIDDLE EAST'
);


--
-- Name: shop_aisles; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.shop_aisles AS ENUM (
    'PROPERTY',
    'VEHICLES',
    'INVESTMENTS',
    'LIFESTYLE',
    'PERFORMANCE',
    'FLEX',
    'FAMILY',
    'SHADY'
);


--
-- Name: team_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.team_types AS ENUM (
    'ACADEMY',
    'DOMESTIC',
    'FRANCHISE',
    'INTERNATIONAL'
);


--
-- Name: tournament_formats; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.tournament_formats AS ENUM (
    'TEST',
    'ODI',
    'T20',
    'FIRST-CLASS',
    'LIST-A',
    'T20 DOMESTIC'
);


--
-- Name: tournament_tiers; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.tournament_tiers AS ENUM (
    'DOMESTIC',
    'FRANCHISE',
    'INTERNATIONAL'
);


--
-- Name: training_completion_statuses; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.training_completion_statuses AS ENUM (
    'PLANNED',
    'IN PROGRESS',
    'COMPLETED',
    'ABANDONED'
);


--
-- Name: training_focus_areas; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.training_focus_areas AS ENUM (
    'BATTING TECHNIQUE',
    'BATTING POWER',
    'PACE BOWLING',
    'SPIN BOWLING',
    'FIELDING',
    'WICKETKEEPING',
    'FITNESS',
    'MENTAL STRENGTH'
);


--
-- Name: training_intensities; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.training_intensities AS ENUM (
    'LOW',
    'MODERATE',
    'HIGH'
);


--
-- Name: transfer_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.transfer_types AS ENUM (
    'AUCTION',
    'DOMESTIC TRANSFER',
    'INTERNATIONAL SELECTION',
    'RETIREMENT RELEASE'
);


--
-- Name: treatment_outcomes; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.treatment_outcomes AS ENUM (
    'RECOVERED',
    'IMPROVED',
    'UNCHANGED',
    'WORSENED'
);


--
-- Name: treatment_statuses; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.treatment_statuses AS ENUM (
    'PLANNED',
    'IN PROGRESS',
    'COMPLETED',
    'DISCONTINUED'
);


--
-- Name: treatment_types; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.treatment_types AS ENUM (
    'DIAGNOSTIC EVALUATION',
    'MEDICATION',
    'PHYSIOTHERAPY',
    'SURGERY',
    'REHABILITATION',
    'RETURN-TO-PLAY EVALUATION'
);


--
-- Name: fn_br01_check_performances(integer, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br01_check_performances(p_player_id integer, p_match_id integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    r RECORD;
BEGIN
    SELECT pf.player_id, pf.match_id,
           fn_br01_violation(pf.player_id, pf.match_id) AS reason
    INTO r
    FROM performance pf
    WHERE (p_player_id IS NULL OR pf.player_id = p_player_id)
      AND (p_match_id  IS NULL OR pf.match_id  = p_match_id)
      AND fn_br01_violation(pf.player_id, pf.match_id) IS NOT NULL
    LIMIT 1;

    IF FOUND THEN
        RAISE EXCEPTION 'BR-01: player % in match %: %', r.player_id, r.match_id, r.reason
            USING ERRCODE = 'check_violation';
    END IF;
END;
$$;


--
-- Name: fn_br01_contract_trigger(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br01_contract_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    PERFORM fn_br01_check_performances(OLD.player_id, NULL);
    IF TG_OP = 'UPDATE' THEN
        PERFORM fn_br01_check_performances(NEW.player_id, NULL);
    END IF;
    RETURN NULL;
END;
$$;


--
-- Name: fn_br01_match_trigger(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br01_match_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    PERFORM fn_br01_check_performances(NULL, NEW.match_id);
    RETURN NULL;
END;
$$;


--
-- Name: fn_br01_performance_trigger(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br01_performance_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_reason TEXT;
BEGIN
    v_reason := fn_br01_violation(NEW.player_id, NEW.match_id);
    IF v_reason IS NOT NULL THEN
        RAISE EXCEPTION 'BR-01: player % cannot appear in match %: %',
            NEW.player_id, NEW.match_id, v_reason
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$;


--
-- Name: fn_br01_violation(integer, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br01_violation(p_player_id integer, p_match_id integer) RETURNS text
    LANGUAGE sql STABLE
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


--
-- Name: fn_br03_match_trigger(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br03_match_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NEW.is_day_night
       AND NEW.match_status = 'SCHEDULED'
       AND NOT EXISTS (
           SELECT 1
           FROM venue v
           WHERE v.venue_id = NEW.venue_id
             AND v.has_floodlights
       )
    THEN
        RAISE EXCEPTION 'BR-03: scheduled day/night match % needs a floodlit venue (venue % has none)',
            NEW.match_id, NEW.venue_id
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$;


--
-- Name: fn_br03_venue_trigger(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br03_venue_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF OLD.has_floodlights
       AND NOT NEW.has_floodlights
       AND EXISTS (
           SELECT 1
           FROM match m
           WHERE m.venue_id = NEW.venue_id
             AND m.is_day_night
             AND m.match_status = 'SCHEDULED'
       )
    THEN
        RAISE EXCEPTION 'BR-03: venue % still has a scheduled day/night match',
            NEW.venue_id
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$;


--
-- Name: fn_br04_check_match(integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br04_check_match(p_match_id integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_reason TEXT;
BEGIN
    v_reason := fn_br04_violation(p_match_id);
    IF v_reason IS NOT NULL THEN
        RAISE EXCEPTION 'BR-04: match %: %', p_match_id, v_reason
            USING ERRCODE = 'check_violation';
    END IF;
END;
$$;


--
-- Name: fn_br04_contract_trigger(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br04_contract_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_match INTEGER;
BEGIN
    FOR v_match IN
        SELECT m.match_id
        FROM match m
        WHERE m.match_status = 'COMPLETED'
          AND NEW.team_id IN (m.home_team_id, m.away_team_id)
          AND m.match_date BETWEEN NEW.start_date AND COALESCE(NEW.end_date, DATE 'infinity')
    LOOP
        PERFORM fn_br04_check_match(v_match);
    END LOOP;
    RETURN NULL;
END;
$$;


--
-- Name: fn_br04_lock_scheduled_match(integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br04_lock_scheduled_match(p_match_id integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_match_status VARCHAR(20);
BEGIN
    SELECT m.match_status
    INTO v_match_status
    FROM match m
    WHERE m.match_id = p_match_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'BR-04: match % does not exist', p_match_id
            USING ERRCODE = 'foreign_key_violation';
    END IF;

    IF v_match_status <> 'SCHEDULED' THEN
        RAISE EXCEPTION 'BR-04: match % is already %', p_match_id, v_match_status
            USING ERRCODE = 'check_violation';
    END IF;
END;
$$;


--
-- Name: fn_br04_row_trigger(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br04_row_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF TG_OP IN ('UPDATE', 'DELETE') THEN
        PERFORM fn_br04_check_match(OLD.match_id);
    END IF;
    IF TG_OP IN ('INSERT', 'UPDATE') THEN
        PERFORM fn_br04_check_match(NEW.match_id);
    END IF;
    RETURN NULL;
END;
$$;


--
-- Name: fn_br04_violation(integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br04_violation(p_match_id integer) RETURNS text
    LANGUAGE sql STABLE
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


--
-- Name: fn_br06_award_level_trigger(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br06_award_level_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_id INTEGER;
BEGIN
    FOR v_id IN
        SELECT aw.award_win_id FROM award_win aw WHERE aw.award_id = NEW.award_id
    LOOP
        PERFORM fn_br06_check_award_win(v_id);
    END LOOP;
    RETURN NULL;
END;
$$;


--
-- Name: fn_br06_check_award_win(integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br06_check_award_win(p_award_win_id integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_reason TEXT;
BEGIN
    v_reason := fn_br06_violation(p_award_win_id);
    IF v_reason IS NOT NULL THEN
        RAISE EXCEPTION 'BR-06: award win %: %', p_award_win_id, v_reason
            USING ERRCODE = 'check_violation';
    END IF;
END;
$$;


--
-- Name: fn_br06_row_trigger(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br06_row_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF TG_OP IN ('UPDATE', 'DELETE') THEN
        PERFORM fn_br06_check_award_win(OLD.award_win_id);
    END IF;
    IF TG_OP IN ('INSERT', 'UPDATE') THEN
        PERFORM fn_br06_check_award_win(NEW.award_win_id);
    END IF;
    RETURN NULL;
END;
$$;


--
-- Name: fn_br06_violation(integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br06_violation(p_award_win_id integer) RETURNS text
    LANGUAGE sql STABLE
    AS $$
    SELECT CASE
        WHEN t.context_count = 0
            THEN 'no context'
        WHEN t.context_count > 1
            THEN 'more than one context'
        WHEN t.context_level <> t.award_level
            THEN 'context ' || t.context_level || ' does not match award level ' || t.award_level
        WHEN t.context_level = 'SEASON' AND t.season_player_id <> t.player_id
            THEN 'season belongs to another player'
        ELSE NULL
    END
    FROM (
        SELECT
            aw.player_id,
            a.level::text AS award_level,
              (SELECT COUNT(*) FROM match_award_win  x WHERE x.award_win_id = aw.award_win_id)
            + (SELECT COUNT(*) FROM series_award_win x WHERE x.award_win_id = aw.award_win_id)
            + (SELECT COUNT(*) FROM season_award_win x WHERE x.award_win_id = aw.award_win_id)
            + (SELECT COUNT(*) FROM career_award_win x WHERE x.award_win_id = aw.award_win_id)
              AS context_count,
            CASE
                WHEN EXISTS (SELECT 1 FROM match_award_win  x WHERE x.award_win_id = aw.award_win_id) THEN 'MATCH'
                WHEN EXISTS (SELECT 1 FROM series_award_win x WHERE x.award_win_id = aw.award_win_id) THEN 'SERIES'
                WHEN EXISTS (SELECT 1 FROM season_award_win x WHERE x.award_win_id = aw.award_win_id) THEN 'SEASON'
                WHEN EXISTS (SELECT 1 FROM career_award_win x WHERE x.award_win_id = aw.award_win_id) THEN 'CAREER'
            END AS context_level,
            (SELECT s.season_player_id
             FROM season_award_win s
             WHERE s.award_win_id = aw.award_win_id) AS season_player_id
        FROM award_win aw
        JOIN award a ON a.award_id = aw.award_id
        WHERE aw.award_win_id = p_award_win_id
    ) AS t;
$$;


--
-- Name: fn_br07_starting_potential_trigger(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.fn_br07_starting_potential_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NEW.starting_potential IS DISTINCT FROM OLD.starting_potential THEN
        RAISE EXCEPTION 'BR-07: starting_potential of player % cannot change (% to %)',
            OLD.player_id, OLD.starting_potential, NEW.starting_potential
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: agent; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agent (
    agent_id integer NOT NULL,
    name character varying(100) NOT NULL,
    commission_rate numeric(5,2) NOT NULL,
    reputation smallint NOT NULL,
    CONSTRAINT ck_agent_commission_rate CHECK (((commission_rate >= (0)::numeric) AND (commission_rate <= (100)::numeric))),
    CONSTRAINT ck_agent_name_nonblank CHECK ((btrim((name)::text) <> ''::text)),
    CONSTRAINT ck_agent_reputation CHECK (((reputation >= 0) AND (reputation <= 100)))
);


--
-- Name: agent_agent_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.agent ALTER COLUMN agent_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.agent_agent_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: attribute_snapshot; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attribute_snapshot (
    player_id integer NOT NULL,
    year smallint NOT NULL,
    batting_technique smallint NOT NULL,
    batting_power smallint NOT NULL,
    bowling_pace_accuracy smallint NOT NULL,
    spin_ability smallint NOT NULL,
    fielding smallint NOT NULL,
    wicketkeeping smallint NOT NULL,
    fitness smallint NOT NULL,
    mental_strength smallint NOT NULL,
    CONSTRAINT ck_attribute_snapshot_skill_ranges CHECK (((batting_technique >= 1) AND (batting_technique <= 99) AND ((batting_power >= 1) AND (batting_power <= 99)) AND ((bowling_pace_accuracy >= 1) AND (bowling_pace_accuracy <= 99)) AND ((spin_ability >= 1) AND (spin_ability <= 99)) AND ((fielding >= 1) AND (fielding <= 99)) AND ((wicketkeeping >= 1) AND (wicketkeeping <= 99)) AND ((fitness >= 1) AND (fitness <= 99)) AND ((mental_strength >= 1) AND (mental_strength <= 99))))
);


--
-- Name: award; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.award (
    award_id integer NOT NULL,
    name character varying(100) NOT NULL,
    level public.award_levels NOT NULL,
    category public.award_categories NOT NULL,
    CONSTRAINT ck_award_name_nonblank CHECK ((btrim((name)::text) <> ''::text))
);


--
-- Name: award_award_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.award ALTER COLUMN award_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.award_award_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: award_win; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.award_win (
    award_win_id integer NOT NULL,
    player_id integer NOT NULL,
    award_id integer NOT NULL,
    year_awarded smallint NOT NULL,
    CONSTRAINT ck_award_win_year_awarded CHECK ((year_awarded > 0))
);


--
-- Name: award_win_award_win_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.award_win ALTER COLUMN award_win_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.award_win_award_win_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: career_award_win; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.career_award_win (
    award_win_id integer NOT NULL
);


--
-- Name: career_save; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.career_save (
    save_id integer NOT NULL,
    name character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_career_save_name_nonblank CHECK ((btrim((name)::text) <> ''::text))
);


--
-- Name: career_save_save_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.career_save ALTER COLUMN save_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.career_save_save_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: coach; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.coach (
    staff_id integer NOT NULL,
    coaching_specialty public.coaching_specialties NOT NULL
);


--
-- Name: coaching_stint; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.coaching_stint (
    player_id integer NOT NULL,
    coach_staff_id integer NOT NULL,
    start_date date NOT NULL,
    end_date date,
    development_goal text NOT NULL,
    CONSTRAINT ck_coaching_stint_date_order CHECK (((end_date IS NULL) OR (end_date >= start_date))),
    CONSTRAINT ck_coaching_stint_goal_nonblank CHECK ((btrim(development_goal) <> ''::text))
);


--
-- Name: contract; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contract (
    player_id integer NOT NULL,
    start_date date NOT NULL,
    team_id integer NOT NULL,
    contract_type public.contract_types NOT NULL,
    end_date date,
    salary numeric(12,2) NOT NULL,
    CONSTRAINT ck_contract_date_order CHECK (((end_date IS NULL) OR (end_date >= start_date))),
    CONSTRAINT ck_contract_salary CHECK ((salary >= (0)::numeric))
);


--
-- Name: corruption_event; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.corruption_event (
    corruption_id integer NOT NULL,
    player_id integer NOT NULL,
    description text NOT NULL,
    outcome public.corruption_outcomes NOT NULL,
    heat_generated smallint NOT NULL,
    event_date date NOT NULL,
    CONSTRAINT ck_corruption_event_description_nonblank CHECK ((btrim(description) <> ''::text)),
    CONSTRAINT ck_corruption_event_heat_generated CHECK (((heat_generated >= 0) AND (heat_generated <= 100)))
);


--
-- Name: corruption_event_corruption_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.corruption_event ALTER COLUMN corruption_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.corruption_event_corruption_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: era; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.era (
    era_id integer NOT NULL,
    name character varying(100) NOT NULL,
    start_year smallint NOT NULL,
    end_year smallint NOT NULL,
    CONSTRAINT ck_era_name_nonblank CHECK ((btrim((name)::text) <> ''::text)),
    CONSTRAINT ck_era_years_positive CHECK (((start_year > 0) AND (end_year > 0)))
);


--
-- Name: era_era_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.era ALTER COLUMN era_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.era_era_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: injury; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.injury (
    injury_id integer NOT NULL,
    player_id integer NOT NULL,
    injury_name character varying(100) NOT NULL,
    severity public.injury_severities NOT NULL,
    injury_date date NOT NULL,
    expected_return_date date,
    actual_return_date date,
    CONSTRAINT ck_injury_name_nonblank CHECK ((btrim((injury_name)::text) <> ''::text))
);


--
-- Name: injury_injury_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.injury ALTER COLUMN injury_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.injury_injury_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: innings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.innings (
    match_id integer NOT NULL,
    innings_number smallint NOT NULL,
    batting_team_id integer NOT NULL,
    runs integer NOT NULL,
    wickets integer NOT NULL,
    legal_balls integer NOT NULL,
    status character varying(100),
    CONSTRAINT ck_innings_number CHECK ((innings_number > 0)),
    CONSTRAINT ck_innings_statistics_nonnegative CHECK (((runs >= 0) AND (wickets >= 0) AND (legal_balls >= 0)))
);


--
-- Name: legacy_verdict; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.legacy_verdict (
    verdict_id integer NOT NULL,
    player_id integer NOT NULL,
    legacy_score smallint NOT NULL,
    verdict_label public.legacy_verdict_labels NOT NULL,
    generated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT ck_legacy_verdict_legacy_score CHECK (((legacy_score >= 0) AND (legacy_score <= 100)))
);


--
-- Name: legacy_verdict_verdict_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.legacy_verdict ALTER COLUMN verdict_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.legacy_verdict_verdict_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: life_event; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.life_event (
    event_id integer NOT NULL,
    player_id integer NOT NULL,
    event_type public.life_event_types NOT NULL,
    event_date date NOT NULL,
    description text NOT NULL,
    morale_impact smallint NOT NULL,
    CONSTRAINT ck_life_event_description_nonblank CHECK ((btrim(description) <> ''::text)),
    CONSTRAINT ck_life_event_morale_impact CHECK (((morale_impact >= '-100'::integer) AND (morale_impact <= 100)))
);


--
-- Name: life_event_event_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.life_event ALTER COLUMN event_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.life_event_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: match; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.match (
    match_id integer NOT NULL,
    tournament_id integer NOT NULL,
    year smallint NOT NULL,
    venue_id integer NOT NULL,
    home_team_id integer NOT NULL,
    away_team_id integer NOT NULL,
    match_date date NOT NULL,
    result_summary text,
    is_day_night boolean DEFAULT false NOT NULL,
    match_status character varying(20) DEFAULT 'COMPLETED'::character varying NOT NULL,
    save_id integer NOT NULL,
    CONSTRAINT ck_match_distinct_teams CHECK ((home_team_id <> away_team_id)),
    CONSTRAINT ck_match_status CHECK (((match_status)::text = ANY (ARRAY[('SCHEDULED'::character varying)::text, ('COMPLETED'::character varying)::text, ('CANCELLED'::character varying)::text])))
);


--
-- Name: match_award_win; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.match_award_win (
    award_win_id integer NOT NULL,
    match_id integer NOT NULL
);


--
-- Name: match_match_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.match ALTER COLUMN match_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.match_match_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: medical_staff; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.medical_staff (
    staff_id integer NOT NULL,
    medical_specialty public.medical_specialties NOT NULL
);


--
-- Name: performance; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.performance (
    player_id integer NOT NULL,
    match_id integer NOT NULL,
    runs_scored integer NOT NULL,
    balls_faced integer NOT NULL,
    wickets_taken integer NOT NULL,
    balls_bowled integer NOT NULL,
    runs_conceded integer NOT NULL,
    catches integer NOT NULL,
    CONSTRAINT ck_performance_statistics_nonnegative CHECK (((runs_scored >= 0) AND (balls_faced >= 0) AND (wickets_taken >= 0) AND (balls_bowled >= 0) AND (runs_conceded >= 0) AND (catches >= 0)))
);


--
-- Name: personality_profile; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.personality_profile (
    personality_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text NOT NULL,
    CONSTRAINT ck_personality_profile_description_nonblank CHECK ((btrim(description) <> ''::text)),
    CONSTRAINT ck_personality_profile_name_nonblank CHECK ((btrim((name)::text) <> ''::text))
);


--
-- Name: personality_profile_personality_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.personality_profile ALTER COLUMN personality_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.personality_profile_personality_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: player; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.player (
    player_id integer NOT NULL,
    full_name character varying(100) NOT NULL,
    date_of_birth date NOT NULL,
    nationality character varying(100) NOT NULL,
    playing_role public.playing_roles NOT NULL,
    starting_potential smallint NOT NULL,
    career_status public.career_statuses NOT NULL,
    retirement_date date,
    era_id integer NOT NULL,
    personality_id integer,
    current_agent_id integer,
    save_id integer NOT NULL,
    CONSTRAINT ck_player_full_name_nonblank CHECK ((btrim((full_name)::text) <> ''::text)),
    CONSTRAINT ck_player_nationality_nonblank CHECK ((btrim((nationality)::text) <> ''::text)),
    CONSTRAINT ck_player_retirement_state CHECK ((((career_status = 'ACTIVE'::public.career_statuses) AND (retirement_date IS NULL)) OR ((career_status = 'RETIRED'::public.career_statuses) AND (retirement_date IS NOT NULL)))),
    CONSTRAINT ck_player_starting_potential CHECK (((starting_potential >= 1) AND (starting_potential <= 99)))
);


--
-- Name: player_player_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.player ALTER COLUMN player_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.player_player_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


--
-- Name: scout; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.scout (
    staff_id integer NOT NULL,
    scouting_region public.scouting_regions NOT NULL
);


--
-- Name: scouting_report; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.scouting_report (
    scouting_report_id integer NOT NULL,
    player_id integer NOT NULL,
    scout_staff_id integer NOT NULL,
    report_date date NOT NULL,
    estimated_potential_low smallint NOT NULL,
    estimated_potential_high smallint NOT NULL,
    confidence_level public.scouting_confidence_levels NOT NULL,
    strengths text NOT NULL,
    development_risks text NOT NULL,
    summary text NOT NULL,
    CONSTRAINT ck_scouting_report_estimate_width CHECK (((estimated_potential_high - estimated_potential_low) >= 10)),
    CONSTRAINT ck_scouting_report_estimated_potential_range CHECK (((estimated_potential_low >= 1) AND (estimated_potential_low <= 99) AND ((estimated_potential_high >= 1) AND (estimated_potential_high <= 99)) AND (estimated_potential_low <= estimated_potential_high))),
    CONSTRAINT ck_scouting_report_risks_nonblank CHECK ((btrim(development_risks) <> ''::text)),
    CONSTRAINT ck_scouting_report_strengths_nonblank CHECK ((btrim(strengths) <> ''::text)),
    CONSTRAINT ck_scouting_report_summary_nonblank CHECK ((btrim(summary) <> ''::text))
);


--
-- Name: scouting_report_scouting_report_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.scouting_report ALTER COLUMN scouting_report_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.scouting_report_scouting_report_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: season; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.season (
    player_id integer NOT NULL,
    year smallint NOT NULL,
    team_id integer,
    overall_rating smallint NOT NULL,
    morale smallint NOT NULL,
    fitness_level smallint NOT NULL,
    CONSTRAINT ck_season_fitness_level CHECK (((fitness_level >= 0) AND (fitness_level <= 100))),
    CONSTRAINT ck_season_morale CHECK (((morale >= 0) AND (morale <= 100))),
    CONSTRAINT ck_season_overall_rating CHECK (((overall_rating >= 1) AND (overall_rating <= 99))),
    CONSTRAINT ck_season_year CHECK ((year > 0))
);


--
-- Name: season_award_win; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.season_award_win (
    award_win_id integer NOT NULL,
    season_player_id integer NOT NULL,
    season_year smallint NOT NULL
);


--
-- Name: season_training; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.season_training (
    player_id integer NOT NULL,
    year smallint NOT NULL,
    training_program_id integer NOT NULL,
    start_date date NOT NULL,
    end_date date,
    intensity public.training_intensities NOT NULL,
    sessions_completed integer NOT NULL,
    completion_status public.training_completion_statuses NOT NULL,
    CONSTRAINT ck_season_training_completed_end_date CHECK (((completion_status <> ALL (ARRAY['COMPLETED'::public.training_completion_statuses, 'ABANDONED'::public.training_completion_statuses])) OR (end_date IS NOT NULL))),
    CONSTRAINT ck_season_training_date_order CHECK (((end_date IS NULL) OR (end_date >= start_date))),
    CONSTRAINT ck_season_training_sessions_completed CHECK ((sessions_completed >= 0))
);


--
-- Name: series_award_win; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.series_award_win (
    award_win_id integer NOT NULL,
    edition_tournament_id integer NOT NULL,
    edition_year smallint NOT NULL
);


--
-- Name: shop_item; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shop_item (
    item_id integer NOT NULL,
    name character varying(100) NOT NULL,
    aisle public.shop_aisles NOT NULL,
    cost numeric(12,2) NOT NULL,
    CONSTRAINT ck_shop_item_cost CHECK ((cost >= (0)::numeric)),
    CONSTRAINT ck_shop_item_name_nonblank CHECK ((btrim((name)::text) <> ''::text))
);


--
-- Name: shop_item_item_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.shop_item ALTER COLUMN item_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.shop_item_item_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: shop_purchase; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shop_purchase (
    purchase_id integer NOT NULL,
    player_id integer NOT NULL,
    item_id integer NOT NULL,
    purchase_date date NOT NULL,
    price_paid numeric(12,2) NOT NULL,
    CONSTRAINT ck_shop_purchase_price_paid CHECK ((price_paid >= (0)::numeric))
);


--
-- Name: shop_purchase_purchase_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.shop_purchase ALTER COLUMN purchase_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.shop_purchase_purchase_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: staff_member; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.staff_member (
    staff_id integer NOT NULL,
    full_name character varying(100) NOT NULL,
    nationality character varying(100) NOT NULL,
    CONSTRAINT ck_staff_member_full_name_nonblank CHECK ((btrim((full_name)::text) <> ''::text)),
    CONSTRAINT ck_staff_member_nationality_nonblank CHECK ((btrim((nationality)::text) <> ''::text))
);


--
-- Name: staff_member_staff_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.staff_member ALTER COLUMN staff_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.staff_member_staff_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: team; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.team (
    team_id integer NOT NULL,
    name character varying(100) NOT NULL,
    team_type public.team_types NOT NULL,
    country character varying(100),
    CONSTRAINT ck_team_name_nonblank CHECK ((btrim((name)::text) <> ''::text))
);


--
-- Name: team_team_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.team ALTER COLUMN team_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.team_team_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: tournament; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tournament (
    tournament_id integer NOT NULL,
    name character varying(100) NOT NULL,
    format public.tournament_formats NOT NULL,
    tier public.tournament_tiers NOT NULL,
    CONSTRAINT ck_tournament_name_nonblank CHECK ((btrim((name)::text) <> ''::text))
);


--
-- Name: tournament_edition; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tournament_edition (
    tournament_id integer NOT NULL,
    year smallint NOT NULL,
    era_id integer NOT NULL,
    CONSTRAINT ck_tournament_edition_year CHECK ((year > 0))
);


--
-- Name: tournament_tournament_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.tournament ALTER COLUMN tournament_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.tournament_tournament_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: training_program; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.training_program (
    training_program_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text NOT NULL,
    focus_area public.training_focus_areas NOT NULL,
    CONSTRAINT ck_training_program_description_nonblank CHECK ((btrim(description) <> ''::text)),
    CONSTRAINT ck_training_program_name_nonblank CHECK ((btrim((name)::text) <> ''::text))
);


--
-- Name: training_program_training_program_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.training_program ALTER COLUMN training_program_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.training_program_training_program_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transfer; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transfer (
    transfer_id integer NOT NULL,
    player_id integer NOT NULL,
    origin_team_id integer,
    destination_team_id integer NOT NULL,
    transfer_date date NOT NULL,
    fee numeric(12,2),
    transfer_type public.transfer_types NOT NULL,
    CONSTRAINT ck_transfer_distinct_teams CHECK (((origin_team_id IS NULL) OR (origin_team_id <> destination_team_id))),
    CONSTRAINT ck_transfer_fee CHECK ((fee >= (0)::numeric))
);


--
-- Name: transfer_transfer_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.transfer ALTER COLUMN transfer_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.transfer_transfer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: treatment; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.treatment (
    treatment_id integer NOT NULL,
    injury_id integer NOT NULL,
    medical_staff_id integer NOT NULL,
    treatment_date date NOT NULL,
    treatment_type public.treatment_types NOT NULL,
    notes text,
    treatment_status public.treatment_statuses NOT NULL,
    outcome public.treatment_outcomes,
    follow_up_date date,
    CONSTRAINT ck_treatment_completed_outcome CHECK (((treatment_status <> ALL (ARRAY['COMPLETED'::public.treatment_statuses, 'DISCONTINUED'::public.treatment_statuses])) OR (outcome IS NOT NULL))),
    CONSTRAINT ck_treatment_follow_up_date CHECK (((follow_up_date IS NULL) OR (follow_up_date >= treatment_date)))
);


--
-- Name: treatment_treatment_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.treatment ALTER COLUMN treatment_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.treatment_treatment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: venue; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.venue (
    venue_id integer NOT NULL,
    name character varying(100) NOT NULL,
    city character varying(100) NOT NULL,
    country character varying(100) NOT NULL,
    capacity integer,
    has_floodlights boolean DEFAULT false NOT NULL,
    CONSTRAINT ck_venue_capacity CHECK ((capacity >= 0)),
    CONSTRAINT ck_venue_city_nonblank CHECK ((btrim((city)::text) <> ''::text)),
    CONSTRAINT ck_venue_country_nonblank CHECK ((btrim((country)::text) <> ''::text)),
    CONSTRAINT ck_venue_name_nonblank CHECK ((btrim((name)::text) <> ''::text))
);


--
-- Name: venue_venue_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.venue ALTER COLUMN venue_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.venue_venue_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: coaching_stint ex_coaching_stint_player_coach_period; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coaching_stint
    ADD CONSTRAINT ex_coaching_stint_player_coach_period EXCLUDE USING gist (player_id WITH =, coach_staff_id WITH =, daterange(start_date, end_date, '[]'::text) WITH &&);


--
-- Name: contract ex_contract_player_id_period; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contract
    ADD CONSTRAINT ex_contract_player_id_period EXCLUDE USING gist (player_id WITH =, daterange(start_date, end_date, '[]'::text) WITH &&);


--
-- Name: agent pk_agent_agent_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agent
    ADD CONSTRAINT pk_agent_agent_id PRIMARY KEY (agent_id);


--
-- Name: attribute_snapshot pk_attribute_snapshot_player_id_year; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attribute_snapshot
    ADD CONSTRAINT pk_attribute_snapshot_player_id_year PRIMARY KEY (player_id, year);


--
-- Name: award pk_award_award_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.award
    ADD CONSTRAINT pk_award_award_id PRIMARY KEY (award_id);


--
-- Name: award_win pk_award_win_award_win_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.award_win
    ADD CONSTRAINT pk_award_win_award_win_id PRIMARY KEY (award_win_id);


--
-- Name: career_award_win pk_career_award_win_award_win_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.career_award_win
    ADD CONSTRAINT pk_career_award_win_award_win_id PRIMARY KEY (award_win_id);


--
-- Name: career_save pk_career_save_save_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.career_save
    ADD CONSTRAINT pk_career_save_save_id PRIMARY KEY (save_id);


--
-- Name: coach pk_coach_staff_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coach
    ADD CONSTRAINT pk_coach_staff_id PRIMARY KEY (staff_id);


--
-- Name: coaching_stint pk_coaching_stint_player_coach_start; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coaching_stint
    ADD CONSTRAINT pk_coaching_stint_player_coach_start PRIMARY KEY (player_id, coach_staff_id, start_date);


--
-- Name: contract pk_contract_player_id_start_date; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contract
    ADD CONSTRAINT pk_contract_player_id_start_date PRIMARY KEY (player_id, start_date);


--
-- Name: corruption_event pk_corruption_event_corruption_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.corruption_event
    ADD CONSTRAINT pk_corruption_event_corruption_id PRIMARY KEY (corruption_id);


--
-- Name: era pk_era_era_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.era
    ADD CONSTRAINT pk_era_era_id PRIMARY KEY (era_id);


--
-- Name: injury pk_injury_injury_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.injury
    ADD CONSTRAINT pk_injury_injury_id PRIMARY KEY (injury_id);


--
-- Name: innings pk_innings_match_id_innings_number; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.innings
    ADD CONSTRAINT pk_innings_match_id_innings_number PRIMARY KEY (match_id, innings_number);


--
-- Name: legacy_verdict pk_legacy_verdict_verdict_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.legacy_verdict
    ADD CONSTRAINT pk_legacy_verdict_verdict_id PRIMARY KEY (verdict_id);


--
-- Name: life_event pk_life_event_event_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.life_event
    ADD CONSTRAINT pk_life_event_event_id PRIMARY KEY (event_id);


--
-- Name: match_award_win pk_match_award_win_award_win_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_award_win
    ADD CONSTRAINT pk_match_award_win_award_win_id PRIMARY KEY (award_win_id);


--
-- Name: match pk_match_match_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match
    ADD CONSTRAINT pk_match_match_id PRIMARY KEY (match_id);


--
-- Name: medical_staff pk_medical_staff_staff_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.medical_staff
    ADD CONSTRAINT pk_medical_staff_staff_id PRIMARY KEY (staff_id);


--
-- Name: performance pk_performance_player_id_match_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.performance
    ADD CONSTRAINT pk_performance_player_id_match_id PRIMARY KEY (player_id, match_id);


--
-- Name: personality_profile pk_personality_profile_personality_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.personality_profile
    ADD CONSTRAINT pk_personality_profile_personality_id PRIMARY KEY (personality_id);


--
-- Name: player pk_player_player_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT pk_player_player_id PRIMARY KEY (player_id);


--
-- Name: scout pk_scout_staff_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scout
    ADD CONSTRAINT pk_scout_staff_id PRIMARY KEY (staff_id);


--
-- Name: scouting_report pk_scouting_report_scouting_report_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scouting_report
    ADD CONSTRAINT pk_scouting_report_scouting_report_id PRIMARY KEY (scouting_report_id);


--
-- Name: season_award_win pk_season_award_win_award_win_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.season_award_win
    ADD CONSTRAINT pk_season_award_win_award_win_id PRIMARY KEY (award_win_id);


--
-- Name: season pk_season_player_id_year; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.season
    ADD CONSTRAINT pk_season_player_id_year PRIMARY KEY (player_id, year);


--
-- Name: season_training pk_season_training_player_year_program_start; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.season_training
    ADD CONSTRAINT pk_season_training_player_year_program_start PRIMARY KEY (player_id, year, training_program_id, start_date);


--
-- Name: series_award_win pk_series_award_win_award_win_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.series_award_win
    ADD CONSTRAINT pk_series_award_win_award_win_id PRIMARY KEY (award_win_id);


--
-- Name: shop_item pk_shop_item_item_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_item
    ADD CONSTRAINT pk_shop_item_item_id PRIMARY KEY (item_id);


--
-- Name: shop_purchase pk_shop_purchase_purchase_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_purchase
    ADD CONSTRAINT pk_shop_purchase_purchase_id PRIMARY KEY (purchase_id);


--
-- Name: staff_member pk_staff_member_staff_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.staff_member
    ADD CONSTRAINT pk_staff_member_staff_id PRIMARY KEY (staff_id);


--
-- Name: team pk_team_team_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team
    ADD CONSTRAINT pk_team_team_id PRIMARY KEY (team_id);


--
-- Name: tournament_edition pk_tournament_edition_tournament_id_year; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tournament_edition
    ADD CONSTRAINT pk_tournament_edition_tournament_id_year PRIMARY KEY (tournament_id, year);


--
-- Name: tournament pk_tournament_tournament_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tournament
    ADD CONSTRAINT pk_tournament_tournament_id PRIMARY KEY (tournament_id);


--
-- Name: training_program pk_training_program_training_program_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.training_program
    ADD CONSTRAINT pk_training_program_training_program_id PRIMARY KEY (training_program_id);


--
-- Name: transfer pk_transfer_transfer_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transfer
    ADD CONSTRAINT pk_transfer_transfer_id PRIMARY KEY (transfer_id);


--
-- Name: treatment pk_treatment_treatment_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.treatment
    ADD CONSTRAINT pk_treatment_treatment_id PRIMARY KEY (treatment_id);


--
-- Name: venue pk_venue_venue_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.venue
    ADD CONSTRAINT pk_venue_venue_id PRIMARY KEY (venue_id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: legacy_verdict uq_legacy_verdict_player_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.legacy_verdict
    ADD CONSTRAINT uq_legacy_verdict_player_id UNIQUE (player_id);


--
-- Name: ix_award_win_award_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_award_win_award_id ON public.award_win USING btree (award_id);


--
-- Name: ix_award_win_player_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_award_win_player_id ON public.award_win USING btree (player_id);


--
-- Name: ix_coaching_stint_coach_staff_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_coaching_stint_coach_staff_id ON public.coaching_stint USING btree (coach_staff_id);


--
-- Name: ix_contract_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_contract_team_id ON public.contract USING btree (team_id);


--
-- Name: ix_corruption_event_player_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_corruption_event_player_id ON public.corruption_event USING btree (player_id);


--
-- Name: ix_injury_player_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_injury_player_id ON public.injury USING btree (player_id);


--
-- Name: ix_innings_batting_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_innings_batting_team_id ON public.innings USING btree (batting_team_id);


--
-- Name: ix_life_event_player_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_life_event_player_id ON public.life_event USING btree (player_id);


--
-- Name: ix_match_award_win_match_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_match_award_win_match_id ON public.match_award_win USING btree (match_id);


--
-- Name: ix_match_away_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_match_away_team_id ON public.match USING btree (away_team_id);


--
-- Name: ix_match_home_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_match_home_team_id ON public.match USING btree (home_team_id);


--
-- Name: ix_match_scheduled_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_match_scheduled_date ON public.match USING btree (save_id, match_date) WHERE ((match_status)::text = 'SCHEDULED'::text);


--
-- Name: ix_match_tournament_id_year; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_match_tournament_id_year ON public.match USING btree (tournament_id, year);


--
-- Name: ix_match_venue_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_match_venue_id ON public.match USING btree (venue_id);


--
-- Name: ix_performance_match_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_performance_match_id ON public.performance USING btree (match_id);


--
-- Name: ix_player_current_agent_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_player_current_agent_id ON public.player USING btree (current_agent_id);


--
-- Name: ix_player_era_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_player_era_id ON public.player USING btree (era_id);


--
-- Name: ix_player_personality_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_player_personality_id ON public.player USING btree (personality_id);


--
-- Name: ix_scouting_report_player_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_scouting_report_player_id ON public.scouting_report USING btree (player_id);


--
-- Name: ix_scouting_report_scout_staff_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_scouting_report_scout_staff_id ON public.scouting_report USING btree (scout_staff_id);


--
-- Name: ix_season_award_win_season; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_season_award_win_season ON public.season_award_win USING btree (season_player_id, season_year);


--
-- Name: ix_season_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_season_team_id ON public.season USING btree (team_id);


--
-- Name: ix_season_training_program_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_season_training_program_id ON public.season_training USING btree (training_program_id);


--
-- Name: ix_series_award_win_edition; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_series_award_win_edition ON public.series_award_win USING btree (edition_tournament_id, edition_year);


--
-- Name: ix_shop_purchase_item_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_shop_purchase_item_id ON public.shop_purchase USING btree (item_id);


--
-- Name: ix_shop_purchase_player_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_shop_purchase_player_id ON public.shop_purchase USING btree (player_id);


--
-- Name: ix_tournament_edition_era_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_tournament_edition_era_id ON public.tournament_edition USING btree (era_id);


--
-- Name: ix_transfer_destination_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_transfer_destination_team_id ON public.transfer USING btree (destination_team_id);


--
-- Name: ix_transfer_origin_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_transfer_origin_team_id ON public.transfer USING btree (origin_team_id);


--
-- Name: ix_transfer_player_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_transfer_player_id ON public.transfer USING btree (player_id);


--
-- Name: ix_treatment_injury_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_treatment_injury_id ON public.treatment USING btree (injury_id);


--
-- Name: ix_treatment_medical_staff_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_treatment_medical_staff_id ON public.treatment USING btree (medical_staff_id);


--
-- Name: uq_match_fixture_identity; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_match_fixture_identity ON public.match USING btree (save_id, tournament_id, year, match_date, venue_id, LEAST(home_team_id, away_team_id), GREATEST(home_team_id, away_team_id));


--
-- Name: uq_player_save_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_player_save_id ON public.player USING btree (save_id);


--
-- Name: contract trg_br01_contract; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br01_contract AFTER DELETE OR UPDATE ON public.contract DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br01_contract_trigger();


--
-- Name: match trg_br01_match; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br01_match AFTER UPDATE OF match_date, home_team_id, away_team_id ON public.match DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br01_match_trigger();


--
-- Name: performance trg_br01_performance; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_br01_performance BEFORE INSERT OR UPDATE OF player_id, match_id ON public.performance FOR EACH ROW EXECUTE FUNCTION public.fn_br01_performance_trigger();


--
-- Name: match trg_br03_match; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_br03_match BEFORE INSERT OR UPDATE OF is_day_night, venue_id, match_status ON public.match FOR EACH ROW EXECUTE FUNCTION public.fn_br03_match_trigger();


--
-- Name: venue trg_br03_venue; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_br03_venue BEFORE UPDATE OF has_floodlights ON public.venue FOR EACH ROW EXECUTE FUNCTION public.fn_br03_venue_trigger();


--
-- Name: contract trg_br04_contract; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br04_contract AFTER INSERT OR UPDATE ON public.contract DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br04_contract_trigger();


--
-- Name: innings trg_br04_innings; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br04_innings AFTER INSERT OR DELETE OR UPDATE ON public.innings DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br04_row_trigger();


--
-- Name: match trg_br04_match; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br04_match AFTER INSERT OR UPDATE ON public.match DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br04_row_trigger();


--
-- Name: performance trg_br04_performance; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br04_performance AFTER INSERT OR DELETE OR UPDATE ON public.performance DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br04_row_trigger();


--
-- Name: award trg_br06_award_level; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br06_award_level AFTER UPDATE OF level ON public.award DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br06_award_level_trigger();


--
-- Name: award_win trg_br06_award_win; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br06_award_win AFTER INSERT OR UPDATE OF award_id, player_id ON public.award_win DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br06_row_trigger();


--
-- Name: career_award_win trg_br06_career_award_win; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br06_career_award_win AFTER INSERT OR DELETE OR UPDATE ON public.career_award_win DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br06_row_trigger();


--
-- Name: match_award_win trg_br06_match_award_win; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br06_match_award_win AFTER INSERT OR DELETE OR UPDATE ON public.match_award_win DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br06_row_trigger();


--
-- Name: season_award_win trg_br06_season_award_win; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br06_season_award_win AFTER INSERT OR DELETE OR UPDATE ON public.season_award_win DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br06_row_trigger();


--
-- Name: series_award_win trg_br06_series_award_win; Type: TRIGGER; Schema: public; Owner: -
--

CREATE CONSTRAINT TRIGGER trg_br06_series_award_win AFTER INSERT OR DELETE OR UPDATE ON public.series_award_win DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION public.fn_br06_row_trigger();


--
-- Name: player trg_br07_starting_potential; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_br07_starting_potential BEFORE UPDATE OF starting_potential ON public.player FOR EACH ROW EXECUTE FUNCTION public.fn_br07_starting_potential_trigger();


--
-- Name: attribute_snapshot fk_attribute_snapshot_player_id_year; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attribute_snapshot
    ADD CONSTRAINT fk_attribute_snapshot_player_id_year FOREIGN KEY (player_id, year) REFERENCES public.season(player_id, year) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: award_win fk_award_win_award_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.award_win
    ADD CONSTRAINT fk_award_win_award_id FOREIGN KEY (award_id) REFERENCES public.award(award_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: award_win fk_award_win_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.award_win
    ADD CONSTRAINT fk_award_win_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: career_award_win fk_career_award_win_award_win_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.career_award_win
    ADD CONSTRAINT fk_career_award_win_award_win_id FOREIGN KEY (award_win_id) REFERENCES public.award_win(award_win_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: coach fk_coach_staff_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coach
    ADD CONSTRAINT fk_coach_staff_id FOREIGN KEY (staff_id) REFERENCES public.staff_member(staff_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: coaching_stint fk_coaching_stint_coach_staff_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coaching_stint
    ADD CONSTRAINT fk_coaching_stint_coach_staff_id FOREIGN KEY (coach_staff_id) REFERENCES public.coach(staff_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: coaching_stint fk_coaching_stint_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.coaching_stint
    ADD CONSTRAINT fk_coaching_stint_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: contract fk_contract_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contract
    ADD CONSTRAINT fk_contract_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: contract fk_contract_team_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contract
    ADD CONSTRAINT fk_contract_team_id FOREIGN KEY (team_id) REFERENCES public.team(team_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: corruption_event fk_corruption_event_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.corruption_event
    ADD CONSTRAINT fk_corruption_event_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: injury fk_injury_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.injury
    ADD CONSTRAINT fk_injury_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: innings fk_innings_batting_team_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.innings
    ADD CONSTRAINT fk_innings_batting_team_id FOREIGN KEY (batting_team_id) REFERENCES public.team(team_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: innings fk_innings_match_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.innings
    ADD CONSTRAINT fk_innings_match_id FOREIGN KEY (match_id) REFERENCES public.match(match_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: legacy_verdict fk_legacy_verdict_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.legacy_verdict
    ADD CONSTRAINT fk_legacy_verdict_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: life_event fk_life_event_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.life_event
    ADD CONSTRAINT fk_life_event_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: match_award_win fk_match_award_win_award_win_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_award_win
    ADD CONSTRAINT fk_match_award_win_award_win_id FOREIGN KEY (award_win_id) REFERENCES public.award_win(award_win_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: match_award_win fk_match_award_win_match_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match_award_win
    ADD CONSTRAINT fk_match_award_win_match_id FOREIGN KEY (match_id) REFERENCES public.match(match_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: match fk_match_away_team_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match
    ADD CONSTRAINT fk_match_away_team_id FOREIGN KEY (away_team_id) REFERENCES public.team(team_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: match fk_match_home_team_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match
    ADD CONSTRAINT fk_match_home_team_id FOREIGN KEY (home_team_id) REFERENCES public.team(team_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: match fk_match_save_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match
    ADD CONSTRAINT fk_match_save_id FOREIGN KEY (save_id) REFERENCES public.career_save(save_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: match fk_match_tournament_id_year; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match
    ADD CONSTRAINT fk_match_tournament_id_year FOREIGN KEY (tournament_id, year) REFERENCES public.tournament_edition(tournament_id, year) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: match fk_match_venue_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.match
    ADD CONSTRAINT fk_match_venue_id FOREIGN KEY (venue_id) REFERENCES public.venue(venue_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: medical_staff fk_medical_staff_staff_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.medical_staff
    ADD CONSTRAINT fk_medical_staff_staff_id FOREIGN KEY (staff_id) REFERENCES public.staff_member(staff_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: performance fk_performance_match_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.performance
    ADD CONSTRAINT fk_performance_match_id FOREIGN KEY (match_id) REFERENCES public.match(match_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: performance fk_performance_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.performance
    ADD CONSTRAINT fk_performance_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: player fk_player_current_agent_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT fk_player_current_agent_id FOREIGN KEY (current_agent_id) REFERENCES public.agent(agent_id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: player fk_player_era_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT fk_player_era_id FOREIGN KEY (era_id) REFERENCES public.era(era_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: player fk_player_personality_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT fk_player_personality_id FOREIGN KEY (personality_id) REFERENCES public.personality_profile(personality_id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: player fk_player_save_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT fk_player_save_id FOREIGN KEY (save_id) REFERENCES public.career_save(save_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: scout fk_scout_staff_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scout
    ADD CONSTRAINT fk_scout_staff_id FOREIGN KEY (staff_id) REFERENCES public.staff_member(staff_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: scouting_report fk_scouting_report_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scouting_report
    ADD CONSTRAINT fk_scouting_report_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: scouting_report fk_scouting_report_scout_staff_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scouting_report
    ADD CONSTRAINT fk_scouting_report_scout_staff_id FOREIGN KEY (scout_staff_id) REFERENCES public.scout(staff_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: season_award_win fk_season_award_win_award_win_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.season_award_win
    ADD CONSTRAINT fk_season_award_win_award_win_id FOREIGN KEY (award_win_id) REFERENCES public.award_win(award_win_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: season_award_win fk_season_award_win_season; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.season_award_win
    ADD CONSTRAINT fk_season_award_win_season FOREIGN KEY (season_player_id, season_year) REFERENCES public.season(player_id, year) ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED;


--
-- Name: season fk_season_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.season
    ADD CONSTRAINT fk_season_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: season fk_season_team_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.season
    ADD CONSTRAINT fk_season_team_id FOREIGN KEY (team_id) REFERENCES public.team(team_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: season_training fk_season_training_player_id_year; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.season_training
    ADD CONSTRAINT fk_season_training_player_id_year FOREIGN KEY (player_id, year) REFERENCES public.season(player_id, year) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: season_training fk_season_training_program_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.season_training
    ADD CONSTRAINT fk_season_training_program_id FOREIGN KEY (training_program_id) REFERENCES public.training_program(training_program_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: series_award_win fk_series_award_win_award_win_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.series_award_win
    ADD CONSTRAINT fk_series_award_win_award_win_id FOREIGN KEY (award_win_id) REFERENCES public.award_win(award_win_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: series_award_win fk_series_award_win_edition; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.series_award_win
    ADD CONSTRAINT fk_series_award_win_edition FOREIGN KEY (edition_tournament_id, edition_year) REFERENCES public.tournament_edition(tournament_id, year) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: shop_purchase fk_shop_purchase_item_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_purchase
    ADD CONSTRAINT fk_shop_purchase_item_id FOREIGN KEY (item_id) REFERENCES public.shop_item(item_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: shop_purchase fk_shop_purchase_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shop_purchase
    ADD CONSTRAINT fk_shop_purchase_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: tournament_edition fk_tournament_edition_era_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tournament_edition
    ADD CONSTRAINT fk_tournament_edition_era_id FOREIGN KEY (era_id) REFERENCES public.era(era_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tournament_edition fk_tournament_edition_tournament_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tournament_edition
    ADD CONSTRAINT fk_tournament_edition_tournament_id FOREIGN KEY (tournament_id) REFERENCES public.tournament(tournament_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: transfer fk_transfer_destination_team_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transfer
    ADD CONSTRAINT fk_transfer_destination_team_id FOREIGN KEY (destination_team_id) REFERENCES public.team(team_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: transfer fk_transfer_origin_team_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transfer
    ADD CONSTRAINT fk_transfer_origin_team_id FOREIGN KEY (origin_team_id) REFERENCES public.team(team_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: transfer fk_transfer_player_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transfer
    ADD CONSTRAINT fk_transfer_player_id FOREIGN KEY (player_id) REFERENCES public.player(player_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: treatment fk_treatment_injury_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.treatment
    ADD CONSTRAINT fk_treatment_injury_id FOREIGN KEY (injury_id) REFERENCES public.injury(injury_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: treatment fk_treatment_medical_staff_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.treatment
    ADD CONSTRAINT fk_treatment_medical_staff_id FOREIGN KEY (medical_staff_id) REFERENCES public.medical_staff(staff_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict dbmate


--
-- Dbmate schema migrations
--

INSERT INTO public.schema_migrations (version) VALUES
    ('20261220000000'),
    ('20261221000000');
