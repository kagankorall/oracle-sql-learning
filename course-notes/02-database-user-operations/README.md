# Database User Operations

When creating a user in a database, follow the schema below.

```sql
CREATE USER "USERNAME" IDENTIFIED BY "PASSWORD"
DEFAULT TABLESPACE USERS        -- place the user's objects in the USERS tablespace
QUOTA UNLIMITED | 10M ON USERS  -- storage quota in the USERS tablespace
TEMPORARY TABLESPACE TEMP       -- temporary tablespace
PASSWORD EXPIRE                 -- force password change at next login
ACCOUNT LOCK | UNLOCK           -- lock or unlock the account
```

"10M ON USERS" means we set a quota of 10 megabytes for creating objects and storing data in the USERS tablespace.

## GRANTING, REVOKING, DROPPING DATABASE USERS

- Granting → granting privileges
- Revoking → revoking previously granted privileges
- Dropping → deleting a user from the database
    - Note: a user that owns objects cannot be dropped unless you use CASCADE.

```sql
-- Granting privileges
GRANT <PRIVS> TO USER;

-- Revoking privileges
REVOKE <PRIVS> FROM USER;

-- Dropping a user completely
DROP USER <USERNAME> CASCADE;
```

```sql
-- Example
-- Creating a user
CREATE USER AHMET IDENTIFIED BY KORAL
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
PASSWORD EXPIRE;

-- Granting privileges
GRANT CONNECT, RESOURCE TO AHMET;

-- Deleting the user
DROP USER AHMET CASCADE;
```