--ladder if else
set serveroutput on
declare 
marks number(10):='&Y';
begin
if marks >=70 and marks<=100
then
  DBMS_OUTPUT.PUT_LINE('distinction');
elsif marks >=60 and marks<70
then
  DBMS_OUTPUT.PUT_LINE('first class');
elsif marks >=50 and marks<60
then
  DBMS_OUTPUT.PUT_LINE('second class');
  else
    DBMS_OUTPUT.PUT_LINE('pass class');
    end if;
    end;
    
 set serveroutput on
declare 
n1 number(10):='&Y';
n2 number(10):='&r';
n3 number(10):='&s';
begin
if n1>n2 and n1>n3
then
  DBMS_OUTPUT.PUT_LINE('n1 is max');
elsif n2>n1 and n2>n3
then
  DBMS_OUTPUT.PUT_LINE('n2 is max');
elsif n3>n1 and n3>n2
then
  DBMS_OUTPUT.PUT_LINE('n3 is max');
  else
    DBMS_OUTPUT.PUT_LINE('invalid');
    end if;
    end;
       
    

  SET SERVEROUTPUT ON
DECLARE 
  n1 NUMBER(10) := '&Y';
  n2 NUMBER(10) := '&r';
  choice VARCHAR2(10) := '&y';
  n3 NUMBER(10);
BEGIN
  IF choice = '+' THEN
    n3 := n1 + n2;
    DBMS_OUTPUT.PUT_LINE('Addition: ' || n3);

  ELSIF choice = '-' THEN
    n3 := n1 - n2;
    DBMS_OUTPUT.PUT_LINE('Subtraction: ' || n3);

  ELSIF choice = '*' THEN
    n3 := n1 * n2;
    DBMS_OUTPUT.PUT_LINE('Multiplication: ' || n3);

  ELSIF choice = '/' THEN
    n3 := n1 / n2;
    DBMS_OUTPUT.PUT_LINE('Division: ' || n3);

  ELSE
    DBMS_OUTPUT.PUT_LINE('Invalid choice');
  END IF;
END;


SET SERVEROUTPUT ON
DECLARE 
  dob DATE := TO_DATE('&u');
  age NUMBER(10);
BEGIN
  age := FLOOR(MONTHS_BETWEEN(SYSDATE, dob) / 12);

  IF age BETWEEN 15 AND 19 THEN
    DBMS_OUTPUT.PUT_LINE('I am child');

  ELSIF age BETWEEN 20 AND 30 THEN
    DBMS_OUTPUT.PUT_LINE('I am young');

  ELSIF age > 30 THEN
    DBMS_OUTPUT.PUT_LINE('I am adult');

  ELSE
    DBMS_OUTPUT.PUT_LINE('Age below 15');
  END IF;
END;

SET SERVEROUTPUT ON
DECLARE 
  Amt number(10):='&y';
  choise number(10):='&T';
  tax number(10);
BEGIN
  
  IF choise=15 then
   tax := Amt+(Amt*15/100);
    DBMS_OUTPUT.PUT_LINE('tax is '||tax);

  ELSIF choise=20 then
   tax := Amt+(Amt*20/100);
    DBMS_OUTPUT.PUT_LINE('tax is '||tax);

  ELSIF choise=25 then
   tax := Amt+(Amt*25/100);
    DBMS_OUTPUT.PUT_LINE('tax is '||tax);

  ELSE
    DBMS_OUTPUT.PUT_LINE('invalid choise');
  END IF;
END;



 SET SERVEROUTPUT ON
DECLARE 
 sal number(10);
BEGIN
  select salary into sal from employees where employee_id='&y';
  
  IF sal  between 10000 and 15000 then
   DBMS_OUTPUT.PUT_LINE('avg salary ');

  ELSIF sal between 16000 and 20000 then
   DBMS_OUTPUT.PUT_LINE('good salary');

  ELSIF sal between 25000 and 30000 then
   DBMS_OUTPUT.PUT_LINE('best salary');

  ELSE
    DBMS_OUTPUT.PUT_LINE('poor salary');
  END IF;
END;
  
 CREATE TABLE ACCOUNT(
ANO  NUMBER PRIMARY KEY ,
ANAME  VARCHAR (20),
ABEL  NUMBER );

INSERT  INTO ACCOUNT VALUES (1,'david',25000);
INSERT  INTO ACCOUNT VALUES (2,'lex',45000);
INSERT  INTO ACCOUNT VALUES (3,'rohit',35000);
INSERT  INTO ACCOUNT VALUES (4,'aman',25000);
INSERT  INTO ACCOUNT VALUES (5,'ram',15000);

SELECT * FROM ACCOUNT;



SET SERVEROUTPUT ON;
DECLARE
V_ANO    NUMBER(10) := &ANO;
V_ANAME  VARCHAR2 (30):= '&aname';
V_ASAL    NUMBER (20):= &ASAL;
v_choice  NUMBER (20):= &choice;
BEGIN
IF v_choice = 1 THEN
UPDATE account
SET ANAME = V_ANAME
WHERE ANO = V_ANO;
DBMS_OUTPUT.PUT_LINE('Account No : ' || V_ANO);
DBMS_OUTPUT.PUT_LINE('New Name   : ' || V_ANAME); 
DBMS_OUTPUT.PUT_LINE('Balance    : ' || V_ASAL);
DBMS_OUTPUT.PUT_LINE('Account renamed successfully');
ELSE
DBMS_OUTPUT.PUT_LINE('Invalid transaction');
END IF;
END;
 
--  SET SERVEROUTPUT ON
--DECLARE 
-- choise varchar2(10):='&choise';
-- d1 varchar2(10);
-- j1 number(10);
-- c1 varchar(10);
-- som number(100):=sum(salary);
-- 
--BEGIN
--  select department_name,job_id,salary into d1,j1,sal from employees where employee_id='&y' 
--  group by department_name, job_id, into, j1, sal;
--  select city into c1 from locations;
--  select department_name from departments;
--  IF choise='first_name' then
--   DBMS_OUTPUT.PUT_LINE('department_name' ||d1);
--
--  ELSIF choise='department_name'then
--   DBMS_OUTPUT.PUT_LINE('city' ||c1);
--
--  ELSIF choise='salary' then
--   DBMS_OUTPUT.PUT_LINE('job_id' ||j1);
--   
--  ELSIF choise='department_id' then
--   DBMS_OUTPUT.PUT_LINE('sum of salary' ||som);
--
--  ELSE
--    DBMS_OUTPUT.PUT_LINE('invalid choise');
--  END IF;
--END;
--  
-- 
-- 
 
 SET SERVEROUTPUT ON
BEGIN
  FOR r IN (
    SELECT d.department_id,
           l.location_id,
           l.location_city
    FROM (
      SELECT department_id, location_id
      FROM departments
      WHERE ROWNUM <= 5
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
/

 
 
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  