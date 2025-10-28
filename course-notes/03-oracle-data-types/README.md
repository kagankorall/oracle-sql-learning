# Oracle Data Types

- Character Data Types
- Numeric Data Types
- Binary Data Types
- Date and Time Data Types
- Other Data Types → XML, JSON, Spatial, Object, User-Defined, etc.

## Character Data Types

`CHAR(size)`: Used for fixed-length alphanumeric data. Minimum 1, maximum 2000 characters. When you define CHAR(10), it reserves 10 characters in memory even if it holds no data.

`VARCHAR2(size)`: Used for variable-length alphanumeric data. When you define VARCHAR2(10), it does not reserve space if there is no data.

`NCHAR(size)`: Fixed-length Unicode alphanumeric data. Minimum 1, maximum 2000 characters.

`NVARCHAR2(size)`: Variable-length Unicode alphanumeric data.

`CLOB`: Character Large Object for single-byte character data.

`NCLOB`: Character Large Object for Unicode local character set (NCHAR) data.

`LONG`: Variable-length character data.

## Numeric Data Types

`NUMBER(p,s)`: Variable-length numeric data. Precision (p) for the whole part can be 1–38 digits. Scale (s) can be between -84 and 127. Maximum 22 bytes.

## Binary Data Types

`BLOB`: Binary Large Object.

`BFILE`: Contains a locator to a large binary file stored outside the database.

`RAW`: For unprocessed binary data.

`LONG RAW`: For variable-length unprocessed binary data.

## Date and Time Data Types

`DATE`: Contains year, month, day, hour, minute, and second.

`INTERVAL YEAR TO MONTH`: Stores a period of time in years and months.

`INTERVAL DAY TO SECOND`: Stores a period of time in days, hours, minutes, and seconds.

`TIMESTAMP`: Timestamp. Stores year, month, day, hour, minute, and second with fractional seconds.

```sql
-- CREATING TABLE
CREATE TABLE PERSONEL(
  PERSONEL_ID NUMBER,
  FIRST_NAME CHAR(30),
  LAST_NAME VARCHAR2(30),
  JOB_TITLE VARCHAR2(15),
  YEAR_OF_EXPERIENCE INTERVAL YEAR TO MONTH,
  FLIGHT_TIME INTERVAL DAY TO SECOND,
  APPROVAL_DATE TIMESTAMP,
  HIRE_DATE DATE,
  PRIMARY KEY (PERSONEL_ID)
);
```

```sql
-- INSERTING DATA
INSERT INTO PERSONEL (
  PERSONEL_ID,
  FIRST_NAME,
  LAST_NAME,
  JOB_TITLE,
  YEAR_OF_EXPERIENCE,
  FLIGHT_TIME,
  APPROVAL_DATE,
  HIRE_DATE )
VALUES
  (1,
   'Kağan',
   'KORAL',
   'Data Analyst',
   INTERVAL '1-7' YEAR TO MONTH,
   INTERVAL '16 11:09:08.555' DAY TO SECOND,
   SYSTIMESTAMP,
   SYSDATE
  );
```

```sql
-- OBJECT TYPE: Defines address information as a single data type (street, city, etc.)
CREATE TYPE ADRES_T AS OBJECT(
  CADDE VARCHAR2(30),
  SEHIR VARCHAR2(50),
  ULKE_KODU CHAR(2),
  POSTA_KODU CHAR(5)
);

-- NESTED TABLE TYPE: Creates an array/collection type from ADRES_T
CREATE TYPE adres_tab IS TABLE OF ADRES_T;

-- NESTED TABLE COLUMN: The ADRES column holds a collection of addresses, physically stored in table MUSTERI_ADRES
CREATE TABLE MUSTERILER(
  MUSTERI_ID NUMBER(10),
  ADRES adres_tab
)
NESTED TABLE ADRES STORE AS MUSTERI_ADRES;

-- CONSTRUCTOR: Each address object is created with ADRES_T()
-- COLLECTION CONSTRUCTOR: Multiple address objects are placed into a collection with ADRES_TAB()
INSERT INTO MUSTERILER VALUES(
  1,
  ADRES_TAB(
    ADRES_T('Talatpaşa Caddesi','Istanbul','TR','34000'),
    ADRES_T('Emniyetevleri Caddesi','Istanbul','TR','34100')
  )
);

-- Same structure, adds 2 addresses for the 2nd customer
INSERT INTO MUSTERILER VALUES(
  2,
  ADRES_TAB(
    ADRES_T('Kızılay Caddesi','Ankara','TR','06200'),
    ADRES_T('İstiklal Caddesi','Istanbul','TR','34200')
  )
);

-- TABLE(): Makes the nested table queryable like a normal table (unnests)
SELECT m.MUSTERI_ID, a.*
FROM MUSTERILER m, TABLE(ADRES) a;
```