


================================================================================
 
 Nested plsql block 
 
================================================================================
 
 1)           
 
set serveroutput on;      
declare 
v1 number (10) := 15;
begin 
      declare 
      x1 number (10) :=20;
      begin 
      dbms_output.put_line('i am inner block='||x1);
      end;
dbms_output.put_line('i am outer block='||v1); 
end;

 
================================================================================ 
 
 Q.2) ---  Inner block can access all members from outer block
 
 
set serveroutput on;      
declare 
v1 number (10) := 15;
begin 
      declare 
      x1 number (10) :=20;
      begin 
      dbms_output.put_line('i am inner block='||x1||',' ||v1);
      end;
dbms_output.put_line('i am outer block='||v1);
end;

 

================================================================================

 Q.3) --- outer block can not access member from inner block
 
 
set serveroutput on;      
declare 
v1 number (10) := 15;
begin 
      declare 
      x1 number (10) :=20;
      begin 
      dbms_output.put_line('i am inner block='||x1||v1);
      end;
dbms_output.put_line('i am outer block='||v1||x1);
end;


================================================================================


Q.4) --- if inner and outer block same variable names then its keep stop to self block first.
 
 
set serveroutput on;      
declare 
x1 number (10) := 15;
begin 
      declare 
      x1 number (10) :=20;
      begin 
      dbms_output.put_line('i am inner block='||x1);
      end;
dbms_output.put_line('i am outer block='||x1);
end;


================================================================================


Q.5) 


set serveroutput on;      
declare 
v1 number (10) := 50;
begin 
      begin 
      v1:=70;
      dbms_output.put_line('i am inner block='||v1);
      end;
dbms_output.put_line('i am outer block='||v1);
end;


================================================================================


1) --- Named block---


set serveroutput on;
begin <<outerc>>
declare 
x1 number (10) := 50;
begin 
      declare 
      x1 number (10):= 70;
      begin
      dbms_output.put_line('i am inner block='||outerc.x1);
      end;
dbms_output.put_line('i am outer block='||x1);
end;
end outerc;

================================================================================


Q.1) 


set serveroutput on;
begin <<pqr>>
declare 
v1 number (10) := 70;
begin 
v1 := 90;
       declare
       v1 number(10) := 500;
       begin
       dbms_output.put_line(v1||pqr.v1);
       pqr.v1 := v1+60;
       end; 
dbms_output.put_line(v1);
end;
end pqr;
  

================================================================================

                         --- Practice Quentions---
                         
================================================================================


Q.1) Write a PL/SQL program using a nested block to display two numbers.



set serveroutput on;
declare 
    v1 number(10) := 20;
begin     
    dbms_output.put_line('outer block  = '||v1);
    declare
       v2 number(10) := 10;
    begin 
       dbms_output.put_line('inner block  = '||v2);
       end;
       
end;
    
================================================================================

    
Q.2) Write a nested PL/SQL block where the inner block uses a variable declared in the outer block.



set serveroutput on;
declare 
    v1 number := 20;
begin 
    declare 
      v2 number := v1*5;
    begin 
      dbms_output.put_line('value of v2  = '||v2);
    end;
end;

================================================================================

Q.2) 

set serveroutput on;
declare
   x number :=&x1;
begin 
   declare 
      y number := x*2;
   begin 
      dbms_output.put_line('value of y  = '||y);
   end;
end;


================================================================================
Basic Structure 
================================================================================

DECLARE
   -- Outer block variables
BEGIN
   -- Outer block code

   DECLARE
      -- Inner block variables
   BEGIN
      -- Inner block code
   EXCEPTION
      -- Inner block error handling
   END;

EXCEPTION
   -- Outer block error handling
END;

Outer Block
 ??? a = 10
     ??? Inner Block
         ??? b = 20


================================================================================

Q.1) Write a nested PL/SQL block to display two numbers using outer and inner blocks.



set serveroutput on;
declare 
    v1 number := 17;
begin 
    dbms_output.put_line('value of v1 = '||v1);
    declare 
       v2 number := 08;
    begin 
       dbms_output.put_line('value of v2 = '||v2);
       end;
end;


================================================================================


Q.2) Inner block uses outer variable


set serveroutput on;
declare 
    v1 number := 20;
begin 
    dbms_output.put_line('v1 = '||v1);
    declare
       v2 number := 10;
    begin 
       v2 :=v1*10;
       dbms_output.put_line('v2 = '||v2);
       end;
end;
       
================================================================================

Q.3) Scope of variables


set serveroutput on;
declare 
   a number := 100;
begin 
   declare
     b number := 200;
   begin 
     dbms_output.put_line(a);
     dbms_output.put_line(b);
     end;
  dbms_output.put_line(a);
end;

================================================================================    

Q.4) Same variable name in both blocks



set serveroutput on ;
declare
    v1 number := 45;
begin 
    declare 
        v1 number := 25;
    begin 
          dbms_output.put_line('inner v1 ='||v1);
    end;

   dbms_output.put_line('outer v1 ='||v1);
end;


---Ex: 2) 


set serveroutput on;
declare 
    x number :=20;
begin 
    declare 
       x number := 30;
    begin 
       dbms_output.put_line('inner x ='||x);
    end;
    
  dbms_output.put_line('outer x ='||x);
end;


---Ex: 3) 


set serveroutput on;
declare 
   x number := 08;
begin 
   declare
       y number := 17;
   begin
       dbms_output.put_line('inner block ='||y);
       end;
   dbms_output.put_line('outer block ='||x);
end;

================================================================================


Q.5) Message execution order



set serveroutput on;
begin 
  dbms_output.put_line('Outer Block Started');
    begin 
      dbms_output.put_line('inner Block Started');
    end;
  dbms_output.put_line('Outer Block Started');
end;


================================================================================

Q.6) Calculate square and cube using nested block


set serveroutput on;
declare 
  n number := 3;
begin 
  declare 
     sq number;
     cb number;
  begin 
     sq:= n*n;
     cb:= n*n*n;
     dbms_output.put_line('Square = ' || sq);
     dbms_output.put_line('Cube = ' || cb);
  end;
end;
     
================================================================================


Q.1) 

set serveroutput on;
begin <<pqr>>
declare 
v1 number (10):= 15;
v2 number (10):=10;
begin 
        declare 
        v1 number (10):=50;
        x1 number (10):=70;
        begin 
        dbms_output.put_line(x1||v1||pqr.v1);
        v2:= x1+v1;
        end;
dbms_output.put_line(v1||v2);
end;
end pqr;

================================================================================

Q.1) write plsql block to add new row in t1 table?;


create table t01 (tno number (10),tname varchar2(10),tcost number(10));

select * from t01;

================================================================================

---Insert statement 


set serveroutput on;

declare 
    v1 number(10) := &x1;
    v2 varchar2(10) := '&x2';
    v3 number(10) := &x3;
begin 
    insert into t01 values (v1, v2, v3);

    dbms_output.put_line('Data inserted');
    commit;
end;


   --- example 2) 
   
set serveroutput on;
declare
     v1 number := &x1;
     v2 varchar2 (20):='&x2';
     v3 number := &x3;
begin 
     insert into t01 values (v1,v2,v3);
     dbms_output.put_line('data inserted');
     commit;
end;



================================================================================

--- update statement 

set serveroutput on;
begin
  update t01 set tname = '&v2' where tno = &v1;
  dbms_output.put_line('Data updated');
  commit;
end;

select * from t01;

---example 2) 

set serveroutput on;
begin 
   update t01 set  tno = &v1,tcost = &v3 where tname ='&v1';    --- where madhe jyachi value change karaychi asel te
                                                                   ---takaych jas ki tno ch tcost chenge karaych asel tr ( referance )
   dbms_output.put_line('data updated');
   commit;
end;

---example 3) 
set serveroutput on;
begin 
     update t01 set tname='&v1',tcost=&v2 where tno=&v3;
     dbms_output.put_line('data updated');
     commit;
end;


select * from t01;

================================================================================

---delete statement 

set serveroutput on;
declare
    v1 number(10) := &v1;
begin
    delete from t01
    where tno = v1;
    dbms_output.put_line('Data deleted successfully');
    commit;
end;



---example 2) 

set serveroutput on;
declare 
     v1 number (10):=&v1;
begin 
     delete from t01
     where tno = v1;
     dbms_output.put_line('daleted data');
     commit;
end;



select * from t01;


================================================================================

--set serveroutput on
--declare 
--d1 varchar(120);
--dob date:='&d1';
--
--begin
--d1 :=to_char(dob,'day');
--dbms_output.put_line('day of birth :'|| d1);
--end;

SET SERVEROUTPUT ON
DECLARE
    v_dob DATE;
    v_day VARCHAR2(20);
BEGIN
    v_dob := TO_DATE('&Enter_DOB', 'DD-MM-YYYY');
    v_day := TO_CHAR(v_dob, 'DAY');

    DBMS_OUTPUT.PUT_LINE('Day of Birth : ' || v_day);
END;

set serveroutput on
declare
v1 varchar2(15);
v2 number(30);
v3 date;
begin
select first_name,salary,hire_date into v1,v2,v3
from employees
where employee_id='&e';
dbms_output.put_line(v1 ||' '|| v2 ||' '|| v3);
end;


set serveroutput on
declare
v1 varchar2(20);
v2 varchar2(10);
v11 varchar2(30);
v3 date;
v33 varchar2(10);
v4 number;
v44 number;

begin 
select first_name,last_name,hire_date,salary into v1,v2,v3,v4 from employees where  employee_id='&s';
v11:=v1||v2;
v33:=to_char(v3,'month');
v44:=v4*(15/100);
dbms_output.put_line(v11);
dbms_output.put_line(v33);
dbms_output.put_line(v44);
end;


set serveroutput on;
declare
v1 number;
v2 number;
v3 number;
begin 
select sum(salary),avg(salary),max(salary) into v1,v2,v3 from employees where department_id='&t';
dbms_output.put_line(v1);
dbms_output.put_line(v2);
dbms_output.put_line(v3);
end;

set serveroutput on
declare
    v1 varchar2(20);
    v2 varchar2(20);

begin
 select e.first_name,d.department_name 
 into v1,v2 
 from employees e inner join departments d
 on e.department_id = d.department_id
 where e.employee_id= 100;
 dbms_output.put_line('first_name:'||v1);
 dbms_output.put_line('department_id:'||v2);
end;

--SET SERVEROUTPUT ON;
--DECLARE
--    v1 VARCHAR2(20);
--    v2 VARCHAR2(20);
--BEGIN
--    SELECT e.first_name, d.department_name
--    INTO v1, v2
--    FROM employees e
--    INNER JOIN departments d
--    ON e.department_id = d.department_id
--    WHERE e.employee_id = 100;
--
--    DBMS_OUTPUT.PUT_LINE('Employee Name : ' || v1);
--    DBMS_OUTPUT.PUT_LINE('Department    : ' || v2);
--END;

set serveroutput on
declare
    v1 varchar2(20);
    v2 varchar2(20);

begin
 select e.first_name,l.city
 into v1,v2 
 from employees e inner join departments d
 on e.department_id = d.department_id
 where e.employee_id= 100;
 dbms_output.put_line('first_name:'||v1);
 dbms_output.put_line('department_id:'||v2);
end;

select * from employees;














