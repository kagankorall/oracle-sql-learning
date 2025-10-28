# SQL Language Statements

DDL (Data Definition Language) → CREATE, ALTER, DROP commands.

These are object operations. DDL commands are used to define the data structure.

DML (Data Manipulation Language) → SELECT, INSERT, UPDATE, DELETE.

These are data operations. DML commands operate on the data itself. SELECT queries data, INSERT loads data into a table, UPDATE modifies existing data, and DELETE removes data from a table.

DCL (Data Control Language) → GRANT, REVOKE.

These are privilege operations. DCL commands manage privileges on objects. GRANT assigns a privilege, and REVOKE removes it.

TCL (Transaction Control Language) → COMMIT, ROLLBACK.

These are transaction operations. The results of DML operations are transactions in the database. COMMIT makes the changes permanent in the database. If you do not want them to be permanent, you can undo the COMMIT with ROLLBACK (reverting uncommitted changes).

Important note: DDL operations automatically COMMIT any pending DML changes.