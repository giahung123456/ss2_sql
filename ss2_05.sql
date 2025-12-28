create table Score(
	id int unique auto_increment,
    student_id int ,
    subject_id int ,
    dqt int,
    dck int,
    primary key(student_id,subject_id),
     foreign key (student_id) references student2(id),
	foreign key (subject_id) references subject(id),
    CHECK (dqt >= 0 AND dqt <= 10 AND dck >= 0 AND dck <= 10)
);