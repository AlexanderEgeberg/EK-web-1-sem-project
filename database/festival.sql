--
-- PostgreSQL database dump
--

\restrict vOfyxnUbdmoAXlHv31IhmJYKN3bhWBpnd9d5qnBbk4owa7DA93kOz6VMxvS0R5s

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-01 14:35:42 CET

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
-- TOC entry 5 (class 2615 OID 41363)
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO postgres;

--
-- TOC entry 3883 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA public IS '';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 41364)
-- Name: artists; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.artists (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    country character varying(60),
    bio text
);


ALTER TABLE public.artists OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 41371)
-- Name: artists_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.artists ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.artists_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 221 (class 1259 OID 41372)
-- Name: concerts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.concerts (
    id integer NOT NULL,
    artist_id integer NOT NULL,
    stage_id integer NOT NULL,
    starts_at timestamp without time zone NOT NULL,
    ends_at timestamp without time zone
);


ALTER TABLE public.concerts OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 41379)
-- Name: concerts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.concerts ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.concerts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 223 (class 1259 OID 41380)
-- Name: guests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.guests (
    id integer NOT NULL,
    first_name character varying(60) NOT NULL,
    last_name character varying(60) NOT NULL,
    email character varying(100) NOT NULL
);


ALTER TABLE public.guests OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 41387)
-- Name: guests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.guests ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.guests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 225 (class 1259 OID 41388)
-- Name: program; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.program (
    guest_id integer NOT NULL,
    concert_id integer NOT NULL,
    added_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.program OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 41394)
-- Name: stages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stages (
    id integer NOT NULL,
    name character varying(60) NOT NULL,
    capacity integer NOT NULL
);


ALTER TABLE public.stages OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 41400)
-- Name: stages_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.stages ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.stages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 229 (class 1259 OID 41550)
-- Name: wristband; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wristband (
    guest_id integer NOT NULL,
    type character varying(60) NOT NULL,
    valid_date date NOT NULL
);


ALTER TABLE public.wristband OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 41549)
-- Name: wristband_guest_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.wristband ALTER COLUMN guest_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.wristband_guest_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 3867 (class 0 OID 41364)
-- Dependencies: 219
-- Data for Name: artists; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 3869 (class 0 OID 41372)
-- Dependencies: 221
-- Data for Name: concerts; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 3871 (class 0 OID 41380)
-- Dependencies: 223
-- Data for Name: guests; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 3873 (class 0 OID 41388)
-- Dependencies: 225
-- Data for Name: program; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 3874 (class 0 OID 41394)
-- Dependencies: 226
-- Data for Name: stages; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.stages OVERRIDING SYSTEM VALUE VALUES (1, 'Orange', 60000);


--
-- TOC entry 3877 (class 0 OID 41550)
-- Dependencies: 229
-- Data for Name: wristband; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 3885 (class 0 OID 0)
-- Dependencies: 220
-- Name: artists_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.artists_id_seq', 1, false);


--
-- TOC entry 3886 (class 0 OID 0)
-- Dependencies: 222
-- Name: concerts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.concerts_id_seq', 1, false);


--
-- TOC entry 3887 (class 0 OID 0)
-- Dependencies: 224
-- Name: guests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.guests_id_seq', 1, false);


--
-- TOC entry 3888 (class 0 OID 0)
-- Dependencies: 227
-- Name: stages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.stages_id_seq', 1, true);


--
-- TOC entry 3889 (class 0 OID 0)
-- Dependencies: 228
-- Name: wristband_guest_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.wristband_guest_id_seq', 1, false);


--
-- TOC entry 3696 (class 2606 OID 41402)
-- Name: artists artists_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_name_key UNIQUE (name);


--
-- TOC entry 3698 (class 2606 OID 41404)
-- Name: artists artists_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artists
    ADD CONSTRAINT artists_pkey PRIMARY KEY (id);


--
-- TOC entry 3700 (class 2606 OID 41406)
-- Name: concerts concerts_artist_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.concerts
    ADD CONSTRAINT concerts_artist_id_key UNIQUE (artist_id);


--
-- TOC entry 3702 (class 2606 OID 41408)
-- Name: concerts concerts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.concerts
    ADD CONSTRAINT concerts_pkey PRIMARY KEY (id);


--
-- TOC entry 3704 (class 2606 OID 41410)
-- Name: guests guests_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.guests
    ADD CONSTRAINT guests_email_key UNIQUE (email);


--
-- TOC entry 3706 (class 2606 OID 41412)
-- Name: guests guests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.guests
    ADD CONSTRAINT guests_pkey PRIMARY KEY (id);


--
-- TOC entry 3708 (class 2606 OID 41414)
-- Name: program program_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.program
    ADD CONSTRAINT program_pkey PRIMARY KEY (guest_id, concert_id);


--
-- TOC entry 3710 (class 2606 OID 41416)
-- Name: stages stages_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stages
    ADD CONSTRAINT stages_name_key UNIQUE (name);


--
-- TOC entry 3712 (class 2606 OID 41418)
-- Name: stages stages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stages
    ADD CONSTRAINT stages_pkey PRIMARY KEY (id);


--
-- TOC entry 3714 (class 2606 OID 41557)
-- Name: wristband wristband_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wristband
    ADD CONSTRAINT wristband_pkey PRIMARY KEY (guest_id);


--
-- TOC entry 3715 (class 2606 OID 41419)
-- Name: concerts concerts_artist_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.concerts
    ADD CONSTRAINT concerts_artist_id_fkey FOREIGN KEY (artist_id) REFERENCES public.artists(id);


--
-- TOC entry 3716 (class 2606 OID 41424)
-- Name: concerts concerts_stage_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.concerts
    ADD CONSTRAINT concerts_stage_id_fkey FOREIGN KEY (stage_id) REFERENCES public.stages(id);


--
-- TOC entry 3717 (class 2606 OID 41429)
-- Name: program program_concert_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.program
    ADD CONSTRAINT program_concert_id_fkey FOREIGN KEY (concert_id) REFERENCES public.concerts(id);


--
-- TOC entry 3718 (class 2606 OID 41434)
-- Name: program program_guest_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.program
    ADD CONSTRAINT program_guest_id_fkey FOREIGN KEY (guest_id) REFERENCES public.guests(id);


--
-- TOC entry 3719 (class 2606 OID 41558)
-- Name: wristband wristband_guest_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wristband
    ADD CONSTRAINT wristband_guest_id_fkey FOREIGN KEY (guest_id) REFERENCES public.guests(id);


--
-- TOC entry 3884 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;


-- Completed on 2026-12-01 14:35:42 CET

--
-- PostgreSQL database dump complete
--

\unrestrict vOfyxnUbdmoAXlHv31IhmJYKN3bhWBpnd9d5qnBbk4owa7DA93kOz6VMxvS0R5s

