/*view is a logical or virtual table which doees not store data physically in
the database */

--to understand view first create a table name studentinfo
create database studentdb
use studentdb
create table  student_info(
sid int primary key,
faculty varchar(30)  not null,
name  varchar(30),
)

--inserting values into the table
INSERT INTO student_info (sid, faculty, name) VALUES
(1, 'Computer', 'Aarav Shrestha'),
 (2, 'Computer', 'Maya Koirala'),
 (3, 'Computer', 'Rajan Thapa'),
 (4, 'Computer', 'Sanjana Rai'),
(5, 'Computer', 'Dipesh Gurung'),
 (6, 'Computer', 'Nisha Adhikari'),
 (7, 'Computer', 'Kiran Mahat',
 (8, 'Science',  'Prisha Lama'),
 (9, 'Arts',     'Rohan Shrestha'),
(10,'Management','Arjun Singh');

--now if we need to show the student of computer to the user we make the view like
create view computerstudent
as
select * from student_info where faculty='computer'

--to show the view contains treat its like the view
select * from computerstudent

--we can use condition like in the table
select * from computerstudent where name like '%a%'

--if you want to show the name of the student only
create view Name
as
select name from student_info
select * from Name

--to delete the view 
drop view Name


