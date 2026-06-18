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
    name character varying(255),
    description text,
    age_in_millions_of_years integer NOT NULL,
    galaxy_types character varying(255) NOT NULL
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
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(255),
    age_in_millions_of_years integer NOT NULL,
    is_spherical boolean,
    description text NOT NULL,
    planet_id integer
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
    name character varying(255),
    age_in_millions_of_years integer NOT NULL,
    has_life boolean,
    is_spherical boolean,
    planet_types character varying(255),
    distance_from_earth numeric NOT NULL,
    star_id integer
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
    name character varying(255),
    is_spherical boolean,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric NOT NULL,
    galaxy_id integer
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
-- Name: supernova_event; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.supernova_event (
    supernova_event_id integer NOT NULL,
    name character varying(255) NOT NULL,
    star_id integer NOT NULL,
    event_date date NOT NULL,
    brightness numeric(10,2),
    description text
);


ALTER TABLE public.supernova_event OWNER TO freecodecamp;

--
-- Name: supernova_event_event_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.supernova_event_event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.supernova_event_event_id_seq OWNER TO freecodecamp;

--
-- Name: supernova_event_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.supernova_event_event_id_seq OWNED BY public.supernova_event.supernova_event_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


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
-- Name: supernova_event supernova_event_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supernova_event ALTER COLUMN supernova_event_id SET DEFAULT nextval('public.supernova_event_event_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 13600, 'Spiral');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Nearest major galaxy', 10000, 'Spiral');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Small spiral galaxy', 10000, 'Spiral');
INSERT INTO public.galaxy VALUES (4, 'Messier 87', 'Giant elliptical galaxy', 13000, 'Elliptical');
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Unusual spiral galaxy', 13000, 'Spiral');
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'Grand design spiral', 10000, 'Spiral');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon_1_1', 2589, true, 'A natural satellite of planet Earth', 1);
INSERT INTO public.moon VALUES (2, 'Moon_1_2', 3257, false, 'A natural satellite of planet Mars', 2);
INSERT INTO public.moon VALUES (3, 'Moon_1_3', 5178, true, 'A natural satellite of planet Venus', 3);
INSERT INTO public.moon VALUES (4, 'Moon_1_4', 5394, true, 'A natural satellite of planet Jupiter', 4);
INSERT INTO public.moon VALUES (5, 'Moon_1_5', 1433, true, 'A natural satellite of planet Saturn', 5);
INSERT INTO public.moon VALUES (6, 'Moon_1_6', 1525, true, 'A natural satellite of planet Neptune', 6);
INSERT INTO public.moon VALUES (7, 'Moon_1_7', 3376, true, 'A natural satellite of planet Proxima b', 7);
INSERT INTO public.moon VALUES (8, 'Moon_1_8', 2949, true, 'A natural satellite of planet Proxima c', 8);
INSERT INTO public.moon VALUES (9, 'Moon_1_9', 4437, true, 'A natural satellite of planet Betelgeuse P1', 9);
INSERT INTO public.moon VALUES (10, 'Moon_1_10', 5357, true, 'A natural satellite of planet Betelgeuse P2', 10);
INSERT INTO public.moon VALUES (11, 'Moon_1_11', 3679, true, 'A natural satellite of planet Andromeda P1', 11);
INSERT INTO public.moon VALUES (12, 'Moon_1_12', 2578, true, 'A natural satellite of planet Andromeda P2', 12);
INSERT INTO public.moon VALUES (13, 'Moon_2_1', 3450, true, 'A natural satellite of planet Earth', 1);
INSERT INTO public.moon VALUES (14, 'Moon_2_2', 3732, true, 'A natural satellite of planet Mars', 2);
INSERT INTO public.moon VALUES (15, 'Moon_2_3', 3863, true, 'A natural satellite of planet Venus', 3);
INSERT INTO public.moon VALUES (16, 'Moon_2_4', 1315, true, 'A natural satellite of planet Jupiter', 4);
INSERT INTO public.moon VALUES (17, 'Moon_2_5', 2955, true, 'A natural satellite of planet Saturn', 5);
INSERT INTO public.moon VALUES (18, 'Moon_2_6', 1790, true, 'A natural satellite of planet Neptune', 6);
INSERT INTO public.moon VALUES (19, 'Moon_2_7', 1714, true, 'A natural satellite of planet Proxima b', 7);
INSERT INTO public.moon VALUES (20, 'Moon_2_8', 4306, true, 'A natural satellite of planet Proxima c', 8);
INSERT INTO public.moon VALUES (21, 'Moon_2_9', 1684, true, 'A natural satellite of planet Betelgeuse P1', 9);
INSERT INTO public.moon VALUES (22, 'Moon_2_10', 4227, true, 'A natural satellite of planet Betelgeuse P2', 10);
INSERT INTO public.moon VALUES (23, 'Moon_2_11', 1550, true, 'A natural satellite of planet Andromeda P1', 11);
INSERT INTO public.moon VALUES (24, 'Moon_2_12', 2170, true, 'A natural satellite of planet Andromeda P2', 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 4500, true, true, 'Terrestrial', 0, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 4500, false, true, 'Terrestrial', 0.5, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 4500, false, true, 'Terrestrial', 0.3, 1);
INSERT INTO public.planet VALUES (4, 'Jupiter', 4600, false, true, 'Gas Giant', 0.6, 1);
INSERT INTO public.planet VALUES (5, 'Saturn', 4600, false, true, 'Gas Giant', 0.8, 1);
INSERT INTO public.planet VALUES (6, 'Neptune', 4500, false, true, 'Ice Giant', 0.9, 1);
INSERT INTO public.planet VALUES (7, 'Proxima b', 5000, false, true, 'Terrestrial', 4.2, 2);
INSERT INTO public.planet VALUES (8, 'Proxima c', 5000, false, true, 'Ice Giant', 4.3, 2);
INSERT INTO public.planet VALUES (9, 'Betelgeuse P1', 6000, false, true, 'Gas Giant', 640, 3);
INSERT INTO public.planet VALUES (10, 'Betelgeuse P2', 6000, false, true, 'Terrestrial', 641, 3);
INSERT INTO public.planet VALUES (11, 'Andromeda P1', 4000, false, true, 'Terrestrial', 2500000, 4);
INSERT INTO public.planet VALUES (12, 'Andromeda P2', 4000, false, true, 'Gas Giant', 2500001, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', true, 4600, 0, 1);
INSERT INTO public.star VALUES (2, 'Alpha Centauri A', true, 6000, 4.37, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', true, 8000, 642, 1);
INSERT INTO public.star VALUES (4, 'Andromeda Star1', true, 5000, 2500000, 2);
INSERT INTO public.star VALUES (5, 'Andromeda Star2', true, 7000, 2500000, 2);
INSERT INTO public.star VALUES (6, 'M87 Star1', true, 10000, 53000000, 4);


--
-- Data for Name: supernova_event; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.supernova_event VALUES (1, 'SN_2026a', 3, '2026-06-18', 10.10, 'Hypothetical future event');
INSERT INTO public.supernova_event VALUES (2, 'SN_2010b', 6, '2010-07-22', 12.30, 'Observed in M87 galaxy');
INSERT INTO public.supernova_event VALUES (3, 'SN_1987c', 1, '1987-02-23', 8.90, 'Famous historical supernova');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: supernova_event_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.supernova_event_event_id_seq', 3, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: supernova_event supernova_event_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supernova_event
    ADD CONSTRAINT supernova_event_name_key UNIQUE (name);


--
-- Name: supernova_event supernova_event_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supernova_event
    ADD CONSTRAINT supernova_event_pkey PRIMARY KEY (supernova_event_id);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: supernova_event supernova_event_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.supernova_event
    ADD CONSTRAINT supernova_event_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

