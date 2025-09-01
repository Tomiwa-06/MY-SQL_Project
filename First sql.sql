use hr;
select * from countries;
select country_id,region_id from countries;
select * from employees;
select first_name,last_name,employee_id from employees;
-- alliasing
select first_name as "name" ,last_name as "surname" ,employee_id from employees;
select first_name as "name" , salary * 12 as "yearly salary" from employees;
-- filtering
select first_name, last_name, salary from employees where first_name = "samuel";
select first_name, last_name, salary from employees where salary between 6000 and 12000;
select first_name, last_name, salary from employees where salary <1000;
select first_name, last_name, salary from employees where first_name in ("neena","samuel","diana");
select * from employees where first_name like "_a%";
select * from employees where hire_date  like "_____05%";
-- date functions
select now(), day(current_date()),month(now()),year(now());
select dayname(now()),monthname("2005-02-14"),dayofmonth(now()),
dayofweek(now()),dayofyear(now());
select date_add("2005-02-14",interval 10 month), adddate("2005-02-14", interval 10 day);
select date_sub("2005-02-14",interval 10 month), subdate("2005-02-14", interval 10 day);
select datediff("2005-02-14","2005-02-14");
select * from employees where monthname(hire_date)= "may"; 
-- Text Functions
Select ucase(first_name), lcase( fist name) from employees;
select upper(first_name), lower(first_name) from employeed;
select concat("sam","uel");
select concat_ws(" ", "sarah","ali");
select locate( "i", 'singer'), position("i" in 'singer');
select insert("methene", 1, 4, 'Tolu'), replace("samuel","samu","Dani");
select left("wizdom",3), right("Madam",3);
select substr("SQLisEASY",4,2), mid("SQLisEASY",4,2);
select trim("w" from "woman");
select trim( leading "-" from "-woman-");
select trim( trailing "-" from "-woman-");
select trim("m" from "madam");

-- Test
select department_id, first_name, last_name from employees;
select trim(leading left(first_name, 1) from email),Last_name from employees;
select * from employees;
select left (job_id,2) as "Department", right(job_id,character_length(job_id)-3) as Job_id, job_id
from employees;
select left (job_id,2) as "Department", substr(job_id,4) as Job_id, job_id
from employees;
select concat(first_name, " ",  last_name)  as "Full_NAME" from employees;
-- Group by
select sum(salary),count(salary),max(salary),min(salary), avg(salary), department_id from employees group by	department_id;
-- conditional statements/columns
select if(25<4,True,False);
select if(5>3,"greater","not greater");
select job_id, 
if(left(job_id,2)="SA","sales","others") from employees;
select if(left(job_id,2)="SA","Sales",
if(left(job_id,2)="MK","Marketing",
if(left(job_id,2)="IT","Info Tech",
if(left(job_id,2)="HR","Human Resources",
if(left(job_id,2)="AD","Advertisement","others"))))) from employees;

select Job_id,
case when left(job_id,2)="SA" then "Sales"
when left(job_id,2)="Mk" then "Marketing"
when left(job_id,2)="IT" then "Info Tech"
when left(job_id,2)="HR" then "Human Resources"
when left(job_id,2)="AD" then "advertisement" else "Others" end dept
from employees;

select concat(first_name, " ",  last_name)  as "Full_NAME" from employees;
select concat(first_name, " ",  last_name) as "Full_NAME", hire_date, salary from employees where year(hire_date) in ("1998","1999","2000");
select replace( "Buhari has been a bad boy","Buhari","Tinubu");
select replace("JOHN BOUGHT A LAMBO","JOHN","AY");

-- dealing with nulls
select isnull("Sam"),isnull(""),isnull(null);
Select	commission_pct, isnull(commission_pct) from employees;
select commission_pct,
if(isnull(commission_Pct),0,commissiom_pct)
from employees;
select commission_pct,ifnull(commission_pct,0)from employees;

select * from employees order by first_name asc;
use hr;
select * from job_history;
select round(datediff(end_date,start_date)/365,0)as "No.years" from job_history;
select * from locations;
select  isnull(state_province) from locations;
select state_province,ifnull(state_province,"Unavailable")from locations;
select * from departments;
select * from departments where department_name in ("Administration", "IT", "Public Relations");
select * from employees; 
select job_id, salary from employees;
select job_id, count(job_id), count(salary) from employees group by job_id; 
