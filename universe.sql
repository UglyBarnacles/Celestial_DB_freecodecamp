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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30),
    description text,
    destroy boolean NOT NULL,
    destroy_queue numeric NOT NULL,
    order_number integer,
    gem_number integer,
    purge boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: heat_death; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.heat_death (
    name character varying(30),
    heat_death_id integer NOT NULL,
    bunger boolean NOT NULL,
    yes boolean,
    no boolean
);


ALTER TABLE public.heat_death OWNER TO freecodecamp;

--
-- Name: heat_death_death_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.heat_death_death_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.heat_death_death_id_seq OWNER TO freecodecamp;

--
-- Name: heat_death_death_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.heat_death_death_id_seq OWNED BY public.heat_death.heat_death_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30),
    planet_id integer NOT NULL,
    bunger boolean,
    great boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30),
    star_id integer NOT NULL,
    bunger boolean,
    great boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    numberofplanets integer,
    galaxy_id integer NOT NULL,
    name character varying(30),
    bunger boolean
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: heat_death heat_death_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.heat_death ALTER COLUMN heat_death_id SET DEFAULT nextval('public.heat_death_death_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'dumdum', 'verydum', true, 1, 1, 1, true);
INSERT INTO public.galaxy VALUES (2, 'sumsum', 'verysum', false, 2, 2, 2, false);
INSERT INTO public.galaxy VALUES (3, 'bumbum', 'verybum', true, 3, 3, 3, true);
INSERT INTO public.galaxy VALUES (4, 'fumfum', 'veryfum', true, 4, 4, 4, true);
INSERT INTO public.galaxy VALUES (5, 'zumzum', 'veryzum', false, 5, 5, 5, false);
INSERT INTO public.galaxy VALUES (6, 'pumpum', 'verypum', false, 6, 6, 6, false);


--
-- Data for Name: heat_death; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.heat_death VALUES ('waefa', 1, true, false, false);
INSERT INTO public.heat_death VALUES ('waea', 2, true, true, false);
INSERT INTO public.heat_death VALUES ('wewfefw', 3, true, true, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'glorp', 1, true, NULL);
INSERT INTO public.moon VALUES (2, 'lorp', 2, true, NULL);
INSERT INTO public.moon VALUES (3, 'orp', 3, true, NULL);
INSERT INTO public.moon VALUES (4, 'rp', 4, true, NULL);
INSERT INTO public.moon VALUES (5, 'p', 5, true, NULL);
INSERT INTO public.moon VALUES (6, 'zamn', 6, true, NULL);
INSERT INTO public.moon VALUES (7, 'amn', 7, true, NULL);
INSERT INTO public.moon VALUES (9, 'bob', 9, true, NULL);
INSERT INTO public.moon VALUES (10, 'qwerty', 10, true, NULL);
INSERT INTO public.moon VALUES (11, 'werty', 11, true, NULL);
INSERT INTO public.moon VALUES (12, 'wert', 12, true, NULL);
INSERT INTO public.moon VALUES (13, 'wer', 13, true, NULL);
INSERT INTO public.moon VALUES (14, 'we', 14, true, NULL);
INSERT INTO public.moon VALUES (17, 'yop', 1, true, NULL);
INSERT INTO public.moon VALUES (18, 'op', 2, true, NULL);
INSERT INTO public.moon VALUES (19, 'uwtohu', 3, true, NULL);
INSERT INTO public.moon VALUES (20, 'uwtou', 4, true, NULL);
INSERT INTO public.moon VALUES (21, 'bat', 5, true, NULL);
INSERT INTO public.moon VALUES (22, 'at', 6, true, NULL);
INSERT INTO public.moon VALUES (23, 'igkejrn', 7, true, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'thr', 1, true, NULL);
INSERT INTO public.planet VALUES (2, 'aaa', 2, true, NULL);
INSERT INTO public.planet VALUES (3, 'bbb', 3, true, NULL);
INSERT INTO public.planet VALUES (4, 'ccc', 4, true, NULL);
INSERT INTO public.planet VALUES (5, 'ddd', 4, true, NULL);
INSERT INTO public.planet VALUES (6, 'eee', 5, true, NULL);
INSERT INTO public.planet VALUES (7, 'fff', 6, true, NULL);
INSERT INTO public.planet VALUES (9, 'ggg', 1, true, NULL);
INSERT INTO public.planet VALUES (10, 'ert', 2, true, NULL);
INSERT INTO public.planet VALUES (11, 'brt', 3, true, NULL);
INSERT INTO public.planet VALUES (12, 'srt', 4, true, NULL);
INSERT INTO public.planet VALUES (13, 'vrt', 5, true, NULL);
INSERT INTO public.planet VALUES (14, 'oew', 6, true, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 1, 'borkbork', true);
INSERT INTO public.star VALUES (2, 2, 2, 'forkfork', true);
INSERT INTO public.star VALUES (3, 3, 3, 'gorkgork', true);
INSERT INTO public.star VALUES (4, 4, 4, 'horkhork', true);
INSERT INTO public.star VALUES (5, 5, 5, 'porkpork', true);
INSERT INTO public.star VALUES (6, 6, 6, 'korkkork', true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: heat_death_death_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.heat_death_death_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 23, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: heat_death heat_death_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.heat_death
    ADD CONSTRAINT heat_death_name_key UNIQUE (name);


--
-- Name: heat_death heat_death_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.heat_death
    ADD CONSTRAINT heat_death_pkey PRIMARY KEY (heat_death_id);


--
-- Name: moon moon_moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_name_key UNIQUE (name);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--
