SELECT VERSION();
show databases;
-- creating the database in  localhost instamce
create database sample_db_nov_2026;
-- select this db for furthur operation --import 
use sample_db_nov_2026; -- henceforth all the query will refer to this db
/* Engines
-MyISAM
-InnoDB --- transaction, triggers, procedures 
*/
show engines; 
-- creating a sample table
create table sample_table(
id int primary key auto_increment,
name varchar(255) not null, 
city varchar(255) ,
age int,
points double  default 10
); 
desc sample_table;
-- add new col to the table
alter table sample_table
add column rating double default 1;
 -- modify the existing col
 alter table sample_table
 MODIFY column city varchar(255) not null;
 
 -- rename the col(points --> credits)
 alter table sample_table
 RENAME column points to credits;
 --  change the col name and constarints at a same time (Modify+ rename)
 
 Alter table sample_table
 CHANGE column city city_name varchar(100);
 -- Drop the column (you do loose the data as well)
 Alter table sample_table
 DROP column age;
 
 
 
 
 
 