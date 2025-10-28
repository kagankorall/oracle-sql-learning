# Data Control Language (DCL)

There are two types of privileges in Oracle databases:

## 1. System Privileges

- Create Session | User | Table | View | Tablespace …
- Connect [database]
- Alter Session | User | Table | View | Tablespace …
- Drop User | Table | View | Tablespace …
- Backup & Restore Database

## 2. Object Privileges

- **Alter** → Privilege to modify definitions
- **Delete** → Privilege to delete records in the table
- **Index** → Privilege to create indexes on the table
- **Insert** → Privilege to add records to the table
- **References** → Privilege to reference the table
- **Select** → Privilege to query records in the table
- **Update** → Privilege to update records in the table

Object privileges can be granted by the owner of the object and authorized users (WITH GRANT OPTION). On the other hand, system privileges can only be granted by users with DBA authority.

```sql
GRANT <Privs> ON <Object> TO <user>;

REVOKE <Privs> ON <Object> FROM <user>;
```

```sql
CREATE USER KORAL IDENTIFIED BY BODRUM;

GRANT CONNECT,RESOURCE TO KORAL; -- CONNECTION PRIVILEGE

GRANT SELECT ON REGIONS TO KORAL; -- SELECT PRIVILEGE

REVOKE SELECT ON REGIONS FROM KORAL;

REVOKE DELETE, UPDATE ON REGIONS FROM KORAL;
```