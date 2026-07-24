--composite datatype:-user defined datatype
--it has two types-
--1-record:it is collection and combination of different types of fields
--2:-collection-
-- a)index by table
-- b)v-Array
--
SET serveroutput ON
DECLARE
type t
IS
  record
  (
    N1 Employees.Employee_Id%Type,
    N2 Employees.First_Name%Type,
    N3   Employees.Hire_Date%Type
    );
  v1 t;
BEGIN
  SELECT employee_id,
    first_name,
    hire_date
  INTO v1
  FROM employees
  WHERE employee_id=
    &u;
  DBMS_OUTPUT.PUT_LINE(v1.N1||' /'||v1.N2||'/ '||v1.N3);
End;

SET serveroutput ON
DECLARE
type t
IS
  record
  (
    n1 VARCHAR2(10),
    n2 NUMBER(10),
    n3 DATE);
  v1 t;
  n4 NUMBER(10):=101;
BEGIN
  FOR i IN 1..10
  LOOP
    SELECT first_name, salary INTO v1.n1,v1.n2 FROM employees WHERE employee_id;
    DBMS_OUTPUT.PUT_LINE(v1.n1||v1.n2);
    n4:=n4+1;
  END LOOP;
END;
SET SERVEROUTPUT ON
DECLARE
TYPE t
IS
  RECORD
  (
    n1 VARCHAR2(20),
    n2 NUMBER(10),
    n3 DATE );
  v1 t;
  n4 NUMBER(10) := 101;
BEGIN
  FOR i IN 1..10
  LOOP
    SELECT first_name,
      salary,
      TO_CHAR(hire_date)
    INTO v1.n1,
      v1.n2,
      v1.n3
    FROM employees
    WHERE employee_id = n4;
    DBMS_OUTPUT.PUT_LINE( v1.n1 || v1.n2 ||v1.n3);
    n4 := n4 + 1;
  END LOOP;
END;
SET SERVEROUTPUT ON
DECLARE
TYPE t
IS
  RECORD
  (
    n1 VARCHAR2(20),
    n2 VARCHAR2(10) );
  v1 t;
  n4 NUMBER(10) := 101;
BEGIN
  FOR i IN 1..10
  LOOP
    SELECT e.first_name,
      d.department_name
    INTO v1.n1,
      v1.n2
    FROM employees e
    JOIN departments d
    ON e.department_id  =d.department_id
    WHERE e.employee_id = n4;
    DBMS_OUTPUT.PUT_LINE( v1.n1 ||' '|| v1.n2 );
    n4 := n4 + 1;
  END LOOP;
END;
==================================================================================
SET SERVEROUTPUT ON
DECLARE
TYPE t
IS
  RECORD
  (
    n1 VARCHAR2(20),
    n2 VARCHAR2(10) );
  v1 t;
  n4 NUMBER(10) := 101;
BEGIN
  FOR i IN 1..10
  LOOP
    SELECT e.first_name
      ||e.last_name,
      d.department_name
    INTO v1.n1,
      v1.n2
    FROM employees e
    JOIN departments d
    ON e.department_id  =d.department_id
    WHERE e.employee_id = n4;
    DBMS_OUTPUT.PUT_LINE( v1.n1 ||'- '|| v1.n2 );
    n4 := n4 + 1;
  END LOOP;
END;
===================================================================================
SET SERVEROUTPUT ON
DECLARE
TYPE t
IS
  RECORD
  (
    n1 NUMBER(20),
    n2 VARCHAR2(30),
    n3 NUMBER(20),
    n4 VARCHAR(20));
  v1 t;
  n5 NUMBER(10) := 10;
BEGIN
  FOR i IN 1..5
  LOOP
    SELECT d.department_id,
      d.department_name,
      l.location_id,
      l.city
    INTO v1
    FROM departments d
    JOIN locations l
    ON d.location_id      =l.location_id
    WHERE d.department_id = n5;
    DBMS_OUTPUT.PUT_LINE( v1.n1 ||' '|| v1.n2||' '||v1.n3||' '||v1.n4);
    n5 := n5 + 10;
  END LOOP;
END;
=
=================================================================================
Example--

SET serveroutput ON
DECLARE
TYPE emp_rec
IS
  RECORD
  (
    emp_id NUMBER,
    nam    VARCHAR2(30),
    salary NUMBER );
  emp emp_rec;
BEGIN
  emp.emp_id := 101;
  emp.nam    := 'Amit';
  emp.salary := 50000;
  DBMS_OUTPUT.PUT_LINE(emp.nam || ' earns ' || emp.salary);
END;
=======================================================================================

SET serveroutput ON;
DECLARE
  emp_rec employees%rowtype;
BEGIN
  FOR emp_rec IN
  ( SELECT * FROM employees WHERE rownum <=10
  )
  LOOP
    DBMS_OUTPUT.PUT_LINE( emp_rec.first_name || ' earns ' || emp_rec.salary );
  END LOOP;
END;
=====================================================================================
SET serveroutput ON;
DECLARE
  dept_rec departments%rowtype;
BEGIN
  FOR dept_rec IN
  ( SELECT * FROM departments WHERE rownum <=5
  )
  LOOP
    DBMS_OUTPUT.PUT_LINE(dept_rec.department_id || ' '||dept_rec.department_name|| ' '||
    dept_rec.manager_id ||' '||dept_rec.location_id  );
  END LOOP;
END;










