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

DROP DATABASE username;
--
-- Name: username; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE username WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE username OWNER TO freecodecamp;

\connect username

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
    user_id integer NOT NULL,
    best_game integer DEFAULT 0 NOT NULL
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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (30, 16, 8);
INSERT INTO public.games VALUES (31, 17, 917);
INSERT INTO public.games VALUES (32, 17, 623);
INSERT INTO public.games VALUES (33, 18, 996);
INSERT INTO public.games VALUES (34, 18, 675);
INSERT INTO public.games VALUES (35, 17, 612);
INSERT INTO public.games VALUES (36, 17, 1000);
INSERT INTO public.games VALUES (37, 17, 872);
INSERT INTO public.games VALUES (38, 19, 134);
INSERT INTO public.games VALUES (39, 19, 289);
INSERT INTO public.games VALUES (40, 20, 517);
INSERT INTO public.games VALUES (41, 20, 843);
INSERT INTO public.games VALUES (42, 19, 597);
INSERT INTO public.games VALUES (43, 19, 49);
INSERT INTO public.games VALUES (44, 19, 655);
INSERT INTO public.games VALUES (45, 21, 375);
INSERT INTO public.games VALUES (46, 22, 815);
INSERT INTO public.games VALUES (47, 23, 3);
INSERT INTO public.games VALUES (48, 24, 1);
INSERT INTO public.games VALUES (49, 25, 614);
INSERT INTO public.games VALUES (50, 25, 625);
INSERT INTO public.games VALUES (51, 26, 270);
INSERT INTO public.games VALUES (52, 26, 305);
INSERT INTO public.games VALUES (53, 25, 529);
INSERT INTO public.games VALUES (54, 25, 765);
INSERT INTO public.games VALUES (55, 25, 758);
INSERT INTO public.games VALUES (56, 27, 11);
INSERT INTO public.games VALUES (57, 28, 115);
INSERT INTO public.games VALUES (58, 28, 23);
INSERT INTO public.games VALUES (59, 29, 288);
INSERT INTO public.games VALUES (60, 29, 671);
INSERT INTO public.games VALUES (61, 28, 677);
INSERT INTO public.games VALUES (62, 28, 961);
INSERT INTO public.games VALUES (63, 28, 119);
INSERT INTO public.games VALUES (64, 30, 542);
INSERT INTO public.games VALUES (65, 30, 427);
INSERT INTO public.games VALUES (66, 31, 859);
INSERT INTO public.games VALUES (67, 31, 403);
INSERT INTO public.games VALUES (68, 30, 156);
INSERT INTO public.games VALUES (69, 30, 642);
INSERT INTO public.games VALUES (70, 30, 145);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (16, 'Giorgi', 1);
INSERT INTO public.users VALUES (18, 'user_1771931637430', 2);
INSERT INTO public.users VALUES (17, 'user_1771931637431', 5);
INSERT INTO public.users VALUES (20, 'user_1771931697134', 2);
INSERT INTO public.users VALUES (19, 'user_1771931697135', 5);
INSERT INTO public.users VALUES (21, 'user_1771931830266', 1);
INSERT INTO public.users VALUES (22, 'user_1771931830265', 1);
INSERT INTO public.users VALUES (23, '186', 1);
INSERT INTO public.users VALUES (24, '758', 1);
INSERT INTO public.users VALUES (26, 'user_1771931955479', 2);
INSERT INTO public.users VALUES (25, 'user_1771931955480', 5);
INSERT INTO public.users VALUES (27, 'Gela', 1);
INSERT INTO public.users VALUES (29, 'user_1771932557069', 2);
INSERT INTO public.users VALUES (28, 'user_1771932557070', 5);
INSERT INTO public.users VALUES (31, 'user_1771932614123', 2);
INSERT INTO public.users VALUES (30, 'user_1771932614124', 5);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 70, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 31, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

