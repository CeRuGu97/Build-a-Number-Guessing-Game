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

DROP DATABASE number_guessing_game;
--
-- Name: number_guessing_game; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guessing_game WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guessing_game OWNER TO freecodecamp;

\connect number_guessing_game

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
-- Name: regites_name; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.regites_name (
    id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer,
    best_game integer
);


ALTER TABLE public.regites_name OWNER TO freecodecamp;

--
-- Name: regites_name_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.regites_name_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.regites_name_id_seq OWNER TO freecodecamp;

--
-- Name: regites_name_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.regites_name_id_seq OWNED BY public.regites_name.id;


--
-- Name: regites_name id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.regites_name ALTER COLUMN id SET DEFAULT nextval('public.regites_name_id_seq'::regclass);


--
-- Data for Name: regites_name; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.regites_name VALUES (1, 'Cesar', 3, 11);
INSERT INTO public.regites_name VALUES (3, 'user_1756448268466', 2, 347);
INSERT INTO public.regites_name VALUES (2, 'user_1756448268467', 5, 99);
INSERT INTO public.regites_name VALUES (5, 'user_1756448406104', 2, 193);
INSERT INTO public.regites_name VALUES (4, 'user_1756448406105', 5, 359);
INSERT INTO public.regites_name VALUES (7, 'user_1756448446503', 2, 54);
INSERT INTO public.regites_name VALUES (6, 'user_1756448446504', 5, 230);
INSERT INTO public.regites_name VALUES (9, 'user_1756448593262', 2, 327);
INSERT INTO public.regites_name VALUES (8, 'user_1756448593263', 5, 184);


--
-- Name: regites_name_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.regites_name_id_seq', 9, true);


--
-- Name: regites_name regites_name_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.regites_name
    ADD CONSTRAINT regites_name_pkey PRIMARY KEY (id);


--
-- Name: regites_name regites_name_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.regites_name
    ADD CONSTRAINT regites_name_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

