Create Or Replace Function Tax
Return Number
Is
Begin
Return 5000*0.15;
End;

--****
Select Tax()From Dual;
--****

set serveroutput on
Declare 
V1 Number(10);
Begin
V1:=Tax();
Dbms_Output.Put_Line(V1);
End;
===========================================================================================
Create Or Replace Function Taax
(V1 Number
)
Return Number 
Is
Begin
Return v1*0.20;
End;

Select Salary ,Taax(Salary) From Employees Where Employee_Id='&t';
========================================================================

Create Or Replace Function avvg
(dept_id Number
)
Return Number 
Is
V1 Number;
V2 Number;

Begin
Select Sum(Salary),Count(Salary) Into V1,V2
From Employees Where Department_Id=Dept_Id;

return v1/V2;

End;

Select Avvg(Department_Id) From Departments 
where department_id=&Y;

Select Avg(Salary),Department_Id From Employees 
Group By Department_Id;
========================================================================
--joining Date
Create Or Replace Function Join_Date
(emp_id Number
)
Return date 
Is
V1 date;

Begin
Select Hire_Date Into V1
From Employees Where employee_id=emp_id;

return v1;

End;

Select Join_Date(150) As Joining From Dual;
=============================================================================
CREATE OR REPLACE FUNCTION operation
(
  n1 NUMBER,
  n2 NUMBER,
  p_operation VARCHAR2
)
RETURN NUMBER
IS
BEGIN
  IF p_operation = 'c1' THEN
    RETURN n1 + n2;

  ELSIF p_operation = 'c2' THEN
    RETURN n1 - n2;

  ELSIF p_operation = 'c3' THEN
    RETURN n1 * n2;

  ELSIF p_operation = 'c4' THEN
    IF n2 = 0 THEN
      RAISE_APPLICATION_ERROR(-20001, 'Division by zero not allowed');
    END IF;
    RETURN n1 / n2;

  Else
    return 'invalid operation cchoise';
  END IF;
END;



Select Operation(10, 5, 'c1') From Dual; 
==================================================================================
Create Or Replace Function Location_City
(did Number
)
Return varchar2
Is
V1 varchar2(20);

Begin
Select l.City Into V1
From Locations l
Join Departments D
On L.Location_Id=D.Location_Id
Where d.department_id=did;

return v1;

End;

Select Location_City(90) As City From Dual;
========================================================
Show Errors Function Location_City;
Select * From Locations;
==============================================================================================
--maximum number
CREATE OR REPLACE FUNCTION get_max
(
  n1 IN NUMBER,
  n2 IN NUMBER,
  n3 IN NUMBER
)
RETURN NUMBER
IS
  v_max NUMBER;
BEGIN
  IF n1 >= n2 AND n1 >= n3 THEN
     v_max := n1;
  ELSIF n2 >= n1 AND n2 >= n3 THEN
     v_max := n2;
  ELSE
     v_max := n3;
  END IF;

  RETURN v_max;
End;
================
SET SERVEROUTPUT ON;
BEGIN
  DBMS_OUTPUT.PUT_LINE('Max value is: ' || get_max(10, 45, 30));
End;
==========================================================================


