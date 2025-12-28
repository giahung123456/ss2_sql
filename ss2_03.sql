drop table Enrollment;
create table  Enrollment(
	-- id int auto_increment primary key,
    id_student int,
    id_subject int,
    date_of_registratio date,
    foreign key (id_student) references student2(id),
    foreign key (id_subject) references subject(id)
);
alter table  Enrollment
add primary key(id_student,id_subject)



