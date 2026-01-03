/* Store procedure is a named collection of a SQL statement that are precomplied 
and stored in a database*/

--first create the table 
create database employee_data
use employee_data
create table employees(
eid int primary key,
name varchar(30),
salary int)

--if we want to make the procedure to insert the details in the table
create procedure Inserts
@e_id int,
@name varchar(30),
@salary int
as
insert into employees(eid ,name,salary)values
(@e_id,@name,@salary)
go

--to insert into table now use procedure 
exec Inserts @e_id=23 ,@name='maheshwor',@salary=300000
EXEC Inserts @e_id = 24, @name = 'sita',      @salary = 450000;
EXEC Inserts @e_id = 25, @name = 'ram',       @salary = 390000;
EXEC Inserts @e_id = 26, @name = 'gita',      @salary = 510000;
EXEC Inserts @e_id = 27, @name = 'hari',      @salary = 280000;
EXEC Inserts @e_id = 28, @name = 'laxmi',     @salary = 620000;
EXEC Inserts @e_id = 29, @name = 'krishna',   @salary = 330000;
EXEC Inserts @e_id = 30, @name = 'maya',      @salary = 470000;
EXEC Inserts @e_id = 31, @name = 'suraj',     @salary = 550000;
EXEC Inserts @e_id = 32, @name = 'rekha',     @salary = 295000;
EXEC Inserts @e_id = 33, @name = 'anil',      @salary = 410000;
select * from employees

--we can also me procedure to see the details
create procedure Show
as 
select * from employees
go

--now to see the  details use
exec show

-- if you want to see the detials of limited  student like salary greater than some values
create procedure showrich
@salary int
 as
  select * from employees where salary > @salary
  go

  -- to execute
  exec showrich @salary=400000


  --to drop the procedure 
  drop procedure showrich






