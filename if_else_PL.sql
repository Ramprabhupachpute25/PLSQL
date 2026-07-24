--comparison two numbers
SET serveroutput ON
DECLARE
  n1 NUMBER(10):='&b1';
  n2 NUMBER(10):='&t2';
BEGIN
  IF n1 > n2 THEN
    dbms_output.put_line(n1||' is greater than'||n2);
  ELSE
    dbms_output.put_line(n2||'is greater than'||n1);
  END IF;
END;
SET serveroutput ON
DECLARE
  n NUMBER(20):='&h';
BEGIN
  IF mod(n,2)=0 THEN
    dbms_output.put_line('n is even');
  ELSE
    dbms_output.put_line('n is odd');
  END IF;
END;
SET serveroutput ON
DECLARE
  n NUMBER(20):='&h';
BEGIN
  IF mod(n,5)=0 THEN
    dbms_output.put_line('divisible by 5');
  ELSE
    dbms_output.put_line('not divisible by 5');
  END IF;
END;
SET serveroutput ON
DECLARE
  dob DATE(10):='25-10-2002';
BEGIN
  IF dob-sysdate THEN
    dbms_output.put_line('eligible for vote');
  ELSE
    c
  END IF;
END;
SET serveroutput ON
DECLARE
  n1 NUMBER(10);
BEGIN
  SELECT salary INTO n1 FROM employees WHERE employee_id='&y';
  IF n1 BETWEEN 10000 AND 15000 THEN
    dbms_output.put_line('valid');
  ELSE
    dbms_output.put_line('invalid');
  END IF;
END;
SET SERVEROUTPUT ON
DECLARE
  n1 NUMBER := '&y';
BEGIN
  IF MOD(n1, 2) = 0 THEN
    DBMS_OUTPUT.PUT_LINE('n1 is even: ' || n1);
    IF n1 > 50 THEN
      DBMS_OUTPUT.PUT_LINE('n1 is greater than 50');
    ELSE
      DBMS_OUTPUT.PUT_LINE('n1 is less than or equal to 50');
    END IF;
  ELSE
    DBMS_OUTPUT.PUT_LINE('n1 is odd: ' || n1);
  END IF;
END;
SET SERVEROUTPUT ON
DECLARE
  sal NUMBER(10);
BEGIN
  SELECT salary INTO sal FROM employees WHERE EMPLOYEE_ID ='&j';
  IF sal BETWEEN 10000 AND 20000 THEN
    DBMS_OUTPUT.PUT_LINE('valid');
    IF mod (sal,5)=0 THEN
      DBMS_OUTPUT.PUT_LINE('salary is divisible by 5');
    ELSE
      DBMS_OUTPUT.PUT_LINE('salary is not divisible by 5');
    END IF;
  ELSE
    DBMS_OUTPUT.PUT_LINE('salary is not valid');
  END IF;
END;
SET SERVEROUTPUT ON
DECLARE
  v1 VARCHAR2(22);
  v2 NUMBER(10);
BEGIN
  SELECT first_name,salary INTO v1,v2 FROM employees WHERE EMPLOYEE_ID ='&j';
  IF v1 LIKE 'D%' THEN
    DBMS_OUTPUT.PUT_LINE('valid');
    IF v2 >12000 THEN
      DBMS_OUTPUT.PUT_LINE('salary is greater than 12k');
    ELSE
      DBMS_OUTPUT.PUT_LINE('salary is not greater than 12k');
    END IF;
  ELSE
    DBMS_OUTPUT.PUT_LINE('v1 is not valid');
  END IF;
END;
SET SERVEROUTPUT ON
DECLARE
  v1 VARCHAR2(22);
  v2 NUMBER(10);
  v3 DATE;
  v4 VARCHAR2(10);
BEGIN
  SELECT first_name,
    salary,
    hire_date
  INTO v1,
    v2,
    v3
  FROM employees
  WHERE EMPLOYEE_ID ='&j';
  v4               := TO_CHAR(v3,'MON');
  IF v1 LIKE 'D%' THEN
    DBMS_OUTPUT.PUT_LINE('valid');
    IF v2 >12000 THEN
      DBMS_OUTPUT.PUT_LINE('salary is greater than 12k');
    ELSE
      DBMS_OUTPUT.PUT_LINE('salary is not greater than 12k');
    END IF;
  ELSE
    DBMS_OUTPUT.PUT_LINE('nO START WITH D');
    IF v4 IN ('JUN','AUG') THEN
      DBMS_OUTPUT.PUT_LINE('month is valid');
    ELSE
      DBMS_OUTPUT.PUT_LINE('MONTH  is not IN JUN AUG');
    END IF;
  END IF;
END;

SET SERVEROUTPUT ON
DECLARE
  US VARCHAR2(22):='&t';
  PASS VARCHAR2(10):='&y';
  L1   NUMBER (10):= LENGTH(US);
  L2   NUMBER (10):= LENGTH(pass);
BEGIN
  IF US LIKE 'N%' AND L1 >=8 AND US LIKE '%@%' THEN
    DBMS_OUTPUT.PUT_LINE(' USER IS valid');
    IF  L2 >=6 AND PASS LIKE 'P%' AND PASS LIKE '%#%' THEN
      DBMS_OUTPUT.PUT_LINE('password is also valid');
    ELSE
      DBMS_OUTPUT.PUT_LINE('password is not valid');
    END IF;
  ELSE
    DBMS_OUTPUT.PUT_LINE('user is not valid');
  END IF;
END;
