CREATE table employees(id int auto_increment primary key,firstname varchar(20) not null,lastname varchar(20) not null,age int not null,location varchar(20) not null default 'banglore',salary int not null
);
  alter table employees add department varchar(50) not null;
insert into employees(firstname,lastname,age,salary,department) values('jyothi','lakshmi',30,25000,'IT');
insert into employees(firstname,lastname,age,location,salary,department) values('Jeena','lakshmi',25,default,10000,'sales');
insert into employees(firstname,lastname,age,location,salary,department)
 values
 ('Karthika','Menon',23,'hyderabad',7000,'sales'),
  ('Varun','Mohan',35,'Pune',50000,'IT'),
   ('Evan','J',23,'Chennai',30000,'marketing');

   
select * from employees;

-- count of all rows

select count(*) from employees;

-- count of distinct values

select count(distinct lastname) from employees;
   
  -- count of column
select count(firstname) from employees;
      
--  sum of column
select sum(salary) from employees;
         
--  Average of column       
select round(avg(salary)) from employees;
            
--  minimum value of column     
select min(age) from employees;
               
--  maximum value of column               
select max(age) from employees;

-- select by grouping department column using group by

select department,avg(salary) as avaerage_salary from employees group by department;


-- Group by with having clause
select department,avg(salary) as avaerage_salary from employees group by department having avg(salary)>10000;

-- using where and having
select department,avg(salary) as avaerage_salary from employees where department='IT' group by department having avg(salary)>10000;


                              





