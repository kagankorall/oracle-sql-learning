# Data Manipulation Language (DML)

```sql
INSERT INTO table_name VALUES (val1, val2, val3,...)

INSERT INTO table_name(col1, col2,...) VALUES (val1, val2, val3,...)
```

Keywords in hierarchical functions:

Start with, Connect by, Prior, Sys_connect_by_path, connect_by_root, levet

```sql
INSERT INTO REGIONS VALUES(1,'Europe');
ALTER TABLE REGIONS ADD POPULATE NUMBER(15);

INSERT INTO REGIONS(REGION_ID, REGION_NAME) VALUES(2,'Asia');

INSERT INTO COUNTRIES (COUNTRY_ID, COUNTRY_NAME, REGION_ID) VALUES('TR','Türkiye',1);
INSERT INTO COUNTRIES (COUNTRY_ID, COUNTRY_NAME, REGION_ID) VALUES('KK','KKTC',1);
INSERT INTO COUNTRIES (COUNTRY_ID, COUNTRY_NAME, REGION_ID) VALUES('IT','Italy',1);

DELETE FROM COUNTRIES;

DELETE FROM REGIONS;

COMMIT;

REM ***************************insert data into the REGIONS table

Prompt ******  Populating REGIONS table ....

INSERT INTO REGIONS(REGION_ID, REGION_NAME)  VALUES(1, 'Europe');

INSERT INTO REGIONS(REGION_ID, REGION_NAME)  VALUES(2, 'Americas');

INSERT INTO REGIONS(REGION_ID, REGION_NAME)  VALUES(3, 'Asia');

INSERT INTO REGIONS(REGION_ID, REGION_NAME)  VALUES(4, 'Middle East and Africa');

INSERT INTO REGIONS(REGION_ID, REGION_NAME)  VALUES(5, 'Australia');

REM ***************************insert data into the COUNTRIES table

Prompt ******  Populating COUNTIRES table ....

INSERT INTO countries VALUES('TR', 'Türkiye', 1);

INSERT INTO countries VALUES('KK', 'KKTC', 1);

INSERT INTO countries VALUES('IT', 'Italy', 1);

INSERT INTO countries VALUES('JP', 'Japan', 3);

INSERT INTO countries VALUES('US', 'United States of America', 2);

INSERT INTO countries VALUES('CA', 'Canada', 2);

INSERT INTO countries VALUES('CN', 'China', 3);

INSERT INTO countries VALUES('IN', 'India', 3);

INSERT INTO countries VALUES('AU', 'Australia', 3);

INSERT INTO countries VALUES( 'ZW', 'Zimbabwe', 4);

INSERT INTO countries VALUES('SG', 'Singapore', 3);

INSERT INTO countries VALUES( 'UK', 'United Kingdom', 1);

INSERT INTO countries VALUES('FR', 'France', 1);

INSERT INTO countries VALUES('DE', 'Germany', 1);

INSERT INTO countries VALUES('ZM', 'Zambia', 4);

INSERT INTO countries VALUES('EG', 'Egypt', 4);

INSERT INTO countries VALUES('BR', 'Brazil', 2);

INSERT INTO countries VALUES('CH', 'Switzerland', 1);

INSERT INTO countries VALUES('NL', 'Netherlands', 1);

INSERT INTO countries VALUES('MX', 'Mexico', 2);

INSERT INTO countries VALUES( 'KW', 'Kuwait', 4);

INSERT INTO countries VALUES('IL', 'Israel', 4);

INSERT INTO countries VALUES('DK', 'Denmark', 1);

INSERT INTO countries VALUES('ML', 'Malaysia', 3);

INSERT INTO countries VALUES('NG', 'Nigeria', 4);

INSERT INTO countries VALUES('AR', 'Argentina', 2);

INSERT INTO countries VALUES('BE', 'Belgium', 1);

REM ***************************insert data into the LOCATIONS table

Prompt ******  Populating LOCATIONS table ....

INSERT INTO locations VALUES(1000, '1297 Via Cola di Rie', '00989', 'Roma', NULL, 'IT');

INSERT INTO locations VALUES(1100, '93091 Calle della Testa', '10934', 'Venice', NULL, 'IT');

INSERT INTO locations VALUES(1200, '2017 Shinjuku-ku', '1689', 'Tokyo', 'Tokyo Prefecture', 'JP');

INSERT INTO locations VALUES(1300, '9450 Kamiya-cho', '6823', 'Hiroshima', NULL, 'JP');

INSERT INTO locations VALUES(1400, '2014 Jabberwocky Rd', '26192', 'Southlake', 'Texas', 'US');

INSERT INTO locations VALUES(1500, '2011 Interiors Blvd', '99236', 'South San Francisco', 'California', 'US');

INSERT INTO locations VALUES(1600, '2007 Zagora St', '50090', 'South Brunswick', 'New Jersey', 'US');

INSERT INTO locations VALUES(1700, '2004 Charade Rd', '98199', 'Seattle', 'Washington', 'US');

INSERT INTO locations VALUES(1800, '147 Spadina Ave', 'M5V 2L7', 'Toronto', 'Ontario', 'CA');

INSERT INTO locations VALUES(1900, '6092 Boxwood St', 'YSW 9T2', 'Whitehorse', 'Yukon', 'CA');

INSERT INTO locations VALUES(2000, '40-5-12 Laogianggen', '190518', 'Beijing', NULL, 'CN');

INSERT INTO locations VALUES(2100, '1298 Vileparle (E)', '490231', 'Bombay', 'Maharashtra', 'IN');

INSERT INTO locations VALUES(2200, '12-98 Victoria Street', '2901', 'Sydney', 'New South Wales', 'AU');

INSERT INTO locations VALUES(2300, '198 Clementi North', '540198', 'Singapore', NULL, 'SG');

INSERT INTO locations VALUES(2400, '8204 Arthur St', NULL, 'London', NULL, 'UK');

INSERT INTO locations VALUES(2500, 'Magdalen Centre, The Oxford Science Park', 'OX9 9ZB', 'Oxford', 'Oxford', 'UK');

INSERT INTO locations VALUES(2600, '9702 Chester Road', '09629850293', 'Stretford', 'Manchester', 'UK');

INSERT INTO locations VALUES(2700, 'Schwanthalerstr. 7031', '80925', 'Munich', 'Bavaria', 'DE');

INSERT INTO locations VALUES(2800, 'Rua Frei Caneca 1360 ', '01307-002', 'Sao Paulo', 'Sao Paulo', 'BR');

INSERT INTO locations VALUES(2900, '20 Rue des Corps-Saints', '1730', 'Geneva', 'Geneve', 'CH');

INSERT INTO locations VALUES(3000, 'Murtenstrasse 921', '3095', 'Bern', 'BE', 'CH');

INSERT INTO locations VALUES(3100, 'Pieter Breughelstraat 837', '3029SK', 'Utrecht', 'Utrecht', 'NL');

INSERT INTO locations VALUES(3200, 'Mariano Escobedo 9991', '11932', 'Mexico City', 'Distrito Federal,', 'MX');

SELECT * FROM LOCATIONS l 

SELECT * FROM EMPLOYEES e 

-- HIERARCHICAL QUERIES
-- HIERARCHICAL CONNECTION BETWEEN EMPLOYEE AND EMPLOYER
SELECT e.EMPLOYEE_ID, e.FIRST_NAME, e.LAST_NAME, e.MANAGER_ID 
FROM EMPLOYEES e
CONNECT BY PRIOR e.EMPLOYEE_ID = e.MANAGER_ID

-- THIS QUERY ADDS LEVEL TO EACH EMPLOYEE
SELECT e.EMPLOYEE_ID, e.FIRST_NAME, e.LAST_NAME, e.MANAGER_ID, LEVEL
FROM EMPLOYEES e
CONNECT BY PRIOR e.EMPLOYEE_ID = e.MANAGER_ID

-- STARTS HIERARCHY FROM A SPECIFIC POINT
SELECT e.EMPLOYEE_ID, e.FIRST_NAME, e.LAST_NAME, e.MANAGER_ID, LEVEL
FROM EMPLOYEES e
START WITH EMPLOYEE_ID = 100
CONNECT BY PRIOR e.EMPLOYEE_ID = e.MANAGER_ID

SELECT e.EMPLOYEE_ID, e.FIRST_NAME, e.LAST_NAME, e.MANAGER_ID, LEVEL
FROM EMPLOYEES e
START WITH EMPLOYEE_ID = 100
CONNECT BY PRIOR e.EMPLOYEE_ID = e.MANAGER_ID
ORDER SIBLINGS BY LAST_NAME
```

```sql
-- UPDATE
UPDATE table_name
SET column1 = value1,
column2 = value2,
column3 = value3,
...
WHERE condition
```

```sql
-- DELETE
DELETE FROM table_name
WHERE condition
```