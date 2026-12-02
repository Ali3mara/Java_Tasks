-- =====================================================
-- Lecture 2 - Task 1: Doctor
-- Schema: lec2 (Oracle 21c XE, XEPDB1)
-- =====================================================


-- Step 1: create the Doctor table
CREATE TABLE Doctor (
	id NUMBER(5) PRIMARY KEY,  -- whole number; 5 digits is enough for the ids
	name VARCHAR2(100),        -- 100 characters so any name fits
	salary NUMBER(10),         -- whole number; 10 digits is enough for any salary
	address VARCHAR2(100)      -- 100 characters fit the addresses
);


-- Step 2: insert 10 doctors in one statement
-- (INSERT ALL needs "SELECT * FROM dual" at the end; no commas between INTO lines)
INSERT ALL
	INTO doctor (id, name, salary, address) VALUES (1, 'Ali', 3000, 'Ryadah Street')
	INTO doctor (id, name, salary, address) VALUES (2, 'Mazen', 5000, 'Nasr Street')
	INTO doctor (id, name, salary, address) VALUES (3, 'Zaki', 3000, 'Ahram Street')
	INTO doctor (id, name, salary, address) VALUES (4, 'Mohsen', 8000, 'Sarayah Street')
	INTO doctor (id, name, salary, address) VALUES (5, 'Namees', 7000, 'Naseg Street')
	INTO doctor (id, name, salary, address) VALUES (6, 'Mohammed', 2000, 'Zaki Ragab Street')
	INTO doctor (id, name, salary, address) VALUES (7, 'Ryad', 9000, 'Roshdi Street')
	INTO doctor (id, name, salary, address) VALUES (8, 'Hussien', 6000, 'Karmos Street')
	INTO doctor (id, name, salary, address) VALUES (9, 'Shaimaa', 2000, 'Ahmed Fahmy Street')
	INTO doctor (id, name, salary, address) VALUES (10, 'Atia', 1000, 'Anwar Street')
SELECT * FROM dual;

-- check: all 10 rows are there
SELECT * FROM doctor;


-- Step 3: update record 3 -> salary 20000
UPDATE doctor
SET salary = 20000
WHERE id = 3;           -- WHERE is the safety lock: without it, ALL salaries change

-- check: Zaki now has 20000
SELECT * FROM doctor WHERE id = 3;


-- Step 4: delete record 9
-- check before deleting: make sure it is the right row
SELECT * FROM doctor WHERE id = 9;

DELETE FROM doctor WHERE id = 9;

-- check: 9 rows left, id 9 is gone
SELECT * FROM doctor;


-- Step 5: concatenate name with salary in one column
SELECT name || ' - ' || salary AS "Doctors Salary" FROM doctor;


-- Step 6: display the salary multiplied by 2
-- (a calculated column; the real table is not changed)
SELECT id, name, salary, address, salary * 2 AS "Double Salary" FROM doctor;


-- Step 7: doctors with salary 1000, 2000 or 3000
-- expected: 3 rows (Ali, Mohammed, Atia) - Zaki was updated, Shaimaa was deleted
SELECT * FROM doctor WHERE salary IN (1000, 2000, 3000);


-- Step 8: rename the table Doctor to PRD_DOCTOR
-- (DDL = auto-commit, ROLLBACK can't undo it; "doctor" now gives ORA-00942)
RENAME doctor TO PRD_DOCTOR;

-- check: same data, new name
SELECT * FROM PRD_DOCTOR;
