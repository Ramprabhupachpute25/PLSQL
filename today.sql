
set serveroutput on
begin
DBMS_output.put_line('welcome to plsql');
end;

set serveroutput on
declare
n1 number(20) :=15;
n2 number(20) :=12;
n3 number;
begin
n3 := n2+n1;
dbms_output.put_line('addition is '||n3);
end;

--ampersannddd
set serveroutput on
declare
 DOB date :='&x1';
 v1 varchar2(10);
 
 begin
 v1 := to_char(DOB,'MONTH');
 dbms_output.put_line('birth month is:'||v1);
 end;
 

 set serveroutput on
declare
 DOB date :='&x1';
 v1 varchar2(10);
 
 begin
 v1 := to_char(DOB,'day');
 dbms_output.put_line('birth day is:'||v1);
 end;
 
 
 set serveroutput on
declare
 DOB date :='&x1';
 v1 varchar2(10);
 
 begin
 v1 := to_char(DOB,'YYYY');
 dbms_output.put_line('birth YYYY is:'||v1);
 end;
 
 set serveroutput on
declare
 full_name VARCHAR2(30):='&X1';
 first_name varchar(10);
 
 
 begin
 first_name:=substr(full_name,1,instr(full_name,' '));
 DBMS_OUTPUT.PUT_LINE('FULLNMAE:'||NAME||' '||LAST_NAME);
 
 end;
 
 set serveroutput on
 declare
 amount number(10):='&x';
 tax_amount number(10);
 
begin
tax_amount := amount*(18/100);
dbms_output.put_line('tax is:' || tax_amount);
end;
 
 
 set serveroutput on
 declare
 name varchar2(10):='&s';
 padname varchar2(10);

 begin
 padname := rpad(name,length(name)*2,'*');
 dbms_output.put_line('name with padding is:' ||padname);
 end;
 
 
 set serveroutput  on
 declare
 n1 number(10):='&x1';
 n2 number(10):='&x2';
 remi number(10);
 quo number(10);
 begin
 
 remi:=mod(n1,n2);
 quo:=n1/n2;
 dbms_output.put_line(remi);
 dbms_output.put_line(quo);
 end;
 
 
 
 
 
  