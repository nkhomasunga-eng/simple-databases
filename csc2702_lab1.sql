create database csc2702_lab1;
 use csc2702_lab1;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    program VARCHAR(50),
    year INT
);
    
insert into students values
	(1, 'Alice Tembo', 'cs', 2),
	(2, 'brian zimba ', 'cs', 2);
SELECT * FROM students;

alter table students
add column email varchar(100);

update students 
set email = 'alice.tembo@students.unza.zm'
where student_id = 1

update students
set email = 'brian.zimba@students.unza.zm'
where student_id = 2;

SELECT 
    student_id, name, program, year, email
FROM
    students;

insert into students (student_id, name, program, year, email)
value
(3, 'peter daka', 'SE', 2, 'peter.daka@students.unza.zm' );
SELECT * FROM students;
    
select name, program
from students 
where program = 'cs' ;

select program, count(*) as number_of_students
from students 
group by program;