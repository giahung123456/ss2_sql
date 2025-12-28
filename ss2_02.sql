create table student2(
	id int primary key,
    name varchar(50) unique
    
);
create table subject (
	id int primary key auto_increment,
    name varchar(50) not null unique,
    number_of_credits int default 0 ,
    check (number_of_credits>=0)
);
alter table subject 
add column tearcher_id int ;
alter table subject 
add primary key(tearcher_id);
alter table subject 
drop column id;
alter table subject
add id int primary key auto_increment;
alter table subject 
drop column tearcher_id;

alter table subject 
add column tearcher_id int ;
alter table subject 
add foreign key(tearcher_id) references teacher(id);
alter table subject 
modify id int;
alter table subject
DROP PRIMARY KEY;
alter table subject
add primary key(id,tearcher_id);

ALTER TABLE subject
RENAME COLUMN tearcher_id TO teacher_id;

ALTER TABLE subject
MODIFY teacher_id INT NOT NULL;
ALTER TABLE subject
ADD PRIMARY KEY (id, teacher_id);
ALTER TABLE subject
drop constraint teacher_id;
ALTER TABLE subject DROP PRIMARY KEY;
ALTER TABLE subject ADD PRIMARY KEY (id);

ALTER TABLE subject ADD UNIQUE (teacher_id);
ALTER TABLE subject 
ADD unique (id);

ALTER TABLE subject DROP PRIMARY KEY;

ALTER TABLE subject MODIFY id INT AUTO_INCREMENT PRIMARY KEY;
SET FOREIGN_KEY_CHECKS = 0;
ALTER TABLE subject MODIFY id INT AUTO_INCREMENT PRIMARY KEY;
SET FOREIGN_KEY_CHECKS = 1;