--display 10 employee names from id 100
SET serveroutput ON
DECLARE
  v1 VARCHAR2(10);
  n1 NUMBER(10):=100;
BEGIN
  FOR j IN 1..10
  LOOP
    SELECT first_name INTO v1 FROM employees WHERE employee_id=n1;
    n1:=n1+1;
    DBMS_OUTPUT.PUT_LINE(v1);
  END LOOP;
END;


--  display even numbers from 1 to 20
SET serveroutput ON
DECLARE
  n1 NUMBER(10);
BEGIN
  FOR j IN 1..20
  LOOP
    IF mod(j,2)=0 THEN
      DBMS_OUTPUT.PUT_LINE(j);
      n1:=n1+1;
    END IF;
  END LOOP;
END;


--display sum of first 10 numbers
SET serveroutput ON
DECLARE
  sum_value NUMBER(10):=0;
BEGIN
  FOR j IN 1..10
  LOOP
    sum_value:=sum_value+j;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE(sum_value);
END;


-- display numbers divisible by 7 from 1 to 100
SET serveroutput ON
DECLARE
  n1 NUMBER(10);
BEGIN
  FOR j IN 1..100
  LOOP
    IF mod(j,7)=0 THEN
      DBMS_OUTPUT.PUT_LINE(j);
      n1:=n1+1;
    END IF;
  END LOOP;
END;

-- Accept no and display its table
SET serveroutput ON
DECLARE
  n1 NUMBER(10):= &y ;
BEGIN
  FOR j IN 1..10
  LOOP
    DBMS_OUTPUT.PUT_LINE(n1 * j);
  END LOOP;
END;

-- accept no divide by 5 till no get 0.
-- display each division

SET SERVEROUTPUT ON;
DECLARE
  n NUMBER := &n;  
BEGIN
  WHILE n > 0 LOOP
    n := FLOOR(n / 5);  
    DBMS_OUTPUT.PUT_LINE('Result after division: ' || n);
  END LOOP;
END;

--DISPLAY firstname,20% of salary,hiredate for first 10 employees
SET serveroutput ON
DECLARE
  n1 varchar2(30);
  n2 number(10);
  n3 number(10);
  n4 number(10):=100;
  n5 date;
BEGIN
  FOR j IN 1..10
  LOOP
    select first_name||last_name,salary,hire_date into n1,n2,n5 from employees
    where employee_id=n4;
    n3:=n2+(n2*20/100);
    DBMS_OUTPUT.PUT_LINE(n1||' '||n3||' '||n5);
       n4 := n4 + 1;  
  END LOOP;
END;

--display firstname,deptname for first 15 employees
SET serveroutput ON
DECLARE
  n1 varchar2(10);
  n2 varchar2(10);
  n4 number(10):=100;
  
BEGIN
  FOR j IN 1..15
  LOOP
    select e.first_name,d.department_name into n1,n2
    from employees e
     join departments d
     on  e.DEPARTMENT_ID=d.DEPARTMENT_ID
    where employee_id=n4;
    
    DBMS_OUTPUT.PUT_LINE(n1||' '||n2);
       n4 := n4 + 1;  
  END LOOP;
END;

--display exp in year,joining day,last_name for
--first 10 employees
SET serveroutput ON
DECLARE
  n1 VARCHAR2 (30);
  n4 NUMBER(10):=100;
  n2 DATE;
  n3 NUMBER(10);
  n5 VARCHAR2(10);
BEGIN
  FOR j IN 1..10
  LOOP
    SELECT last_name,hire_date INTO n1,n2 FROM employees WHERE employee_id=n4;
    n3 := FLOOR(MONTHS_BETWEEN(SYSDATE, n2) / 12);
    n5:= trim(TO_CHAR(n2,'day'));
    DBMS_OUTPUT.PUT_LINE(n3||' '||n5||' '||n1);
    n4 := n4 + 1;
  END LOOP;
END;

select hire_date,last_name from employees;


--display lid,lcity for first 5 department

SET SERVEROUTPUT ON
BEGIN
  FOR r IN (
    SELECT d.department_id,
           l.location_id,
           l.location_city
    FROM (
      SELECT department_id, location_id
      FROM departments
      order by department_id
      where rownum <=5
    ) d
    JOIN locations l
      ON d.location_id = l.location_id
  )
  LOOP
    DBMS_OUTPUT.PUT_LINE(
      r.department_id || ' ' ||
      r.location_id   || ' ' ||
      r.location_city
    );
  END LOOP;
END;

--display sum of salary for first 20 employees
--without using sum function
set serveroutput on
 declare
v_total number:=0;
v_count number:=0;
 begin
 for i in(
   select salary
   from employees
   where rownum<=20)
   loop
   v_total:=v_total+i.salary;
   v_count:=v_count+1;
   end loop;
   DBMS_OUTPUT.PUT_LINE( v_count||' '||v_total);
   end;
 
-- using sum function  
--set serveroutput on
--declare
--n1 number(10);
--begin 
--
--select sum(salary) into n1 from employees 
--where rownum<=20;
--DBMS_OUTPUT.PUT_LINE('sum of salary for first 20 employee'||n1);
--end;
 SET serveroutput ON
DECLARE
  total NUMBER(10) :=0;
  n1    NUMBER(10):=100;
  v1    NUMBER(10);
BEGIN
  FOR j IN 1..20
  LOOP
    SELECT salary INTO v1 FROM employees WHERE employee_id=n1;
    total:=total+v1;
    n1:=n1+1;
  END LOOP;
  DBMS_OUTPUT.PUT_LINE('sum of salary '|| total);
END;
   

