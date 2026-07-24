SET serveroutput ON
DECLARE
  emp_rec employees%rowtype;
BEGIN
  SELECT * INTO emp_rec FROM employees WHERE employee_id=101;
  dbms_output.put_line(emp_rec.first_name ||' '||emp_rec.salary);
END;



associsted Array---

SET SERVEROUTPUT ON;

DECLARE
  TYPE name_tab IS TABLE OF VARCHAR2(20)
  INDEX BY PLS_INTEGER;

  names name_tab;
BEGIN
  names(1) := 'Ram';
  names(2) := 'Shyam';
  names(3) := 'Mohan';

  DBMS_OUTPUT.PUT_LINE(names(1));
  DBMS_OUTPUT.PUT_LINE(names(2));
  DBMS_OUTPUT.PUT_LINE(names(3));
END;

SET SERVEROUTPUT ON;

DECLARE
  TYPE num_tab IS TABLE OF NUMBER;
  nums num_tab := num_tab(10, 20, 30, 40);
BEGIN
  FOR i IN 1 .. nums.COUNT
  LOOP
    DBMS_OUTPUT.PUT_LINE(nums(i));
  END LOOP;
END;
/

