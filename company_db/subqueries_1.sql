--Section 1: Basic scalar subqueries
-- Find employees whose salary is greater than the average salary of all employees.
select * 
from employees 
where salary > (select avg(salary) 
                from employees);

-- Find employees whose salary is equal to the highest salary in the company.
select * 
from employees 
where salary = (select max(salary) 
                from employees);

-- Find employees whose salary is less than the average salary.
select * 
from employees 
where salary < (select avg(salary) 
                from employees);

-- Find employees who are older than the average age of all employees.
select * 
from employees 
where age > (select avg(age) 
             from employees);

-- Find employees who earn the minimum salary in the company.
select * 
from employees 
where salary = (select min(salary) 
                from employees);

-- Find employees hired after the earliest hire date.
select * 
from employees 
where hire_date > (select min(hire_date) 
                   from employees);

-- Find employees whose salary is greater than the salary of employee Amit.
select * 
from employees
where salary > (select salary 
                from employees 
                where employee_name = 'Amit');

-- Find employees whose age is equal to the age of employee Rahul.
select * 
from employees 
where age = (select age 
             from employees 
             where employee_name = 'Rahul');

-- Find departments that have the same department ID as the department with the highest-paid employee.
select * 
from departments 
where department_id = (select department_id 
                       from employees 
                       where salary = (select max(salary) 
                                       from employees));

-- Find customers whose signup date is later than the earliest signup date.
select * 
from customers 
where signup_date > (select min(signup_date) 
                     from customers);


--Section 2: Subqueries with IN and NOT IN
-- Find employees who belong to departments located in Mumbai.
select * 
from employees 
where department_id in (select department_id 
                        from departments 
                        where location = 'Mumbai');

-- Find employees who belong to departments located in Hyderabad.
select * 
from employees 
where department_id in (select department_id 
                        from departments 
                        where location = 'Hyderabad');

-- Find employees who do not belong to any department located in Pune.
select * 
from employees 
where department_id not in (select department_id 
                            from departments 
                            where location = 'Pune');

-- Find customers who have placed at least one order.
select * 
from customers 
where customer_id in (select customer_id 
                      from orders 
                      where order_id is not null);

-- Find customers who have never placed an order.
select * 
from customers 
where customer_id not in (select customer_id 
                          from orders);

-- Find employees working in departments where at least one employee earns more than 80000.
select * 
from employees 
where department_id in (select distinct department_id  
                        from employees 
                        where salary > 80000);

-- Find departments that have employees older than 30.
select * 
from departments 
where department_id in (select department_id 
                        from employees 
                        where age > 30);

-- Find customers who have placed orders with status 'Completed'.
select * 
from customers 
where customer_id in (select customer_id 
                      from orders 
                      where status = 'Completed');

-- Find employees who work in departments located in either Mumbai or Delhi.
select * 
from employees 
where department_id in (select department_id 
                        from departments 
                        where location in ('Mumbai', 'Delhi'));

-- Find customers who have placed orders with an amount greater than 5000.
select * 
from customers 
where customer_id in (select customer_id 
                      from orders 
                      where amount > 5000);


--Section 3: ANY and ALL operators
-- Find employees whose salary is greater than ANY salary in department 2.
select * 
from employees 
where salary > any(select salary 
                   from employees 
                   where department_id = 2);

-- Find employees whose salary is greater than ALL salaries in department 2.
select * 
from employees 
where salary > all(select salary 
                   from employees 
                   where department_id = 2);

-- Find employees whose salary is less than ANY salary in department 3.
select * 
from employees
where salary < any(select salary 
                   from employees 
                   where department_id = 3);

-- Find employees whose salary is less than ALL salaries in department 3.
select * 
from employees 
where salary < all(select salary 
                   from employees 
                   where department_id = 3);

-- Find employees whose salary is equal to ANY salary in department 1.
select * 
from employees 
where salary = any(select salary 
                   from employees 
                   where department_id = 1);

-- Find customers whose order amount is greater than ANY order amount placed by customer 201.
select * 
from customers 
where customer_id in (select customer_id 
                      from orders 
                      where amount > any(select amount 
                                         from orders 
                                         where customer_id = 201));

-- Find customers whose order amount is greater than ALL order amounts placed by customer 202.
select * 
from customers 
where customer_id in (select customer_id 
                      from orders 
                      where amount > all(select amount 
                                         from orders 
                                         where customer_id = 202));

-- Find employees whose age is greater than ANY age of employees in department 4.
select * 
from employees 
where age > any(select age 
                from employees 
                where department_id = 4);

-- Find employees whose age is less than ALL ages of employees in department 3.
select * 
from employees 
where age < all(select age 
                from employees 
                where department_id = 3);

-- Find orders whose amount is greater than ANY order amount with status 'Pending'.
select * 
from orders 
where amount > any(select amount 
                   from orders 
                   where status = 'Pending');


--Section 4: Nested subqueries
-- Find the employee who earns the highest salary in the department located in Mumbai.
select * 
from employees 
where salary = (select max(salary) 
                from employees 
                where department_id in (select department_id 
                                        from departments 
                                        where location = 'Mumbai'));

-- Find employees who earn more than the average salary of department 1.
select * 
from employees 
where salary > (select avg(salary) 
                from employees 
                where department_id = 1);

-- Find departments whose average employee salary is greater than the company's overall average salary.
select department_id
from employees
group by department_id
having avg(salary) > (select avg(salary)
                      from employees);

-- Find customers who have placed orders with an amount greater than the average order amount.
select * 
from customers 
where customer_id in (select customer_id 
                      from orders 
                      where amount > (select avg(amount) 
                                      from orders));

-- Find employees who work in the department with the highest average salary.
select * 
from employees 
where department_id in (select department_id 
                        from employees 
                        group by department_id
                        having avg(salary) >= all(select avg(salary)
                                                  from employees
                                                  group by department_id));


-- Find the customer who has placed the highest-value order.
select * 
from customers 
where customer_id in (select customer_id 
                      from orders 
                      where amount = (select max(amount) 
                                      from orders));

-- Find employees who earn more than the average salary of employees hired after 2020-01-01.
select * 
from employees 
where salary > (select avg(salary) 
                from employees 
                where hire_date > '2020-01-01');

-- Find departments that have more employees than the average number of employees per department.
select department_id
from employees
group by department_id
having count(*) > (select avg(employee_count)
                   from (select count(*) aS employee_count 
                         from employees
                         group by department_id) as department_counts);

-- Find customers who have placed at least one completed order and whose total order amount is greater than 5000.
select * 
from customers 
where customer_id in (select customer_id 
                      from orders 
                      where status = 'Completed'
                      group by customer_id 
                      having count(*) >= 1 and sum(amount) > 5000);

-- Find employees who earn more than the highest salary in department 2.
select * 
from employees 
where salary > (select max(salary) 
                from employees 
                where department_id = 2);
