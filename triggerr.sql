===============================================


Execute Or Replace  Trigger Trname
Timming
Events(Ddl Or Dml)
On Table Or View
For Each Row
When Condition
Begin
Task
End;


---
Timming:--after/before
Insted Of-View
--
Event-Dml-Insert,Update,Delete
Ddl-Logon,Logoff
--
For Each Row-Row Level Trigger
When Cond-Trigger Execution On Condition

---
Statement Level Trigger-
When Trigger Body Execute For Modified Or Non 
Modified Rows That Trigger Known As Statement Level Trigger
It Is By Default Trigger Type .
--
Row Level Trigger:-
When  Trigger  Body  Execute For Modified Rows Only 
That Trigger Known As Rows Level Trigger
Explicitely Defined For Each Row Of
====================================================================
CREATE TABLE Account_Info
  ( A_No NUMBER,A_Name VARCHAR2(20),A_Bal NUMBER
  );
INSERT INTO account_info VALUES
  (11,'ramesh',2100
  );
INSERT INTO Account_Info VALUES
  (12,'suresh',2200
  );
INSERT INTO Account_Info VALUES
  (13,'ganesh',2300
  );
INSERT INTO Account_Info VALUES
  (11,'hitesh',2100
  );
INSERT INTO Account_Info VALUES
  (11,'thugesh',2400
  );


Update Account_Info
Set A_No=14 Where A_Name='hitesh';


Update Account_Info
Set A_No=13 Where A_Name='thugesh';





Create Table  T40(Tno Number,Tname Varchar2(20));
Insert Into T40 Values(11,'ram');
Insert Into T40 Values(12,'shyam');
Insert Into T40 Values(13,'raghu');

Create Table  T50(Tno Number,Tname Varchar2(20));
Insert Into T50 Values(21,'ram');
Insert Into T50 Values(22,'hari');
Insert Into T40 Values(11,'ram');

Select * From T50;
============================================
Create Or Replace Trigger Tr1
After Delete or update 
On T40
Begin
Insert Into T50 values(29,'sagar');
End;
=============
Delete From T40
Where Tno=120;
=========================================

CREATE OR REPLACE TRIGGER Tr3
AFTER DELETE
ON T40
FOR EACH ROW
BEGIN
   Insert Into T50 
   VALUES (24, 'soham');
END;

Update T40
Set Tname='bablu'
where tno=12;

Select * From T50;

Select * From User_Triggers;


Create Or Replace Tr1
Before Delete Or Update Or Insert
On T40
Begin 
If Inserting Then
Delete From T50;
Elsif Deleting
Then Insert Into T50 Values(50,'farukh')
Else
Raise_Application_Error(20007,'updation not allowed');
End If;
end;

=========================================================
create table transaction_audit(pr_ano number(10),nw_ano number(10),
pr_aname varchar2(20),nw_aname varchar2(20),pr_abal number(10),
nw_abal number(10),login_name varchar2(20),tr_date timestamp);

select * from transaction_audit;

Create Or Replace Trigger Audit_Tr
After Insert Or Update Or Delete
On Account_Info
For Each Row
Begin
Insert Into Transaction_Audit Values(
:Old.A_No,:New.A_No,:Old.A_Name,:New.A_Name,:Old.A_Bal,:New.A_Bal,User,Sysdate);
End;
Select * From Account_Info;

Update Account_Info
Set A_Name='ram'
Where A_No=13;

-- have to create table

Create Or Replace  Trigger Logon_Tr
After Logon
On Schema
Begin
Insert Into User_Details Values(User_Name,Sysdate,Logon);
end;