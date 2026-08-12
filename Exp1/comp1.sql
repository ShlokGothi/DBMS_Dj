create database comp1;
use comp1;
-- Create tables
create table employee(
	fname varchar(10) not null,
    mint varchar(3),
    lname varchar(10),
    ssn int primary key not null,
    bdate varchar(15),
    address varchar(50),
    salary int not null,
    superssn int,
    dno int,
    sex varchar(5)
);

create table department(
	dname varchar(10) not null,
    dnumber int primary key not null,
    mgrssn int,
    stdate varchar(15)
);

create table dept_loc(
	dptno int,
    dloc varchar(15)
);

create table project(
	pname varchar(20),
    pnumber int primary key not null,
    plocation varchar(15),
    dnum int
);

create table works_on(
	essn int,
    pno int,
    hours int
);

create table dependent(
	essn int,
    dependent_name varchar(20) not null,
    sex varchar(5),
    bdate varchar(15),
    relationship varchar(15)
);

-- add constraints

alter table dept_loc
add primary key(dptno, dloc);

alter table works_on
add primary key(essn, pno);

alter table dependent
add primary key(essn, dependent_name);

-- adding foreign key

alter table employee
add foreign key(dno) references department(dnumber);

alter table department
add foreign key(mgrssn) references employee(ssn);

alter table dept_loc
add foreign key(dptno) references department(dnumber);

alter table project
add foreign key(dnum) references department(dnumber);

alter table works_on
add foreign key(essn) references employee(ssn);

alter table works_on
add foreign key(pno) references project(pnumber);

alter table dependent
add foreign key(essn) references employee(ssn);







