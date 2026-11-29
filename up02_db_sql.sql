--
-- PostgreSQL database dump
--

\restrict ryyXOLcqVNB16UEV1ZUUF36xSHI409HbFKYu8ZPsGcZRcVktAmKk3DoFcbiC1p7

-- Dumped from database version 18.6 (Debian 18.6-1.pgdg13+2)
-- Dumped by pg_dump version 18.6

-- Started on 2026-11-29 22:26:51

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
-- TOC entry 220 (class 1259 OID 1228807)
-- Name: categories_product; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.categories_product (
    name text,
    id integer NOT NULL
);


ALTER TABLE public.categories_product OWNER TO hedqi_up02;

--
-- TOC entry 219 (class 1259 OID 1228806)
-- Name: categories_product_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.categories_product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_product_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3583 (class 0 OID 0)
-- Dependencies: 219
-- Name: categories_product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.categories_product_id_seq OWNED BY public.categories_product.id;


--
-- TOC entry 222 (class 1259 OID 1228815)
-- Name: cities; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.cities (
    name text,
    id integer NOT NULL
);


ALTER TABLE public.cities OWNER TO hedqi_up02;

--
-- TOC entry 221 (class 1259 OID 1228814)
-- Name: cities_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.cities_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cities_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3584 (class 0 OID 0)
-- Dependencies: 221
-- Name: cities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.cities_id_seq OWNED BY public.cities.id;


--
-- TOC entry 224 (class 1259 OID 1228823)
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.manufacturers (
    name text,
    id integer NOT NULL
);


ALTER TABLE public.manufacturers OWNER TO hedqi_up02;

--
-- TOC entry 223 (class 1259 OID 1228822)
-- Name: manufacturers_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.manufacturers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.manufacturers_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3585 (class 0 OID 0)
-- Dependencies: 223
-- Name: manufacturers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.manufacturers_id_seq OWNED BY public.manufacturers.id;


--
-- TOC entry 226 (class 1259 OID 1228831)
-- Name: orders; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.orders (
    date_order date,
    date_delivery date,
    id_pickup_point integer,
    id_user integer,
    id_for_get integer,
    id_status_order integer,
    id integer NOT NULL
);


ALTER TABLE public.orders OWNER TO hedqi_up02;

--
-- TOC entry 225 (class 1259 OID 1228830)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3586 (class 0 OID 0)
-- Dependencies: 225
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 228 (class 1259 OID 1228839)
-- Name: pickup_points; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.pickup_points (
    postal_code integer,
    id_street integer,
    house_number integer,
    id integer NOT NULL
);


ALTER TABLE public.pickup_points OWNER TO hedqi_up02;

--
-- TOC entry 227 (class 1259 OID 1228838)
-- Name: pickup_points_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.pickup_points_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pickup_points_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3587 (class 0 OID 0)
-- Dependencies: 227
-- Name: pickup_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.pickup_points_id_seq OWNED BY public.pickup_points.id;


--
-- TOC entry 229 (class 1259 OID 1228844)
-- Name: product_suppliers; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.product_suppliers (
    id_product integer NOT NULL,
    id_supplier integer NOT NULL
);


ALTER TABLE public.product_suppliers OWNER TO hedqi_up02;

--
-- TOC entry 231 (class 1259 OID 1228848)
-- Name: products; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.products (
    article text,
    name text,
    id_unitofmeasurement integer,
    price numeric(10,2),
    id_manufacturer integer,
    id_category integer,
    discount numeric(10,2),
    quantity_in_stock integer,
    description text,
    image text,
    id integer NOT NULL
);


ALTER TABLE public.products OWNER TO hedqi_up02;

--
-- TOC entry 230 (class 1259 OID 1228847)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3588 (class 0 OID 0)
-- Dependencies: 230
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 232 (class 1259 OID 1228855)
-- Name: products_in_order; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.products_in_order (
    id_order integer NOT NULL,
    id_product integer NOT NULL,
    quantity integer
);


ALTER TABLE public.products_in_order OWNER TO hedqi_up02;

--
-- TOC entry 234 (class 1259 OID 1228859)
-- Name: roles; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.roles (
    name text,
    id integer NOT NULL
);


ALTER TABLE public.roles OWNER TO hedqi_up02;

--
-- TOC entry 233 (class 1259 OID 1228858)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3589 (class 0 OID 0)
-- Dependencies: 233
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 236 (class 1259 OID 1228867)
-- Name: status_orders; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.status_orders (
    name text,
    id integer NOT NULL
);


ALTER TABLE public.status_orders OWNER TO hedqi_up02;

--
-- TOC entry 235 (class 1259 OID 1228866)
-- Name: status_orders_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.status_orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.status_orders_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3590 (class 0 OID 0)
-- Dependencies: 235
-- Name: status_orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.status_orders_id_seq OWNED BY public.status_orders.id;


--
-- TOC entry 238 (class 1259 OID 1228875)
-- Name: streets; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.streets (
    id_city integer,
    name text,
    id integer NOT NULL
);


ALTER TABLE public.streets OWNER TO hedqi_up02;

--
-- TOC entry 237 (class 1259 OID 1228874)
-- Name: streets_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.streets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.streets_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3591 (class 0 OID 0)
-- Dependencies: 237
-- Name: streets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.streets_id_seq OWNED BY public.streets.id;


--
-- TOC entry 240 (class 1259 OID 1228883)
-- Name: suppliers; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.suppliers (
    name text,
    id integer NOT NULL
);


ALTER TABLE public.suppliers OWNER TO hedqi_up02;

--
-- TOC entry 239 (class 1259 OID 1228882)
-- Name: suppliers_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.suppliers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suppliers_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3592 (class 0 OID 0)
-- Dependencies: 239
-- Name: suppliers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.suppliers_id_seq OWNED BY public.suppliers.id;


--
-- TOC entry 242 (class 1259 OID 1228891)
-- Name: units_of_measurement; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.units_of_measurement (
    name text,
    id integer NOT NULL
);


ALTER TABLE public.units_of_measurement OWNER TO hedqi_up02;

--
-- TOC entry 241 (class 1259 OID 1228890)
-- Name: units_of_measurement_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.units_of_measurement_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.units_of_measurement_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3593 (class 0 OID 0)
-- Dependencies: 241
-- Name: units_of_measurement_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.units_of_measurement_id_seq OWNED BY public.units_of_measurement.id;


--
-- TOC entry 244 (class 1259 OID 1228899)
-- Name: users; Type: TABLE; Schema: public; Owner: hedqi_up02
--

CREATE TABLE public.users (
    id_role integer,
    surname text,
    name text,
    patronymic text,
    login text,
    password text,
    id integer NOT NULL
);


ALTER TABLE public.users OWNER TO hedqi_up02;

--
-- TOC entry 243 (class 1259 OID 1228898)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: hedqi_up02
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO hedqi_up02;

--
-- TOC entry 3594 (class 0 OID 0)
-- Dependencies: 243
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: hedqi_up02
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 3352 (class 2604 OID 1228810)
-- Name: categories_product id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.categories_product ALTER COLUMN id SET DEFAULT nextval('public.categories_product_id_seq'::regclass);


--
-- TOC entry 3353 (class 2604 OID 1228818)
-- Name: cities id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.cities ALTER COLUMN id SET DEFAULT nextval('public.cities_id_seq'::regclass);


--
-- TOC entry 3354 (class 2604 OID 1228826)
-- Name: manufacturers id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.manufacturers ALTER COLUMN id SET DEFAULT nextval('public.manufacturers_id_seq'::regclass);


--
-- TOC entry 3355 (class 2604 OID 1228834)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 3356 (class 2604 OID 1228842)
-- Name: pickup_points id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.pickup_points ALTER COLUMN id SET DEFAULT nextval('public.pickup_points_id_seq'::regclass);


--
-- TOC entry 3357 (class 2604 OID 1228851)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 3358 (class 2604 OID 1228862)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 3359 (class 2604 OID 1228870)
-- Name: status_orders id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.status_orders ALTER COLUMN id SET DEFAULT nextval('public.status_orders_id_seq'::regclass);


--
-- TOC entry 3360 (class 2604 OID 1228878)
-- Name: streets id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.streets ALTER COLUMN id SET DEFAULT nextval('public.streets_id_seq'::regclass);


--
-- TOC entry 3361 (class 2604 OID 1228886)
-- Name: suppliers id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN id SET DEFAULT nextval('public.suppliers_id_seq'::regclass);


--
-- TOC entry 3362 (class 2604 OID 1228894)
-- Name: units_of_measurement id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.units_of_measurement ALTER COLUMN id SET DEFAULT nextval('public.units_of_measurement_id_seq'::regclass);


--
-- TOC entry 3363 (class 2604 OID 1228902)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 3553 (class 0 OID 1228807)
-- Dependencies: 220
-- Data for Name: categories_product; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.categories_product (name, id) VALUES ('Художественная литература', 1);
INSERT INTO public.categories_product (name, id) VALUES ('Учебник для вузов', 2);
INSERT INTO public.categories_product (name, id) VALUES ('Хрестоматия', 3);
INSERT INTO public.categories_product (name, id) VALUES ('Учебное пособие', 4);


--
-- TOC entry 3555 (class 0 OID 1228815)
-- Dependencies: 222
-- Data for Name: cities; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.cities (name, id) VALUES ('г. Лесной', 1);


--
-- TOC entry 3557 (class 0 OID 1228823)
-- Dependencies: 224
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.manufacturers (name, id) VALUES ('Яуза', 1);
INSERT INTO public.manufacturers (name, id) VALUES ('Т8 Издательские технологии', 2);
INSERT INTO public.manufacturers (name, id) VALUES ('Прогресс книга', 3);
INSERT INTO public.manufacturers (name, id) VALUES ('Время', 4);
INSERT INTO public.manufacturers (name, id) VALUES ('Лениздат', 5);
INSERT INTO public.manufacturers (name, id) VALUES ('Неолит', 6);
INSERT INTO public.manufacturers (name, id) VALUES ('Амрита-Русь', 7);
INSERT INTO public.manufacturers (name, id) VALUES ('Златоуст', 8);
INSERT INTO public.manufacturers (name, id) VALUES ('Аспект Пресс', 9);
INSERT INTO public.manufacturers (name, id) VALUES ('ВКН', 10);


--
-- TOC entry 3559 (class 0 OID 1228831)
-- Dependencies: 226
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.orders (date_order, date_delivery, id_pickup_point, id_user, id_for_get, id_status_order, id) VALUES ('2024-02-27', '2024-04-20', 1, 10, 901, 1, 1);
INSERT INTO public.orders (date_order, date_delivery, id_pickup_point, id_user, id_for_get, id_status_order, id) VALUES ('2023-09-28', '2024-04-21', 11, 7, 902, 1, 2);
INSERT INTO public.orders (date_order, date_delivery, id_pickup_point, id_user, id_for_get, id_status_order, id) VALUES ('2024-03-21', '2024-04-22', 2, 8, 903, 1, 3);
INSERT INTO public.orders (date_order, date_delivery, id_pickup_point, id_user, id_for_get, id_status_order, id) VALUES ('2024-02-20', '2024-04-23', 11, 9, 904, 1, 4);
INSERT INTO public.orders (date_order, date_delivery, id_pickup_point, id_user, id_for_get, id_status_order, id) VALUES ('2024-03-17', '2024-04-24', 2, 10, 905, 1, 5);
INSERT INTO public.orders (date_order, date_delivery, id_pickup_point, id_user, id_for_get, id_status_order, id) VALUES ('2024-03-01', '2024-04-25', 15, 7, 906, 1, 6);
INSERT INTO public.orders (date_order, date_delivery, id_pickup_point, id_user, id_for_get, id_status_order, id) VALUES ('2024-02-28', '2024-04-26', 3, 8, 907, 1, 7);
INSERT INTO public.orders (date_order, date_delivery, id_pickup_point, id_user, id_for_get, id_status_order, id) VALUES ('2024-03-31', '2024-04-27', 19, 9, 908, 2, 8);
INSERT INTO public.orders (date_order, date_delivery, id_pickup_point, id_user, id_for_get, id_status_order, id) VALUES ('2024-04-02', '2024-04-28', 5, 10, 909, 2, 9);
INSERT INTO public.orders (date_order, date_delivery, id_pickup_point, id_user, id_for_get, id_status_order, id) VALUES ('2024-04-03', '2024-04-29', 19, 10, 910, 2, 10);


--
-- TOC entry 3561 (class 0 OID 1228839)
-- Dependencies: 228
-- Data for Name: pickup_points; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (420151, 1, 32, 1);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (125061, 2, 8, 2);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (630370, 3, 24, 3);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (400562, 4, 32, 4);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (614510, 5, 47, 5);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (410542, 6, 46, 6);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (620839, 7, 8, 7);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (443890, 8, 1, 8);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (603379, 9, 46, 9);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (603721, 10, 41, 10);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (410172, 11, 13, 11);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (614611, 12, 50, 12);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (454311, 13, 19, 13);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (660007, 14, 19, 14);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (603036, 15, 4, 15);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (394060, 16, 43, 16);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (410661, 17, 50, 17);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (625590, 8, 20, 18);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (625683, 18, NULL, 19);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (450983, 19, 26, 20);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (394782, 20, 3, 21);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (603002, 21, 28, 22);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (450558, 22, 30, 23);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (344288, 20, 1, 24);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (614164, 23, 30, 25);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (394242, 8, 43, 26);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (660540, 24, 25, 27);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (125837, 3, 40, 28);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (125703, 25, 49, 29);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (625283, 26, 46, 30);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (614753, 27, 35, 31);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (426030, 5, 44, 32);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (450375, 28, 44, 33);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (625560, 29, 12, 34);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (630201, 19, 17, 35);
INSERT INTO public.pickup_points (postal_code, id_street, house_number, id) VALUES (190949, 30, 26, 36);


--
-- TOC entry 3562 (class 0 OID 1228844)
-- Dependencies: 229
-- Data for Name: product_suppliers; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (1, 1);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (2, 2);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (3, 3);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (4, 4);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (5, 5);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (6, 6);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (7, 7);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (8, 8);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (9, 8);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (10, 9);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (11, 10);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (12, 11);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (13, 12);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (14, 13);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (15, 14);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (15, 15);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (16, 13);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (17, 16);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (17, 17);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (17, 18);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (18, 19);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (19, 20);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (19, 21);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (20, 22);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (20, 23);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (21, 1);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (21, 2);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (21, 3);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (21, 4);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (22, 4);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (22, 5);
INSERT INTO public.product_suppliers (id_product, id_supplier) VALUES (22, 6);


--
-- TOC entry 3564 (class 0 OID 1228848)
-- Dependencies: 231
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('А112Т4', 'Прокляты и убиты', 1, 585.00, 1, 1, 25.00, 6, 'Роман-эпопею Прокляты и убиты Виктора Астафьева по праву считают одним из самых сильных и пронзительных произведений отечественной военной прозы.', '1.jpg', 1);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('G843H5', 'Тайны и загадки отца БраунаТайны и загадки отца Брауна', 1, 193.00, 1, 1, 30.00, 9, 'Гилберт Кит Честертон — признанный классик английской литературы, один из самых ярких писателей первой половины XX века. Классикой стали его романы и многочисленные эссе, однако любовь массового читателя принесли ему рассказы об отце Брауне, тихом, застенчивом священнике, мастерски раскрывающем наиболее запутанные загадки и преступления. ', '2.jpg', 2);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('D325D4', 'Девайс', 1, 1599.00, 2, 1, 5.00, 12, 'Молодой фрилансер Захар Скаро устраивается на очередную подработку. Задача, казалось бы, тривиальная: тестирование нового устройства. Вот только вопрос в том, тестированием какой реальности занимается этот новый Девайс?', '3.jpg', 3);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('S432T5', 'Необыкновенное обыкновенное чудо. Школьные истории', 1, 549.00, 2, 1, 15.00, 15, NULL, '4.jpg', 4);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('F325D4', 'Чук и Гек', 1, 209.00, 2, 1, 18.00, 3, 'В книгу вошли повести и рассказы Аркадия Петровича Гайдара: Чук и Гек, Горячий камень и Сказка о военной тайне, о Мальчише-Кибальчише и его твердом слове', '5.jpg', 5);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('G432G6', 'Информационная безопасность. Национальные стандарты Российской Федерации. 3-е издание. Учебное пособие', 1, 3899.00, 3, 2, 22.00, 3, 'В учебном пособии рассмотрено более 300 действующих открытых документов национальной системы стандартизации Российской Федерации, включая международные и межгосударственные стандарты в области информационной безопасности по состоянию на начало 2023 года.', '6.jpg', 6);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('H542F5', 'Linux. Командная строка. Лучшие практики', 1, 1799.00, 3, 2, 4.00, 5, 'Перейдите на новый уровень работы в Linux! Если вы системный администратор, разработчик программного обеспечения, SRE-инженер или пользователь Linux, книга поможет вам работать быстрее, элегантнее и эффективнее. ', '7.jpg', 7);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('C346F5', 'Квантовые миры и возникновение пространства-времени', 1, 1349.00, 3, 2, 5.00, 4, 'Шон Кэрролл — физик-теоретик и один из самых известных в мире популяризаторов науки — заставляет нас по-новому взглянуть на физику. Столкновение с главной загадкой квантовой механики полностью поменяет наши представления о пространстве и времени.', '8.jpg', 8);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('F256G6', 'Вселенная. Происхождение жизни, смысл нашего существования и огромный космос', 1, 1799.00, 3, 2, 6.00, 2, 'Знаменитый физик Шон Кэрролл в свойственной ему увлекательной манере объясняет принципы, которые лежат в основах научных революций от Дарвина до Эйнштейна, и показывает как невероятные научные открытия последнего столетия изменили наш мир.', NULL, 9);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('J532V5', 'Пушкин. Бродский. Империя и судьба. В 2-х томах (комплект из 2-х книг)', 1, 529.00, 4, 3, 8.00, 6, 'Первая книга двухтомника «Пушкин. Бродский. Империя и судьба» пронизана пушкинской темой. Пушкин — «певец империи и свободы» — присутствует даже там, где он впрямую не упоминается, ибо его судьба, как и судьба других героев книги, органично связана с трагедией великой империи.', '10.jpg', 10);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('G643F4', 'Иосиф Бродский. Избранные эссе (комплект из 6-ти книг)', 1, 4925.00, 5, 3, 2.00, 24, 'Шесть сборников избранных эссе Иосифа Бродского (1940-1996), великого поэта, драматурга, мыслителя, лауреата Нобелевской премии по литературе (1987): «Будущее или далекое прошлое», «Верь своей боли», «Как читать книгу», «О русской литературе», «О тирании», «Путеводитель по переименованному городу». Все тексты представлены на английском языке и в переводе на русский и открывают автора не только как поэта, но как историка, критика, и глубокого и ироничного мыслителя.', '11.jpg', 11);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('J326V5', 'Тысячелетие императорской керамикиv', 1, 2599.00, 5, 3, 5.00, 4, 'Фарфор стал величайшим символом китайской культуры. Это одно из выдающихся изобретений, внесших неоценимый вклад в мировую цивилизацию. ', '12.jpg', 12);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('J632F6', 'Вечные спутники: Портреты из всемирной литературы', 1, 1599.00, 5, 3, 0.00, 6, 'Книга Вечные спутники - это цикл критических очерков о культуре и великих литераторах, сопровождавших жизнь и творчество русского писателя, поэта, литературного критика и общественного деятеля Дмитрия Мережковского (1865–1941). ', '13.jpg', 13);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('G632H6', 'Формирование литературной репутации Н.Г.Чернышевского в ХIX-XXI веках', 1, 1349.00, 6, 3, 2.00, 8, 'Монография Д. А. Щербакова - новаторская. Поэтапно рассмотрены не только многочисленные суждения известных отечественных и зарубежных критиков, литературоведов, философов и политиков, различным образом характеризовавших Н. Г. Чернышевского в связи и вне связи со знаменитым романом Что делать? ', '14.jpg', 14);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('M642E5', 'Теория искусства. Краткий путеводитель', 1, 879.00, 6, 3, 3.00, 2, NULL, '15.jpg', 15);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('G543F5', 'Религиозные верования с древнейших времен до наших дней', 1, 879.00, 7, 3, 4.00, 6, 'Настоящее издание представляет собой сборник переводов лекций по истории дохристианских и нехристианских религий, прочитанных в Лондоне в период с 1888 по 1891 гг. авторитетными исследователями данного раздела религиоведения. ', '16.jpg', 16);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('B653G6', 'Русский язык: Первые шаги. Часть 3. Учебное пособие', 1, 2699.00, 8, 4, 8.00, 9, 'Пособие является завершающей частью учебного комплекса. Третья часть содержит 10 уроков (21-30, последний-повторительный). Усвоение лексико-грамматического материала рассчитано примерно на 200-240 часов аудиторных занятий. ', '17.jpg', 17);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('J735J7', 'Синтетический образ индивидуального психического мира', 1, 1099.00, 8, 3, 9.00, 4, 'Психика подобна определенным объектам, это фиксируют сами люди в языке и искусстве. В данном исследовании рассматриваются в этом плане образы сосуда, воронки, дерева и крепости.', '18.jpg', 18);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('H436H7', 'Английский язык в спорте: Учебное пособие', 1, 1999.00, 9, 4, 2.00, 0, 'Учебное пособие подготовлено для слушателей, изу чающих английский язык как язык специальности', '19.jpg', 19);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('H475R5', 'Лексика и грамматика современного китайского языка (к тому II учебника «Новый практический курс китайского языка» под редакцией Лю Сюня): учебное пособие', 1, 608.00, 10, 4, 25.00, 12, 'Пособие выступает дополнением ко второму тому учебника «Новый практический курс китайского языка» (под редакцией Лю Сюня).', '20.jpg', 20);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('фвфывф', 'вфывыф', 1, 5999.00, 3, 2, 25.00, 5, 'вфывыфвыф', '9585dcc9-52a8-4571-a8b2-78b725322032.jpg', 21);
INSERT INTO public.products (article, name, id_unitofmeasurement, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('фвфывф', 'тест', 1, 1234.00, 3, 2, 5.00, 5, 'тест', 'ded00e2c-e35a-4709-b8a3-b9f675f91b97.jpg', 22);


--
-- TOC entry 3565 (class 0 OID 1228855)
-- Dependencies: 232
-- Data for Name: products_in_order; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (1, 1, 2);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (1, 2, 2);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (2, 2, 1);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (2, 1, 1);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (3, 3, 10);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (3, 4, 10);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (4, 5, 5);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (4, 3, 4);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (5, 6, 20);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (5, 7, 20);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (6, 1, 2);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (6, 2, 2);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (7, 8, 3);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (7, 9, 3);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (8, 5, 1);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (8, 6, 1);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (9, 10, 5);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (9, 9, 1);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (10, 9, 5);
INSERT INTO public.products_in_order (id_order, id_product, quantity) VALUES (10, 10, 5);


--
-- TOC entry 3567 (class 0 OID 1228859)
-- Dependencies: 234
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.roles (name, id) VALUES ('Администратор', 1);
INSERT INTO public.roles (name, id) VALUES ('Менеджер', 2);
INSERT INTO public.roles (name, id) VALUES ('Авторизированный клиент', 3);


--
-- TOC entry 3569 (class 0 OID 1228867)
-- Dependencies: 236
-- Data for Name: status_orders; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.status_orders (name, id) VALUES ('Завершен', 1);
INSERT INTO public.status_orders (name, id) VALUES ('Новый', 2);


--
-- TOC entry 3571 (class 0 OID 1228875)
-- Dependencies: 238
-- Data for Name: streets; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Вишневая', 1);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Подгорная', 2);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Шоссейная', 3);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Зеленая', 4);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Маяковского', 5);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Светлая', 6);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Цветочная', 7);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Коммунистическая', 8);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Спортивная', 9);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Гоголя', 10);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Северная', 11);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Молодежная', 12);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Новая', 13);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Октябрьская', 14);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Садовая', 15);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Фрунзе', 16);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Школьная', 17);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. 8 Марта', 18);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Комсомольская', 19);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Чехова', 20);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Дзержинского', 21);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Набережная', 22);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Степная', 23);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Солнечная', 24);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Партизанская', 25);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Победы', 26);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Полевая', 27);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Клубная', 28);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Некрасова', 29);
INSERT INTO public.streets (id_city, name, id) VALUES (1, 'ул. Мичурина', 30);


--
-- TOC entry 3573 (class 0 OID 1228883)
-- Dependencies: 240
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.suppliers (name, id) VALUES ('Виктор Астафьев', 1);
INSERT INTO public.suppliers (name, id) VALUES ('Гилберт Кит Честертон', 2);
INSERT INTO public.suppliers (name, id) VALUES ('Кирилл Каланджи', 3);
INSERT INTO public.suppliers (name, id) VALUES ('Людмила Улицкая', 4);
INSERT INTO public.suppliers (name, id) VALUES ('Аркадий Гайдар', 5);
INSERT INTO public.suppliers (name, id) VALUES ('Юрий Родичев', 6);
INSERT INTO public.suppliers (name, id) VALUES ('Дэниел Джей Барретт', 7);
INSERT INTO public.suppliers (name, id) VALUES ('Шон Кэрролл', 8);
INSERT INTO public.suppliers (name, id) VALUES ('Яков Гордин', 9);
INSERT INTO public.suppliers (name, id) VALUES ('Иосиф Бродский', 10);
INSERT INTO public.suppliers (name, id) VALUES ('Янь Чуннянь', 11);
INSERT INTO public.suppliers (name, id) VALUES ('Дмитрий Мережковский', 12);
INSERT INTO public.suppliers (name, id) VALUES ('Дмитрий Щербаков', 13);
INSERT INTO public.suppliers (name, id) VALUES ('Роджер Осборн', 14);
INSERT INTO public.suppliers (name, id) VALUES ('Дэн Стерджис', 15);
INSERT INTO public.suppliers (name, id) VALUES ('Любовь Беликова', 16);
INSERT INTO public.suppliers (name, id) VALUES ('Инна Ерофеева', 17);
INSERT INTO public.suppliers (name, id) VALUES ('Татьяна Шутова', 18);
INSERT INTO public.suppliers (name, id) VALUES ('Сергей Моргачев', 19);
INSERT INTO public.suppliers (name, id) VALUES ('Екатерина Габарта', 20);
INSERT INTO public.suppliers (name, id) VALUES ('Ирина Игнатьева', 21);
INSERT INTO public.suppliers (name, id) VALUES ('Татьяна Лопаткина', 22);
INSERT INTO public.suppliers (name, id) VALUES ('Софья Маннапова', 23);


--
-- TOC entry 3575 (class 0 OID 1228891)
-- Dependencies: 242
-- Data for Name: units_of_measurement; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.units_of_measurement (name, id) VALUES ('шт.', 1);


--
-- TOC entry 3577 (class 0 OID 1228899)
-- Dependencies: 244
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: hedqi_up02
--

INSERT INTO public.users (id_role, surname, name, patronymic, login, password, id) VALUES (1, 'Никифорова', 'Анна', 'Семеновна', '94d5ous@gmail.com', 'uzWC67', 1);
INSERT INTO public.users (id_role, surname, name, patronymic, login, password, id) VALUES (1, 'Стелина', 'Евгения', 'Петровна', 'uth4iz@mail.com', '2L6KZG', 2);
INSERT INTO public.users (id_role, surname, name, patronymic, login, password, id) VALUES (1, 'Михайлюк', 'Анна', 'Вячеславовна', '5d4zbu@tutanota.com', 'rwVDh9', 3);
INSERT INTO public.users (id_role, surname, name, patronymic, login, password, id) VALUES (2, 'Ситдикова', 'Елена', 'Анатольевна', 'ptec8ym@yahoo.com', 'LdNyos', 4);
INSERT INTO public.users (id_role, surname, name, patronymic, login, password, id) VALUES (2, 'Ворсин', 'Петр', 'Евгеньевич', '1qz4kw@mail.com', 'gynQMT', 5);
INSERT INTO public.users (id_role, surname, name, patronymic, login, password, id) VALUES (2, 'Старикова', 'Елена', 'Павловна', '4np6se@mail.com', 'AtnDjr', 6);
INSERT INTO public.users (id_role, surname, name, patronymic, login, password, id) VALUES (3, 'Никифорова', 'Весения', 'Николаевна', 'yzls62@outlook.com', 'JlFRCZ', 7);
INSERT INTO public.users (id_role, surname, name, patronymic, login, password, id) VALUES (3, 'Сазонов', 'Руслан', 'Германович', '1diph5e@tutanota.com', '8ntwUp', 8);
INSERT INTO public.users (id_role, surname, name, patronymic, login, password, id) VALUES (3, 'Одинцов', 'Серафим', 'Артёмович', 'tjde7c@yahoo.com', 'YOyhfR', 9);
INSERT INTO public.users (id_role, surname, name, patronymic, login, password, id) VALUES (3, 'Степанов', 'Михаил', 'Артёмович', 'wpmrc3do@tutanota.com', 'RSbvHv', 10);


--
-- TOC entry 3595 (class 0 OID 0)
-- Dependencies: 219
-- Name: categories_product_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.categories_product_id_seq', 1, false);


--
-- TOC entry 3596 (class 0 OID 0)
-- Dependencies: 221
-- Name: cities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.cities_id_seq', 1, false);


--
-- TOC entry 3597 (class 0 OID 0)
-- Dependencies: 223
-- Name: manufacturers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.manufacturers_id_seq', 1, false);


--
-- TOC entry 3598 (class 0 OID 0)
-- Dependencies: 225
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.orders_id_seq', 1, false);


--
-- TOC entry 3599 (class 0 OID 0)
-- Dependencies: 227
-- Name: pickup_points_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.pickup_points_id_seq', 1, false);


--
-- TOC entry 3600 (class 0 OID 0)
-- Dependencies: 230
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.products_id_seq', 20, true);


--
-- TOC entry 3601 (class 0 OID 0)
-- Dependencies: 233
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.roles_id_seq', 1, false);


--
-- TOC entry 3602 (class 0 OID 0)
-- Dependencies: 235
-- Name: status_orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.status_orders_id_seq', 1, false);


--
-- TOC entry 3603 (class 0 OID 0)
-- Dependencies: 237
-- Name: streets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.streets_id_seq', 1, false);


--
-- TOC entry 3604 (class 0 OID 0)
-- Dependencies: 239
-- Name: suppliers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.suppliers_id_seq', 1, false);


--
-- TOC entry 3605 (class 0 OID 0)
-- Dependencies: 241
-- Name: units_of_measurement_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.units_of_measurement_id_seq', 1, false);


--
-- TOC entry 3606 (class 0 OID 0)
-- Dependencies: 243
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: hedqi_up02
--

SELECT pg_catalog.setval('public.users_id_seq', 1, false);


--
-- TOC entry 3365 (class 2606 OID 1228909)
-- Name: categories_product categories_product_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.categories_product
    ADD CONSTRAINT categories_product_pk PRIMARY KEY (id);


--
-- TOC entry 3367 (class 2606 OID 1228911)
-- Name: cities cities_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.cities
    ADD CONSTRAINT cities_pk PRIMARY KEY (id);


--
-- TOC entry 3369 (class 2606 OID 1228913)
-- Name: manufacturers manufacturers_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pk PRIMARY KEY (id);


--
-- TOC entry 3371 (class 2606 OID 1228915)
-- Name: orders orders_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pk PRIMARY KEY (id);


--
-- TOC entry 3373 (class 2606 OID 1228917)
-- Name: pickup_points pickup_points_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pickup_points_pk PRIMARY KEY (id);


--
-- TOC entry 3375 (class 2606 OID 1228921)
-- Name: product_suppliers product_suppliers_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.product_suppliers
    ADD CONSTRAINT product_suppliers_pk PRIMARY KEY (id_product, id_supplier);


--
-- TOC entry 3379 (class 2606 OID 1228927)
-- Name: products_in_order products_in_order_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.products_in_order
    ADD CONSTRAINT products_in_order_pk PRIMARY KEY (id_product, id_order);


--
-- TOC entry 3377 (class 2606 OID 1228923)
-- Name: products products_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pk PRIMARY KEY (id);


--
-- TOC entry 3381 (class 2606 OID 1228929)
-- Name: roles roles_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pk PRIMARY KEY (id);


--
-- TOC entry 3383 (class 2606 OID 1228931)
-- Name: status_orders status_orders_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.status_orders
    ADD CONSTRAINT status_orders_pk PRIMARY KEY (id);


--
-- TOC entry 3385 (class 2606 OID 1228933)
-- Name: streets streets_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.streets
    ADD CONSTRAINT streets_pk PRIMARY KEY (id);


--
-- TOC entry 3387 (class 2606 OID 1228935)
-- Name: suppliers suppliers_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pk PRIMARY KEY (id);


--
-- TOC entry 3389 (class 2606 OID 1228937)
-- Name: units_of_measurement units_of_measurement_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.units_of_measurement
    ADD CONSTRAINT units_of_measurement_pk PRIMARY KEY (id);


--
-- TOC entry 3391 (class 2606 OID 1228939)
-- Name: users users_pk; Type: CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pk PRIMARY KEY (id);


--
-- TOC entry 3392 (class 2606 OID 1228940)
-- Name: orders orders_pickup_points_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pickup_points_id_fk FOREIGN KEY (id_pickup_point) REFERENCES public.pickup_points(id);


--
-- TOC entry 3393 (class 2606 OID 1228950)
-- Name: orders orders_status_orders_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_status_orders_id_fk FOREIGN KEY (id_status_order) REFERENCES public.status_orders(id);


--
-- TOC entry 3394 (class 2606 OID 1228945)
-- Name: orders orders_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_users_id_fk FOREIGN KEY (id_user) REFERENCES public.users(id);


--
-- TOC entry 3395 (class 2606 OID 1228980)
-- Name: pickup_points pickup_points_streets_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pickup_points_streets_id_fk FOREIGN KEY (id_street) REFERENCES public.streets(id);


--
-- TOC entry 3396 (class 2606 OID 1228990)
-- Name: product_suppliers product_suppliers_products_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.product_suppliers
    ADD CONSTRAINT product_suppliers_products_id_fk FOREIGN KEY (id_product) REFERENCES public.products(id);


--
-- TOC entry 3397 (class 2606 OID 1228985)
-- Name: product_suppliers product_suppliers_suppliers_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.product_suppliers
    ADD CONSTRAINT product_suppliers_suppliers_id_fk FOREIGN KEY (id_supplier) REFERENCES public.suppliers(id);


--
-- TOC entry 3398 (class 2606 OID 1228960)
-- Name: products products_categories_product_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_categories_product_id_fk FOREIGN KEY (id_category) REFERENCES public.categories_product(id);


--
-- TOC entry 3401 (class 2606 OID 1228995)
-- Name: products_in_order products_in_order_orders_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.products_in_order
    ADD CONSTRAINT products_in_order_orders_id_fk FOREIGN KEY (id_order) REFERENCES public.orders(id);


--
-- TOC entry 3402 (class 2606 OID 1229000)
-- Name: products_in_order products_in_order_products_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.products_in_order
    ADD CONSTRAINT products_in_order_products_id_fk FOREIGN KEY (id_product) REFERENCES public.products(id);


--
-- TOC entry 3399 (class 2606 OID 1228965)
-- Name: products products_manufacturers_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_manufacturers_id_fk FOREIGN KEY (id_manufacturer) REFERENCES public.manufacturers(id);


--
-- TOC entry 3400 (class 2606 OID 1228955)
-- Name: products products_units_of_measurement_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_units_of_measurement_id_fk FOREIGN KEY (id_unitofmeasurement) REFERENCES public.units_of_measurement(id);


--
-- TOC entry 3403 (class 2606 OID 1228970)
-- Name: streets streets_cities_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.streets
    ADD CONSTRAINT streets_cities_id_fk FOREIGN KEY (id_city) REFERENCES public.cities(id);


--
-- TOC entry 3404 (class 2606 OID 1228975)
-- Name: users users_roles_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: hedqi_up02
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_roles_id_fk FOREIGN KEY (id_role) REFERENCES public.roles(id);


-- Completed on 2026-11-29 22:26:52

--
-- PostgreSQL database dump complete
--

\unrestrict ryyXOLcqVNB16UEV1ZUUF36xSHI409HbFKYu8ZPsGcZRcVktAmKk3DoFcbiC1p7

