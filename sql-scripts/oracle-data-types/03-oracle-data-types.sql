-- ================================
-- Chapter: Oracle Data Types
-- Description: Examples of different Oracle data types and their usage
-- Date: 2025-10-13
-- ================================

-- Creating a table with various data types
CREATE TABLE data_types_demo (
    -- Numeric data types
    id NUMBER,                          -- General numeric
    age NUMBER(3),                      -- Max 3 digits
    salary NUMBER(10,2),                -- 10 digits, 2 decimal places
    percentage NUMBER(5,2),             -- For percentages
    
    -- Character data types
    first_name VARCHAR2(50),            -- Variable length string
    middle_initial CHAR(1),             -- Fixed length (always 1 char)
    description VARCHAR2(4000),         -- Large text
    notes CLOB,                         -- Very large text (up to 4GB)
    
    -- Date and time data types
    birth_date DATE,                    -- Date and time
    created_at TIMESTAMP,               -- More precise timestamp
    last_login TIMESTAMP WITH TIME ZONE, -- Timestamp with timezone
    
    -- Binary data types
    profile_picture BLOB,               -- Binary large object
    document RAW(2000),                 -- Small binary data
    
    -- Other data types
    is_active CHAR(1),                  -- Y/N flag
    status VARCHAR2(20) DEFAULT 'ACTIVE' -- With default value
);

-- Inserting data with different data types
INSERT INTO data_types_demo (
    id, age, salary, percentage,
    first_name, middle_initial, description,
    birth_date, created_at,
    is_active, status
) VALUES (
    1, 28, 75000.50, 95.75,
    'John', 'M', 'This is a sample description',
    DATE '1995-05-15', SYSTIMESTAMP,
    'Y', 'ACTIVE'
);

-- NUMBER examples
SELECT 
    123 AS integer_number,
    123.45 AS decimal_number,
    1.23E+3 AS scientific_notation
FROM dual;

-- VARCHAR2 vs CHAR comparison
CREATE TABLE string_comparison (
    var_col VARCHAR2(10),
    char_col CHAR(10)
);

INSERT INTO string_comparison VALUES ('ABC', 'ABC');

-- VARCHAR2 stores 'ABC' (3 bytes)
-- CHAR stores 'ABC       ' (10 bytes with trailing spaces)

-- DATE operations
SELECT 
    SYSDATE AS current_date,
    SYSTIMESTAMP AS current_timestamp,
    TO_DATE('2025-10-28', 'YYYY-MM-DD') AS formatted_date,
    ADD_MONTHS(SYSDATE, 3) AS three_months_later
FROM dual;

-- TIMESTAMP with precision
CREATE TABLE time_tracking (
    event_time TIMESTAMP(6),  -- 6 decimal places for seconds
    event_time_tz TIMESTAMP(6) WITH TIME ZONE
);

-- CLOB example (large text)
CREATE TABLE articles (
    article_id NUMBER,
    title VARCHAR2(200),
    content CLOB  -- Can store large articles
);

-- BLOB example (binary files)
CREATE TABLE documents (
    doc_id NUMBER,
    doc_name VARCHAR2(100),
    doc_file BLOB  -- PDF, images, etc.
);

-- Checking data types of table columns
SELECT 
    column_name, 
    data_type, 
    data_length, 
    data_precision, 
    data_scale
FROM user_tab_columns
WHERE table_name = 'DATA_TYPES_DEMO';

-- Type conversion examples
SELECT 
    TO_CHAR(SYSDATE, 'DD-MON-YYYY') AS date_to_string,
    TO_NUMBER('12345') AS string_to_number,
    TO_DATE('28-OCT-2025', 'DD-MON-YYYY') AS string_to_date,
    CAST('123' AS NUMBER) AS cast_example
FROM dual;

-- Cleanup
DROP TABLE data_types_demo;
DROP TABLE string_comparison;
DROP TABLE time_tracking;
DROP TABLE articles;
DROP TABLE documents;