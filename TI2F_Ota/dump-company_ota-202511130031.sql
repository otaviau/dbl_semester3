--
-- PostgreSQL database cluster dump
--

-- Started on 2025-11-13 00:31:50

\restrict fGIs6RHYEtiqsqqWmQdiUDjjzoswnx470hb0dc2Iu4aaAS9hFpePFe8KBzgajSf

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE postgres;
ALTER ROLE postgres WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS;

--
-- User Configurations
--








\unrestrict fGIs6RHYEtiqsqqWmQdiUDjjzoswnx470hb0dc2Iu4aaAS9hFpePFe8KBzgajSf

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict DbQD5r2J7xHdHj2jwtPNmLzgZtxYQu3pm9burWurIXEyPJTu4FWkzS7vSVQiQMS

-- Dumped from database version 15.14
-- Dumped by pg_dump version 15.14

-- Started on 2025-11-13 00:31:50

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

-- Completed on 2025-11-13 00:31:51

--
-- PostgreSQL database dump complete
--

\unrestrict DbQD5r2J7xHdHj2jwtPNmLzgZtxYQu3pm9burWurIXEyPJTu4FWkzS7vSVQiQMS

--
-- Database "Ai_database" dump
--

--
-- PostgreSQL database dump
--

\restrict SHr6K5gRwDLV3znWKCPlavChmH11HEhXj24ePcSos3jEyt7hxUhbHgohP4xzhse

-- Dumped from database version 15.14
-- Dumped by pg_dump version 15.14

-- Started on 2025-11-13 00:31:51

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

--
-- TOC entry 3397 (class 1262 OID 41765)
-- Name: Ai_database; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE "Ai_database" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'English_Indonesia.1252';


ALTER DATABASE "Ai_database" OWNER TO postgres;

\unrestrict SHr6K5gRwDLV3znWKCPlavChmH11HEhXj24ePcSos3jEyt7hxUhbHgohP4xzhse
\connect "Ai_database"
\restrict SHr6K5gRwDLV3znWKCPlavChmH11HEhXj24ePcSos3jEyt7hxUhbHgohP4xzhse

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

--
-- TOC entry 2 (class 3079 OID 41810)
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- TOC entry 3398 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- TOC entry 257 (class 1255 OID 41849)
-- Name: hash_user_password(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.hash_user_password() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF TG_OP = 'INSERT' OR (TG_OP = 'UPDATE' AND NEW.password IS DISTINCT FROM OLD.password) THEN
    NEW.password := crypt(NEW.password, gen_salt('bf'));
  END IF;
  RETURN NEW;
END;
$$;


ALTER FUNCTION public.hash_user_password() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 215 (class 1259 OID 41766)
-- Name: dosen; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dosen (
    id integer NOT NULL,
    nama character varying(255) NOT NULL,
    nip character varying(50) NOT NULL,
    email character varying(255) NOT NULL,
    keahlian character varying(255),
    deskripsi text,
    foto_url character varying(255),
    no_telpon character varying(20),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.dosen OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 41773)
-- Name: dosen_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dosen_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dosen_id_seq OWNER TO postgres;

--
-- TOC entry 3399 (class 0 OID 0)
-- Dependencies: 216
-- Name: dosen_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dosen_id_seq OWNED BY public.dosen.id;


--
-- TOC entry 217 (class 1259 OID 41774)
-- Name: projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.projects (
    id integer NOT NULL,
    judul character varying(255) NOT NULL,
    deskripsi text NOT NULL,
    kategori character varying(100),
    teknologi character varying(255),
    gambar_url character varying(255),
    url_demo character varying(255),
    dosen_id integer,
    status character varying(50) DEFAULT 'active'::character varying,
    tahun integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.projects OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 41782)
-- Name: projects_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.projects_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.projects_id_seq OWNER TO postgres;

--
-- TOC entry 3400 (class 0 OID 0)
-- Dependencies: 218
-- Name: projects_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.projects_id_seq OWNED BY public.projects.id;


--
-- TOC entry 220 (class 1259 OID 41864)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(50) NOT NULL,
    name character varying(100) NOT NULL,
    password text NOT NULL,
    role character varying(20) NOT NULL,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['admin'::character varying, 'editor'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 41863)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 3401 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 3221 (class 2604 OID 41798)
-- Name: dosen id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dosen ALTER COLUMN id SET DEFAULT nextval('public.dosen_id_seq'::regclass);


--
-- TOC entry 3224 (class 2604 OID 41799)
-- Name: projects id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects ALTER COLUMN id SET DEFAULT nextval('public.projects_id_seq'::regclass);


--
-- TOC entry 3228 (class 2604 OID 41867)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 3386 (class 0 OID 41766)
-- Dependencies: 215
-- Data for Name: dosen; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dosen (id, nama, nip, email, keahlian, deskripsi, foto_url, no_telpon, created_at, updated_at) FROM stdin;
1	Dr. Budi Santoso	1982031001	budi.santoso@polinema.ac.id	AI & Machine Learning	Kepala Lab AI dengan pengalaman 15 tahun di bidang kecerdasan buatan	/images/dosen1.jpg	+62-812-3456-7890	2025-11-01 13:21:37.262375	2025-11-01 13:21:37.262375
2	Ir. Siti Nurhaliza, M.Kom	1985052002	siti.nurhaliza@polinema.ac.id	Multimedia & Web Dev	Spesialis multimedia dan pengembangan aplikasi web modern	/images/dosen2.jpg	+62-812-3456-7891	2025-11-01 13:21:37.262375	2025-11-01 13:21:37.262375
3	Adi Pratama, S.T., M.T.	1988071003	adi.pratama@polinema.ac.id	Computer Vision	Ahli dalam pengolahan citra dan visi komputer	/images/dosen3.jpg	+62-812-3456-7892	2025-11-01 13:21:37.262375	2025-11-01 13:21:37.262375
\.


--
-- TOC entry 3388 (class 0 OID 41774)
-- Dependencies: 217
-- Data for Name: projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.projects (id, judul, deskripsi, kategori, teknologi, gambar_url, url_demo, dosen_id, status, tahun, created_at, updated_at) FROM stdin;
1	Smart Traffic Management System	Sistem manajemen lalu lintas menggunakan AI dan computer vision untuk mendeteksi kemacetan real-time	AI/IoT	Python, TensorFlow, OpenCV	/images/project1.jpg	#	1	active	2024	2025-11-01 13:21:39.014441	2025-11-01 13:21:39.014441
2	Digital Art Generator	Platform generator seni digital menggunakan deep learning dan neural networks	AI/Creative	Python, PyTorch, React	/images/project2.jpg	#	2	active	2024	2025-11-01 13:21:39.014441	2025-11-01 13:21:39.014441
3	Augmented Reality Learning App	Aplikasi pembelajaran interaktif dengan teknologi Augmented Reality untuk siswa	AR/Education	Unity, C#, ARKit	/images/project3.jpg	#	2	active	2023	2025-11-01 13:21:39.014441	2025-11-01 13:21:39.014441
4	Natural Language Processing Chatbot	Chatbot cerdas dengan kemampuan pemahaman bahasa alami untuk customer service	NLP	Python, NLTK, FastAPI	/images/project4.jpg	#	1	active	2024	2025-11-01 13:21:39.014441	2025-11-01 13:21:39.014441
5	3D Video Production Suite	Suite profesional untuk produksi video 3D dan animasi berkualitas tinggi	Multimedia	Blender, Python, WebGL	/images/project5.jpg	#	2	active	2023	2025-11-01 13:21:39.014441	2025-11-01 13:21:39.014441
6	IoT Sensor Network Analytics	Platform analitik untuk jaringan sensor IoT dengan dashboard real-time	IoT/Data	Node.js, PostgreSQL, React	/images/project6.jpg	#	3	active	2024	2025-11-01 13:21:39.014441	2025-11-01 13:21:39.014441
\.


--
-- TOC entry 3391 (class 0 OID 41864)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, name, password, role) FROM stdin;
1	pakyan	Ir. Yan Watequlis Syaifudin, S.T., M.MT., Ph.D	$2a$06$tZSZjeEV4TBTkd89USB/ruGJUIIwln14ZYkthMjoOqFw9tG5uvQcy	admin
2	pakyoga	Pramana Yoga Saputra, S.Kom., M.MT.	$2a$06$jvQuuEYXUKzQJuXOXY7gfOOBSbe5vZdxfXYyDpTru/mp0Ws9HLNXG	editor
3	butriana	Triana Fatmawati, S.T., M.T.	$2a$06$QYw0Bw42xX9GSvbAK0OqoOb9/etFcMp.dkNafNlV6/JJZIqDdh9Yy	editor
\.


--
-- TOC entry 3402 (class 0 OID 0)
-- Dependencies: 216
-- Name: dosen_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dosen_id_seq', 3, true);


--
-- TOC entry 3403 (class 0 OID 0)
-- Dependencies: 218
-- Name: projects_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.projects_id_seq', 6, true);


--
-- TOC entry 3404 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 3, true);


--
-- TOC entry 3231 (class 2606 OID 41786)
-- Name: dosen dosen_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dosen
    ADD CONSTRAINT dosen_email_key UNIQUE (email);


--
-- TOC entry 3233 (class 2606 OID 41788)
-- Name: dosen dosen_nip_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dosen
    ADD CONSTRAINT dosen_nip_key UNIQUE (nip);


--
-- TOC entry 3235 (class 2606 OID 41790)
-- Name: dosen dosen_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dosen
    ADD CONSTRAINT dosen_pkey PRIMARY KEY (id);


--
-- TOC entry 3237 (class 2606 OID 41792)
-- Name: projects projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_pkey PRIMARY KEY (id);


--
-- TOC entry 3239 (class 2606 OID 41872)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 3241 (class 2606 OID 41874)
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- TOC entry 3243 (class 2620 OID 41875)
-- Name: users hash_password_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER hash_password_trigger BEFORE INSERT OR UPDATE ON public.users FOR EACH ROW EXECUTE FUNCTION public.hash_user_password();


--
-- TOC entry 3242 (class 2606 OID 41793)
-- Name: projects projects_dosen_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_dosen_id_fkey FOREIGN KEY (dosen_id) REFERENCES public.dosen(id);


-- Completed on 2025-11-13 00:31:52

--
-- PostgreSQL database dump complete
--

\unrestrict SHr6K5gRwDLV3znWKCPlavChmH11HEhXj24ePcSos3jEyt7hxUhbHgohP4xzhse

--
-- Database "company_ota" dump
--

--
-- PostgreSQL database dump
--

\restrict oFwE0DhN3YVZIzwrsTUbocyPvup4qWBxarGktJYC9fTyHVOE5HxbO4oZoahtpT6

-- Dumped from database version 15.14
-- Dumped by pg_dump version 15.14

-- Started on 2025-11-13 00:31:52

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

--
-- TOC entry 3375 (class 1262 OID 16539)
-- Name: company_ota; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE company_ota WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'English_Indonesia.1252';


ALTER DATABASE company_ota OWNER TO postgres;

\unrestrict oFwE0DhN3YVZIzwrsTUbocyPvup4qWBxarGktJYC9fTyHVOE5HxbO4oZoahtpT6
\connect company_ota
\restrict oFwE0DhN3YVZIzwrsTUbocyPvup4qWBxarGktJYC9fTyHVOE5HxbO4oZoahtpT6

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

--
-- TOC entry 225 (class 1255 OID 41897)
-- Name: get_department_summary(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_department_summary() RETURNS TABLE(department text, employee_count integer, avg_salary numeric, total_budget numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        d.name AS department,
        COUNT(e.id) AS employee_count,
        ROUND(AVG(e.salary), 2) AS avg_salary,
        SUM(e.salary) AS total_budget
    FROM departments d
    LEFT JOIN employees e ON e.department_id = d.id
    GROUP BY d.name
    ORDER BY d.name;
END;
$$;


ALTER FUNCTION public.get_department_summary() OWNER TO postgres;

--
-- TOC entry 224 (class 1255 OID 41896)
-- Name: get_employees_by_salary_range(numeric, numeric); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_employees_by_salary_range(min_salary numeric, max_salary numeric) RETURNS TABLE(id integer, full_name text, department text, job_title text, salary numeric)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        e.id,
        e.full_name,
        d.name AS department,
        e."position" AS job_title,
        e.salary
    FROM employees e
    JOIN departments d ON e.department_id = d.id
    WHERE e.salary BETWEEN min_salary AND max_salary
    ORDER BY e.salary;
END;
$$;


ALTER FUNCTION public.get_employees_by_salary_range(min_salary numeric, max_salary numeric) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 218 (class 1259 OID 41654)
-- Name: employees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employees (
    id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    email character varying(100) NOT NULL,
    department character varying(50),
    "position" character varying(50),
    salary numeric(10,2),
    hire_date date,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.employees OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 41664)
-- Name: projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.projects (
    id integer NOT NULL,
    project_name character varying(100) NOT NULL,
    department character varying(50),
    budged numeric(12,2),
    start_date date,
    end_date date,
    status character varying(20) DEFAULT 'Active'::character varying
);


ALTER TABLE public.projects OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 41680)
-- Name: dashboard_summary; Type: MATERIALIZED VIEW; Schema: public; Owner: postgres
--

CREATE MATERIALIZED VIEW public.dashboard_summary AS
 SELECT ( SELECT count(*) AS count
           FROM public.employees) AS total_employees,
    ( SELECT count(*) AS count
           FROM public.projects) AS total_projects,
    ( SELECT count(DISTINCT employees.department) AS count
           FROM public.employees) AS total_departments,
    ( SELECT round(avg(employees.salary), 2) AS round
           FROM public.employees) AS company_avg_salary,
    ( SELECT max(employees.salary) AS max
           FROM public.employees) AS highest_salary,
    ( SELECT min(employees.salary) AS min
           FROM public.employees) AS lowest_salary,
    ( SELECT sum(projects.budged) AS sum
           FROM public.projects) AS total_project_budget,
    ( SELECT count(*) AS count
           FROM public.projects
          WHERE ((projects.status)::text = 'Active'::text)) AS active_projects,
    ( SELECT count(*) AS count
           FROM public.projects
          WHERE ((projects.status)::text = 'Planning'::text)) AS planning_projects,
    ( SELECT round(avg(EXTRACT(year FROM age((CURRENT_DATE)::timestamp with time zone, (employees.hire_date)::timestamp with time zone))), 1) AS round
           FROM public.employees) AS avg_years_service
  WITH NO DATA;


ALTER TABLE public.dashboard_summary OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 16541)
-- Name: departemens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departemens (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    location character varying(100)
);


ALTER TABLE public.departemens OWNER TO postgres;

--
-- TOC entry 214 (class 1259 OID 16540)
-- Name: departemens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.departemens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.departemens_id_seq OWNER TO postgres;

--
-- TOC entry 3376 (class 0 OID 0)
-- Dependencies: 214
-- Name: departemens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.departemens_id_seq OWNED BY public.departemens.id;


--
-- TOC entry 222 (class 1259 OID 41676)
-- Name: department_stats; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.department_stats AS
 SELECT employees.department,
    count(*) AS total_employees,
    round(avg(employees.salary), 2) AS avg_salary,
    min(employees.salary) AS min_salary,
    max(employees.salary) AS max_salary,
    sum(employees.salary) AS total_salary_budget
   FROM public.employees
  GROUP BY employees.department
  ORDER BY (count(*)) DESC;


ALTER TABLE public.department_stats OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 16571)
-- Name: employee_projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employee_projects (
    employee_id integer NOT NULL,
    project_id integer NOT NULL,
    hours_worked numeric(5,2),
    assignment_date date DEFAULT CURRENT_DATE
);


ALTER TABLE public.employee_projects OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 41671)
-- Name: employee_summary; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.employee_summary AS
 SELECT employees.id,
    concat(employees.first_name, ' ', employees.last_name) AS full_name,
    employees.department,
    employees."position",
    employees.salary,
    EXTRACT(year FROM age((CURRENT_DATE)::timestamp with time zone, (employees.hire_date)::timestamp with time zone)) AS years_of_service,
        CASE
            WHEN (EXTRACT(year FROM age((CURRENT_DATE)::timestamp with time zone, (employees.hire_date)::timestamp with time zone)) >= (3)::numeric) THEN 'Senior'::text
            WHEN (EXTRACT(year FROM age((CURRENT_DATE)::timestamp with time zone, (employees.hire_date)::timestamp with time zone)) >= (1)::numeric) THEN 'Intermediate'::text
            ELSE 'Junior'::text
        END AS experience_level
   FROM public.employees
  ORDER BY employees.department, employees.salary DESC;


ALTER TABLE public.employee_summary OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 41653)
-- Name: employees_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.employees_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.employees_id_seq OWNER TO postgres;

--
-- TOC entry 3377 (class 0 OID 0)
-- Dependencies: 217
-- Name: employees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.employees_id_seq OWNED BY public.employees.id;


--
-- TOC entry 219 (class 1259 OID 41663)
-- Name: projects_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.projects_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.projects_id_seq OWNER TO postgres;

--
-- TOC entry 3378 (class 0 OID 0)
-- Dependencies: 219
-- Name: projects_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.projects_id_seq OWNED BY public.projects.id;


--
-- TOC entry 3201 (class 2604 OID 16544)
-- Name: departemens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departemens ALTER COLUMN id SET DEFAULT nextval('public.departemens_id_seq'::regclass);


--
-- TOC entry 3203 (class 2604 OID 41657)
-- Name: employees id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees ALTER COLUMN id SET DEFAULT nextval('public.employees_id_seq'::regclass);


--
-- TOC entry 3205 (class 2604 OID 41667)
-- Name: projects id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects ALTER COLUMN id SET DEFAULT nextval('public.projects_id_seq'::regclass);


--
-- TOC entry 3363 (class 0 OID 16541)
-- Dependencies: 215
-- Data for Name: departemens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departemens (id, name, location) FROM stdin;
1	IT	Jakarta
2	HR	BBandung
3	Finance	Surabaya
4	Marketing	Medan
5	Marketing	Yohyakarta
\.


--
-- TOC entry 3364 (class 0 OID 16571)
-- Dependencies: 216
-- Data for Name: employee_projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employee_projects (employee_id, project_id, hours_worked, assignment_date) FROM stdin;
1	1	120.50	2023-01-15
1	6	80.00	2023-02-01
2	1	95.50	2023-01-20
2	2	150.00	2023-02-15
3	3	200.00	2023-03-01
4	3	180.50	2023-03-05
5	4	220.00	2023-04-01
6	4	190.50	2023-04-05
7	5	175.00	2023-05-01
8	5	160.50	2023-05-10
9	2	140.00	2023-06-01
9	6	90.50	2023-06-15
10	4	210.00	2023-07-01
11	7	100.00	2023-07-15
12	8	180.00	2023-08-01
\.


--
-- TOC entry 3366 (class 0 OID 41654)
-- Dependencies: 218
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employees (id, first_name, last_name, email, department, "position", salary, hire_date, created_at) FROM stdin;
1	Ahmad	Hidayat	ahmad.hidayat@company.com	IT	Software Engineer	8500000.00	2022-01-15	2025-11-06 10:41:10.030652
2	Siti	Rahayu	siti.rahayu@company.com	HR	HR Manager	9500000.00	2021-03-20	2025-11-06 10:41:10.030652
3	Budi	Santoso	budi.santoso@company.com	Finance	Accountant	7500000.00	2022-06-10	2025-11-06 10:41:10.030652
4	Dewi	Anggraini	dewi.anggraini@company.com	Marketing	Marketing \nSpecialist	7000000.00	2023-02-01	2025-11-06 10:41:10.030652
5	Rizki	Pratama	rizki.pratama@company.com	IT	System Administrator	8000000.00	2021-11-05	2025-11-06 10:41:10.030652
6	Maya	Sari	maya.sari@company.com	Finance	Financial Analyst	8200000.00	2022-08-15	2025-11-06 10:41:10.030652
7	Joko	Widodo	joko.widodo@company.com	Operations	Operations \nManager	11000000.00	2020-05-12	2025-11-06 10:41:10.030652
8	Linda	Permata	linda.permata@company.com	Marketing	Digital \nMarketer	6800000.00	2023-01-30	2025-11-06 10:41:10.030652
9	Fajar	Nugroho	fajar.nugroho@company.com	IT	Web Developer	7800000.00	2022-09-22	2025-11-06 10:41:10.030652
10	Rina	Wulandari	rina.wulandari@company.com	HR	Recruitment \nSpecialist	6500000.00	2023-03-10	2025-11-06 10:41:10.030652
11	Hendra	Kurniawan	hendra.kurniawan@company.com	Finance	Tax \nOfficer	7200000.00	2022-04-18	2025-11-06 10:41:10.030652
12	Dian	Puspita	dian.puspita@company.com	IT	Database Administrator	9000000.00	2021-07-25	2025-11-06 10:41:10.030652
13	Eko	Supriyanto	eko.supriyanto@company.com	Operations	Logistics \nCoordinator	6000000.00	2023-05-05	2025-11-06 10:41:10.030652
14	Fitri	Handayani	fitri.handayani@company.com	Marketing	Content \nCreator	5800000.00	2023-04-12	2025-11-06 10:41:10.030652
15	Gita	Maharani	gita.maharani@company.com	HR	Training Officer	6200000.00	2022-12-01	2025-11-06 10:41:10.030652
16	Irfan	Setiawan	irfan.setiawan@company.com	IT	Network Engineer	8300000.00	2021-09-14	2025-11-06 10:41:10.030652
17	Kartika	Dewi	kartika.dewi@company.com	Finance	Auditor	7700000.00	2022-03-08	2025-11-06 10:41:10.030652
18	Lukman	Hakim	lukman.hakim@company.com	Operations	Warehouse \nManager	7300000.00	2021-12-20	2025-11-06 10:41:10.030652
19	Nina	Zahra	nina.zahra@company.com	Marketing	Social Media \nSpecialist	5900000.00	2023-06-25	2025-11-06 10:41:10.030652
21	Otaviaa	Ulandarii	otavia.ou@gmail.com	IT	Auditee	60000000.00	2024-01-04	2025-11-06 12:39:24.461357
\.


--
-- TOC entry 3368 (class 0 OID 41664)
-- Dependencies: 220
-- Data for Name: projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.projects (id, project_name, department, budged, start_date, end_date, status) FROM stdin;
1	Website Redesign	IT	150000000.00	2024-01-01	2024-06-30	Active
2	Employee Training Program	HR	75000000.00	2024-02-01	2024-05-31	Active
3	Financial System Upgrade	Finance	200000000.00	2024-03-01	2024-08-31	Planning
4	Digital Marketing Campaign	Marketing	120000000.00	2024-01-15	2024-04-30	Active
5	Warehouse Optimization	Operations	90000000.00	2024-02-20	2024-07-15	Active
6	Mobile App Development	IT	180000000.00	2024-03-10	2024-09-30	Planning
7	Recruitment Drive 2024	HR	50000000.00	2024-04-01	2024-06-30	Active
8	Customer Satisfaction Survey	Marketing	40000000.00	2024-03-15	2024-05-31	Active
9	Network Infrastructure	IT	220000000.00	2024-05-01	2024-12-31	Planning
10	Annual Audit Preparation	Finance	60000000.00	2024-04-15	2024-07-31	Active
\.


--
-- TOC entry 3379 (class 0 OID 0)
-- Dependencies: 214
-- Name: departemens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departemens_id_seq', 5, true);


--
-- TOC entry 3380 (class 0 OID 0)
-- Dependencies: 217
-- Name: employees_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employees_id_seq', 21, true);


--
-- TOC entry 3381 (class 0 OID 0)
-- Dependencies: 219
-- Name: projects_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.projects_id_seq', 10, true);


--
-- TOC entry 3208 (class 2606 OID 16546)
-- Name: departemens departemens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departemens
    ADD CONSTRAINT departemens_pkey PRIMARY KEY (id);


--
-- TOC entry 3210 (class 2606 OID 16576)
-- Name: employee_projects employee_projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employee_projects
    ADD CONSTRAINT employee_projects_pkey PRIMARY KEY (employee_id, project_id);


--
-- TOC entry 3212 (class 2606 OID 41662)
-- Name: employees employees_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_email_key UNIQUE (email);


--
-- TOC entry 3214 (class 2606 OID 41660)
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (id);


--
-- TOC entry 3216 (class 2606 OID 41670)
-- Name: projects projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_pkey PRIMARY KEY (id);


--
-- TOC entry 3369 (class 0 OID 41680)
-- Dependencies: 223 3371
-- Name: dashboard_summary; Type: MATERIALIZED VIEW DATA; Schema: public; Owner: postgres
--

REFRESH MATERIALIZED VIEW public.dashboard_summary;


-- Completed on 2025-11-13 00:31:52

--
-- PostgreSQL database dump complete
--

\unrestrict oFwE0DhN3YVZIzwrsTUbocyPvup4qWBxarGktJYC9fTyHVOE5HxbO4oZoahtpT6

-- Completed on 2025-11-13 00:31:52

--
-- PostgreSQL database cluster dump complete
--

