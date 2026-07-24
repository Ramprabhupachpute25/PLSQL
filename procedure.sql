
Create Or Replace Procedure Pr1
Is
Begin
 Insert Into Emp10 values(43,'suman','hr',45780);
   Dbms_Output.Put_Line('Data Inserted');
   Commit;
   End;
   
Set  Serveroutput On
execute pr1;

=============================================================================================================

Set  Serveroutput On
Begin
Pr1;
end;

=========================================================================================
--Parametarized procedure
CREATE OR REPLACE PROCEDURE pr2
(
  P_Empid  Number ,
  P_Name Varchar2   ,
  P_Dept Varchar2   ,
  P_Salary  Number
)
IS
BEGIN
  INSERT INTO emp10 
  VALUES (p_empid, p_name, p_dept, p_salary);

  DBMS_OUTPUT.PUT_LINE('Employee inserted successfully');

commit;
END;

SET SERVEROUTPUT ON;

Begin
  pr2(188, 'Ram', 'IT', 45000);
END;



Show Errors Procedure choise;


========================================================================================================================
CREATE OR REPLACE PROCEDURE pr4
(
  p_empid IN NUMBER
)
IS
  v1 NUMBER;
  v2 VARCHAR2(50);
  v3 VARCHAR2(50);
  v4 NUMBER;
BEGIN
  SELECT emp_id, emp_name, dept, salary
  INTO   v1, v2, v3, v4
  FROM   emp10
  WHERE  emp_id = p_empid;

  DBMS_OUTPUT.PUT_LINE(
    v1 || ' ' || v2 || ' ' || v3 || ' ' || v4
  );
END;


SET SERVEROUTPUT ON;
Begin
  pr4(10);   
End;
====================================================================================================

CREATE OR REPLACE PROCEDURE choice
(
  P_Empid In Employees.Employee_Id%Type,
  P_choice in varchar2
)
Is
V1 Employees.First_Name%Type;
V2 Employees.Email%Type;
V3 employees.salary%type;
V_Bonus Number;
V5 Employees.Job_Id%Type;
Begin

 If p_choice='C1' Then
 Select First_Name Into V1 From Employees
 where employee_id=p_empid;
  Dbms_Output.Put_Line(V1);
  
 Elsif p_choice='C2' Then
 Select Email Into V2 From Employees
 where employee_id=p_empid;
  Dbms_Output.Put_Line(V2);
  
  Elsif p_choice='C3' Then
 Select Salary Into V3 From Employees
  where employee_id=p_empid;
 V_Bonus:=V3*0.15;
  Dbms_Output.Put_Line(V_Bonus); 
  
 Elsif p_choice='C4' Then
 Select Job_Id Into V5 From Employees
  where employee_id=p_empid;
  Dbms_Output.Put_Line(V5);
  
  Else
    Dbms_Output.Put_Line('Invalid Choise');
    End If;
    commit;
    End;
==========
SET SERVEROUTPUT ON;
Begin
  choice(101, 'C1');
END;
=========================================================================================================================
CREATE OR REPLACE PROCEDURE login_validation
(
    p_username IN VARCHAR2,
    p_password IN VARCHAR2
)
IS
    v_flag NUMBER := 1;
BEGIN
    -- Username validations
    IF p_username IS NULL THEN
        v_flag := 0;

    ELSIF SUBSTR(p_username, 1, 1) <> 'p' THEN
        v_flag := 0;

    ELSIF LENGTH(p_username) <> 8 THEN
        v_flag := 0;

    ELSIF NOT REGEXP_LIKE(p_username, '@') THEN
        v_flag := 0;
    END IF;

    -- Password validations
    IF p_password IS NULL THEN
        v_flag := 0;

    ELSIF LENGTH(p_password) <> 6 THEN
        v_flag := 0;

    ELSIF SUBSTR(p_password, 1, 1) <> 'n' THEN
        v_flag := 0;

    ELSIF NOT REGEXP_LIKE(p_password, '#') THEN
        v_flag := 0;
    END IF;

    -- Final output
    IF v_flag = 1 THEN
        DBMS_OUTPUT.PUT_LINE('LOGIN SUCCESS');
    ELSE
        DBMS_OUTPUT.PUT_LINE('LOGIN FAILED');
    End If;

End;
===========================
SET SERVEROUTPUT ON;

Begin
  login_validation('prabhu@123', 'n1#234');
End;
========================================================================================================================

--Q.2) location_id take user then display first_name,job_title,email,city,dept_name,
--region_name


create or replace procedure pr002 (n1 number)
is

v1 varchar2 (30);
v2 varchar2 (30);
v3 varchar2 (30);
v4 varchar2 (30);
v5 varchar2 (30);
v6 varchar2 (30);

begin 

select e.first_name,j.job_title,e.email,l.city,d.department_name,r.region_name
Into V1,V2,V3,V4,V5,V6 
from employees e join jobs j
On (E.Job_Id = J.Job_Id) Join 
departments d 
on (e.department_id = d.department_id)
join locations l
On (L.Location_Id = D.Location_Id) 
join countries c
on (l.country_id = c.country_id)
join regions r 
on (c.region_id = r.region_id)
where l.location_id = n1;

dbms_output.put_line(v1||' '||v2||' '||v3||' '||v4||' '||v5||' '||v6);

end;

set serveroutput on;

execute pr002(&n1);


--show errors procedure pr001;

--------------------------------------------------------------------------------

--Q.3) take user dept_id and then display 2nd max salary employees details 


create or replace procedure pr_second_max_sal (p_dept_id number)
is
cursor c1 is


select employee_id,first_name,last_name,email,hire_date,salary from employees
where department_id = p_dept_id and salary = (select max(salary)from employees
where department_id = p_dept_id and salary < (select max(salary)from employees
where department_id = p_dept_id));

begin

for v in c1 loop
dbms_output.put_line(v.employee_id||' '||v.first_name||' '||v.last_name||' '||v.email||' '||v.hire_date||' '||v.salary);
end loop;
end;


Set Serveroutput On
execute pr_second_max_sal(&dept_id);









