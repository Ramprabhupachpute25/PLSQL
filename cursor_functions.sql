1]For Update Of:
2]Where Current Of:


SET SERVEROUTPUT ON
DECLARE
  CURSOR c1 IS
    SELECT * FROM employees
    FOR UPDATE OF salary;

  v1 c1%ROWTYPE;
BEGIN
  OPEN c1;

  FETCH c1 INTO v1;
  FETCH c1 INTO v1;
  FETCH c1 INTO v1;

  UPDATE employees
  SET salary = salary + 5000
  WHERE CURRENT OF c1;

  DBMS_OUTPUT.PUT_LINE('3rd row salary updated');

  CLOSE c1;
END;
/





