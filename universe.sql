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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    brightest_star character varying(30)
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellations_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellations_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellations_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellations_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellations_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    distance_from_earth numeric(4,1),
    galaxy_id integer NOT NULL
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
    name character varying(30) NOT NULL,
    description text,
    distance_from_earth numeric(4,1),
    moon_id integer NOT NULL,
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    age_ma integer NOT NULL,
    distance_from_earth numeric(4,1),
    average_temp_degc integer,
    planet_id integer NOT NULL,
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
    name character varying(30) NOT NULL,
    description text,
    age_ma integer,
    distance_from_earth_lys numeric(8,4),
    average_temp_degc integer,
    star_id integer NOT NULL,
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
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellations_constellation_id_seq'::regclass);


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
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Andromeda', NULL, 'Alpheratz');
INSERT INTO public.constellation VALUES (2, 'Aquarius', NULL, 'Sadalsuud');
INSERT INTO public.constellation VALUES (3, 'Aries', NULL, 'Hamal');
INSERT INTO public.constellation VALUES (4, 'Cancer', NULL, 'Beta Cancri');
INSERT INTO public.constellation VALUES (5, 'Canis Major', NULL, 'Sirius');
INSERT INTO public.constellation VALUES (6, 'Capricornus', NULL, 'Deneb Algedi');
INSERT INTO public.constellation VALUES (7, 'Cassiopeia', NULL, 'Schedar');
INSERT INTO public.constellation VALUES (8, 'Centaurus', NULL, 'Alpha Centauri');
INSERT INTO public.constellation VALUES (9, 'Gemini', NULL, 'Pollux');
INSERT INTO public.constellation VALUES (10, 'Lacerta', NULL, 'Lacertae');
INSERT INTO public.constellation VALUES (11, 'Leo', NULL, 'Regulus');
INSERT INTO public.constellation VALUES (12, 'Libra', NULL, 'Zubeneschemali');
INSERT INTO public.constellation VALUES (13, 'Orion', NULL, 'Rigel');
INSERT INTO public.constellation VALUES (14, 'Pegasus', NULL, 'Enif');
INSERT INTO public.constellation VALUES (15, 'Pisces', NULL, 'Alpherg');
INSERT INTO public.constellation VALUES (16, 'Sagittarius', NULL, 'Kaus Australis');
INSERT INTO public.constellation VALUES (17, 'Scorpius', NULL, 'Antares');
INSERT INTO public.constellation VALUES (18, 'Triangulum', NULL, 'Beta Trianguli');
INSERT INTO public.constellation VALUES (19, 'Ursa Major', NULL, 'Alioth');
INSERT INTO public.constellation VALUES (20, 'Virgo', NULL, 'Spica');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Milky Way', 'The galaxy that includes the Solar System, with the name describing its appearance from Earth.', true, NULL, 1);
INSERT INTO public.galaxy VALUES ('Andromeda', 'The closest big galaxy to the Milky Way.', false, 2.5, 2);
INSERT INTO public.galaxy VALUES ('Bodes Galaxy', NULL, false, 11.8, 3);
INSERT INTO public.galaxy VALUES ('Triangulum Galaxy', 'A suspected gravitational companion to Andromeda with both galaxies moving towards our own.', false, 3.0, 4);
INSERT INTO public.galaxy VALUES ('Centaurus A Galaxy', 'The fifth brightest galaxy in the night sky and only visible to those at lower northern latitudes or in the southern hemisphere.', false, 12.0, 5);
INSERT INTO public.galaxy VALUES ('Southern Pinwheel Galaxy', 'A face-on spiral galaxy with well-defined arms, similar to its northern counterpart, the Pinwheel Galaxy.', false, 15.0, 6);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Luna', NULL, NULL, 1, 1);
INSERT INTO public.moon VALUES ('Phobos', NULL, NULL, 2, 4);
INSERT INTO public.moon VALUES ('Deimos', NULL, NULL, 3, 4);
INSERT INTO public.moon VALUES ('Io', NULL, NULL, 4, 5);
INSERT INTO public.moon VALUES ('Europa', NULL, NULL, 5, 5);
INSERT INTO public.moon VALUES ('Ganymede', NULL, NULL, 6, 5);
INSERT INTO public.moon VALUES ('Callisto', NULL, NULL, 7, 5);
INSERT INTO public.moon VALUES ('Titan', NULL, NULL, 8, 6);
INSERT INTO public.moon VALUES ('Enceladus', NULL, NULL, 9, 6);
INSERT INTO public.moon VALUES ('Pan', NULL, NULL, 10, 6);
INSERT INTO public.moon VALUES ('Daphnis', NULL, NULL, 11, 6);
INSERT INTO public.moon VALUES ('Mimas', NULL, NULL, 12, 6);
INSERT INTO public.moon VALUES ('Tethys', NULL, NULL, 13, 6);
INSERT INTO public.moon VALUES ('Dione', NULL, NULL, 14, 6);
INSERT INTO public.moon VALUES ('Rhea', NULL, NULL, 15, 6);
INSERT INTO public.moon VALUES ('Oberon', NULL, NULL, 16, 7);
INSERT INTO public.moon VALUES ('Umbriel', NULL, NULL, 17, 7);
INSERT INTO public.moon VALUES ('Ariel', NULL, NULL, 18, 7);
INSERT INTO public.moon VALUES ('Miranda', NULL, NULL, 19, 7);
INSERT INTO public.moon VALUES ('Triton', NULL, NULL, 20, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', NULL, NULL, 4500, NULL, NULL, 1, 1);
INSERT INTO public.planet VALUES ('Venus', NULL, NULL, 4500, NULL, NULL, 2, 1);
INSERT INTO public.planet VALUES ('Earth', NULL, NULL, 4500, NULL, NULL, 3, 1);
INSERT INTO public.planet VALUES ('Mars', NULL, NULL, 4500, NULL, NULL, 4, 1);
INSERT INTO public.planet VALUES ('Jupiter', NULL, NULL, 4590, NULL, NULL, 5, 1);
INSERT INTO public.planet VALUES ('Saturn', NULL, NULL, 4590, NULL, NULL, 6, 1);
INSERT INTO public.planet VALUES ('Uranus', NULL, NULL, 4590, NULL, NULL, 7, 1);
INSERT INTO public.planet VALUES ('Neptune', NULL, NULL, 4590, NULL, NULL, 8, 1);
INSERT INTO public.planet VALUES ('Proxima Centauri b', NULL, NULL, 4850, NULL, NULL, 9, 7);
INSERT INTO public.planet VALUES ('Kepler-452b', NULL, NULL, 6000, NULL, NULL, 10, 8);
INSERT INTO public.planet VALUES ('TRAPPIST-1f', NULL, NULL, 7600, NULL, NULL, 11, 9);
INSERT INTO public.planet VALUES ('Thestias', NULL, NULL, 725, NULL, NULL, 12, 10);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('The Sun', 'The star at the centre of the Solar System.', 4600, 0.0000, 5527, 1, 1);
INSERT INTO public.star VALUES ('Alpheratz', 'Brightest star in Andromeda Galaxy, also a binary star.', 60, 97.0000, 11627, 2, 2);
INSERT INTO public.star VALUES ('Gamma Andromedae', 'A colourful binary star and popular target for amateur astronomers.', NULL, 390.0000, 3975, 3, 2);
INSERT INTO public.star VALUES ('Alaybasan', 'A binary star in the constellation Triangulum.', NULL, 127.0000, 7683, 4, 4);
INSERT INTO public.star VALUES ('Rigil Kentaurus', 'A Sun-like star, part of the binary star system Alpha Centauri AB.', NULL, 4.3670, 5500, 5, 5);
INSERT INTO public.star VALUES ('Toliman', 'A Sun-like star, part of the binary star system Alpha Centauri AB.', NULL, 4.3670, 4987, 6, 5);
INSERT INTO public.star VALUES ('Proxima Centauri', 'The closest star in the star system Alpha Centauri.', NULL, 4.2465, 2719, 7, 5);
INSERT INTO public.star VALUES ('Kepler-452', 'A G-type subgiant star in the Cygnus constellation.', 6000, 1810.0000, 5484, 8, 1);
INSERT INTO public.star VALUES ('TRAPPIST-1', 'A red dwarf star in the constellation Aquarius.', 7600, 40.6600, 2290, 9, 1);
INSERT INTO public.star VALUES ('Pollux', 'The brightest star in the constellation of Gemini.', 750, 34.0000, 4537, 10, 1);


--
-- Name: constellations_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellations_constellation_id_seq', 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: constellation constellations_constellation_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellations_constellation_id_key UNIQUE (constellation_id);


--
-- Name: constellation constellations_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellations_name_key UNIQUE (name);


--
-- Name: constellation constellations_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellations_pkey PRIMARY KEY (constellation_id);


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
-- Name: star galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon planet_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT planet_id FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet star_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

