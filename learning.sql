CREATE DATABASE ORG;

USE ORG;

CREATE TABLE Worker (
    WORKER_ID INT NOT NULL PRIMARY KEY IDENTITY(1,1),  -- auto increment
    FIRST_NAME VARCHAR(25),
    LAST_NAME VARCHAR(25),
    SALARY INT, 
    JOINING_DATE DATETIME,
    DEPARTMENT VARCHAR(25)
);


INSERT INTO Worker 
    (FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT) 
VALUES
    ('Monika', 'Arora', 100000, '2020-02-14 09:00:00', 'HR'),
    ('Niharika', 'Verma', 80000, '2011-06-14 09:00:00', 'Admin'),
    ('Vishal', 'Singhal', 300000, '2020-02-14 09:00:00', 'HR'),
    ('Amitabh', 'Singh', 500000, '2020-02-14 09:00:00', 'Admin'),
    ('Vivek', 'Bhati', 500000, '2011-06-14 09:00:00', 'Admin'),
    ('Vipul', 'Diwan', 200000, '2011-06-14 09:00:00', 'Account'),
    ('Satish', 'Kumar', 75000, '2020-01-14 09:00:00', 'Account'),
    ('Geetika', 'Chauhan', 90000, '2011-04-14 09:00:00', 'Admin');


select * from worker;

CREATE TABLE Bonus (
	WORKER_REF_ID INT,
	BONUS_AMOUNT INT,
	BONUS_DATE DATETIME,
	FOREIGN KEY (WORKER_REF_ID)
		REFERENCES Worker(WORKER_ID)
        ON DELETE CASCADE
);

INSERT INTO Bonus 
	(WORKER_REF_ID, BONUS_AMOUNT, BONUS_DATE) VALUES
		(1, 5000, '2016-02-20'),
		(2, 3000, '2016-06-11'),
		(3, 4000, '2016-02-20'),
		(1, 4500, '2016-02-20'),
		(2, 3500, '2016-06-11');
        

select * from Bonus;

CREATE TABLE Title (
	WORKER_REF_ID INT,
	WORKER_TITLE VARCHAR(25),
	AFFECTED_FROM DATETIME,
	FOREIGN KEY (WORKER_REF_ID)
		REFERENCES Worker(WORKER_ID)
        ON DELETE CASCADE
);

INSERT INTO Title 
	(WORKER_REF_ID, WORKER_TITLE, AFFECTED_FROM) VALUES
 (1, 'Manager', '2016-02-20 00:00:00'),
 (2, 'Executive', '2016-06-11 00:00:00'),
 (8, 'Executive', '2016-06-11 00:00:00'),
 (5, 'Manager', '2016-06-11 00:00:00'),
 (4, 'Asst. Manager', '2016-06-11 00:00:00'),
 (7, 'Executive', '2016-06-11 00:00:00'),
 (6, 'Lead', '2016-06-11 00:00:00'),
 (3, 'Lead', '2016-06-11 00:00:00');

 select GETDATE();

 --------------------
 
 SELECT *
FROM Worker
WHERE SALARY > 60000;

SELECT WORKER_ID, FIRST_NAME, LAST_NAME, SALARY, DEPARTMENT
FROM Worker
WHERE SALARY BETWEEN 80000 AND 100000;

select * from worker where DEPARTMENT = 'HR' or DEPARTMENT='Account';
select * from worker where DEPARTMENT in ('HR', 'Account');

select * from worker where DEPARTMENT not in ('HR', 'Account');

select distinct department from worker;

select department, count(department) from worker group by DEPARTMENT; 

select department, count(department) from worker where SALARY > 80000 group by DEPARTMENT; 

select department, AVG(SALARY) from worker group by DEPARTMENT; 

select department, MIN(SALARY) from worker group by DEPARTMENT; 

select department, MAX(SALARY) from worker group by DEPARTMENT; 

select department, SUM(SALARY) from worker group by DEPARTMENT; 

--with select we have where cluase , but Having will work when we have group by

select department, count(department) as counts from worker group by DEPARTMENT having count(department) >2;


-------------------------------------

CREATE TABLE AccountBalance (
    AccountID INT PRIMARY KEY IDENTITY(1,1),
	FullName Varchar(25) Default 'User',
    Balance DECIMAL(15,2) CHECK (Balance > 1000)
);


select * from AccountBalance;

INSERT INTO AccountBalance (Balance)
VALUES (1500.00);

INSERT INTO AccountBalance (Balance)
VALUES ('Rohit', 900.00); 

INSERT INTO AccountBalance (Balance)
VALUES ('Rohit', 900.00); 


select w.FIRST_NAME, w.Salary, b.BONUS_AMOUNT from Worker as w 
inner join bonus as b on w.worker_id = b.WORKER_REF_ID;

select w.*, b.* from Worker as w 
inner join bonus as b on w.worker_id = b.WORKER_REF_ID;

select w.FIRST_NAME, w.Salary, b.BONUS_AMOUNT from Worker as w 
left join bonus as b on w.worker_id = b.WORKER_REF_ID;

select w.FIRST_NAME, w.Salary, b.BONUS_AMOUNT from Worker as w 
right join bonus as b on w.worker_id = b.WORKER_REF_ID;

select w.FIRST_NAME, w.Salary, b.BONUS_AMOUNT from Worker as w 
full join bonus as b on w.worker_id = b.WORKER_REF_ID;


------------------

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    ManagerID INT NULL
);

INSERT INTO Employees VALUES
(1, 'Alice', NULL),      -- Alice is the CEO, no manager
(2, 'Bob', 1),           -- Bob reports to Alice
(3, 'Charlie', 1),       -- Charlie reports to Alice
(4, 'David', 2),         -- David reports to Bob
(5, 'Emma', 2),          -- Emma reports to Bob
(6, 'Frank', 3); 


select * from employees;

select e1.EmpName, e2.EmpName from Employees as e1 
left join employees as e2 on e2.EmpId = e1.ManagerId;