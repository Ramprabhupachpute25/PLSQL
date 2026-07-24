SET serveroutput ON
DECLARE
  v_sal employees.salary%type;
BEGIN
  SELECT salary INTO v_sal FROM employees WHERE employee_id=150;
  IF v_sal<=5000 THEN
    dbms_output.put_line('low salary');
  ELSE
    dbms_output.put_line('high salary');
  END IF;
END;


select salary from employees 
order by salary desc;

select max(salary) from employees
where salary<(select max (salary) from employees);


select salary from (select distinct salary 
from employees order by salary desc)
where rownum=2;

select e.employee_id,e.first_name,e.salary ,m.first_name,m.employee_id,m.salary
from employees e
join employees m
on e.manager_id=m.employee_id
where e.salary>m.salary;








