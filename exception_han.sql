EXCEPTION--
  abnormal termination OF program Cause OF Logical Error
EXCEPTION
  Handling:-- Handle Logical Errors TO Help,Maintain Execution Flow OF Running Program
  --Types Of Exception--
  1]Predefined Excecption 
  2]Non predefined Exception
  3]USER Defined EXCEPTION
  1]Predefined
EXCEPTION:- It IS System Defined NAMED
EXCEPTION
  Implicitely Raised OR Caused. Too_Many_Raised Zero_Divide No_Data_Found Invalid_Cursor Dup_Val_On_Index 2]Non-Predefined
EXCEPTION
  -
  it
Is
  Unnamed Exception. It IS Assocoiated
WITH System Defined Error Code. Implicitely Raised
Or Caused. 
3]USER Defined EXCEPTION:- It IS Explicitely Defined BY Programmed.
  SET SERVEROUTPUT ON;
DECLARE
  v1 NUMBER;
BEGIN
  SELECT salary INTO v1 FROM employees WHERE first_name = 'David';
  DBMS_OUTPUT.PUT_LINE(v1);
  DBMS_OUTPUT.PUT_LINE('hello');
EXCEPTION
WHEN TOO_MANY_ROWS THEN
  DBMS_OUTPUT.PUT_LINE('More than one row returned. Use cursor.');
END;
=============================================================================================
SET SERVEROUTPUT ON;
DECLARE
  V1 NUMBER:=&n;
  V2 NUMBER:=&t;
  v3 NUMBER;
BEGIN
  v3:=v1/v2;
  DBMS_OUTPUT.PUT_LINE(v3);
  DBMS_OUTPUT.PUT_LINE('hello');
EXCEPTION
WHEN Zero_Divide THEN
  Dbms_Output.Put_Line('zero error');
END;
==================================================================
SET SERVEROUTPUT ON;
DECLARE
  v1 NUMBER;
BEGIN
  SELECT salary INTO v1 FROM Employees WHERE first_name = 'ajay';
  DBMS_OUTPUT.PUT_LINE(v1);
  DBMS_OUTPUT.PUT_LINE('hello');
EXCEPTION
WHEN no_data_found THEN
  DBMS_OUTPUT.PUT_LINE('no record found');
END;
==========================================================================================================
SET SERVEROUTPUT ON
DECLARE
  CURSOR c1
  IS
    SELECT * FROM employees FOR UPDATE OF salary;
  v1 c1%ROWTYPE;
BEGIN
  FETCH c1 INTO v1;
  FETCH c1 INTO v1;
  FETCH c1 INTO v1;
  UPDATE employees SET salary = salary + 5000 WHERE CURRENT OF c1;
  DBMS_OUTPUT.PUT_LINE('3rd row salary updated');
  CLOSE C1;
EXCEPTION
WHEN Invalid_Cursor THEN
  DBMS_OUTPUT.PUT_LINE('check cursor properly');
END;
================================================================================
SELECT * FROM emp66;
SET Serveroutput ON
BEGIN
  INSERT INTO Emp66 VALUES
    (10,'ram','account',24
    );
EXCEPTION
WHEN Dup_Val_On_Index THEN
  DBMS_OUTPUT.PUT_LINE
  (
    'duplicate eid not allowed'
  )
  ;
END;





Insert Into Emp66
value(

SET SERVEROUTPUT ON;

DECLARE
  x1 EXCEPTION;
  PRAGMA EXCEPTION_INIT(x1, -1400);
BEGIN
  INSERT INTO emp66
  VALUES (NULL, 'ram', 'court', 23);

  DBMS_OUTPUT.PUT_LINE('data inserted');

EXCEPTION
  WHEN x1 THEN
    DBMS_OUTPUT.PUT_LINE('NULL not allowed in PRIMARY KEY');
End;
============================================================================
SET SERVEROUTPUT ON;

DECLARE
  dup_err EXCEPTION;
  PRAGMA EXCEPTION_INIT(dup_err, -1);
BEGIN
  INSERT INTO emp66
  VALUES (10, 'ram', 'court', 23);

  DBMS_OUTPUT.PUT_LINE('Data inserted');

EXCEPTION
  WHEN dup_err THEN
    DBMS_OUTPUT.PUT_LINE('Duplicate value not allowed');
End;
=================================================================================================
SET SERVEROUTPUT ON;

DECLARE
  z_err EXCEPTION;
  PRAGMA EXCEPTION_INIT(z_err, -1476);
BEGIN
  v_result := 10 / 0;

EXCEPTION
  WHEN z_err THEN
    DBMS_OUTPUT.PUT_LINE('Division by zero error');
End;
====================================================================================
User-Defined Exception;

Set  Serveroutput On
Declare
Age Number(10):=&y;
V1 Exception;
Begin
If Age > 21 Then
  Dbms_Output.Put_Line('eligible for vote');
  Else 
  Raise V1;
  End If;
    Dbms_Output.Put_Line('pls submit kyc');
      Dbms_Output.Put_Line('vote done');
      
    Exception
    When V1 Then 
      Dbms_Output.Put_Line('invalid age');
      End;
===================================================================================================================
Set  Serveroutput On
Declare
Age Number(10):=&y;
V1 Exception;
Begin
If Age > 21 Then
  Dbms_Output.Put_Line('eligible for vote');
  Else 
  Raise V1;
  End If;
    Dbms_Output.Put_Line('pls submit kyc');
      Dbms_Output.Put_Line('vote done');
      
    Exception
    When V1 Then 
      Dbms_Output.Put_Line('invalid age');
      End;
===========================================================================================================
Set  Serveroutput On
Declare
s1 Number(10);
V1 Exception;
Begin
Select Salary Into S1 From Employees
Where Employee_Id=&y;
If S1 Between 15000 and 25000 Then
  Dbms_Output.Put_Line('eligible for Loan');
  Else 
  Raise V1;
  End If;
    Dbms_Output.Put_Line('pls submit kyc');
      Dbms_Output.Put_Line('Loan approved');
      
    Exception
    When V1 Then 
      Dbms_Output.Put_Line('Not eligible for Loan');
      End;
=============================================================================================
Set  Serveroutput On
Declare
S1  Date;
s2 varchar2(20);
V1 Exception;
Begin
Select hire_date Into S1 From Employees
Where Employee_Id=&y;
S2:=Trim(To_Char(S1,'day'));
If S2 in( 'Monday','tuesday','wednesday','thursday','friday', 'Saturday' )Then
  Dbms_Output.Put_Line('Joining success');
  Else 
  Raise V1;
  End If;
    Dbms_Output.Put_Line('pls submit kyc');
      Dbms_Output.Put_Line('joined into OUR company');
      
    Exception
    When V1 Then 
      Dbms_Output.Put_Line('Not eligible joining');
      End;

=================================================================================
Set  Serveroutput On
Declare
S1  Date;
S2 Varchar2(20);
--v1 exception;
Begin
Select hire_date Into S1 From Employees
Where Employee_Id=&y;
S2:=Trim(To_Char(S1,'day'));
If S2 in( 'Monday','tuesday','wednesday','thursday','friday', 'Saturday' )Then
  Dbms_Output.Put_Line('Joining success');
  Else 
--  raise v1;
  Raise_application_error(-20003,'joining at weekend not possible');
  End If;
    Dbms_Output.Put_Line('pls submit kyc');
      Dbms_Output.Put_Line('joined into OUR company');
      
--    Exception
--    When V1 Then 
--      Dbms_Output.Put_Line('Not eligible joining');
      End;
======================================================================================

Set  Serveroutput On
Declare
S1 number(10);
--s2 varchar2(20);
V1 Exception;
Begin
Select sum(salary) Into S1 From Emp10
Where Emp_Id=&y;

If S1 >35000 Then
  Dbms_Output.Put_Line('valid salary');
  Else 
  Raise V1;
  End If;
    Dbms_Output.Put_Line('salary credited');
      Dbms_Output.Put_Line('transaction done');
      
    Exception
    When V1 Then 
      Update Emp10
      Set Salary=50000
      Where Emp_Id=1;
      Dbms_Output.Put_Line('salary updated');
      When V1 Then 
--      Delete From Emp10
--      where 
      End;




select * from emp10;







  