--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    year integer NOT NULL,
    round character varying(100) NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (155, 2018, 'Final', 207, 208, 4, 2);
INSERT INTO public.games VALUES (156, 2018, 'Third Place', 209, 210, 2, 0);
INSERT INTO public.games VALUES (157, 2018, 'Semi-Final', 208, 210, 2, 1);
INSERT INTO public.games VALUES (158, 2018, 'Semi-Final', 207, 209, 1, 0);
INSERT INTO public.games VALUES (159, 2018, 'Quarter-Final', 208, 211, 3, 2);
INSERT INTO public.games VALUES (160, 2018, 'Quarter-Final', 210, 212, 2, 0);
INSERT INTO public.games VALUES (161, 2018, 'Quarter-Final', 209, 213, 2, 1);
INSERT INTO public.games VALUES (162, 2018, 'Quarter-Final', 207, 214, 2, 0);
INSERT INTO public.games VALUES (163, 2018, 'Eighth-Final', 210, 215, 2, 1);
INSERT INTO public.games VALUES (164, 2018, 'Eighth-Final', 212, 216, 1, 0);
INSERT INTO public.games VALUES (165, 2018, 'Eighth-Final', 209, 217, 3, 2);
INSERT INTO public.games VALUES (166, 2018, 'Eighth-Final', 213, 218, 2, 0);
INSERT INTO public.games VALUES (167, 2018, 'Eighth-Final', 208, 219, 2, 1);
INSERT INTO public.games VALUES (168, 2018, 'Eighth-Final', 211, 220, 2, 1);
INSERT INTO public.games VALUES (169, 2018, 'Eighth-Final', 214, 221, 2, 1);
INSERT INTO public.games VALUES (170, 2018, 'Eighth-Final', 207, 222, 4, 3);
INSERT INTO public.games VALUES (171, 2014, 'Final', 223, 222, 1, 0);
INSERT INTO public.games VALUES (172, 2014, 'Third Place', 224, 213, 3, 0);
INSERT INTO public.games VALUES (173, 2014, 'Semi-Final', 222, 224, 1, 0);
INSERT INTO public.games VALUES (174, 2014, 'Semi-Final', 223, 213, 7, 1);
INSERT INTO public.games VALUES (175, 2014, 'Quarter-Final', 224, 225, 1, 0);
INSERT INTO public.games VALUES (176, 2014, 'Quarter-Final', 222, 209, 1, 0);
INSERT INTO public.games VALUES (177, 2014, 'Quarter-Final', 213, 215, 2, 1);
INSERT INTO public.games VALUES (178, 2014, 'Quarter-Final', 223, 207, 1, 0);
INSERT INTO public.games VALUES (179, 2014, 'Eighth-Final', 213, 226, 2, 1);
INSERT INTO public.games VALUES (180, 2014, 'Eighth-Final', 215, 214, 2, 0);
INSERT INTO public.games VALUES (181, 2014, 'Eighth-Final', 207, 227, 2, 0);
INSERT INTO public.games VALUES (182, 2014, 'Eighth-Final', 223, 228, 2, 1);
INSERT INTO public.games VALUES (183, 2014, 'Eighth-Final', 224, 218, 2, 1);
INSERT INTO public.games VALUES (184, 2014, 'Eighth-Final', 225, 229, 2, 1);
INSERT INTO public.games VALUES (185, 2014, 'Eighth-Final', 222, 216, 1, 0);
INSERT INTO public.games VALUES (186, 2014, 'Eighth-Final', 209, 230, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (207, 'France');
INSERT INTO public.teams VALUES (208, 'Croatia');
INSERT INTO public.teams VALUES (209, 'Belgium');
INSERT INTO public.teams VALUES (210, 'England');
INSERT INTO public.teams VALUES (211, 'Russia');
INSERT INTO public.teams VALUES (212, 'Sweden');
INSERT INTO public.teams VALUES (213, 'Brazil');
INSERT INTO public.teams VALUES (214, 'Uruguay');
INSERT INTO public.teams VALUES (215, 'Colombia');
INSERT INTO public.teams VALUES (216, 'Switzerland');
INSERT INTO public.teams VALUES (217, 'Japan');
INSERT INTO public.teams VALUES (218, 'Mexico');
INSERT INTO public.teams VALUES (219, 'Denmark');
INSERT INTO public.teams VALUES (220, 'Spain');
INSERT INTO public.teams VALUES (221, 'Portugal');
INSERT INTO public.teams VALUES (222, 'Argentina');
INSERT INTO public.teams VALUES (223, 'Germany');
INSERT INTO public.teams VALUES (224, 'Netherlands');
INSERT INTO public.teams VALUES (225, 'Costa Rica');
INSERT INTO public.teams VALUES (226, 'Chile');
INSERT INTO public.teams VALUES (227, 'Nigeria');
INSERT INTO public.teams VALUES (228, 'Algeria');
INSERT INTO public.teams VALUES (229, 'Greece');
INSERT INTO public.teams VALUES (230, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 186, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 230, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

