-- 11. Using procedure pass employee no and name and store into employee table.
create or replace procedure insert_emp(
    p_id   in emp_table.emp_id%type,
    p_name in emp_table.emp_name%type
)
is
begin
    insert into emp_table(emp_id, emp_name) values (p_id, p_name);
end;
/

-- 12. Create a Procedure, which recieves employee number and display employee name, Designation and salary.
create or replace procedure get_emp_details(
    p_id in emp_table.emp_id%type
)
is
    v_name emp_table.emp_name%type;
    v_desg emp_table.designation%type;
    v_sal  emp_table.salary%TYPE;
begin
    select emp_name, designation, salary into v_name, v_desg, v_sal from emp_table where emp_id = p_id;
    dbms_output.put_line('Name: ' || v_name);
    dbms_output.put_line('Designation: ' || v_desg);
    dbms_output.put_line('Salary: ' || v_sal);
end;
/

-- 13. Write a PL/SQL block, which will use a user-defined procedure, which accept employee number and return employee name and department name in a out parameter.
create or replace procedure get_emp_details(
    p_id        in emp_table.emp_id%type,
    p_name      out emp_table.emp_name%type,
    p_dept_no out emp_table.dept_id%type
)
is
begin
    select emp_name, dept_id into p_name, p_dept_no from emp_table where emp_id = p_id;
end;
/

-- 14. Create a procedure, which will accept Deptno and Display no of employee under different grade.
create or replace procedure emp_details(
	p_deptno in number
)
is
begin
	for r in (
		select s.grade, count(*) cnt from emp e, salgrade s where e.deptno = p_deptno group by s.grade order by s.grade;
	)
    loop
		dbms_output.put_line(r.grade || r.cnt);
	end loop;
end;
/

-- 15. Write a function total_salary_dept that returns the total salary of all employees in a given department.
create or replace function total_salary_dept(
    d_no in number
)
return number
is
    total_sal number;
begin
    select sum(sal) into total_sal from emp where deptno = d_no;
    return total_sal;
end;
/

-- 16. Create a function count_emp_dept that accepts a department ID and returns the number of employees in that department.
create or replace function count_emp_dept(
    d_no in number
)
return number
is
    cnt number;
begin
    select count(*) into cnt from emp where deptno = d_no;
    return cnt;
end;
/

-- 17. Write a function calc_bonus that returns the bonus for an employee as 20% of salary.
create or replace function calc_bonus(
    p_no in number
)
return number
is
    new_sal emp.sal%type;
begin
    select sal into new_sal from emp where empno = p_no;
    return new_sal * 0.20;
end;
/

-- 18. Write a procedure show_emp that accepts an employee ID and prints: Name, Salary & DeptName.
create or replace procedure show_emp(
    e_id in number
) is
    v_name emp.ename%type;
    v_sal emp.sal%type;
    v_dept dept.dname%type;
begin
    select e.ename, e.sal, d.dname into v_name, v_sal, v_dept from emp e, dept d where e.deptno = d.deptno and e.empno = e_id;
    dbms_output.put_line(v_name || ' ' || v_sal || ' ' || v_dept);
end;
/

-- 19. Create a procedure update_salary that increases the salary of a given employee by a given percentage.
--     Parameters: employee ID, percentage.
create or replace procedure update_salary(
    e_no in number,
    percentage in number
)
is
begin
    update emp set sal = sal + (sal * percentage / 100) where empno = e_no;
end;
/

-- 20. Write a function calculate_age(p_emp_id NUMBER) that retrieves the employee’s DOB, calculates age in years & returns the age.
create or replace function calculate_age(
    p_emp_id in number
)
return number
is
    v_dob date;
    v_age number;
begin
    select dob into v_dob from emp where empno = p_emp_id;
    v_age := floor(months_between(sysdate, v_dob) / 12);
    return v_age;
end;
/
