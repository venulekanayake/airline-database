---CREATING
CREATE DATABASE airline



--- CREATING COUNTRY TABLE

CREATE TABLE country
(	country_code CHAR(4) PRIMARY KEY,
	country_name VARCHAR(50) NOT NULL
);


INSERT INTO country
VALUES  ('SL','Sri Lanka'),
		('AUS','Australia'),
		('NZ','New Zealand'),
		('USA','United States of America'),
		('CAN','Canada'),
		('MX','Mexico'),
		('COL','Colombia'),
		('GER','Germany'),
		('UK','United Kingdom'),
		('JP','Japan');



---CREATING MODEL TABLE
CREATE TABLE model
(	model_number VARCHAR(10) PRIMARY KEY,
	manufacturer_name VARCHAR(30) NOT NULL,
	model_range INT NOT NULL,
	cruise_speed INT NOT NULL
);

INSERT INTO model
VALUES  ('707','BOEING',15000,1000),
		('777','BOEING',14000,900),
		('747','BOEING',16000,700),
		('A380','AIRBUS',18000,1200),
		('A340','AIRBUS',12000,800),
		('A220','AIRBUS',18000,1200),
		('E175','EMBRAER',11000,700),
		('737','BOEING',14000,700),
		('A370','AIRBUS',10000,950);



---CREATING AIRPORT TABLE
--DROP TABLE airport
CREATE TABLE airport
(	airport_code CHAR(4) PRIMARY KEY,
	airport_name VARCHAR(30) NOT NULL,
	contact_number CHAR(15) NOT NULL,
	longitude_latitude VARCHAR(50) NOT NULL,
	country_code CHAR(4) NOT NULL FOREIGN KEY REFERENCES country(country_code) --Foreign Key
);

INSERT INTO airport
VALUES	('SYD','SYDNEY','1234567897','33.8688° S 151.2093° E','AUS'),
		('PER','PERTH','546540568','45.65688° S 15.2093° E','AUS'),
		('LAX','LOS ANGELES','7891232','25.8158° S 151.2093° E','USA'),
		('CMB','COLOMBO','0817575700','7.2906° N 80.6337° E','SL'),
		('HRI','MATTALA','066785632','76.2906° N 8.6337° E','SL'),
		('WLG','WELLINGTON','6542310285','15.2986° N 35.6237° E','NZ'),
		('NRT','NARITA','7891523','88.2984° N 3.6237° E','JP'),
		('LHR','HEATHROW','891537121','69.6969° N 5.6515° E','UK');



---CREATING PLANE TABLE
CREATE TABLE plane
(	registration_number CHAR(7) PRIMARY KEY,
	built_year CHAR(4) NOT NULL,
	first_class_capacity VARCHAR(5) NOT NULL,
	economy_class_capacity VARCHAR(5) NOT NULL,
	model_number VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES model(model_number) --Foreign Key
);

INSERT INTO plane
VALUES  ('AAA111','2004',80,350,'707'),
		('AAA112','1995',20,200,'777'),
		('AAA113','2000',20,300,'747'),
		('AAB114','2015',100,450,'A380'),
		('AAB115','2011',75,225,'A340'),
		('AAB116','2009',88,122,'A220'),
		('AAB117','2007',100,450,'A340'),
		('AAB118','2000',155,228,'A220'),
		('AAB119','2015',50,350,'E175'),
		('AAB121','2015',20,390,'A380');



---CREATING PILOT TABLE
CREATE TABLE pilot
(	pilot_id INT IDENTITY(1001,1) CONSTRAINT pilot_id PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	date_of_birth DATE NOT NULL,
	no_of_hours_flown CHAR(8) NOT NULL
);

INSERT INTO pilot(first_name,last_name,date_of_birth,no_of_hours_flown)
VALUES  ('Shahir','Namiz','2000-05-05',120),
		('Umayanga','Morathenna','1995-08-13',220),
		('Sanka','Peiris','1962-12-09',1812),
		('Malitha','Gunawardena','1977-02-08',650),
		('Pruthuvi','Praveen','1985-06-30',550),
		('Bimsara','Ratnayake','1977-11-20',1235),
		('Aathiq','Moondu','2000-08-08',90),
		('Methsara','Liyanaarachchi','1985-08-02',475),
		('Siriyalatha','Manike','1959-06-05',2121),
		('Latha','Mangeshkar','1961-01-01',1112);



---CREATING QUALIFICATION TABLE
CREATE TABLE qualification
(    model_number VARCHAR(10) NOT NULL FOREIGN KEY REFERENCES model(model_number),
    pilot_id INT NOT NULL FOREIGN KEY REFERENCES pilot(pilot_id)
);

INSERT INTO qualification
VALUES  ('707',1001),
		('707',1005),
		('777',1001),
		('A220',1002),
		('A380',1002),
		('A340',1008),
		('747',1003),
		('737',1007),
		('747',1010),
		('A370',1004),
		('E175',1009),
		('A220',1001)



---CREATING FLIGHT TABLE
CREATE TABLE flight
(	flight_number CHAR(5) PRIMARY KEY,
	distance_between_airports INT NOT NULL,
	arrival_airport_code CHAR(4) NOT NULL FOREIGN KEY REFERENCES airport(airport_code),---Foreign Key
	departure_airport_code CHAR(4) NOT NULL FOREIGN KEY REFERENCES airport(airport_code) ---Foreign Key
);

INSERT INTO flight
VALUES ('FN001',8501,'PER','SYD'),
	   ('FN002',16000,'PER','CMB'),
	   ('FN003',32000,'HRI','SYD'),
	   ('FN004',12500,'PER','CMB'),
	   ('FN005',9820,'LHR','SYD'),
	   ('FN006',15000,'LAX','SYD'),
	   ('FN007',11000,'PER','NRT'),
	   ('FN008',18501,'SYD','WLG'),
	   ('FN009',6000,'SYD','PER'),
	   ('FN010',13500,'CMB','SYD')



---CREATING ATTENDANT TABLE
CREATE TABLE attendant
(	attendant_id INT IDENTITY(101,1) CONSTRAINT attendant_id PRIMARY KEY,
	first_name VARCHAR(30) NOT NULL,
	last_name VARCHAR(30) NOT NULL,
	date_of_birth DATE NOT NULL,
	hire_date DATE NOT NULL,
	mentor_id INT NULL FOREIGN KEY REFERENCES attendant(attendant_id)--Foreign Key
);

INSERT INTO attendant(first_name,last_name,date_of_birth,hire_date,mentor_id)
VALUES  ('Tharindu','Samarakoon','1980-10-12','2000-01-25',NULL),
		('Hiranya','Ratnayake','1984-02-02','2004-05-13',NULL),
		('Isuru','Adhikari','1890-03-30','2009-04-05',NULL),
		('Mia','Kalinga','1989-06-09','2010-02-22',NULL),
		('Johnny','Siyambalapitiya','1995-08-02','2014-02-15',104),
		('Dani','Dharmasena','1999-05-17','2019-09-25',101),
		('Sunny','Liyanage','1997-05-13','2018-10-01',103),
		('Fedrik','Silva','1998-06-22','2018-11-06',103),
		('Bimsara','Kapukotuwa','2000-12-02','2020-12-23',102)
		



---CREATING FLIGHT_INSATANCE TABLE
CREATE TABLE flight_instance
(	flight_instance_id INT IDENTITY(10,1) CONSTRAINT flight_instance_id PRIMARY KEY,
	arrival_date_time SMALLDATETIME NOT NULL,
	departure_date_time SMALLDATETIME NOT NULL,
	registration_number CHAR(7) FOREIGN KEY REFERENCES plane(registration_number),---Foreign Key
	flight_number CHAR(5) FOREIGN KEY REFERENCES flight(flight_number),---Foreign Key
	pilot_id INT NOT NULL FOREIGN KEY REFERENCES pilot(pilot_id),---Foreign Key
	co_pilot_id INT NOT NULL FOREIGN KEY REFERENCES pilot(pilot_id),---Foreign Key
	flight_service_manager_id INT FOREIGN KEY REFERENCES attendant(attendant_id)---Foreign Key
);	

INSERT INTO	flight_instance(arrival_date_time,departure_date_time,registration_number,flight_number,pilot_id,co_pilot_id,flight_service_manager_id)
VALUES ('2021-01-12 08:45:00','2021-01-12 12:25:00','AAB114','FN001',1002,1010,103),
	   ('2021-01-15 03:33:00','2021-01-15 10:15:00','AAB115','FN002',1008,1001,102),
	   ('2021-02-20 09:00:00','2021-02-20 14:05:00','AAA111','FN003',1005,1004,104),
	   ('2021-02-23 01:55:00','2021-02-24 23:10:00','AAA113','FN004',1003,1009,101),
	   ('2021-03-03 08:18:00','2021-03-03 05:42:00','AAA111','FN005',1001,1010,102),
	   ('2021-04-07 17:47:00','2021-04-07 13:50:00','AAB118','FN006',1006,1003,104),
	   ('2021-04-11 04:35:00','2021-04-11 07:15:00','AAB114','FN007',1002,1005,103),
	   ('2021-05-10 09:20:00','2021-05-10 07:02:00','AAB119','FN008',1009,1006,101),
	   ('2021-05-08 11:30:00','2021-05-08 09:50:00','AAB114','FN009',1002,1005,103),
	   ('2021-05-12 14:30:00','2021-05-12 19:50:00','AAB116','FN010',1002,1008,102)




---CREATING CABIN CREW TABLE
CREATE TABLE cabin_crew
(	flight_instance_id INT FOREIGN KEY REFERENCES flight_instance(flight_instance_id),
	attendant_id INT FOREIGN KEY REFERENCES attendant(attendant_id)
);

INSERT INTO cabin_crew
VALUES (10,105),
	   (10,108),
	   (10,106),
	   (11,107),
	   (11,104),
	   (11,106),
	   (12,102),
	   (12,105),
	   (12,101),
	   (13,103),
	   (13,104),
	   (13,108),
	   (14,101),
	   (14,104),
	   (14,106),
	   (15,108),
	   (15,106),
	   (15,105),
	   (16,102),
	   (16,107),
	   (16,101),
	   (17,109),
	   (17,107),
	   (17,106),
	   (17,105),
	   (18,106),
	   (18,109),
	   (18,108),
	   (19,106),
	   (19,107),
	   (19,104)