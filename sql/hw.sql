create database componey;
use componey;
create table employee(employeeid int primary key,employeename varchar(20),city varchar(20),salary int);
 select * from employee;
INSERT INTO employee (employeeid, employeename, city, salary)
VALUES
(1, 'rohan', 'surat', 20000),
(2, 'rohan', 'surat', 20000),
(3, 'heer', 'dang', 29999),
(4, 'jash', 'mumbai', 38000),
(5, 'shyon', 'bharuch', 70000),
(6, 'parv', 'pune', 27000);
 select * from employee;

desc employee
create table employeeaudit(auditid int primary key,employeeid int,employeename varchar(20),actiondate datetime);
 select * from employee;
 select * from employeeaudit;
 
create trigger after_employee_insert
on employee
after insert
as
begin
insert into  employeeaudit(employeename,employeeid,actiondate)
values
('new.employeeid',1,'getdate()');
end


create function UDE_getanualsalary(monthlysalary decimal(10,2)
as
begin
return monthlysalary*12;
end
select * UDE_getanualsalary(20000) as monthlysalary; 
