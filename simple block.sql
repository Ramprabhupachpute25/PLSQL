

---types of plsql blocks---



Q.1) write plsql program to dia\splay 


set serveroutput on
begin 
dbms_output.put_line('welcome to plsql');

end;

Q.2) write plsql program to diplay addition of two no ?

set serveroutput on
declare 
n1 number(10):=15;
n2 number(10):=20;
n3 number(10);

begin 

n3:=n1+n2;

dbms_output.put_line('addition of two no is' || n3);

end;

================================================================================

Q.3) write plsql program to diplay addition of given no ?

set serveroutput on
declare 
n1 number(10):=&x1;
n2 number(10):=&x2;
n3 number(10);

begin 

n3:=n1+n2;

dbms_output.put_line('addition of two no is' || n3);

end;

================================================================================

Q.1) write the olsql program to print hello 


set serveroutput on 
begin 
dbms_output.put_line('Hello');
end;


set serveroutput on 
begin 
dbms_output.put_line('Hello Surya');
end;


set serveroutput on 
begin 
dbms_output.put_line('Hello Surya Films');
end;

================================================================================

Q.2) write the olsql program to print integer 


set serveroutput on 
begin 
dbms_output.put_line(2000);
end;


set serveroutput on 
begin 
dbms_output.put_line(1708);
end;

================================================================================


                                      ---User Variable---


Q.1) value declaration to print hello 

set serveroutput on ;
declare
a varchar2(20);
begin 
a:='Hello';
dbms_output.put_line(a);
end;
/
================================================================================

Q.2) value take from user and print hello 


set serveroutput on ;
declare 
a varchar2(20);
begin 
a:='&v1';
dbms_output.put_line(a);
end;
/

================================================================================

Q.3) write a plsql program value take from user and perform addition 

set serveroutput on;
declare 
a number (5):='&v1';
b number (5):='&v2';
c number (5):=a+b;
begin 
dbms_output.put_line ('the addtion' ||c);
end;
/


set serveroutput on 
declare 
a number (5):='&val';
b number (5):='&val';
begin 
dbms_output.put_line('the additon'||(a+b));
end;
/

================================================================================

                                --- Constant Variable---
                                
                    ---constant variable its the value does not change---                           
================================================================================         
                                
                                
                                                             
set serveroutput on ;
declare  
a constant number (3):=100;
begin 
dbms_output.put_line(a);
end;
/
                                
================================================================================                               
                                
                                
Q.1) Accept DOB from user and display birth month only                              
                                
                                
set serveroutput on ;
declare 
DOB date :='&v1';
v1 varchar2(20);
begin 
v1 := to_char(DOB,'month');
dbms_output.put_line('birth month is ='||v1);
end;

================================================================================                                
                                
Q,2) display full day in english                              
                                
                                
set serveroutput on ;
declare 
DOB date :='&v1';
v1 varchar2(20);
begin 
v1 := to_char(DOB,'day');
dbms_output.put_line('birth month is ='||v1);
end;

================================================================================                                


Q.3) year spelled out in english 


set serveroutput on ;
declare 
DOB date :='&v1';
v1 varchar2(20);
begin 
v1 := to_char(DOB,'year');
dbms_output.put_line('birth month is ='||v1);
end;

================================================================================                                


Q.4) user give full name and display only first_name in upper case 


set serveroutput on ;
declare 
full_name varchar2(50):='suraj shingire';  
first_name_upper varchar2(30);
begin 
first_name_upper := upper(substr(full_name, 1,instr(full_name,' ')-1));
dbms_output.put_line(first_name_upper);
end;

================================================================================                                


Q.5) take ammount from user and get 18% tax on given ammount 


set serveroutput on ;
declare 
ammount number(20) :='&v1';
v1 number(20);
begin 
v1 := ammount*18/100;
dbms_output.put_line('the tax is ='||v1);
end;

================================================================================                                

Q.6) display user name from david***** this type 

set serveroutput on ;
declare 
ename varchar2(20):='David';
v1 varchar2(20);
begin 
v1 := Rpad(ename,length(ename)*2,'*');
dbms_output.put_line(v1);
end;

================================================================================                                


Q.7) 

set serveroutput on ;
declare 
n1 number(10) :='&x1';
n2 number(20) :='&x2';
Q number (10);
R number (10);
begin 
Q := n1/n2;
R := mod(n1,n2);
dbms_output.put_line(Q||R);
end;

================================================================================                                

 Q.8) write a plsql program to Create a salary slip
 
 
set serveroutput on; 
declare 
basic_salary number(10) := &v1;
hra number (10);
pf number (10);
tax number (10);
DA number (10);
insurance number (10);
Bonus number (10);
deduction number (10);
sal_cal number (10);
net_sal number (10);

begin

tax:=basic_salary*0.04/100;
hra:=basic_salary*0.40/100;
pf:=basic_salary*0.07/100;
DA:=basic_salary*0.03/100;
insurance:= 1500;
Bonus:=basic_salary*0.05/100;
    
deduction:=tax+pf+insurance;
sal_cal:=basic_salary+hra+DA+Bonus;
    
net_sal:=sal_cal-deduction;
    
dbms_output.put_line('basic salary ='||basic_salary);
dbms_output.put_line('tax ='||tax);
dbms_output.put_line('pf deduct ='||pf);
dbms_output.put_line('hra added ='||hra);
dbms_output.put_line('DA added ='||DA);
dbms_output.put_line('Bonus added ='||Bonus);
dbms_output.put_line('insurance deducted ='||insurance);
dbms_output.put_line('your net/inhand salary is ='||net_sal);
    
end;
    
================================================================================                             

   
Q.9) Enter Car price and show the all including price on road price 


set serveroutput on; 
declare 
Showroom_Price   number   (20) := &x1;
RTO_tax          number   (10);
Insurance        number   (10);
FASTag_NO_Plate  number   (20);
Handling_Charges number   (10);
Warranty         varchar2 (5)  := 3;
Accessories      number   (10);
extra_charges    number  (10);
ON_Road_Price    number  (20);

begin 

RTO_tax           :=  Showroom_Price * 0.20;
Insurance         :=  Showroom_Price * 0.05;
FASTag_NO_Plate   :=  Showroom_Price * 0.04;
Handling_Charges  :=  Showroom_Price * 0.03;
Accessories       :=  Showroom_Price * 0.05;
extra_charges     :=  Showroom_Price * 0.01;

ON_Road_Price:=Showroom_Price+RTO_tax+Insurance+FASTag_NO_Plate+Handling_Charges+Accessories+extra_charges;
dbms_output.put_line('Your Car on Road price is :'||ON_Road_Price);
end;


=============================================================================================================================                              


Q.10) Enter base fare & per km rate and calculate cab trip cost.




set serveroutput on;
declare

base_fare number   (10) := &v1;
per_km_rate number (10) := &v2;
total_km number    (10) := &v3;

    Trip_cost number (20);
  
  begin 
  
  Trip_cost := base_fare +(per_km_rate * total_km); 
  

dbms_output.put_line('base fare    : '|| base_fare);
dbms_output.put_line('per km rate  : '|| per_km_rate);
dbms_output.put_line('Total Amount : '|| Trip_cost);

end;


================================================================================

Q.11) Enter car rent per day and number of days, then calculate total rent.


set serveroutput on;
declare 

rent_per_day number (10) := &v1;
Days number (10) := &v2;
Total_rent number (10);

begin 

Total_rent := rent_per_day*Days;


dbms_output.put_line('Rent Per Day    : '|| rent_per_day);
dbms_output.put_line('Days    : '|| Days);
dbms_output.put_line('Total Amount    : '|| Total_rent);

end;

================================================================================

Q.1) 

set serveroutput on;
declare 

x1 number (10) := 5;
x2 number (10) := 7;
begin 

x1:=x1+x2;
x2:=x1+x2;
dbms_output.put_line(x1|| x2);

x1:= x2-5;
x2:= x1+10;

dbms_output.put_line(x1||x2);

x1:= x1+x2+3;
x2:=x1-x2;
dbms_output.put_line(x1||x2);

x1:=x2;
x2:=x1;
dbms_output.put_line(x1||x2);
end;


================================================================================

Q.2) 

set serveroutput on;
declare 

v1 number(10) := 20;
v2 number(10) := 30;

begin 

v1:= v1+v2+5;
v2:= v1-v2;
dbms_output.put_line(v1||v2);

v1:=v1+v2;
v2:=v1-10;
dbms_output.put_line(v1||v2);


v1:=(v1+v2)-v1;
v2:=(v1-v2)+10;
dbms_output.put_line(v1||v2);
end;



================================================================================

Q.3) 


set serveroutput on;
declare 

n1 number(10) := 15;
n2 number(10) ;

begin 

n1:=n1+n2;
n2:=n1+n2;
dbms_output.put_line(n1||n2);

n1:= 7;
n2:= n1+3;
dbms_output.put_line(n1||n2);

n1:=n1+n2;
n2:=n1+n2;
dbms_output.put_line(n1||n2);
end;

================================================================================

 ---variables indepth and keywords---
 
================================================================================
 
 ---Q.1) default keyword :- 
 
 
 set serveroutput on;      ---error---     If no value is provided, the default value is automatically used.
 declare
 
 v1 number (10):= 20;
 v2 number (10):= 30;
 
 begin 
 
 v1:=50;
 v1:= default 70;
 dbms_output.put_line(v1||v2);
 end;
 
 
================================================================================
 
 ---Q.2) constant keyword :- 
 
 set serveroutput on;
 declare
 
 x1 constant number(10):=15;       ---error---    it is used to declare a variable whose value cannot be changed once it is assigned.
 begin 
 x1:= 30
 dbms_output.put_line(x1);
 end;
 
================================================================================
 ---Q.3) not null :- 
                                       --- that ensures a variable, parameter, or column must have a value and cannot be NULL.
 
 set serveroutput on;
 declare
 
 
 n1 number(10) not null :=50;
 begin 
 
 n1:=80;
 dbms_output.put_line(n1);
 end;
 
 
================================================================================ 
 Q.3) not null default 
 
 

 set serveroutput on;
 declare
  v_city varchar2(20) not null default 'Pune';
begin
  DBMS_OUTPUT.PUT_LINE(v_city);
end;


================================================================================ 
 
 ---Q.4) Declare keyword :- 
 
 
  set serveroutput on;
 declare
 
 x1 constant number(10) not null :=50;        ---error---  it is used to declare variables, constants, cursors, records,
                                                 ---and exceptions before executing the program logic.
 
begin 

x1:=70;

dbms_output.put_line(x1);
 end;
 
 
================================================================================ 
 
 Q.1) Appect n1=? ,n2=? display quetiont and remainder in plsql code
 
 
 
 set serveroutput on;
 declare 
 
 n1 number (10) :=&n1;
 n2 number (10) :=&n2;
quotient number;
remainder number;

 begin 
 
 quotient := n1/n2;
 remainder := mod(n1,n2);
 dbms_output.put_line('quotient='||quotient);
 dbms_output.put_line('remainder='||remainder);
 end;
 
================================================================================ 
 
 Q.2) Appect ename=? display lex*****
 

 set serveroutput on;
 declare 
 
 ename varchar2(10) :='&n1';
 v1 varchar2(10);
 begin
 
 v1 := rpad(ename,length(ename)*2,'*');
 dbms_output.put_line('ename='||v1);
 end;
 
 
 
 
================================================================================
 
 
 Nested plsql block 
 
================================================================================
 
 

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
 
 
 
 
 
 
 
 
 
 
 
 