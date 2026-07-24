Create Or Replace Package Bank
Is
Procedure Pr1;
Function F1 
Return Number;
V1 Varchar2(10):='Ajay';
End;

--show error package bank;

Create Or Replace Package Body Bank
Is
Procedure Pr1
Is 
Begin
Dbms_Output.Put_Line('i am procedure' ||V1);
End pr1;
Function F1 
Return Number
Is
Begin
Return 25;
End f1;
End bank ;

SET SERVEROUTPUT ON;

BEGIN
  Bank.Pr1;
  DBMS_OUTPUT.PUT_LINE(Bank.F1);
END;


Create Or Replace Package Report_Data
Is
Procedure Pr1;
Procedure Pr2;
Function F1
Return Number;
Function F2
Return Number;
End Report_Data;

Create Or Replace Package Body Report_Data
Procedure Pr1(
n1 in number)
Is
V1 Varchar2(10);
v2 VARCHAR2
Begin
Select First_Name,Email,Salary Into V1,V2,V3 From Employees
Where Employee_Id=N1;
End pr1;

Procedure Pr2(
N2 In Number)
Is 
Begin
Select D.Department_Name,L.City
From Departments D
Join Locations l
On D.Location_Id=L.Location_Id
Where D.location_Id=N2;
End Pr2;

Function F1
(n3 number)
Return Number
Is
sal number(10);
v4 number(20);
Select Salary Into Sal 
From Employees
Where Employee_Id=n3;
V4:=Sal*0.20;
Retutn V4;
end f1;

Function F2
(N1 Number)
Return Number
Is
V5 Number(10);
Begin
Select Length(First_Name||Last_Name) Into V5
From Employees Where Employee_Id=N1;
Return N1;
End F2;
end report_data;