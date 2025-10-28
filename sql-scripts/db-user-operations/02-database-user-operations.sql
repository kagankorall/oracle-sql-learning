-- ================================
-- Chapter: Database User Operations
-- Description: Creating users, granting privileges, and managing user accounts in Oracle
-- Date: 2025-10-10
-- ================================

-- Creating a new user
CREATE USER john_doe 
IDENTIFIED BY secure_password123
DEFAULT TABLESPACE users
TEMPORARY TABLESPACE temp
QUOTA 100M ON users;

-- Granting basic privileges
GRANT CREATE SESSION TO john_doe;
GRANT CREATE TABLE TO john_doe;
GRANT CREATE VIEW TO john_doe;
GRANT CREATE SEQUENCE TO john_doe;

-- Granting system privileges
GRANT CONNECT TO john_doe;
GRANT RESOURCE TO john_doe;

-- Granting object privileges
GRANT SELECT ON employees TO john_doe;
GRANT INSERT, UPDATE ON departments TO john_doe;
GRANT ALL ON projects TO john_doe;

-- Granting with GRANT OPTION (user can grant to others)
GRANT SELECT ON employees TO john_doe WITH GRANT OPTION;

-- Revoking privileges
REVOKE CREATE TABLE FROM john_doe;
REVOKE SELECT ON employees FROM john_doe;

-- Modifying user password
ALTER USER john_doe IDENTIFIED BY new_password456;

-- Modifying user quota
ALTER USER john_doe QUOTA 200M ON users;

-- Locking a user account
ALTER USER john_doe ACCOUNT LOCK;

-- Unlocking a user account
ALTER USER john_doe ACCOUNT UNLOCK;

-- Dropping a user
DROP USER john_doe;

-- Dropping a user with all objects
DROP USER john_doe CASCADE;

-- Checking user privileges
SELECT * FROM user_sys_privs;
SELECT * FROM user_tab_privs;
SELECT * FROM user_role_privs;

-- Viewing all users in database
SELECT username, account_status, created 
FROM dba_users 
ORDER BY created DESC;