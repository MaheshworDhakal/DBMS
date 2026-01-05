--creating table 
use  customer_db
create table student_details(
sid int,
mark int, 
totalmark int)
--asertion  it doesn't support in sql sever
create assertion check_nark
check(select mark from student_detials<select totalmark from student_details)