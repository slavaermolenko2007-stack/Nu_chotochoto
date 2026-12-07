--
-- PostgreSQL database dump
--

\restrict f3cnaakVn660lT2dhAdxCyLYpJSe1zn8MF210g2zHqIEC3wKnSNKcrZJn791OlF

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-12-07 18:05:00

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 16733)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name text NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16732)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO postgres;

--
-- TOC entry 4999 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 231 (class 1259 OID 16853)
-- Name: run_steps; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.run_steps (
    id integer NOT NULL,
    run_id integer NOT NULL,
    "position" integer NOT NULL,
    action text NOT NULL,
    target text DEFAULT ''::text NOT NULL,
    value text DEFAULT ''::text NOT NULL,
    status text NOT NULL,
    message text DEFAULT ''::text NOT NULL,
    duration_ms integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.run_steps OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 16852)
-- Name: run_steps_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.run_steps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.run_steps_id_seq OWNER TO postgres;

--
-- TOC entry 5002 (class 0 OID 0)
-- Dependencies: 230
-- Name: run_steps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.run_steps_id_seq OWNED BY public.run_steps.id;


--
-- TOC entry 229 (class 1259 OID 16826)
-- Name: runs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.runs (
    id integer NOT NULL,
    site_id integer,
    scenario_id integer,
    scenario_name text NOT NULL,
    status text DEFAULT 'running'::text NOT NULL,
    defects_count integer DEFAULT 0 NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    finished_at timestamp with time zone
);


ALTER TABLE public.runs OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 16825)
-- Name: runs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.runs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.runs_id_seq OWNER TO postgres;

--
-- TOC entry 5005 (class 0 OID 0)
-- Dependencies: 228
-- Name: runs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.runs_id_seq OWNED BY public.runs.id;


--
-- TOC entry 227 (class 1259 OID 16800)
-- Name: scenarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.scenarios (
    id integer NOT NULL,
    site_id integer,
    name text NOT NULL,
    description text DEFAULT ''::text NOT NULL,
    steps jsonb DEFAULT '[]'::jsonb NOT NULL,
    on_error text DEFAULT 'stop'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.scenarios OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16799)
-- Name: scenarios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.scenarios_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.scenarios_id_seq OWNER TO postgres;

--
-- TOC entry 5008 (class 0 OID 0)
-- Dependencies: 226
-- Name: scenarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.scenarios_id_seq OWNED BY public.scenarios.id;


--
-- TOC entry 225 (class 1259 OID 16782)
-- Name: sites; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sites (
    id integer NOT NULL,
    name text NOT NULL,
    base_url text NOT NULL,
    sitemap_url text DEFAULT ''::text NOT NULL,
    timeout_sec integer DEFAULT 10 NOT NULL,
    default_on_error text DEFAULT 'stop'::text NOT NULL
);


ALTER TABLE public.sites OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16781)
-- Name: sites_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sites_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sites_id_seq OWNER TO postgres;

--
-- TOC entry 5011 (class 0 OID 0)
-- Dependencies: 224
-- Name: sites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sites_id_seq OWNED BY public.sites.id;


--
-- TOC entry 223 (class 1259 OID 16767)
-- Name: user_sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_sessions (
    token text NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.user_sessions OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16746)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username text NOT NULL,
    password_hash text NOT NULL,
    role_id integer NOT NULL,
    is_superadmin boolean DEFAULT false NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16745)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 5015 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4786 (class 2604 OID 16736)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 4803 (class 2604 OID 16856)
-- Name: run_steps id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.run_steps ALTER COLUMN id SET DEFAULT nextval('public.run_steps_id_seq'::regclass);


--
-- TOC entry 4799 (class 2604 OID 16829)
-- Name: runs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.runs ALTER COLUMN id SET DEFAULT nextval('public.runs_id_seq'::regclass);


--
-- TOC entry 4793 (class 2604 OID 16803)
-- Name: scenarios id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scenarios ALTER COLUMN id SET DEFAULT nextval('public.scenarios_id_seq'::regclass);


--
-- TOC entry 4789 (class 2604 OID 16785)
-- Name: sites id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sites ALTER COLUMN id SET DEFAULT nextval('public.sites_id_seq'::regclass);


--
-- TOC entry 4787 (class 2604 OID 16749)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4980 (class 0 OID 16733)
-- Dependencies: 220
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (id, name) FROM stdin;
1	admin
2	user
\.


--
-- TOC entry 4991 (class 0 OID 16853)
-- Dependencies: 231
-- Data for Name: run_steps; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.run_steps (id, run_id, "position", action, target, value, status, message, duration_ms) FROM stdin;
1	1	1	open			passed		904
2	1	2	click	<button type="button" data-gtm="fast_order_open" class="btn min-w-0 !px-[10px] text-[16px] max-sm:text-[14px] !min-h-[44px] max-sm:min-h-0 max-sm:max-h-[44px] text-center leading-[1.2]" data-v-63cd0615="">Купить</button>		failed	Message: invalid selector: An invalid or illegal selector was specified\n  (Session info: chrome=158.0.8127.107); For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors#invalidselectorexception\nStacktrace:\n\tchromedriver!GetHandleVerifier [0x7ff771822c85+4705]\n\tchromedriver!(No symbol) [0x7ff771724b20]\n\tchromedriver!(No symbol) [0x7ff771594313]\n\tchromedriver!(No symbol) [0x7ff771597b9e]\n\tchromedriver!GetHandleVerifier [0x7ff771d6fdbd+55183d]\n\tchromedriver!GetHandleVerifier [0x7ff771d6ff2f+5519af]\n\tchromedriver!GetHandleVerifier [0x7ff771d9f650+5810d0]\n\tchromedriver!GetHandleVerifier [0x7ff771d9fd6c+5817ec]\n\tchromedriver!GetHandleVerifier [0x7ff771dce117+5afb97]\n\tchromedriver!(No symbol) [0x7ff7715c8551]\n\tchromedriver!(No symbol) [0x7ff7715ad3f1]\n\tchromedriver!(No symbol) [0x7ff7715ae723]\n\tchromedriver!GetHandleVerifier [0x7ff771c86cdf+46875f]\n\tchromedriver!GetHandleVerifier [0x7ff771ca83b8+489e38]\n\tchromedriver!GetHandleVerifier [0x7ff771c9ca88+47e508]\n\tchromedriver!GetHandleVerifier [0x7ff77194aede+12c95e]\n\tchromedriver!(No symbol) [0x7ff771734003]\n\tchromedriver!(No symbol) [0x7ff77172ebd4]\n\tchromedriver!(No symbol) [0x7ff77172ed64]\n\tchromedriver!(No symbol) [0x7ff77171796c]\n\tKERNEL32!BaseThreadInitThunk [0x7fff467e7374+14]\n\tntdll!RtlUserThreadStart [0x7fff4747cc91+21]\n	339
3	2	1	open			passed		746
4	2	2	click	//button[contains(text(), 'Купить')]		passed		1085
5	3	1	open			passed		810
6	3	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1034
7	3	3	open			passed		516
10	5	1	open			passed		953
11	5	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		879
12	5	3	click	//a[contains(text(), 'СЗУ Xiaomi Mi 33W Wall Charger Type-A+Type-C, белый')]		failed	Таймаут	10248
13	5	4	click	//a[contains(text(), 'Сообщить о поступлении')]		failed	Таймаут	10152
14	5	5	type	input[ype="text"]	ТУТМУТ	failed	Таймаут	10149
15	5	6	type_masked	input[type="tel"]	446673842	failed	Таймаут	10253
16	5	7	type	input[type="email"]	test@test.by	failed	Таймаут	10234
17	5	8	click	input[type="checkbox"]		failed	Таймаут	10232
18	5	9	click	//a[contains(text(), 'Отправить заявки')]		failed	Таймаут	10167
19	5	10	wait		3	passed		3000
20	5	11	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n43\nм.\n	989
21	6	1	open			passed		825
22	6	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		961
23	6	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1275
24	6	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		1987
25	6	5	type	input[ype="text"]	ТУТМУТ	failed	Таймаут	10279
26	6	6	type_masked	input[type="tel"]	446673842	failed	Таймаут	10231
27	6	7	type	input[type="email"]	test@test.by	failed	Таймаут	10234
28	6	8	click	input[type="checkbox"]		failed	Таймаут	10238
29	6	9	click	//a[contains(text(), 'Отправить заявки')]		failed	Таймаут	10172
30	6	10	wait		3	passed		3000
31	6	11	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n38\nм.\n	2902
44	8	1	open			passed		835
45	8	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1235
46	8	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		failed	Таймаут	10079
47	8	4	click	//button[contains(text(), 'Сообщить о поступлении')]		failed	Таймаут	10181
48	8	5	wait		2	passed		2000
49	8	6	type	input.bg-\\[\\#F3F3FA\\]	ТУТМУТ	failed	Таймаут	10245
50	8	7	type_masked	input[placeholder*="+375"]	446673842	failed	Таймаут	10268
51	8	8	type	input[placeholder*="mail@mts.by"]	test@test.by	failed	Таймаут	10256
52	8	9	click	input.mt-\\[1px\\]		failed	Таймаут	10310
53	8	10	click	//a[contains(text(), 'Отправить заявки')]		failed	Таймаут	10216
54	8	11	wait		3	passed		3000
55	8	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n27\nм.\n	1037
56	9	1	open			passed		759
57	9	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		619
58	9	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1441
59	9	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		2478
60	9	5	wait		2	passed		2001
61	9	6	type	input.bg-\\[\\#F3F3FA\\]	ТУТМУТ	failed	Таймаут	10252
62	9	7	type_masked	input[placeholder*="+375"]	446673842	failed	Таймаут	10257
63	9	8	type	input[placeholder*="mail@mts.by"]	test@test.by	failed	Таймаут	10270
64	9	9	click	input.mt-\\[1px\\]		failed	Таймаут	10252
65	9	10	click	//a[contains(text(), 'Отправить заявки')]		failed	Таймаут	10173
66	9	11	wait		3	passed		3000
67	9	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n26\nм.\n	2881
68	10	1	open			passed		992
69	10	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		846
70	10	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1237
71	10	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		1081
72	10	5	wait		2	passed		2000
73	10	6	type	(//input[@type="text"])[1]	ТУТМУТ	failed	Таймаут	10264
74	10	7	type_masked	//input[@type="tel"]	446673842	failed	Таймаут	10268
75	10	8	type	//input[@type="email"]	test@test.by	failed	Таймаут	10297
76	10	9	click	//input[@type="checkbox"]		failed	Таймаут	10395
77	10	10	click	//a[contains(text(), 'Отправить заявки')]		failed	Таймаут	10184
78	10	11	wait		3	passed		3000
79	10	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n24\nм.\n	2919
80	11	1	open			passed		753
81	11	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1061
82	11	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		failed	Таймаут	10116
83	11	4	click	//button[contains(text(), 'Сообщить о поступлении')]		failed	Таймаут	10180
84	11	5	wait		2	passed		2000
85	11	6	type	(//input[@type="text"])[1]	ТУТМУТ	failed	Message: element not interactable\n  (Session info: chrome=158.0.8127.107); For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors#elementnotinteractableexception\nStacktrace:\n\tchromedriver!GetHandleVerifier [0x7ff771822c85+4705]\n\tchromedriver!(No symbol) [0x7ff771724b20]\n\tchromedriver!GetHandleVerifier [0x7ff771ae968d+2cb10d]\n\tchromedriver!GetHandleVerifier [0x7ff771d97dc9+579849]\n\tchromedriver!GetHandleVerifier [0x7ff771db2b4a+5945ca]\n\tchromedriver!GetHandleVerifier [0x7ff771d95da9+577829]\n\tchromedriver!GetHandleVerifier [0x7ff771d95d40+5777c0]\n\tchromedriver!(No symbol) [0x7ff7715c8551]\n\tchromedriver!(No symbol) [0x7ff7715ad3f1]\n\tchromedriver!(No symbol) [0x7ff7715ae723]\n\tchromedriver!GetHandleVerifier [0x7ff771c86cdf+46875f]\n\tchromedriver!GetHandleVerifier [0x7ff771ca83b8+489e38]\n\tchromedriver!GetHandleVerifier [0x7ff771c9ca88+47e508]\n\tchromedriver!GetHandleVerifier [0x7ff77194aede+12c95e]\n\tchromedriver!(No symbol) [0x7ff771734003]\n\tchromedriver!(No symbol) [0x7ff77172ebd4]\n\tchromedriver!(No symbol) [0x7ff77172ed64]\n\tchromedriver!(No symbol) [0x7ff77171796c]\n\tKERNEL32!BaseThreadInitThunk [0x7fff467e7374+14]\n\tntdll!RtlUserThreadStart [0x7fff4747cc91+21]\n	531
86	11	7	type_masked	//input[@type="tel"]	446673842	failed	Message: element not interactable\n  (Session info: chrome=158.0.8127.107); For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors#elementnotinteractableexception\nStacktrace:\n\tchromedriver!GetHandleVerifier [0x7ff771822c85+4705]\n\tchromedriver!(No symbol) [0x7ff771724b20]\n\tchromedriver!GetHandleVerifier [0x7ff771ae968d+2cb10d]\n\tchromedriver!GetHandleVerifier [0x7ff771d9b0cc+57cb4c]\n\tchromedriver!GetHandleVerifier [0x7ff771d9a4b0+57bf30]\n\tchromedriver!GetHandleVerifier [0x7ff771db2b4a+5945ca]\n\tchromedriver!GetHandleVerifier [0x7ff771d95da9+577829]\n\tchromedriver!GetHandleVerifier [0x7ff771d95d40+5777c0]\n\tchromedriver!(No symbol) [0x7ff7715c8551]\n\tchromedriver!(No symbol) [0x7ff7715ad3f1]\n\tchromedriver!(No symbol) [0x7ff7715ae723]\n\tchromedriver!GetHandleVerifier [0x7ff771c86cdf+46875f]\n\tchromedriver!GetHandleVerifier [0x7ff771ca83b8+489e38]\n\tchromedriver!GetHandleVerifier [0x7ff771c9ca88+47e508]\n\tchromedriver!GetHandleVerifier [0x7ff77194aede+12c95e]\n\tchromedriver!(No symbol) [0x7ff771734003]\n\tchromedriver!(No symbol) [0x7ff77172ebd4]\n\tchromedriver!(No symbol) [0x7ff77172ed64]\n\tchromedriver!(No symbol) [0x7ff77171796c]\n\tKERNEL32!BaseThreadInitThunk [0x7fff467e7374+14]\n\tntdll!RtlUserThreadStart [0x7fff4747cc91+21]\n	672
87	11	8	type	//input[@type="email"]	test@test.by	failed	Message: element not interactable\n  (Session info: chrome=158.0.8127.107); For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors#elementnotinteractableexception\nStacktrace:\n\tchromedriver!GetHandleVerifier [0x7ff771822c85+4705]\n\tchromedriver!(No symbol) [0x7ff771724b20]\n\tchromedriver!GetHandleVerifier [0x7ff771ae968d+2cb10d]\n\tchromedriver!GetHandleVerifier [0x7ff771d97dc9+579849]\n\tchromedriver!GetHandleVerifier [0x7ff771db2b4a+5945ca]\n\tchromedriver!GetHandleVerifier [0x7ff771d95da9+577829]\n\tchromedriver!GetHandleVerifier [0x7ff771d95d40+5777c0]\n\tchromedriver!(No symbol) [0x7ff7715c8551]\n\tchromedriver!(No symbol) [0x7ff7715ad3f1]\n\tchromedriver!(No symbol) [0x7ff7715ae723]\n\tchromedriver!GetHandleVerifier [0x7ff771c86cdf+46875f]\n\tchromedriver!GetHandleVerifier [0x7ff771ca83b8+489e38]\n\tchromedriver!GetHandleVerifier [0x7ff771c9ca88+47e508]\n\tchromedriver!GetHandleVerifier [0x7ff77194aede+12c95e]\n\tchromedriver!(No symbol) [0x7ff771734003]\n\tchromedriver!(No symbol) [0x7ff77172ebd4]\n\tchromedriver!(No symbol) [0x7ff77172ed64]\n\tchromedriver!(No symbol) [0x7ff77171796c]\n\tKERNEL32!BaseThreadInitThunk [0x7fff467e7374+14]\n\tntdll!RtlUserThreadStart [0x7fff4747cc91+21]\n	527
88	11	9	click	//input[@type="checkbox"]		failed	Таймаут	10264
89	11	10	click	//a[contains(text(), 'Отправить заявки')]		failed	Таймаут	10180
90	11	11	wait		3	passed		3000
91	11	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n20\nм.\n	1029
92	12	1	open			passed		848
93	12	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1167
94	12	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1349
95	12	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		2013
96	12	5	wait		2	passed		2000
143	16	10	click	//button[contains(text(), 'Отправить заявку')]		failed	Таймаут	10326
144	17	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		failed	Таймаут	10069
145	16	11	wait		3	passed		3000
146	16	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n09\nм.\n	1108
147	17	4	click	//button[contains(text(), 'Сообщить о поступлении')]		failed	Таймаут	10160
148	17	5	wait		2	passed		2000
149	17	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		537
150	17	7	type_masked	//input[@type="tel"]	446673842	passed		680
97	12	6	type	(//input[@type="text"])[1]	ТУТМУТ	failed	Message: element not interactable\n  (Session info: chrome=158.0.8127.107); For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors#elementnotinteractableexception\nStacktrace:\n\tchromedriver!GetHandleVerifier [0x7ff771822c85+4705]\n\tchromedriver!(No symbol) [0x7ff771724b20]\n\tchromedriver!GetHandleVerifier [0x7ff771ae968d+2cb10d]\n\tchromedriver!GetHandleVerifier [0x7ff771d97dc9+579849]\n\tchromedriver!GetHandleVerifier [0x7ff771db2b4a+5945ca]\n\tchromedriver!GetHandleVerifier [0x7ff771d95da9+577829]\n\tchromedriver!GetHandleVerifier [0x7ff771d95d40+5777c0]\n\tchromedriver!(No symbol) [0x7ff7715c8551]\n\tchromedriver!(No symbol) [0x7ff7715ad3f1]\n\tchromedriver!(No symbol) [0x7ff7715ae723]\n\tchromedriver!GetHandleVerifier [0x7ff771c86cdf+46875f]\n\tchromedriver!GetHandleVerifier [0x7ff771ca83b8+489e38]\n\tchromedriver!GetHandleVerifier [0x7ff771c9ca88+47e508]\n\tchromedriver!GetHandleVerifier [0x7ff77194aede+12c95e]\n\tchromedriver!(No symbol) [0x7ff771734003]\n\tchromedriver!(No symbol) [0x7ff77172ebd4]\n\tchromedriver!(No symbol) [0x7ff77172ed64]\n\tchromedriver!(No symbol) [0x7ff77171796c]\n\tKERNEL32!BaseThreadInitThunk [0x7fff467e7374+14]\n\tntdll!RtlUserThreadStart [0x7fff4747cc91+21]\n	531
98	12	7	type_masked	//input[@type="tel"]	446673842	failed	Message: element not interactable\n  (Session info: chrome=158.0.8127.107); For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors#elementnotinteractableexception\nStacktrace:\n\tchromedriver!GetHandleVerifier [0x7ff771822c85+4705]\n\tchromedriver!(No symbol) [0x7ff771724b20]\n\tchromedriver!GetHandleVerifier [0x7ff771ae968d+2cb10d]\n\tchromedriver!GetHandleVerifier [0x7ff771d9b0cc+57cb4c]\n\tchromedriver!GetHandleVerifier [0x7ff771d9a4b0+57bf30]\n\tchromedriver!GetHandleVerifier [0x7ff771db2b4a+5945ca]\n\tchromedriver!GetHandleVerifier [0x7ff771d95da9+577829]\n\tchromedriver!GetHandleVerifier [0x7ff771d95d40+5777c0]\n\tchromedriver!(No symbol) [0x7ff7715c8551]\n\tchromedriver!(No symbol) [0x7ff7715ad3f1]\n\tchromedriver!(No symbol) [0x7ff7715ae723]\n\tchromedriver!GetHandleVerifier [0x7ff771c86cdf+46875f]\n\tchromedriver!GetHandleVerifier [0x7ff771ca83b8+489e38]\n\tchromedriver!GetHandleVerifier [0x7ff771c9ca88+47e508]\n\tchromedriver!GetHandleVerifier [0x7ff77194aede+12c95e]\n\tchromedriver!(No symbol) [0x7ff771734003]\n\tchromedriver!(No symbol) [0x7ff77172ebd4]\n\tchromedriver!(No symbol) [0x7ff77172ed64]\n\tchromedriver!(No symbol) [0x7ff77171796c]\n\tKERNEL32!BaseThreadInitThunk [0x7fff467e7374+14]\n\tntdll!RtlUserThreadStart [0x7fff4747cc91+21]\n	674
99	12	8	type	//input[@type="email"]	test@test.by	failed	Message: element not interactable\n  (Session info: chrome=158.0.8127.107); For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors#elementnotinteractableexception\nStacktrace:\n\tchromedriver!GetHandleVerifier [0x7ff771822c85+4705]\n\tchromedriver!(No symbol) [0x7ff771724b20]\n\tchromedriver!GetHandleVerifier [0x7ff771ae968d+2cb10d]\n\tchromedriver!GetHandleVerifier [0x7ff771d97dc9+579849]\n\tchromedriver!GetHandleVerifier [0x7ff771db2b4a+5945ca]\n\tchromedriver!GetHandleVerifier [0x7ff771d95da9+577829]\n\tchromedriver!GetHandleVerifier [0x7ff771d95d40+5777c0]\n\tchromedriver!(No symbol) [0x7ff7715c8551]\n\tchromedriver!(No symbol) [0x7ff7715ad3f1]\n\tchromedriver!(No symbol) [0x7ff7715ae723]\n\tchromedriver!GetHandleVerifier [0x7ff771c86cdf+46875f]\n\tchromedriver!GetHandleVerifier [0x7ff771ca83b8+489e38]\n\tchromedriver!GetHandleVerifier [0x7ff771c9ca88+47e508]\n\tchromedriver!GetHandleVerifier [0x7ff77194aede+12c95e]\n\tchromedriver!(No symbol) [0x7ff771734003]\n\tchromedriver!(No symbol) [0x7ff77172ebd4]\n\tchromedriver!(No symbol) [0x7ff77172ed64]\n\tchromedriver!(No symbol) [0x7ff77171796c]\n\tKERNEL32!BaseThreadInitThunk [0x7fff467e7374+14]\n\tntdll!RtlUserThreadStart [0x7fff4747cc91+21]\n	524
100	12	9	click	//input[@type="checkbox"]		failed	Таймаут	10262
101	12	10	click	//a[contains(text(), 'Отправить заявки')]		failed	Таймаут	10187
102	12	11	wait		3	passed		3000
103	12	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n17\nм.\n	2907
108	14	1	open			passed		763
109	14	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1162
110	14	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1395
111	14	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		1524
112	14	5	wait		2	passed		2000
113	14	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		533
114	14	7	type_masked	//input[@type="tel"]	446673842	passed		682
115	14	8	type	//input[@type="email"]	test@test.by	passed		532
116	14	9	click	//input[@type="checkbox"]		failed	Таймаут	10261
117	14	10	click	//a[contains(text(), 'Отправить заявки')]		failed	Таймаут	10169
118	14	11	wait		3	passed		3001
119	14	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n13\nм.\n	2860
120	15	1	open			passed		736
121	15	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1074
122	15	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1331
123	15	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		1514
124	15	5	wait		2	passed		2001
125	15	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		533
126	15	7	type_masked	//input[@type="tel"]	446673842	passed		666
127	15	8	type	//input[@type="email"]	test@test.by	passed		528
128	15	9	click	//div[contains(text(), 'Я ознакомлен')]		failed	Таймаут	10159
129	15	10	click	//button[contains(text(), 'Отправить заявку')]		failed	Таймаут	10252
130	15	11	wait		3	passed		3000
131	15	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n11\nм.\n	2722
132	16	1	open			passed		1166
133	16	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1042
134	16	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		failed	Таймаут	10117
135	16	4	click	//button[contains(text(), 'Сообщить о поступлении')]		failed	Таймаут	10158
136	16	5	wait		2	passed		2000
137	16	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		536
138	16	7	type_masked	//input[@type="tel"]	446673842	passed		680
139	16	8	type	//input[@type="email"]	test@test.by	passed		533
140	16	9	click	//*[contains(text(), 'ознакомлен')]		passed		377
141	17	1	open			passed		1162
142	17	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1016
151	17	8	type	//input[@type="email"]	test@test.by	passed		546
152	17	9	click	//*[contains(text(), 'ознакомлен')]		passed		452
153	18	1	open			passed		1072
154	18	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		884
155	18	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1794
156	18	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		2544
157	18	5	wait		2	passed		2000
158	18	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		554
159	18	7	type_masked	//input[@type="tel"]	446673842	passed		674
160	18	8	type	//input[@type="email"]	test@test.by	passed		532
161	17	10	click	//button[contains(text(), 'Отправить заявку')]		failed	Таймаут	10310
162	17	11	wait		3	passed		3000
163	17	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n08\nм.\n	1083
164	18	9	click	//*[contains(text(), 'ознакомлен')]		failed	Таймаут	10259
165	18	10	click	//button[contains(text(), 'Отправить заявку')]		failed	Таймаут	10277
166	18	11	wait		3	passed		3000
167	18	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n08\nм.\n	2888
168	19	1	open			passed		889
169	19	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1046
170	19	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		failed	Таймаут	10126
171	19	4	click	//button[contains(text(), 'Сообщить о поступлении')]		failed	Таймаут	10155
172	19	5	wait		2	passed		2000
173	19	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		540
174	19	7	type_masked	//input[@type="tel"]	446673842	passed		678
175	19	8	type	//input[@type="email"]	test@test.by	passed		533
176	19	9	click	label.checkbox-label		failed	Таймаут	10238
177	19	10	click	//button[contains(text(), 'Отправить заявку')]		failed	Таймаут	10254
178	19	11	wait		3	passed		3000
179	19	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n05\nм.\n	1014
180	20	1	open			passed		1000
181	20	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		905
182	20	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		failed	Таймаут	10349
183	21	1	open			passed		975
184	21	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		902
185	21	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1394
186	21	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		2634
187	21	5	wait		2	passed		2000
188	21	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		534
189	21	7	type_masked	//input[@type="tel"]	446673842	passed		669
190	20	4	click	//button[contains(text(), 'Сообщить о поступлении')]		failed	Таймаут	10219
191	21	8	type	//input[@type="email"]	test@test.by	passed		536
192	20	5	wait		2	passed		2000
193	20	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		539
194	20	7	type_masked	//input[@type="tel"]	446673842	passed		688
195	20	8	type	//input[@type="email"]	test@test.by	passed		536
196	21	9	click	label.checkbox-label		failed	Таймаут	10222
197	20	9	click	label.checkbox-label		failed	Таймаут	10244
198	21	10	click	//button[contains(text(), 'Отправить заявку')]		failed	Таймаут	10258
199	21	11	wait		3	passed		3000
200	20	10	click	//button[contains(text(), 'Отправить заявку')]		failed	Таймаут	10291
201	21	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n04\nм.\n	2891
202	20	11	wait		3	passed		3000
203	20	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n04\nм.\n	1081
204	22	1	open			passed		691
205	22	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1064
206	22	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		failed	Таймаут	10244
207	23	1	open			passed		691
208	23	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		1060
209	23	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1308
210	22	4	click	//button[contains(text(), 'Сообщить о поступлении')]		failed	Таймаут	10181
211	23	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		3167
212	22	5	wait		2	passed		2000
213	23	5	wait		2	passed		2000
214	22	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		537
215	23	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		534
216	22	7	type_masked	//input[@type="tel"]	446673842	passed		673
217	23	7	type_masked	//input[@type="tel"]	446673842	passed		674
218	22	8	type	//input[@type="email"]	test@test.by	passed		537
219	23	8	type	//input[@type="email"]	test@test.by	passed		534
220	22	9	click	//label[contains(@class, 'checkbox-label')]		failed	Таймаут	10240
221	23	9	click	//label[contains(@class, 'checkbox-label')]		failed	Таймаут	10242
222	22	10	click	//button[contains(text(), 'Отправить заявку')]		failed	Таймаут	10251
223	23	10	click	//button[contains(text(), 'Отправить заявку')]		failed	Таймаут	10256
224	22	11	wait		3	passed		3000
225	23	11	wait		3	passed		3000
226	22	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n02\nм.\n	1074
227	23	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n07\nч.\n02\nм.\n	2824
228	24	1	open			passed		802
229	24	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		960
230	24	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1347
231	24	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		1581
232	24	5	wait		2	passed		2000
233	24	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		535
234	24	7	type_masked	//input[@type="tel"]	446673842	passed		685
235	24	8	type	//input[@type="email"]	test@test.by	passed		532
236	24	9	click	input[type="checkbox"]		passed		359
237	24	10	click	//button[contains(text(), 'Отправить заявку')]		passed		350
238	24	11	wait		3	passed		3000
239	24	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n06\nч.\n59\nм.\n	2897
240	25	1	open			passed		757
241	25	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		676
242	25	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1538
243	25	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		1586
244	25	5	wait		2	passed		2000
245	25	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		541
246	25	7	type_masked	//input[@type="tel"]	446673842	passed		687
247	25	8	type	//input[@type="email"]	test@test.by	passed		538
248	25	9	click	input[type="checkbox"]		passed		362
249	25	10	click	//button[contains(text(), 'Отправить заявку')]		passed		349
250	25	11	wait		5	passed		5000
251	25	12	assert_text	body	Ваша заявка	failed	Нет текста: Тест нг акции 1\nТест нг акции 1\n23\nд.\n06\nч.\n58\nм.\n	2833
252	26	1	open			passed		767
253	26	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		955
254	26	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1513
255	26	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		2078
256	26	5	wait		2	passed		2000
257	26	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		555
258	26	7	type_masked	//input[@type="tel"]	446673842	passed		728
259	26	8	type	//input[@type="email"]	test@test.by	passed		548
260	26	9	click	input[type="checkbox"]		passed		368
261	26	10	click	//button[contains(text(), 'Отправить заявку')]		passed		349
262	26	11	wait		5	passed		5000
263	26	12	assert_text	#modal-order-1-finish	Ваша заявка	failed	Таймаут	10163
264	27	1	open			passed		750
265	27	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		656
266	27	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1306
267	27	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		1952
268	27	5	wait		2	passed		2000
269	27	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		558
270	27	7	type_masked	//input[@type="tel"]	446673842	passed		696
271	27	8	type	//input[@type="email"]	test@test.by	passed		549
272	27	9	click	input[type="checkbox"]		passed		380
273	27	10	click	//button[contains(text(), 'Отправить заявку')]		passed		353
274	27	11	wait		5	passed		5000
275	27	12	assert_text	//div[contains(@class, 'modal-order-1-finish')]		failed	Таймаут	10182
276	28	1	open			passed		800
277	28	2	click	//a[contains(text(), 'Samsung Galaxy S25')]		passed		589
278	28	3	click	//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]		passed		1537
279	28	4	click	//button[contains(text(), 'Сообщить о поступлении')]		passed		1532
280	28	5	wait		2	passed		2000
281	28	6	type	(//input[@type="text"])[1]	ТУТМУТ	passed		533
282	28	7	type_masked	//input[@type="tel"]	446673842	passed		677
283	28	8	type	//input[@type="email"]	test@test.by	passed		529
284	28	9	click	input[type="checkbox"]		passed		341
285	28	10	click	//button[contains(text(), 'Отправить заявку')]		passed		340
286	28	11	wait		5	passed		5000
287	28	12	assert_text	//div[contains(@class, 'modal-order-1-finish')]		passed		1007
\.


--
-- TOC entry 4989 (class 0 OID 16826)
-- Dependencies: 229
-- Data for Name: runs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.runs (id, site_id, scenario_id, scenario_name, status, defects_count, started_at, finished_at) FROM stdin;
1	1	1	11	failed	1	2026-12-07 15:35:36.281937+03	2026-12-07 15:36:37.68489+03
2	1	1	11	passed	0	2026-12-07 15:42:44.173761+03	2026-12-07 15:42:48.838239+03
3	1	1	11	passed	0	2026-12-07 15:48:58.257209+03	2026-12-07 15:49:03.933653+03
5	1	1	11	failed	8	2026-12-07 16:15:18.517143+03	2026-12-07 16:16:39.558393+03
6	1	1	11	failed	6	2026-12-07 16:20:11.106411+03	2026-12-07 16:21:17.283399+03
8	1	1	11	failed	8	2026-12-07 16:30:57.452594+03	2026-12-07 16:32:20.514858+03
9	1	1	11	failed	6	2026-12-07 16:32:48.827915+03	2026-12-07 16:33:56.532621+03
10	1	1	11	failed	6	2026-12-07 16:34:46.404747+03	2026-12-07 16:35:53.477789+03
11	1	1	11	failed	8	2026-12-07 16:38:45.640178+03	2026-12-07 16:39:41.392021+03
12	1	1	11	failed	6	2026-12-07 16:41:30.484647+03	2026-12-07 16:42:09.637893+03
14	1	1	11	failed	3	2026-12-07 16:45:58.15904+03	2026-12-07 16:46:36.387829+03
15	1	1	11	failed	3	2026-12-07 16:47:56.678966+03	2026-12-07 16:48:34.997418+03
16	1	1	11	failed	4	2026-12-07 16:50:04.074839+03	2026-12-07 16:50:48.936699+03
17	1	1	11	failed	4	2026-12-07 16:50:31.475981+03	2026-12-07 16:51:16.344669+03
18	1	1	11	failed	3	2026-12-07 16:50:57.813557+03	2026-12-07 16:51:38.171858+03
19	1	1	11	failed	5	2026-12-07 16:53:27.603622+03	2026-12-07 16:54:21.783083+03
21	1	1	11	failed	3	2026-12-07 16:54:46.09482+03	2026-12-07 16:55:26.255355+03
20	1	1	11	failed	5	2026-12-07 16:54:33.283872+03	2026-12-07 16:55:28.204323+03
22	1	1	11	failed	5	2026-12-07 16:56:39.079166+03	2026-12-07 16:57:33.413661+03
23	1	1	11	failed	3	2026-12-07 16:56:55.360834+03	2026-12-07 16:57:35.411064+03
24	1	1	11	failed	1	2026-12-07 16:59:47.57735+03	2026-12-07 17:00:06.314737+03
25	1	1	11	failed	1	2026-12-07 17:00:56.340413+03	2026-12-07 17:01:16.842443+03
26	1	1	11	failed	1	2026-12-07 17:03:31.210894+03	2026-12-07 17:04:00.112421+03
27	1	1	11	failed	1	2026-12-07 17:04:46.624591+03	2026-12-07 17:05:14.874619+03
28	1	1	11	passed	0	2026-12-07 17:06:20.64348+03	2026-12-07 17:06:39.386072+03
\.


--
-- TOC entry 4987 (class 0 OID 16800)
-- Dependencies: 227
-- Data for Name: scenarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.scenarios (id, site_id, name, description, steps, on_error, created_at, updated_at) FROM stdin;
1	1	11		[{"value": "", "action": "open", "target": "", "on_error": ""}, {"value": "", "action": "click", "target": "//a[contains(text(), 'Samsung Galaxy S25')]", "on_error": ""}, {"value": "", "action": "click", "target": "//span[contains(text(), 'СЗУ Xiaomi Mi 33W')]", "on_error": ""}, {"value": "", "action": "click", "target": "//button[contains(text(), 'Сообщить о поступлении')]", "on_error": ""}, {"value": "2", "action": "wait", "target": "", "on_error": ""}, {"value": "ТУТМУТ", "action": "type", "target": "(//input[@type=\\"text\\"])[1]", "on_error": ""}, {"value": "446673842", "action": "type_masked", "target": "//input[@type=\\"tel\\"]", "on_error": ""}, {"value": "test@test.by", "action": "type", "target": "//input[@type=\\"email\\"]", "on_error": ""}, {"value": "", "action": "click", "target": "input[type=\\"checkbox\\"]", "on_error": ""}, {"value": "", "action": "click", "target": "//button[contains(text(), 'Отправить заявку')]", "on_error": ""}, {"value": "5", "action": "wait", "target": "", "on_error": ""}, {"value": "", "action": "assert_text", "target": "//div[contains(@class, 'modal-order-1-finish')]", "on_error": ""}]	continue	2026-12-07 15:35:33.972456+03	2026-12-07 17:04:45.441976+03
\.


--
-- TOC entry 4985 (class 0 OID 16782)
-- Dependencies: 225
-- Data for Name: sites; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sites (id, name, base_url, sitemap_url, timeout_sec, default_on_error) FROM stdin;
2	ОТЫЫЫ	https://soundcloud.com/discover		10	stop
1	МТС	https://shop3-test.mts.by		10	stop
\.


--
-- TOC entry 4983 (class 0 OID 16767)
-- Dependencies: 223
-- Data for Name: user_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_sessions (token, user_id) FROM stdin;
07a69e17ee35a0b5ab48521794c23a94b494c49cd9b58628761740b169dc251c	1
13f3dfdbb9727f25abfb1e34ba9ee96b47e57a49c163a8f162fbe817781fe4b1	1
ca328e9cc26238ab13e3661a98d511d3aee9e541e3cec9f57a0cd677b17a759f	1
efa7f81b14ac57a275fb92474c4f5c37b3130b365eafc96889e413f8bcf73994	1
d64fd6d7d2a94364d44e782ee63324f52c9f760a99b935a1598d823404bc83a9	1
976dadd5b54205bad2004e3d8bd33c5079c0a015653672c6ad2cdccab73232d9	1
8e8055f001ddf29d07fad8eb14ce937f149d3f4c47c8f9701cd70c925901e54f	1
66a21c931bc98dd16503a22ed2ba317ebe7f0867d2fe2cca61b9c3ce912df7a0	2
0fea836dbe3626e44065b23a7a9ca7a656a0c66eb2a6234d80baebadcdc667ad	1
1cfd32f4bbb55c4645469235f5b6295be09cced045f2546c8bc6eeae1128bee3	3
08cd8912ff73448c21d367a7f642a31c4b1cacd05e91f1d6ac05f8e5bec4a843	1
f9d01eea34a7ac02df6a1d1ca9510196d40d58eb6a3b750604ba8ab0a307e715	2
4f58118259bdd1c9b86bab8df8033210b5c59898abae407e861882ae59f96a38	1
\.


--
-- TOC entry 4982 (class 0 OID 16746)
-- Dependencies: 222
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, password_hash, role_id, is_superadmin) FROM stdin;
1	admin	f6b5d77fbb7ae73853740a7f19e970702bab5e3f4ed5ad0299c04cd944e916e7	1	t
2	user	5e87ec49f870add742be63f4402111f37d3208a040babb68df39a3f5db625fda	2	f
3	user1	5e87ec49f870add742be63f4402111f37d3208a040babb68df39a3f5db625fda	2	f
\.


--
-- TOC entry 5017 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 16, true);


--
-- TOC entry 5018 (class 0 OID 0)
-- Dependencies: 230
-- Name: run_steps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.run_steps_id_seq', 287, true);


--
-- TOC entry 5019 (class 0 OID 0)
-- Dependencies: 228
-- Name: runs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.runs_id_seq', 28, true);


--
-- TOC entry 5020 (class 0 OID 0)
-- Dependencies: 226
-- Name: scenarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.scenarios_id_seq', 1, true);


--
-- TOC entry 5021 (class 0 OID 0)
-- Dependencies: 224
-- Name: sites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sites_id_seq', 2, true);


--
-- TOC entry 5022 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 3, true);


--
-- TOC entry 4809 (class 2606 OID 16744)
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- TOC entry 4811 (class 2606 OID 16742)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 4825 (class 2606 OID 16873)
-- Name: run_steps run_steps_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.run_steps
    ADD CONSTRAINT run_steps_pkey PRIMARY KEY (id);


--
-- TOC entry 4823 (class 2606 OID 16841)
-- Name: runs runs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.runs
    ADD CONSTRAINT runs_pkey PRIMARY KEY (id);


--
-- TOC entry 4821 (class 2606 OID 16819)
-- Name: scenarios scenarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scenarios
    ADD CONSTRAINT scenarios_pkey PRIMARY KEY (id);


--
-- TOC entry 4819 (class 2606 OID 16798)
-- Name: sites sites_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT sites_pkey PRIMARY KEY (id);


--
-- TOC entry 4817 (class 2606 OID 16775)
-- Name: user_sessions user_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_sessions
    ADD CONSTRAINT user_sessions_pkey PRIMARY KEY (token);


--
-- TOC entry 4813 (class 2606 OID 16759)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4815 (class 2606 OID 16761)
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- TOC entry 4831 (class 2606 OID 16874)
-- Name: run_steps run_steps_run_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.run_steps
    ADD CONSTRAINT run_steps_run_id_fkey FOREIGN KEY (run_id) REFERENCES public.runs(id) ON DELETE CASCADE;


--
-- TOC entry 4829 (class 2606 OID 16847)
-- Name: runs runs_scenario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.runs
    ADD CONSTRAINT runs_scenario_id_fkey FOREIGN KEY (scenario_id) REFERENCES public.scenarios(id) ON DELETE SET NULL;


--
-- TOC entry 4830 (class 2606 OID 16842)
-- Name: runs runs_site_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.runs
    ADD CONSTRAINT runs_site_id_fkey FOREIGN KEY (site_id) REFERENCES public.sites(id) ON DELETE SET NULL;


--
-- TOC entry 4828 (class 2606 OID 16820)
-- Name: scenarios scenarios_site_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scenarios
    ADD CONSTRAINT scenarios_site_id_fkey FOREIGN KEY (site_id) REFERENCES public.sites(id) ON DELETE CASCADE;


--
-- TOC entry 4827 (class 2606 OID 16776)
-- Name: user_sessions user_sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_sessions
    ADD CONSTRAINT user_sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4826 (class 2606 OID 16762)
-- Name: users users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id);


--
-- TOC entry 4997 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO tester;


--
-- TOC entry 4998 (class 0 OID 0)
-- Dependencies: 220
-- Name: TABLE roles; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.roles TO tester;


--
-- TOC entry 5000 (class 0 OID 0)
-- Dependencies: 219
-- Name: SEQUENCE roles_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.roles_id_seq TO tester;


--
-- TOC entry 5001 (class 0 OID 0)
-- Dependencies: 231
-- Name: TABLE run_steps; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.run_steps TO tester;


--
-- TOC entry 5003 (class 0 OID 0)
-- Dependencies: 230
-- Name: SEQUENCE run_steps_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.run_steps_id_seq TO tester;


--
-- TOC entry 5004 (class 0 OID 0)
-- Dependencies: 229
-- Name: TABLE runs; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.runs TO tester;


--
-- TOC entry 5006 (class 0 OID 0)
-- Dependencies: 228
-- Name: SEQUENCE runs_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.runs_id_seq TO tester;


--
-- TOC entry 5007 (class 0 OID 0)
-- Dependencies: 227
-- Name: TABLE scenarios; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.scenarios TO tester;


--
-- TOC entry 5009 (class 0 OID 0)
-- Dependencies: 226
-- Name: SEQUENCE scenarios_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.scenarios_id_seq TO tester;


--
-- TOC entry 5010 (class 0 OID 0)
-- Dependencies: 225
-- Name: TABLE sites; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.sites TO tester;


--
-- TOC entry 5012 (class 0 OID 0)
-- Dependencies: 224
-- Name: SEQUENCE sites_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.sites_id_seq TO tester;


--
-- TOC entry 5013 (class 0 OID 0)
-- Dependencies: 223
-- Name: TABLE user_sessions; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.user_sessions TO tester;


--
-- TOC entry 5014 (class 0 OID 0)
-- Dependencies: 222
-- Name: TABLE users; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.users TO tester;


--
-- TOC entry 5016 (class 0 OID 0)
-- Dependencies: 221
-- Name: SEQUENCE users_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.users_id_seq TO tester;


--
-- TOC entry 2082 (class 826 OID 16880)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO tester;


--
-- TOC entry 2081 (class 826 OID 16879)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO tester;


-- Completed on 2026-12-07 18:05:00

--
-- PostgreSQL database dump complete
--

\unrestrict f3cnaakVn660lT2dhAdxCyLYpJSe1zn8MF210g2zHqIEC3wKnSNKcrZJn791OlF

