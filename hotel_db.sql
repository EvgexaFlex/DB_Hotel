--
-- PostgreSQL database dump
--

-- Dumped from database version 12.5 (Ubuntu 12.5-1.pgdg20.04+1)
-- Dumped by pg_dump version 12.5 (Ubuntu 12.5-1.pgdg20.04+1)

-- Started on 2025-12-17 13:10:57 MSK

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
-- TOC entry 219 (class 1255 OID 65872)
-- Name: update_room_count(); Type: FUNCTION; Schema: public; Owner: student
--

CREATE FUNCTION public.update_room_count() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF (TG_OP = 'INSERT') THEN
        UPDATE hotels SET total_rooms_count = total_rooms_count + 1 WHERE id = NEW.hotel_id;
    ELSIF (TG_OP = 'DELETE') THEN
        UPDATE hotels SET total_rooms_count = total_rooms_count - 1 WHERE id = OLD.hotel_id;
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION public.update_room_count() OWNER TO student;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 215 (class 1259 OID 65839)
-- Name: bookings; Type: TABLE; Schema: public; Owner: student
--

CREATE TABLE public.bookings (
    id integer NOT NULL,
    room_id integer,
    client_id integer,
    arrival_date date NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.bookings OWNER TO student;

--
-- TOC entry 214 (class 1259 OID 65837)
-- Name: bookings_id_seq; Type: SEQUENCE; Schema: public; Owner: student
--

CREATE SEQUENCE public.bookings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.bookings_id_seq OWNER TO student;

--
-- TOC entry 3085 (class 0 OID 0)
-- Dependencies: 214
-- Name: bookings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: student
--

ALTER SEQUENCE public.bookings_id_seq OWNED BY public.bookings.id;


--
-- TOC entry 211 (class 1259 OID 65808)
-- Name: clients; Type: TABLE; Schema: public; Owner: student
--

CREATE TABLE public.clients (
    id integer NOT NULL,
    full_name character varying(150) NOT NULL,
    passport_data character varying(50) NOT NULL,
    phone character varying(20)
);


ALTER TABLE public.clients OWNER TO student;

--
-- TOC entry 210 (class 1259 OID 65806)
-- Name: clients_id_seq; Type: SEQUENCE; Schema: public; Owner: student
--

CREATE SEQUENCE public.clients_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.clients_id_seq OWNER TO student;

--
-- TOC entry 3086 (class 0 OID 0)
-- Dependencies: 210
-- Name: clients_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: student
--

ALTER SEQUENCE public.clients_id_seq OWNED BY public.clients.id;


--
-- TOC entry 205 (class 1259 OID 65751)
-- Name: hotels; Type: TABLE; Schema: public; Owner: student
--

CREATE TABLE public.hotels (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    inn character varying(12) NOT NULL,
    director character varying(150),
    owner character varying(150),
    address text NOT NULL,
    total_rooms_count integer DEFAULT 0
);


ALTER TABLE public.hotels OWNER TO student;

--
-- TOC entry 204 (class 1259 OID 65749)
-- Name: hotels_id_seq; Type: SEQUENCE; Schema: public; Owner: student
--

CREATE SEQUENCE public.hotels_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.hotels_id_seq OWNER TO student;

--
-- TOC entry 3087 (class 0 OID 0)
-- Dependencies: 204
-- Name: hotels_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: student
--

ALTER SEQUENCE public.hotels_id_seq OWNED BY public.hotels.id;


--
-- TOC entry 203 (class 1259 OID 65739)
-- Name: positions; Type: TABLE; Schema: public; Owner: student
--

CREATE TABLE public.positions (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    salary_base numeric(10,2) DEFAULT 20000.00,
    CONSTRAINT positions_salary_base_check CHECK ((salary_base > (0)::numeric))
);


ALTER TABLE public.positions OWNER TO student;

--
-- TOC entry 202 (class 1259 OID 65737)
-- Name: positions_id_seq; Type: SEQUENCE; Schema: public; Owner: student
--

CREATE SEQUENCE public.positions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.positions_id_seq OWNER TO student;

--
-- TOC entry 3088 (class 0 OID 0)
-- Dependencies: 202
-- Name: positions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: student
--

ALTER SEQUENCE public.positions_id_seq OWNED BY public.positions.id;


--
-- TOC entry 209 (class 1259 OID 65786)
-- Name: rooms; Type: TABLE; Schema: public; Owner: student
--

CREATE TABLE public.rooms (
    id integer NOT NULL,
    hotel_id integer,
    room_number character varying(10) NOT NULL,
    description text,
    capacity integer,
    price_per_day numeric(10,2) NOT NULL,
    status character varying(20) DEFAULT 'Active'::character varying,
    CONSTRAINT rooms_capacity_check CHECK ((capacity > 0)),
    CONSTRAINT rooms_price_per_day_check CHECK ((price_per_day >= (0)::numeric)),
    CONSTRAINT rooms_status_check CHECK (((status)::text = ANY ((ARRAY['Active'::character varying, 'Repair'::character varying, 'Occupied'::character varying])::text[])))
);


ALTER TABLE public.rooms OWNER TO student;

--
-- TOC entry 208 (class 1259 OID 65784)
-- Name: rooms_id_seq; Type: SEQUENCE; Schema: public; Owner: student
--

CREATE SEQUENCE public.rooms_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rooms_id_seq OWNER TO student;

--
-- TOC entry 3089 (class 0 OID 0)
-- Dependencies: 208
-- Name: rooms_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: student
--

ALTER SEQUENCE public.rooms_id_seq OWNED BY public.rooms.id;


--
-- TOC entry 207 (class 1259 OID 65765)
-- Name: staff; Type: TABLE; Schema: public; Owner: student
--

CREATE TABLE public.staff (
    id integer NOT NULL,
    hotel_id integer,
    inn character varying(12) NOT NULL,
    full_name character varying(150) NOT NULL,
    position_id integer,
    hire_date date DEFAULT CURRENT_DATE
);


ALTER TABLE public.staff OWNER TO student;

--
-- TOC entry 206 (class 1259 OID 65763)
-- Name: staff_id_seq; Type: SEQUENCE; Schema: public; Owner: student
--

CREATE SEQUENCE public.staff_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.staff_id_seq OWNER TO student;

--
-- TOC entry 3090 (class 0 OID 0)
-- Dependencies: 206
-- Name: staff_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: student
--

ALTER SEQUENCE public.staff_id_seq OWNED BY public.staff.id;


--
-- TOC entry 213 (class 1259 OID 65818)
-- Name: stays; Type: TABLE; Schema: public; Owner: student
--

CREATE TABLE public.stays (
    id integer NOT NULL,
    room_id integer,
    client_id integer,
    check_in_date timestamp without time zone DEFAULT now() NOT NULL,
    check_out_date timestamp without time zone,
    deposit numeric(10,2) DEFAULT 0.00,
    CONSTRAINT stays_check CHECK ((check_out_date > check_in_date))
);


ALTER TABLE public.stays OWNER TO student;

--
-- TOC entry 212 (class 1259 OID 65816)
-- Name: stays_id_seq; Type: SEQUENCE; Schema: public; Owner: student
--

CREATE SEQUENCE public.stays_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.stays_id_seq OWNER TO student;

--
-- TOC entry 3091 (class 0 OID 0)
-- Dependencies: 212
-- Name: stays_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: student
--

ALTER SEQUENCE public.stays_id_seq OWNED BY public.stays.id;


--
-- TOC entry 218 (class 1259 OID 65867)
-- Name: v_hotel_occupancy_stats; Type: VIEW; Schema: public; Owner: student
--

CREATE VIEW public.v_hotel_occupancy_stats AS
 SELECT h.name AS hotel_name,
    count(s.id) AS active_stays,
    sum(r.price_per_day) AS potential_daily_revenue
   FROM ((public.hotels h
     JOIN public.rooms r ON ((r.hotel_id = h.id)))
     JOIN public.stays s ON ((s.room_id = r.id)))
  WHERE ((s.check_out_date IS NULL) OR (s.check_out_date > now()))
  GROUP BY h.name
 HAVING (count(s.id) > 0);


ALTER TABLE public.v_hotel_occupancy_stats OWNER TO student;

--
-- TOC entry 216 (class 1259 OID 65859)
-- Name: v_price_list; Type: VIEW; Schema: public; Owner: student
--

CREATE VIEW public.v_price_list AS
 SELECT rooms.hotel_id,
    rooms.room_number,
    rooms.capacity,
    rooms.price_per_day
   FROM public.rooms
  WHERE ((rooms.status)::text = 'Active'::text);


ALTER TABLE public.v_price_list OWNER TO student;

--
-- TOC entry 217 (class 1259 OID 65863)
-- Name: v_staff_full_info; Type: VIEW; Schema: public; Owner: student
--

CREATE VIEW public.v_staff_full_info AS
 SELECT s.full_name,
    s.inn,
    p.name AS "position",
    h.name AS hotel_name
   FROM ((public.staff s
     JOIN public.positions p ON ((s.position_id = p.id)))
     JOIN public.hotels h ON ((s.hotel_id = h.id)));


ALTER TABLE public.v_staff_full_info OWNER TO student;

--
-- TOC entry 2900 (class 2604 OID 65842)
-- Name: bookings id; Type: DEFAULT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.bookings ALTER COLUMN id SET DEFAULT nextval('public.bookings_id_seq'::regclass);


--
-- TOC entry 2895 (class 2604 OID 65811)
-- Name: clients id; Type: DEFAULT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.clients ALTER COLUMN id SET DEFAULT nextval('public.clients_id_seq'::regclass);


--
-- TOC entry 2886 (class 2604 OID 65754)
-- Name: hotels id; Type: DEFAULT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.hotels ALTER COLUMN id SET DEFAULT nextval('public.hotels_id_seq'::regclass);


--
-- TOC entry 2883 (class 2604 OID 65742)
-- Name: positions id; Type: DEFAULT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.positions ALTER COLUMN id SET DEFAULT nextval('public.positions_id_seq'::regclass);


--
-- TOC entry 2890 (class 2604 OID 65789)
-- Name: rooms id; Type: DEFAULT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.rooms ALTER COLUMN id SET DEFAULT nextval('public.rooms_id_seq'::regclass);


--
-- TOC entry 2888 (class 2604 OID 65768)
-- Name: staff id; Type: DEFAULT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.staff ALTER COLUMN id SET DEFAULT nextval('public.staff_id_seq'::regclass);


--
-- TOC entry 2896 (class 2604 OID 65821)
-- Name: stays id; Type: DEFAULT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.stays ALTER COLUMN id SET DEFAULT nextval('public.stays_id_seq'::regclass);


--
-- TOC entry 3079 (class 0 OID 65839)
-- Dependencies: 215
-- Data for Name: bookings; Type: TABLE DATA; Schema: public; Owner: student
--

COPY public.bookings (id, room_id, client_id, arrival_date, created_at) FROM stdin;
1	4	5	2025-12-21	2025-12-16 23:55:50.601206
\.


--
-- TOC entry 3075 (class 0 OID 65808)
-- Dependencies: 211
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: student
--

COPY public.clients (id, full_name, passport_data, phone) FROM stdin;
1	Морозов Александр Викторович	4500 111222	+79001112233
2	Новикова Ольга Владимировна	4500 333444	+79004445566
3	Григорьев Сергей Петрович	4500 555666	+79007778899
4	Лебедев Максим Андреевич	4500 777888	+79009990011
5	Федорова Анна Николаевна	4500 999000	+79001234567
\.


--
-- TOC entry 3069 (class 0 OID 65751)
-- Dependencies: 205
-- Data for Name: hotels; Type: TABLE DATA; Schema: public; Owner: student
--

COPY public.hotels (id, name, inn, director, owner, address, total_rooms_count) FROM stdin;
1	Гранд Отель	7701234567	Иванов И.И.	Петров П.П.	г. Москва, ул. Ленина, д. 1	4
2	Хостел Уют	7709876543	Сидорова А.А.	Сидорова А.А.	г. Санкт-Петербург, Невский пр., д. 20	3
\.


--
-- TOC entry 3067 (class 0 OID 65739)
-- Dependencies: 203
-- Data for Name: positions; Type: TABLE DATA; Schema: public; Owner: student
--

COPY public.positions (id, name, salary_base) FROM stdin;
1	Директор	80000.00
2	Администратор	35000.00
3	Горничная	25000.00
4	Охранник	28000.00
5	Шеф-повар	60000.00
\.


--
-- TOC entry 3073 (class 0 OID 65786)
-- Dependencies: 209
-- Data for Name: rooms; Type: TABLE DATA; Schema: public; Owner: student
--

COPY public.rooms (id, hotel_id, room_number, description, capacity, price_per_day, status) FROM stdin;
1	1	101	Люкс с видом на город	2	5000.00	Active
2	1	102	Стандартный двухместный	2	3000.00	Occupied
3	1	103	Одноместный эконом	1	2000.00	Repair
4	1	104	Президентский люкс	4	15000.00	Active
5	2	201	Общая комната (М)	8	500.00	Active
6	2	202	Общая комната (Ж)	8	500.00	Occupied
7	2	203	Семейный номер	3	1200.00	Active
\.


--
-- TOC entry 3071 (class 0 OID 65765)
-- Dependencies: 207
-- Data for Name: staff; Type: TABLE DATA; Schema: public; Owner: student
--

COPY public.staff (id, hotel_id, inn, full_name, position_id, hire_date) FROM stdin;
1	1	123456789011	Смирнова Елена Сергеевна	2	2023-01-15
2	1	123456789012	Козлов Петр Иванович	4	2023-02-01
3	2	123456789013	Васильева Мария Ивановна	3	2023-03-10
\.


--
-- TOC entry 3077 (class 0 OID 65818)
-- Dependencies: 213
-- Data for Name: stays; Type: TABLE DATA; Schema: public; Owner: student
--

COPY public.stays (id, room_id, client_id, check_in_date, check_out_date, deposit) FROM stdin;
1	1	1	2025-12-06 23:55:50.601206	2025-12-11 23:55:50.601206	5000.00
2	6	2	2025-11-26 23:55:50.601206	2025-11-28 23:55:50.601206	1000.00
3	2	3	2025-12-14 23:55:50.601206	\N	3000.00
4	6	4	2025-12-15 23:55:50.601206	2025-12-21 23:55:50.601206	500.00
\.


--
-- TOC entry 3092 (class 0 OID 0)
-- Dependencies: 214
-- Name: bookings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: student
--

SELECT pg_catalog.setval('public.bookings_id_seq', 2, true);


--
-- TOC entry 3093 (class 0 OID 0)
-- Dependencies: 210
-- Name: clients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: student
--

SELECT pg_catalog.setval('public.clients_id_seq', 5, true);


--
-- TOC entry 3094 (class 0 OID 0)
-- Dependencies: 204
-- Name: hotels_id_seq; Type: SEQUENCE SET; Schema: public; Owner: student
--

SELECT pg_catalog.setval('public.hotels_id_seq', 6, true);


--
-- TOC entry 3095 (class 0 OID 0)
-- Dependencies: 202
-- Name: positions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: student
--

SELECT pg_catalog.setval('public.positions_id_seq', 5, true);


--
-- TOC entry 3096 (class 0 OID 0)
-- Dependencies: 208
-- Name: rooms_id_seq; Type: SEQUENCE SET; Schema: public; Owner: student
--

SELECT pg_catalog.setval('public.rooms_id_seq', 10, true);


--
-- TOC entry 3097 (class 0 OID 0)
-- Dependencies: 206
-- Name: staff_id_seq; Type: SEQUENCE SET; Schema: public; Owner: student
--

SELECT pg_catalog.setval('public.staff_id_seq', 4, true);


--
-- TOC entry 3098 (class 0 OID 0)
-- Dependencies: 212
-- Name: stays_id_seq; Type: SEQUENCE SET; Schema: public; Owner: student
--

SELECT pg_catalog.setval('public.stays_id_seq', 4, true);


--
-- TOC entry 2928 (class 2606 OID 65845)
-- Name: bookings bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_pkey PRIMARY KEY (id);


--
-- TOC entry 2921 (class 2606 OID 65815)
-- Name: clients clients_passport_data_key; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_passport_data_key UNIQUE (passport_data);


--
-- TOC entry 2923 (class 2606 OID 65813)
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (id);


--
-- TOC entry 2907 (class 2606 OID 65762)
-- Name: hotels hotels_inn_key; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.hotels
    ADD CONSTRAINT hotels_inn_key UNIQUE (inn);


--
-- TOC entry 2909 (class 2606 OID 65760)
-- Name: hotels hotels_pkey; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.hotels
    ADD CONSTRAINT hotels_pkey PRIMARY KEY (id);


--
-- TOC entry 2903 (class 2606 OID 65748)
-- Name: positions positions_name_key; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.positions
    ADD CONSTRAINT positions_name_key UNIQUE (name);


--
-- TOC entry 2905 (class 2606 OID 65746)
-- Name: positions positions_pkey; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.positions
    ADD CONSTRAINT positions_pkey PRIMARY KEY (id);


--
-- TOC entry 2917 (class 2606 OID 65798)
-- Name: rooms rooms_pkey; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.rooms
    ADD CONSTRAINT rooms_pkey PRIMARY KEY (id);


--
-- TOC entry 2912 (class 2606 OID 65771)
-- Name: staff staff_pkey; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT staff_pkey PRIMARY KEY (id);


--
-- TOC entry 2926 (class 2606 OID 65826)
-- Name: stays stays_pkey; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.stays
    ADD CONSTRAINT stays_pkey PRIMARY KEY (id);


--
-- TOC entry 2919 (class 2606 OID 65800)
-- Name: rooms uq_room_number_hotel; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.rooms
    ADD CONSTRAINT uq_room_number_hotel UNIQUE (hotel_id, room_number);


--
-- TOC entry 2914 (class 2606 OID 65773)
-- Name: staff uq_staff_inn_hotel; Type: CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT uq_staff_inn_hotel UNIQUE (inn, hotel_id);


--
-- TOC entry 2915 (class 1259 OID 65857)
-- Name: idx_rooms_price; Type: INDEX; Schema: public; Owner: student
--

CREATE INDEX idx_rooms_price ON public.rooms USING btree (price_per_day);


--
-- TOC entry 2910 (class 1259 OID 65856)
-- Name: idx_staff_fullname; Type: INDEX; Schema: public; Owner: student
--

CREATE INDEX idx_staff_fullname ON public.staff USING btree (full_name);


--
-- TOC entry 2924 (class 1259 OID 65858)
-- Name: idx_stays_dates; Type: INDEX; Schema: public; Owner: student
--

CREATE INDEX idx_stays_dates ON public.stays USING btree (check_in_date, check_out_date);


--
-- TOC entry 2936 (class 2620 OID 65873)
-- Name: rooms trg_update_room_count; Type: TRIGGER; Schema: public; Owner: student
--

CREATE TRIGGER trg_update_room_count AFTER INSERT OR DELETE ON public.rooms FOR EACH ROW EXECUTE FUNCTION public.update_room_count();


--
-- TOC entry 2935 (class 2606 OID 65851)
-- Name: bookings bookings_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id) ON DELETE CASCADE;


--
-- TOC entry 2934 (class 2606 OID 65846)
-- Name: bookings bookings_room_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_room_id_fkey FOREIGN KEY (room_id) REFERENCES public.rooms(id) ON DELETE CASCADE;


--
-- TOC entry 2931 (class 2606 OID 65801)
-- Name: rooms rooms_hotel_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.rooms
    ADD CONSTRAINT rooms_hotel_id_fkey FOREIGN KEY (hotel_id) REFERENCES public.hotels(id) ON DELETE CASCADE;


--
-- TOC entry 2929 (class 2606 OID 65774)
-- Name: staff staff_hotel_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT staff_hotel_id_fkey FOREIGN KEY (hotel_id) REFERENCES public.hotels(id) ON DELETE CASCADE;


--
-- TOC entry 2930 (class 2606 OID 65779)
-- Name: staff staff_position_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT staff_position_id_fkey FOREIGN KEY (position_id) REFERENCES public.positions(id) ON DELETE SET NULL;


--
-- TOC entry 2933 (class 2606 OID 65832)
-- Name: stays stays_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.stays
    ADD CONSTRAINT stays_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id) ON DELETE CASCADE;


--
-- TOC entry 2932 (class 2606 OID 65827)
-- Name: stays stays_room_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: student
--

ALTER TABLE ONLY public.stays
    ADD CONSTRAINT stays_room_id_fkey FOREIGN KEY (room_id) REFERENCES public.rooms(id) ON DELETE CASCADE;


-- Completed on 2025-12-17 13:10:57 MSK

--
-- PostgreSQL database dump complete
--

