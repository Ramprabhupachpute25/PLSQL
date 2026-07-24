Create Or Replace Procedure Pr6
(N1 In Number,N2 Out Number)
Is 
Begin
N2:=N1*0.25;
End;

Variable V1 Number;
Execute Pr6(8000,:V1);
Print V1;
=========
set serveroutput on
Declare 
X1 Number(10);
Begin
Pr6(10000,X1);
Dbms_Output.Put_Line(X1);
End;
========================================================================================

CREATE OR REPLACE PROCEDURE Pr7
(
  Eid       IN  NUMBER,
  Fullname  OUT VARCHAR2,
  Bonus     OUT NUMBER
)
IS
  V2 NUMBER(10);
BEGIN
  SELECT First_Name || ' ' || Last_Name,
         Salary
  INTO   Fullname, V2
  FROM   Employees
  WHERE  Employee_Id = Eid;

  Bonus := V2 * 0.20;
END;



Variable X1 Varchar2(40);
Variable X2 Number;
Execute Pr7(101,:X1,:X2)
Print X1;
Print X2;
=================================
CREATE OR REPLACE PROCEDURE Pr8
(
  Did       In  Number,
  Sum_Sal Out Number,
avrage   Out Number,
maax out number
)
Is
  V1 NUMBER(10);
BEGIN
  Select 
         Sum(Salary),Avg(Salary),Max(Salary)
  INTO   sum_sal,avrage,maax
  From   Employees
  WHERE  department_id = did  ;
END;

Variable X1 Number;
Variable X2 Number;
Variable X3 Number;
Execute Pr8(90,:X1,:X2,:X3)
Print X1;
Print X2;
print x3;
========================================================================================

CREATE OR REPLACE PROCEDURE Pr9
(
  Did       In  Number,
  Sum_Sal Out Number,
avrage   Out Number,
maax out number
)
Is
--  V1 NUMBER(10);
BEGIN
  Select 
         Sum(Salary),Avg(Salary),Max(Salary)
  INTO   sum_sal,avrage,maax
  From   Employees
  WHERE  department_id = did  ;
End;
============================
set serveroutput on
Declare 
x1 Number(10);
X2 Number(10);
X3 Number(10);

Begin
Pr9(100,x1,x2,x3);

Dbms_Output.Put_Line(X1||' '||x2||' '||x3);
End;

==========================================================================
Create Or Replace Procedure Pr10
(Eid In Number,
Nam Out Varchar2,
Dept Out Varchar2,
Hiring Out Date,
Jobid Out Varchar2
)
Is
Begin
Select e.First_Name,d.Department_Name,e.Hire_Date,e.Job_Id Into
Nam,Dept,Hiring,Jobid From Employees E
Join Departments d
On E.Department_Id=D.Department_Id
Where e.Employee_Id=Eid;
End;
--
set serveroutput on
Declare 
X1 Employees.First_Name%Type;
X2 Departments.Department_Name%Type;
X3 Employees.Hire_Date%Type;
x4 employees.job_id%type;
Begin
Pr10(100,x1,x2,x3,x4);

Dbms_Output.Put_Line(X1||'- '||X2||'- '||X3||'- '||x4);
End;
=========================
CREATE OR REPLACE PROCEDURE pr11
(
  did IN  NUMBER,
  sal OUT NUMBER)
IS
BEGIN
  SELECT salary
  INTO   sal
  FROM (
        SELECT salary,
               DENSE_RANK() OVER (ORDER BY salary DESC) rnk
        FROM   employees
        WHERE  department_id = did
       )
  WHERE rnk = 2;
End;
=======================
set serveroutput on
Declare 
x1 Number(10);


Begin
Pr11(90,x1);

Dbms_Output.Put_Line('second highest salary:'||X1);
End;


--show error procedure pr11;

SELECT department_id, salary
From Employees
where department_id=90
Order By Salary Desc;


 
;












==============================================================================
--Write Procedure To Return Rows Or Full Table;
--?
Create Procedure Search_Pro
( C1 Out Sys_Refcursor)
Is
Begin
Open C1 For 
Select * From Employees;
End;

===========
SET SERVEROUTPUT ON;

DECLARE
  c2 SYS_REFCURSOR;
  v1 employees%ROWTYPE;
BEGIN
  search_pro(c2);

  LOOP
    FETCH c2 INTO v1;
    EXIT WHEN c2%NOTFOUND;

    DBMS_OUTPUT.PUT_LINE(
      v1.employee_id || ' ' ||
      v1.first_name  || ' ' ||
      v1.salary
    );
  END LOOP;

  CLOSE c2;
End;
=======================================================================================
Create Or Replace Procedure Search_Dept
( C1 Out Sys_Refcursor,n1 in number)
Is
Begin
Open C1 For 
Select * From Employees
where department_id=n1;
End;

SET SERVEROUTPUT ON;
DECLARE
  c2 SYS_REFCURSOR;
  v1 employees%ROWTYPE;
Begin
  search_dept(c2,90);

  LOOP
    FETCH c2 INTO v1;
    EXIT WHEN c2%NOTFOUND;

    DBMS_OUTPUT.PUT_LINE(
      v1.employee_id || ' ' ||
      V1.First_Name  || ' ' ||
      V1.Salary || ' ' ||
      v1.department_id
    );
  END LOOP;
 Close C2;
End;
=============================================================================
Create Or Replace Procedure Search_job
( C1 Out Sys_Refcursor,n1 in varchar2)
Is
Begin
Open C1 For 
Select * From Employees
where job_id=n1;
End;

SET SERVEROUTPUT ON;
DECLARE
  c2 SYS_REFCURSOR;
  v1 employees%ROWTYPE;
Begin
  search_job(c2,'IT_PROG');

  LOOP
    FETCH c2 INTO v1;
    EXIT WHEN c2%NOTFOUND;

    DBMS_OUTPUT.PUT_LINE(
      v1.employee_id || ' ' ||
      V1.First_Name  || ' ' ||
      V1.Salary || ' ' ||
      v1.department_id
    );
  END LOOP;
 Close C2;
End;
============================
--Pragma Autononous_Transaction;
--
--
--delete from emp2;
--
--create or replace procedure pro_roll











