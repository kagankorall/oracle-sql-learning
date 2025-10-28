# Functions

## Mathematical Functions

```sql
SELECT SIGN(-3), SIGN(5) FROM DUAL;

SELECT SALARY, SIGN(SALARY) FROM EMPLOYEES;

SELECT ABS(-11) FROM DUAL;

SELECT SIGN(13*4-100), ABS(-4*3+8) FROM DUAL;

SELECT MOD(5,2), MOD(6,3), MOD(1007,5) FROM DUAL;

SELECT LEVEL, MOD(100,LEVEL) FROM DUAL CONNECT BY LEVEL < 12;

SELECT POWER(2,3), POWER(100,-1), POWER(9,1/2) FROM DUAL;

SELECT SQRT(16) FROM DUAL;

SELECT ROUND(1234.5678,0), ROUND(1234.5678,1), ROUND(1234.5678,2), ROUND(1234.5678,3), 
ROUND(1234.5678,-1), ROUND(1234.5678,-2)
FROM DUAL;

SELECT LEVEL-1, 'ROUND(1234.5678,'|| TO_CHAR(LEVEL-1)||')',
ROUND(1234.5678,LEVEL-1)
FROM DUAL CONNECT BY LEVEL < 6;
```

## Trigonometric Functions

```sql
-- to use trigonometric functions first we have to convert degrees to radian
SELECT COS(30*3.1415/180) FROM DUAL;

SELECT SIN(60*3.1415/180) FROM DUAL;

SELECT TAN(45*(22/7)/180) FROM DUAL;

SELECT ACOS(1) FROM DUAL;

SELECT COS(0), ACOS(1) FROM DUAL;
```

## Floor & Ceil

```sql
SELECT CEIL(123.456) AS CEIL, FLOOR(123.456) AS FLOOR FROM DUAL;

SELECT CEIL(-5.6) AS CEIL, FLOOR(-5.6) AS FLOOR FROM DUAL;
```

## Exponentials & Logarithms

```sql
SELECT EXP(1) AS JUST_E, EXP(2) AS SQUARE_OF_E FROM DUAL;

SELECT LN(1), LN(EXP(1)) FROM DUAL;

SELECT LOG(10,100) FROM DUAL;
```

## Characterical Functions

```sql
SELECT d.DEPARTMENT_NAME AS Normal,
LOWER(d.DEPARTMENT_NAME) AS Lower,
UPPER(d.DEPARTMENT_NAME) AS Upper,
INITCAP(LOWER(d.DEPARTMENT_NAME)) AS Initcap,
SUBSTR(d.DEPARTMENT_NAME,1,5) AS Substr, -- 1 is start char and 5 is end char also from left to right
SUBSTR(d.DEPARTMENT_NAME,-9,4) AS Substr2, -- from right to left
LENGTH(d.DEPARTMENT_NAME) AS LENGTH,
INSTR(d.DEPARTMENT_NAME,'e') AS Instr,
INSTR(d.DEPARTMENT_NAME,'e',1,1) AS Instr2,
REPLACE(d.DEPARTMENT_NAME,'s',5) AS Replace
FROM DEPARTMENTS d 

-- TRANSLATE FUNCTION (LIKE REPLACE)
SELECT TRANSLATE('Oracle SQL','rOas','1234') FROM DUAL;

-- TRANSLATE Example (Every letter will change with next letter)
SELECT 'Merhaba Hocam' AS Original_message, 
TRANSLATE('Merhaba Hocam','ABCDEFGHIJKLMNOPQRSTUVWXYZ abcdefghijklmnopqrstuvwxyz',
					'BCDEFGHIJKLMNOPQRSTUVWXYZA%bcdefghijklmnopqrstuvwxyza') AS Crypted_message FROM DUAL;

SELECT 'Nfsibcb%Ipdbn' AS Crypted_message,
		TRANSLATE('Nfsibcb%Ipdbn','BCDEFGHIJKLMNOPQRSTUVWXYZA%bcdefghijklmnopqrstuvwxyza',
		'ABCDEFGHIJKLMNOPQRSTUVWXYZ abcdefghijklmnopqrstuvwxyz') AS Original_message
FROM DUAL;

-- RPAD, LPAD, LTRIM, RTRIM
SELECT e.LAST_NAME,
	   RPAD(e.LAST_NAME,20,'*') AS Rpadded,
	   LPAD(e.LAST_NAME,20,'*') AS Lpadded
FROM EMPLOYEES e 

SELECT LTRIM('     ORACLE SQL     ') AS Ltrimmed,
	   RTRIM('     ORACLE SQL     ') AS Rtrimmed,
	   TRIM('     ORACLE SQL     ') AS Trimmed
FROM DUAL;

-- CONCAT FUNCTION
SELECT e.FIRST_NAME AS isim,
	   e.LAST_NAME AS soyisim,
	   CONCAT(CONCAT(e.FIRST_NAME,' '),e.LAST_NAME) AS isim_soyisim
FROM EMPLOYEES e 

SELECT e.FIRST_NAME AS isim,
	   e.LAST_NAME AS soyisim,
	   e.FIRST_NAME||
```

## General Functions

```sql
-- GENERAL FUNCTIONS
-- NVL(expr1, expr2)
-- Replace NULL with a value
SELECT e.FIRST_NAME, e.COMMISSION_PCT, NVL(e.COMMISSION_PCT,0) AS New_Commission
FROM EMPLOYEES e 

-- NVL2(expr1, expr2, expr3)
-- If expr1 not NULL → expr2; else expr3
SELECT e.FIRST_NAME, e.SALARY, e.COMMISSION_PCT, 
	   NVL2(e.COMMISSION_PCT,e.SALARY*(1+e.COMMISSION_PCT ),e.SALARY ) AS New_Salary
FROM EMPLOYEES e;

-- NULLIF(expr1, expr2)
-- Returns NULL if equal; if not then returns expr1
SELECT e.FIRST_NAME, e.SALARY, e.COMMISSION_PCT, 
	   NVL2(e.COMMISSION_PCT,e.SALARY*(1+e.COMMISSION_PCT ),e.SALARY ) AS New_Salary,
	   NULLIF(e.SALARY,NVL2(e.COMMISSION_PCT,e.SALARY*(1+e.COMMISSION_PCT ),e.SALARY)) AS Nullif
FROM EMPLOYEES e;

-- GREATEST & LEAST
SELECT GREATEST(1,2,3,-10,125,1000,-560),
	   GREATEST('Mehmet','Fatma','Kağan','Zeynep','Ozan'),
	   LEAST(1,2,3,-10,125,1000,-560),
	   LEAST('Mehmet','Fatma','Kağan','Zeynep','Ozan')
FROM DUAL;

-- DECODE(expr, val1, res1, val2, res2, ..., default)
-- Conditional mapping
SELECT e.LAST_NAME,
	   e.DEPARTMENT_ID,
	   DECODE(e.DEPARTMENT_ID,10,'Muhasebe',
	   						  20,'Araştırma',
	   						  30,'Satış',
	   						  40,'Operasyon',
	   						  50,'Pazarlama','Diğer') AS Departman
FROM EMPLOYEES e 
ORDER BY 2

-- CASE
SELECT e.LAST_NAME,
	   e.DEPARTMENT_ID,
	   CASE e.DEPARTMENT_ID 
	   WHEN 10 THEN 'Muhasebe'
	   WHEN 20 THEN 'Araştırma'
	   WHEN 30 THEN 'Satış'
	   WHEN 40 THEN 'Operasyon'
	   WHEN 50 THEN 'Pazarlama'
	   ELSE 'Diğer' END AS Departman
FROM EMPLOYEES e 
ORDER BY 2

-- UID & USER
SELECT UID, USER FROM DUAL;

-- SYS_CONTEXT
SELECT SYS_CONTEXT('USERENV','SESSION_USER') AS USERNAME,
	   SYS_CONTEXT('USERENV','ISDBA') AS DBA
FROM DUAL;
```