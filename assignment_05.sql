-- 21. Write a PL/SQL block that will display the employee details along with salary using Cursors.
declare
    cursor c_emp is
        select ename, sal from emp;
begin
    for r in c_emp loop
        dbms_output.put_line(r.ename || ' ' || r.sal);
    end loop;
end;
/

-- 22. Write a Cursor to display the list of employees who are working as Managers or Analyst.
declare
    cursor c_emp is
        select empno, ename, job from emp where job in ('manager', 'analyst');
begin
    for r in c_emp loop
        dbms_output.put_line(r.empno || ' ' || r.ename || ' ' || r.job);
    end loop;
end;
/

-- 23. Using a cursor FOR loop, increase the salary of employees in the SALES department by 10%. Also display the old salary and new salary.
declare
    cursor sales_cursor is
        select e.empno, e.sal, e.ename from emp e join dept d on e.deptno = d.deptno where d.dname = 'sales';
    v_new_sal emp.sal%type;
begin
    for emp_rec in sales_cursor loop
        v_new_sal := emp_rec.sal + (emp_rec.sal * 0.10);
        dbms_output.put_line(
            'employee: ' || emp_rec.ename ||
            ' | old salary: ' || emp_rec.sal ||
            ' | new salary: ' || v_new_sal
        );
        update emp set sal = v_new_sal where empno = emp_rec.empno;
    end loop;
    commit;
end;
/

-- 24. Write a PL/SQL block using implicit cursor that will display message, the salaries of all the employees in the "employee" table are updated. If none of the employee’s salary are updated we get a message "None of the salaries were updated". Else we get a message like for example, "Salaries for 1000 employees are updated" if there are 1000 rows in employee table.
begin
    update employee set salary = salary + 1000;
    if sql%rowcount = 0 then
        dbms_output.put_line('none of the salaries were updated.');
    else
        dbms_output.put_line('salaries for ' || sql%rowcount || ' employees are updated.');
    end if;

    commit;
end;
/

-- 25. Given the Table Employee (Emp No, Name, Salary, Designation, Dept.-ID). Write a cursor to select the five highest paid employees from the table.
declare
    cursor c_top5 is
        select empno, name, salary, designation, deptid from employee order by salary desc fetch first 5 rows only;
begin
    for rec in c_top5 loop
        dbms_output.put_line(
            rec.empno || ' ' || rec.name || ' ' || rec.salary ||
            ' ' || rec.designation || ' ' || rec.deptid
        );
    end loop;
end;
/
