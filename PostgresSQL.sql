
CREATE TABLE students (
id serial primary key,
name varchar(100) not null,
email varchar(20) unique not null,
role varchar(50) not null check (role in('student' , 'teacher' , 'admin')),
is_active boolean default true ,
created_at timestamp default now()
)



insert into students (name , email , role , is_active)
values('Gautam', 'gautam@4gmail.com' , 'student' , true),
      ('Anuraj' , 'anuraj4@gmail.com' , 'teacher' , true),
	  ('Anup' , 'anup@gmail.com' , 'student', false),
	  ('Susan' , 'susan@gmail.com',  'student' , true),
	  ('Anisha' , 'anisha@gmail.com' , 'student' , false),
	  ('Rabish' , 'rabish@gmail.com' , 'student' , false),
	  ('Rajan' , 'rajan@gmail.com' , 'teacher' , false),
	  ('Chaulagain' , 'chaulagain@gmail.com' , 'teacher',true),
	  ('Sumi' , 'sumi@gmail.com', 'admin' , true),
	  ('Sumitra' , 'sumitra@gmail.com', 'teacher' , true),
	  ('Kiran' , 'kiran@gmail.com', 'teacher' , true) returning * ;


select * from students

select name , is_active from  students where is_active = false 

update students set is_active=true where  email='anisha@gmail.com'


update students set is_active = true where email='rajan@gmail.com' returning * ;

alter table students add column 
price numeric(10,2) 


update students set  price = 3000 where id =11  returning * ;


select * from students


--OR
select name , email from students where id=2 or id=3 or id=4

--IN : it is better and easy than OR 
select name,email,role from students 
where id IN(4,5,10)


select name, price from students where price between 100 AND 500

select  * from students


select name , created_at from students where created_at between '2026-12-06 14:02' and 
'2026-12-06 14:10'

insert into students (name, email, role , price)
values('Anu' , 'anu@gmail.com', 'admin' , 50000) returning * ;


---like : if capital letter Gautam  exist then it return otherwise not

select name from students where name Like'%Gautam%'


---Ilike : whether capital or small letter both return 

select name from students where name ILike'%Gautam%'
select name from students where name ILike'%gaUtam%'


--ORDER BY


select name , price from  students ORDER BY id ASC

select name , price from  students ORDER BY id DESC  limit 5 


select name , id from  students order by name ASC

select name , price from students order by price desc limit 3 

select  name , role from students 
order by name ASC , role ASC 


-- pagination 

select name ,email , id from students 
order by id ASC limit 5 offset 0

select name ,email , id from students 
order by id ASC limit 5 offset 5


alter table students
add column phone_number varchar(20)

alter table students add constraint
unique_phone_number unique(phone_number)


select  constraint_name , column_name from information_schema.constraint_column_usage
where table_name =  'students'



---UUID

create table exam (
 id UUID primary key default UUIDV7(),
 student_id int references students(id),
 issued_at timestamp default now()
)


select *  from exam 





	  