drop table subject2;
drop table students3;
create table subject2(
	subject_id int primary key auto_increment,
    subject_name varchar(50) not null unique,
    credit_hours int
);

create table students3(
	student_id int ,
    full_name varchar(50)  not null ,
    date_of_birth date not null,
    gender enum('nam','nu') not null,
    phone char(10) unique,
    email varchar(50) unique,
    primary key (student_id)
  
); 
create table  Enrollment2(
	-- id int auto_increment primary key,
    id_student int,
    id_subject int,
    date_of_registratio date,
     primary key(id_student,id_subject),
    foreign key (id_student) references students3(student_id),
    foreign key (id_subject) references subject2(subject_id)
   
);