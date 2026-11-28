create database vehicle_rental;
use vehicle_rental;

create table customers(
customer_id Int primary key auto_increment,
customer_name varchar(60) Not null,
License_number varchar(50) Unique Not null,
phone_number varchar(11) Unique Not Null,
Address varchar(255)
);


create table vehicles (
vehicle_id  Int auto_increment primary key,
Brand varchar(100) Not Null,
Model varchar(50) Not null,
Plate_no varchar(100) Unique Not NUll,
Daily_rate decimal (10,2) Not null,
status varchar(20) default "Available"
);


create table drivers(
driver_id Int primary key auto_increment,
driver_name varchar(100) Not null,
license_number varchar(100) Unique Not Null,
phone_number varchar(11) unique Not null,
daily_wage decimal(10,2) 
);


Create table rentals(
rental_id Int primary key auto_increment,
customer_id Int not null,
vehicle_id Int Not null,
driver_id int not null,
start_date timestamp default current_timestamp,
end_date date not null,
total_cost decimal(10,2),
foreign key (customer_id) references customers(customer_id),
foreign key (vehicle_id) references vehicles(vehicle_id),
foreign key (driver_id) references drivers(driver_id)
);


create table maintenance(
maintenance_id Int primary key auto_increment,
vehicle_id Int not null,
service_date datetime default '2026-12-01' ,
issue_description varchar(255) not null,
cost decimal(10,2) NOt null,
foreign key(vehicle_id) references vehicles(vehicle_id)
);

