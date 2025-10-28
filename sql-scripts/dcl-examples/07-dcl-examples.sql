-- ================================
-- Chapter: Data Control Language (DCL)
-- Description: Granting and revoking privileges, managing user access to database objects
-- Date: 2025-10-20
-- ================================
-- Grant system privileges
GRANT CREATE SESSION TO user_name;
GRANT CREATE TABLE TO user_name;

-- Grant object privileges
GRANT SELECT ON employees TO user_name;
GRANT INSERT, UPDATE ON departments TO user_name;
GRANT ALL ON projects TO user_name;

-- Grant with GRANT OPTION
GRANT SELECT ON employees TO user_name WITH GRANT OPTION;

-- Revoke privileges
REVOKE CREATE TABLE FROM user_name;
REVOKE SELECT ON employees FROM user_name;

-- Grant role
GRANT CONNECT, RESOURCE TO user_name;

-- Revoke role
REVOKE RESOURCE FROM user_name;

CREATE USER KORAL IDENTIFIED BY BODRUM;

SELECT TABLE_NAME FROM TABS;

GRANT CONNECT,RESOURCE TO KORAL;

GRANT SELECT ON REGIONS TO KORAL;

SELECT * FROM USER_TAB_PRIVS_MADE;

SELECT * FROM DEPARTMENTS d