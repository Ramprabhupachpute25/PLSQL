--nested procedure
Create Or Replace Procedure Pr1
Is
Procedure Pr2
Is
Begin
Dbms_Output.Put_Line('i am inner pr');
End;
Begin
Pr2;
Dbms_Output.Put_Line('im outer pr');
End;

Set Serveroutput On;
Execute Pr1;
============================================================================================================================
--nested funnction
Create Or Replace Function F1

Return Varchar2
Is
V1 Number(10);
Function F2
return number
Is
Begin
Return 500*0.18;
End;
Begin
V1:=F2();
Return 'Tax is'||V1;
End;

Select F1() From Dual;
=======================================
Create Or Replace Function F1
(did number)
Return Varchar2
Is
V_avg Number(10);
Function F2
return number
Is
V1 Number;
V2 Number;
v3 number;
Begin
Select Sum(Salary),Avg (Salary),Min(Salary) Into V1,V2,V3
From Employees 
Where Department_Id=Did;
return v2;
End f2;
Begin
V_avg := F2;
If Mod(V_Avg,2)=0 Then
return 'salary is even';
Else 
 return 'salary is odd';
End If;
End f1;

Select F1(&u) From dual; 

====================================== 
