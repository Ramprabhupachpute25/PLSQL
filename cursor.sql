**
CURSOR:= it
IS
  SQL private memory OR it
IS
  apointer OF SQL private area it has two types-
  1]Implicit CURSOR 
  2]Explicit CURSOR implicit
      CURSOR--
        it
      IS
        declared AND managed BY oracle server implicitely it
      IS
        used TO keep track OF a DML trasaction that
      IS
        INSERT,
      UPDATE,
      DELETE it has three attributes 1)SQL%rowcount-
      it
    IS
      used TO
      RETURN NUMBER OF OR COUNT OF modified row which done BY implicit
      CURSOR 2)sql%found-
it
IS
  used TO
  RETURN BOOLEAN value. i.e true OR false
  IF modified row foundin implicit
    CURSOR THEN
      BOOLEAN flag
      RETURN true
    ELSE
      RETURN false. 3)sql%notfound-
IF modified rrow found           IN implicit
  CURSOR THEN
    BOOLEAN flag
    RETURN false
  ELSE
    Return True. 
--    2]Explicit Cursor: It Is
--      declared explicitely BY programmer it IS
--      mainly used TO store extracted GROUP OF a row   IN single
--      Cursor Variable It Works Basis On A Row Not By Index It Has Four Attributes 
--      1)%rowcount-
it
IS
  used TO COUNT extracted rows OR stored row IN explicit cursor. 2)%found-
it
IS
  used TO
  RETURN BOOLEAN value. i.e true OR false
  IF modified row found IN explicit
    CURSOR THEN
      BOOLEAN flag
      RETURN true
    ELSE
      RETURN false. 3))%notfound-
IF modified row found          IN explicit
  CURSOR THEN
    BOOLEAN flag
    RETURN false
  ELSE
    RETURN true. 4)%isopen-
it
IS
  used TO
  RETURN BOOLEAN value i.e true OR false
  IF
    CURSOR already opened THEN
      BOOLEAN flag
      RETURN true
    ELSE
      false. 
=================================================================================
      SET serveroutput ON
      DECLARE
        v1 NUMBER(10);
      BEGIN
        DELETE FROM emp66 WHERE eid=50;
      v1:= sql%rowcount;
      DBMS_OUTPUT.PUT_LINE(v1 ||'rows deleted');
    END;
========================================
    SELECT * FROM emp66;
=======================================
    SET serveroutput ON
    DECLARE
      v1 NUMBER(10);
    BEGIN
      DELETE FROM emp66 WHERE eid=40;
      IF sql%found THEN
        v1:= sql%rowcount;
        DBMS_OUTPUT.PUT_LINE(v1 ||'rows deleted');
      ELSE
        DBMS_OUTPUT.PUT_LINE('row already deleted');
      END IF;
    END;
==================================================================
    SET serveroutput ON
    DECLARE
      v1 NUMBER(10);
    BEGIN
      DELETE FROM emp66 WHERE eid=60;
      IF sql%notfound THEN
        DBMS_OUTPUT.PUT_LINE('row already deleted');
      ELSE
        v1:= sql%rowcount;
        DBMS_OUTPUT.PUT_LINE(v1 ||'rows deleted');
      END IF;
    END;
    ==================================================================
    SET SERVEROUTPUT ON
    DECLARE
      v1 NUMBER(10);
    BEGIN
      -- Update statement
      UPDATE emp66 SET eid = 10 WHERE eid = 40; -- example condition
      v1 := SQL%ROWCOUNT;
      DBMS_OUTPUT.PUT_LINE(v1 || ' rows updated');
      -- Delete statement
      DELETE FROM emp0;
      v1 := SQL%ROWCOUNT;
      DBMS_OUTPUT.PUT_LINE(v1 || ' rows deleted');
    END;
    /
=================================================
    SET SERVEROUTPUT ON;
    DECLARE
      CURSOR c1
      IS
        SELECT first_name, salary FROM employees WHERE employee_id < 110;
      v1 VARCHAR2(20);
      v2 NUMBER(10);
    BEGIN
      OPEN c1;
      LOOP
        FETCH c1 INTO v1, v2;
        EXIT
      WHEN c1%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v1 || ' earns ' || v2);
      END LOOP;
      CLOSE c1;
    END;
                                                                                    /
================================================================================-
    SET SERVEROUTPUT ON;
    DECLARE
      CURSOR c1
      IS
        SELECT e.employee_id,
          e.first_name,
          d.department_id,
          d.department_name
        FROM employees e
        JOIN departments d
        ON e.department_id = d.department_id;
      v1 NUMBER(10);   -- employee_id
      v2 VARCHAR2(20); -- first_name
      v3 NUMBER(10);   -- department_id
      v4 VARCHAR2(30); -- department_name
    BEGIN
      OPEN c1;
      LOOP
        FETCH c1 INTO v1, v2, v3, v4;
        EXIT
      WHEN c1%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE( v1 || '  ' || v2 || '  ' || v3 || '  ' || v4 );
      END LOOP;
      CLOSE c1;
    END;
================================================================
    SET SERVEROUTPUT ON;
    DECLARE
      CURSOR c1
      IS
        SELECT e.first_name,
          e.salary,
          d.department_name
        FROM employees e
        JOIN departments d
        ON e.department_id    = d.department_id
        WHERE e.department_id ='&t';
      v1 VARCHAR2(20); --  first_name
      v2 NUMBER(20);   --salry
      v3 VARCHAR2(30); -- department_name
    BEGIN
      OPEN c1;
      FETCH c1 INTO v1, v2, v3;
      DBMS_OUTPUT.PUT_LINE( v1 || '  ' || v2 || '  ' || v3 );
      CLOSE c1;
    END;
==================================================================================
    SET SERVEROUTPUT ON;
    DECLARE
      CURSOR c1
      IS
        SELECT e.first_name,
          e.salary,
          d.department_name,
          d.department_id
        FROM employees e
        JOIN departments d
        ON e.department_id    = d.department_id
        WHERE e.department_id ='&t';
      v1 VARCHAR2(20); --  first_name
      v2 NUMBER(20);   --salry
      v3 VARCHAR2(30); -- department_name
      v4 number; --department_id
    BEGIN
      OPEN c1;
      loop
      FETCH c1 INTO v1, v2, v3,v4;
       EXIT WHEN c1%NOTFOUND;
      DBMS_OUTPUT.PUT_LINE( v1 || '  ' || v2 || '  ' || v3|| ' '||v4 );
      end loop;
      CLOSE c1;
    END;
======================================================================================
    SET serveroutput ON;
    DECLARE
      CURSOR c1
      IS
        SELECT d.department_id,
          d.department_name
        FROM departments d
        JOIN locations l
        ON d.location_id =l.location_id
      WHERE d.department_name IN ('Sales','Marketing');
      v1 NUMBER;
      v2 VARCHAR2(20);
    BEGIN
      OPEN c1;
      loop
      FETCH c1 INTO v1,v2;
      EXIT WHEN c1%NOTFOUND;
      DBMS_OUTPUT.PUT_LINE( v1 || '  ' || v2 );
      end loop;
      CLOSE c1;
      
    END;
========================================================================================
 
SET SERVEROUTPUT ON;

DECLARE
  CURSOR c1 IS
    SELECT job_id, job_title, min_salary, max_salary
    FROM jobs;

  v1 jobs.job_id%TYPE;
  v2 jobs.job_title%TYPE;
  v3 jobs.min_salary%TYPE;
  v4 jobs.max_salary%TYPE;

  cnt NUMBER := 0;
BEGIN
  OPEN c1;
   LOOP
    FETCH c1 INTO v1, v2, v3, v4;
    EXIT WHEN c1%NOTFOUND OR cnt = 10;

    DBMS_OUTPUT.PUT_LINE(
      v1 || ' | ' || v2 || ' | ' || v3 || ' | ' || v4);

    cnt := cnt + 1;
  END LOOP;
 CLOSE c1;
END;

==================================================================================
--Cursor with  Records

set serveroutput on
declare 
cursor c1 is
select * from employees;
v1 employees%rowtype;
begin
open c1;
loop
fetch c1 into v1;
EXIT WHEN c1%NOTFOUND;

DBMS_OUTPUT.PUT_LINE(v1.employee_id||' '||v1.first_name);

end loop;
close c1;
end;
=========================================================================================
--Parametarised cursor

set serveroutput on;
declare
cursor c1(n1 number)
 is
select * from employees
where department_id=n1;
v1 employees%rowtype;

 begin
open c1('&n1');
loop
fetch c1 into v1;
exit when c1%notfound;
DBMS_OUTPUT.PUT_LINE(v1.employee_id||' '||v1.first_name||' '||v1.department_id);
end loop;
close c1;
end;

====================================================================================
Set Serveroutput On;
  DECLARE
  Cursor C1 (N1 Varchar2) Is
    Select *
    From Departments
    Where Trim(Department_Name) = N1;
--select * from departments;
  v1 c1%ROWTYPE;
BEGIN
  OPEN c1('&n1');

  LOOP
    FETCH c1 INTO v1;
    EXIT WHEN c1%NOTFOUND;

    Dbms_Output.Put_Line(
      V1.Department_Id || ' ' ||
      V1.Department_Name || ' ' ||
      V1.Manager_Id  || ' ' ||
      v1.location_id
    );
  END LOOP;

  CLOSE c1;
END;

=====================================================================================
SET SERVEROUTPUT ON;

DECLARE
  CURSOR c1 (n1 VARCHAR2) IS
    SELECT employee_id, first_name, department_id,hire_date
    FROM employees
    WHERE TRIM(TO_CHAR(hire_date, 'MONTH')) = UPPER(n1);

  v1 c1%ROWTYPE;
BEGIN
  OPEN c1('&n1');

  LOOP
    FETCH c1 INTO v1;
    EXIT WHEN c1%NOTFOUND;

    DBMS_OUTPUT.PUT_LINE(
      v1.employee_id || ' ' ||
      v1.first_name  || ' ' ||
      v1.department_id  || ' ' ||
      v1.hire_date
    );
  End Loop;
   CLOSE c1;
End;
=====================================================================================
SET SERVEROUTPUT ON;

Declare
  CURSOR c1 (n1 VARCHAR2,n2 number) IS
    SELECT employee_id, first_name, department_id,hire_date
    From Employees
    WHERE TRIM(first_name) = n1 or department_id = n2;

  v1 c1%ROWTYPE;
Begin
  OPEN c1('&n1',&n2);

  LOOP
    FETCH c1 INTO v1;
    EXIT WHEN c1%NOTFOUND;

    DBMS_OUTPUT.PUT_LINE(
      v1.employee_id || ' ' ||
      v1.first_name  || ' ' ||
      v1.department_id  || ' ' ||
      v1.hire_date
    );
  End Loop;
   Close C1;
End;
