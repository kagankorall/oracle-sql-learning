-- ================================
-- Chapter: Set Operators
-- Description: Combining result sets using UNION, UNION ALL, INTERSECT, and MINUS operators
-- Date: 2025-10-21
-- ================================

-- Sample tables for examples
CREATE TABLE employees_dept1 (
    emp_id NUMBER,
    emp_name VARCHAR2(50)
);

CREATE TABLE employees_dept2 (
    emp_id NUMBER,
    emp_name VARCHAR2(50)
);

INSERT INTO employees_dept1 VALUES (1, 'John');
INSERT INTO employees_dept1 VALUES (2, 'Jane');
INSERT INTO employees_dept1 VALUES (3, 'Bob');

INSERT INTO employees_dept2 VALUES (2, 'Jane');
INSERT INTO employees_dept2 VALUES (3, 'Bob');
INSERT INTO employees_dept2 VALUES (4, 'Alice');


-- UNION: Combines results and removes duplicates
SELECT emp_id, emp_name FROM employees_dept1
UNION
SELECT emp_id, emp_name FROM employees_dept2;
-- Result: 1-John, 2-Jane, 3-Bob, 4-Alice


-- UNION ALL: Combines results and keeps duplicates
SELECT emp_id, emp_name FROM employees_dept1
UNION ALL
SELECT emp_id, emp_name FROM employees_dept2;
-- Result: All 7 rows (including duplicates)


-- INTERSECT: Returns only common rows
SELECT emp_id, emp_name FROM employees_dept1
INTERSECT
SELECT emp_id, emp_name FROM employees_dept2;
-- Result: 2-Jane, 3-Bob


-- MINUS: Returns rows from first query not in second
SELECT emp_id, emp_name FROM employees_dept1
MINUS
SELECT emp_id, emp_name FROM employees_dept2;
-- Result: 1-John


-- Complex example with WHERE clause
SELECT emp_id, emp_name FROM employees_dept1 WHERE emp_id > 1
UNION
SELECT emp_id, emp_name FROM employees_dept2 WHERE emp_id < 4
ORDER BY emp_id;


-- Cleanup
DROP TABLE employees_dept1;
DROP TABLE employees_dept2;