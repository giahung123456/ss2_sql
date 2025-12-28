create database btvn_ss2;
create table classes(
	id int primary key auto_increment,
    name varchar(30) not null unique,
    year date not null
);
create table student(

	id int primary key,
    name varchar(50),
    date_of_birth date not null,
    id_class int not null,
    foreign key (id_class) references classes(id)
);