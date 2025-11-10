
select truncate(22.888888,1);
select round(22.8888); 

CREATE DATABASE school;
USE school;
CREATE TABLE students (
    stu_id INT PRIMARY KEY,
    stu_name VARCHAR(20),
    age INT,
    gender VARCHAR(1),
    doa DATE,
    city VARCHAR(20));
select * from students;
insert into students values 
(30, 'Arjun', 16, 'M', '2024-08-04', 'Bengaluru'),
(27, 'Namith', 18, 'M', '2016-11-23', 'Rajasthan'),
(29, 'Prakash', 19, 'M', '2016-11-23', 'New York'),
(30, 'Arjun', 18, 'M', '2016-11-23', 'Chicago'),
(31, 'Darshan', 18, 'M', '2016-11-23', 'Mumbai'),
(32, 'Dakshith', 18, 'M', '2016-11-23', 'Boston');


select stu_name, age, city from students;
select * from students where city = 'Pune';

select * from students where city = 'Pune' or city = 'Kerala';
select * from students where not city = 'kerala';

select * from students where city ='Pune' and gender = 'M';
select * from students where city='Pune' or city = 'Kerala';
select city, count(stu_id) as total_students from students group by city;
select city, count(stu_id) as total_students from students group by city having count(student_id) <= 3;
select * from students order by city desc;
select upper('India') as upper_case;
select lower('India') as lower_case;
select character_length('India') as total_length;
select character_length(stu_name) as total_length from students;
select stu_name, character_length(stu_name) as total_length from students;
select character_length(city) as total_length from students;
select city, character_length(city) as total_length from students;
select concat( "How","are", "you" ) as merged;
select * from students;
select concat("stu_id","stu_name") as merged;
select stu_id,stu_name,concat(stu_name,"",age) as name_age from students;
select reverse('India');
select reverse(stu_name) from students;
select replace("Orange is a vegetable","vegetable","fruit");
select length("           india          ");
select ltrim("           india          ");