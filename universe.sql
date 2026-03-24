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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    constellation character varying(10) NOT NULL,
    observation_year integer,
    note text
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
    name character varying(30),
    radius numeric(10,3),
    planet_id integer NOT NULL,
    moon_type character varying(20)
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
    name character varying(30) NOT NULL,
    planet_type character varying(20),
    has_life boolean,
    age_in_million_of_years integer,
    description text,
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
    name character varying(30) NOT NULL,
    birth_in_million integer NOT NULL,
    stellar_class character varying(10),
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
-- Name: visibility; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.visibility (
    visibility_id integer NOT NULL,
    planet_id integer,
    celestial_body_type character varying(15),
    name character varying(30) NOT NULL,
    life_posibility boolean
);


ALTER TABLE public.visibility OWNER TO freecodecamp;

--
-- Name: visibility_celestial_body_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.visibility_celestial_body_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.visibility_celestial_body_id_seq OWNER TO freecodecamp;

--
-- Name: visibility_celestial_body_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.visibility_celestial_body_id_seq OWNED BY public.visibility.visibility_id;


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
-- Name: visibility visibility_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.visibility ALTER COLUMN visibility_id SET DEFAULT nextval('public.visibility_celestial_body_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.galaxy (galaxy_id, name, constellation, observation_year, note) FROM stdin;
1	Alcyoneus	Lynx	1999	A low-exitation, Fanaroff and Riley Class II radio galaxy, one of the largest discovered.
2	Andromeda I	Androm	1976	dwarf spheroidal galaxy (dSph) about 2.40 million light-years away in the constellation Andromeda.
3	Ambartsumians Knot	Corvus	2005	Two colliding galaxies
4	Antennae Galaxies	Ursa	1990	Also known as "Bear Claw Galaxy."
5	Backward Galaxy	Centaurus	1987	Also known as "Sleeping Beauty Galaxy."
6	Barnards Galaxy	Coma	2011	The largest in the Cartwheel Galaxy group, made up of four spiral
\.


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.moon (moon_id, name, radius, planet_id, moon_type) FROM stdin;
1	Aethelgard	6371.000	1	New Moon
2	Boreas-9	24622.500	2	Waxing Crescent
3	Cinder-V	3389.300	3	First Quarter
4	Dagon Prime	7200.150	4	Icy Moons
5	Elysium-B	9500.880	5	Volcanic Moon
6	Farsight	69911.000	6	ring moonlets
7	Gloom-Alpha	5800.450	7	irregular moons
8	Hesperus	4200.000	8	regular moons
9	Icarus-X	2100.250	9	Shepherd Moons
10	Juno-4	15000.600	10	Exomoons
11	Kryptos	6100.000	11	Moonlets
12	Lumina	4800.750	12	Atmospheric Moon
13	Midas-3	5400.900	13	Largest Moon
14	Nyx-Sigma	1188.000	14	Ocean Worlds
15	Oasis-Prime	6500.330	15	Supermoon
16	Phaeton	3000.120	16	Blue Moon
17	Quartz-7	5900.500	17	Blood Moon
18	Rhea-Minor	1527.600	18	Harvest Moon
19	Styx-V	7800.220	19	Flower Moon
20	Triton-G	12000.000	20	Sturgeon Moon
\.


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.planet (planet_id, name, planet_type, has_life, age_in_million_of_years, description, star_id) FROM stdin;
1	Aethelgard	Terrestrial	t	4500	A lush world with bioluminescent flora.	2
2	Boreas-9	Ice Giant	f	8200	Notorious for supersonic diamond rain.	1
3	Cinder-V	Volcanic	f	150	A young planet covered in active lava seas.	3
4	Dagon Prime	Oceanic	t	3100	Entirely covered by a warm, shallow ocean.	4
5	Elysium-B	Super-Earth	t	5000	High gravity world with dense oxygen levels.	5
6	Farsight	Gas Giant	f	6700	Features a permanent golden storm system.	6
7	Gloom-Alpha	Tidally Locked	f	9000	One side is scorched; the other is frozen.	2
8	Hesperus	Desert	f	2200	Endless dunes of iron-rich crimson sand.	1
9	Icarus-X	Chthonian	f	12000	A stripped core orbiting close to its sun.	2
10	Juno-4	Sub-Neptune	f	3800	Covered in a thick layer of metallic water.	3
11	Kryptos	Rogue	f	11000	Drifts in interstellar space without a star.	4
12	Lumina	Crystalline	f	2500	Surface is composed of silica glass shards.	5
13	Midas-3	Iron Planet	f	4400	Extremely high density and magnetic field.	6
14	Nyx-Sigma	Dwarf Planet	f	7100	Orbiting on the edge of a frozen belt.	4
15	Oasis-Prime	Terrestrial	t	3900	Features floating islands and purple skies.	1
16	Phaeton	Protoplanet	f	15	Still forming within a massive debris disk.	2
17	Quartz-7	Silicate	f	5600	Reflects light like a massive jagged mirror.	3
18	Rhea-Minor	Moon-like	f	4500	Riddled with deep subterranean ice caves.	4
19	Styx-V	Carbon	f	8800	Composed of graphite and layers of diamond.	5
20	Triton-G	Gas Dwarf	f	1900	A small hydrogen-rich world with no crust.	6
\.


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.star (star_id, name, birth_in_million, stellar_class, galaxy_id) FROM stdin;
1	Alpha Centauri	644	GSV	1
2	Galactus	992	MHVE	2
3	Stardew	823	MPP	3
4	Long Centaur	1020	MAAI	4
5	Moondrop	1382	AKPP	5
6	Morning Star	1423	ZNMW	6
\.


--
-- Data for Name: visibility; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.visibility (visibility_id, planet_id, celestial_body_type, name, life_posibility) FROM stdin;
1	1	Star	Wolfgang	f
2	2	Planet	Ergar	t
3	4	Galaxy	Jupiter	f
4	5	Star	Mars	f
\.


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: visibility_celestial_body_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.visibility_celestial_body_id_seq', 4, true);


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
-- Name: visibility visibility_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.visibility
    ADD CONSTRAINT visibility_name_key UNIQUE (name);


--
-- Name: visibility visibility_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.visibility
    ADD CONSTRAINT visibility_pkey PRIMARY KEY (visibility_id);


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
-- Name: visibility visibility_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.visibility
    ADD CONSTRAINT visibility_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- PostgreSQL database dump complete
--

