CREATE TABLE clinics (
    cid TEXT PRIMARY KEY,
    clinic_name TEXT,
    city TEXT,
    state TEXT,
    country TEXT
);

CREATE TABLE customer (
    uid TEXT PRIMARY KEY,
    name TEXT,
    mobile TEXT
);

CREATE TABLE clinic_sales (
    oid TEXT PRIMARY KEY,
    uid TEXT,
    cid TEXT,
    amount INTEGER,
    datetime TEXT,
    sales_channel TEXT
);

CREATE TABLE expenses (
    eid TEXT PRIMARY KEY,
    cid TEXT,
    description TEXT,
    amount INTEGER,
    datetime TEXT
);


INSERT INTO clinics VALUES
('c1','ABC Clinic','Hyderabad','Telangana','India'),
('c2','XYZ Clinic','Mumbai','Maharashtra','India');

INSERT INTO customer VALUES
('u1','John Doe','9876543210'),
('u2','Jane Smith','9876543211');

INSERT INTO clinic_sales VALUES
('o1','u1','c1',1000,'2021-01-10','online'),
('o2','u2','c1',2000,'2021-01-15','offline'),
('o3','u1','c2',1500,'2021-02-10','online');

INSERT INTO expenses VALUES
('e1','c1','rent',500,'2021-01-05'),
('e2','c1','salary',700,'2021-01-20'),
('e3','c2','rent',800,'2021-02-05');