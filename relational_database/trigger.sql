
--creating the dabase and table

create database universitydb
use  universitydb
create table studentinfo
(
sid int primary key,
sname varchar(30),
faculty varchar(30))
insert into studentinfo(
sname ,sid,faculty)
values
('maheshwor dhakal', 1,'science'),
('nayan rajbhayak',2,'science'),
('bibek cosmos',3,'science')
select *from studentinfo

--creating backup table
create table backups
(sid int primary key,
sname varchar(30),
faculty varchar(30))

--creating trigger for the backup

CREATE TRIGGER backuping
ON studentinfo
AFTER DELETE
AS
BEGIN
    -- Insert deleted rows into backups
    INSERT INTO backups (sid, sname, faculty)
    SELECT d.sid, d.sname, d.faculty
    FROM DELETED d;
END;





select * from backups

--after deleting 
delete from studentinfo where sid=1
--triger automatically called and save the information in the backups

/*create a trigger whcih wil be set to insert the audit details into a 
college_audit table when row is inserted into 
college_student table*/
create table student_details(
sid int ,
 sname varchar(30))
 create table college_audit(
 sid int ,
 sname varchar(30))
 create trigger audits 
 on student_details
 instead of  insert
 as 
 begin
 insert into college_audit(sname ,sid)
 select i.sname,i.sid
  from  inserted as i
  end
  insert into student_details (sid,sname)values(2,'maheshwor')
  select * from student_details
  select * from college_audit 

  --editing the tigger
   alter trigger audits 
 on student_details
 after  insert
 as 
 begin
 insert into college_audit(sname ,sid)
 select i.sname,i.sid
  from  inserted as i
  end