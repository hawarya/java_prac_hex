
CREATE DATABASE lms;
USE lms;
select version();
-- 1. USER TABLE
CREATE TABLE `user` (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(255),
    password VARCHAR(255),
    role VARCHAR(255),
    is_active TINYINT
);

-- 2. CONTACT TABLE
CREATE TABLE contact (
    id INT PRIMARY KEY AUTO_INCREMENT,
    primary_contact VARCHAR(45) ,
    alternate_contact VARCHAR(45),
    main_email VARCHAR(45),
    secondart_email VARCHAR(45)
);

-- 3. ADDRESS TABLE
CREATE TABLE address (
    id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(45),
    state VARCHAR(45),
    pincode VARCHAR(45)
);

-- 4. LEARNER TABLE
CREATE TABLE learner (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(45),
    user_id INT,
    contact_id INT,
    address_id INT,

    FOREIGN KEY (user_id) REFERENCES `user`(id),
    FOREIGN KEY (contact_id) REFERENCES contact(id),
    FOREIGN KEY (address_id) REFERENCES address(id)
);

-- 5. INSTRUCTOR TABLE
CREATE TABLE instructor (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(45),
    salary DOUBLE,
    contact_id INT,
    user_id INT,
    address_id INT,

    FOREIGN KEY (contact_id) REFERENCES contact(id),
    FOREIGN KEY (user_id) REFERENCES `user`(id),
    FOREIGN KEY (address_id) REFERENCES address(id)
);

-- 6. DEPARTMENT TABLE
CREATE TABLE department (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(45)
);

-- 7. COURSE TABLE
CREATE TABLE course (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(45),
    fee DOUBLE,
    instructor_id INT,
    department_id INT,

    FOREIGN KEY (instructor_id) REFERENCES instructor(id),
    FOREIGN KEY (department_id) REFERENCES department(id)
);

-- 8. TRACK TABLE
CREATE TABLE track (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(45)
);

-- 9. COURSE_TRACK TABLE
CREATE TABLE course_track (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    track_id INT,

    FOREIGN KEY (course_id) REFERENCES course(id),
    FOREIGN KEY (track_id) REFERENCES track(id)
);

-- 10. LEARNER_COURSE TABLE
CREATE TABLE learner_course (
    id INT PRIMARY KEY AUTO_INCREMENT,
    learner_id INT,
    course_id INT,
    date_of_enroll DATE,
    amount_paid DOUBLE,
    coupon VARCHAR(45),
    discount INT,

    FOREIGN KEY (learner_id) REFERENCES learner(id),
    FOREIGN KEY (course_id) REFERENCES course(id)
);
INSERT INTO `user` (id, username, password, role, is_active)
VALUES
(1, 'Aishwarya', 'pass123', 'LEARNER', 1),
(2, 'Nishanth', 'pass456', 'INSTRUCTOR', 1);
INSERT INTO contact
(id, primary_contact, alternate_contact, main_email, secondart_email)
VALUES
(1, '9876543210', '9123456780', 'aishwarya@gmail.com', 'aishu@gmail.com'),
(2, '9876543211', '9123456781', 'nishanth@gmail.com', 'nish@gmail.com');

INSERT INTO address (id, city, state, pincode)
VALUES
(1, 'Chennai', 'Tamil Nadu', '600001'),
(2, 'Bangalore', 'Karnataka', '560001');

INSERT INTO learner (id, name, user_id, contact_id, address_id)
VALUES
(1, 'Aishwarya', 1, 1, 1),
(2, 'Nishanth', 2, 2, 2);
INSERT INTO instructor
(id, name, salary, contact_id, user_id, address_id)
VALUES
(1, 'gayathri', 35000, 1, 1, 1),
(2, 'Nishanth', 45000, 2, 2, 2);


insert into contact(primary_contact,main_email)
values
('3228786989','aish@gmail.com');

update learner set  contact_id =3 where id =1;


-- joins 
SELECT
    learner.name,
    address.city,
    address.state,
    address.pincode
FROM learner
INNER JOIN address
ON learner.address_id = address.id;

update instructor set name='mahalakshmi' where id =2;
select * from instructor;
select * from course;

insert into department(id,name)
values(1,'cse');
insert into department(id,name)
values(2,'ece');
insert into department(id,name)
values(3,'eee');
desc course;
select * from department;
insert into course(name,fee,instructor_id,department_id)
values("java" ,2499, 2,1);
insert into course(name,fee,instructor_id,department_id)
values("python" ,2499, 2,1);
insert into course(name,fee,instructor_id,department_id)
values("iot" ,2499, 2,2);
-- have to perform where clause
select * from course;
select * from instructor;


select d.name, avg(i.salary) as 'AVG Salary'
from instructor i 
JOIN course c ON i.id = c.instructor_id 
JOIN department d ON c.department_id = d.id
group by d.name;
select * from contact;
select * from user;
insert into user(username,password,role,is_active)
values("Amirtha", "pass789",'INSTRUCTOR',1);
insert into contact(primary_contact,main_email)
values
('12345678932','amir@gmail.com');
-- subquery
insert into instructor(name,salary,contact_id,user_id,address_id)
values("amirtha",23000,4,3,4);
select * from instructor;
select * from address;

-- window functions dense_rank() rank()
-- procedurs
select * from user;

desc user;
INSERT INTO `user` ( username, password, role, is_active)
VALUES
( 'Mahalakshmi', '124dwsa', 'LEARNER', 0),
( 'Gayathri', 'ppa8902', 'INSTRUCTOR', 1);






ALTER TABLE contact
RENAME COLUMN secondart_email TO secondary_email;

SELECT
    l.id,
    l.name,
    u.username,
    c.primary_contact,
    c.main_email,
    a.city
FROM learner l
JOIN `user` u
    ON l.user_id = u.id
JOIN contact c
    ON l.contact_id = c.id
LEFT JOIN address a
    ON l.address_id = a.id;
    
    
SELECT
    l.name,
    COALESCE(a.city, 'Not Provided') AS city
FROM learner l
LEFT JOIN address a
    ON l.address_id = a.id;  
    

SELECT
    l.name,
    u.username,
    CASE
        WHEN u.is_active = 1 THEN 'ENABLED'
        WHEN u.is_active = 0 THEN 'DISABLED'
        ELSE 'UNKNOWN'
    END AS learner_status
FROM learner l
JOIN `user` u
    ON l.user_id = u.id;   
    

SELECT   -- right join
    c.name AS course_name,
    i.name AS instructor_name
FROM instructor i
RIGHT JOIN course c
    ON i.id = c.instructor_id;    
    
    
SELECT     -- manual mapping
    l.name,
    u.username,
    c.primary_contact,
    a.city
FROM learner l, `user` u, contact c, address a
WHERE l.user_id = u.id
AND l.contact_id = c.id
AND l.address_id = a.id;    

SELECT DISTINCT i.name
FROM instructor i
JOIN course c
    ON i.id = c.instructor_id;
    
    
SELECT i.name
FROM instructor i
WHERE EXISTS (
    SELECT 1
    FROM course c
    WHERE c.instructor_id = i.id
);    

SELECT i.name
FROM instructor i
WHERE NOT EXISTS (
    SELECT 1
    FROM course c
    WHERE c.instructor_id = i.id
);
SELECT d.name
FROM department d
WHERE EXISTS (
    SELECT 1
    FROM course c
    WHERE c.department_id = d.id
);

SELECT l.name
FROM learner l
WHERE EXISTS (
    SELECT 1
    FROM learner_course lc
    WHERE lc.learner_id = l.id
);

SELECT name, salary
FROM instructor
WHERE salary > (
    SELECT AVG(salary)
    FROM instructor
);


SELECT l.name
FROM learner l
WHERE l.address_id IN (
    SELECT a.id
    FROM address a
    WHERE a.city IN ('Chennai', 'Bangalore')
);


SELECT i.name, i.salary
FROM instructor i
WHERE i.salary > ALL (
    SELECT i2.salary
    FROM instructor i2
    JOIN course c
        ON i2.id = c.instructor_id
    JOIN department d
        ON c.department_id = d.id
    WHERE d.name = 'cse'
);

SELECT i.name, i.salary
FROM instructor i
WHERE i.salary > ANY (
    SELECT i2.salary
    FROM instructor i2
    JOIN course c
        ON i2.id = c.instructor_id
    JOIN department d
        ON c.department_id = d.id
    WHERE d.name = 'ece'
);

SELECT AVG(i.salary) AS avg_salary
FROM instructor i
WHERE i.id IN (
    SELECT c.instructor_id
    FROM course c
    JOIN department d
        ON c.department_id = d.id
    WHERE d.name = 'cse'
);

-- self join
-- Add lead_id column

ALTER TABLE instructor
ADD COLUMN lead_id INT NULL;

-- Add self-referencing foreign key

ALTER TABLE instructor
ADD CONSTRAINT fk_instructor_lead
FOREIGN KEY (lead_id)
REFERENCES instructor(id);

UPDATE instructor
SET lead_id = 1
WHERE id = 2;

UPDATE instructor
SET lead_id = 2
WHERE id = 3;


SELECT
    i.name AS instructor,
    COALESCE(l.name, 'No Lead') AS lead_name
FROM instructor i
LEFT JOIN instructor l
    ON l.id = i.lead_id;
    

SELECT
    l.name AS lead_name,
    COUNT(i.id) AS number_of_instructors
FROM instructor i
JOIN instructor l
    ON l.id = i.lead_id
GROUP BY l.id, l.name; 

-- window function
SELECT
    c.name,
    c.fee,
    RANK() OVER (
        ORDER BY c.fee DESC
    ) AS course_rank
FROM course c;   

SELECT
    c.name,
    c.fee,
    DENSE_RANK() OVER (
        ORDER BY c.fee DESC
    ) AS course_rank
FROM course c;


SELECT
    c.name,
    c.fee,
    ROW_NUMBER() OVER (
        ORDER BY c.fee DESC
    ) AS row_num
FROM course c;


SELECT
    c.name,
    c.fee,
    ROW_NUMBER() OVER (ORDER BY c.fee DESC) AS row_num,
    RANK() OVER (ORDER BY c.fee DESC) AS rnk,
    DENSE_RANK() OVER (ORDER BY c.fee DESC) AS dense_rnk
FROM course c;


SELECT
    c.name,
    c.fee,
    c.department_id,
    DENSE_RANK() OVER (
        PARTITION BY c.department_id
        ORDER BY c.fee DESC
    ) AS department_rank
FROM course c;

SELECT
    i.name,
    i.salary,
    RANK() OVER (ORDER BY i.salary DESC) AS salary_rank,
    DENSE_RANK() OVER (ORDER BY i.salary ASC) AS ascending_rank
FROM instructor i;

SELECT
    i.name,
    COUNT(c.id) AS number_of_courses
FROM instructor i
JOIN course c
    ON i.id = c.instructor_id
GROUP BY i.id, i.name;

SELECT
    d.name AS department,
    AVG(i.salary) AS avg_salary
FROM instructor i
JOIN course c
    ON i.id = c.instructor_id
JOIN department d
    ON c.department_id = d.id
GROUP BY d.id, d.name;

-- Insert tracks

INSERT INTO track(name)
VALUES
('Java Development'),
('Python Development'),
('IoT Development');

-- Map courses to tracks

INSERT INTO course_track(course_id, track_id)
SELECT c.id, t.id
FROM course c
JOIN track t
    ON (
        (c.name = 'java' AND t.name = 'Java Development')
        OR
        (c.name = 'python' AND t.name = 'Python Development')
        OR
        (c.name = 'iot' AND t.name = 'IoT Development')
    )
WHERE NOT EXISTS (
    SELECT 1
    FROM course_track ct
    WHERE ct.course_id = c.id
      AND ct.track_id = t.id
);

SELECT
    t.name AS track,
    SUM(c.fee) AS total_fee
FROM track t
JOIN course_track ct
    ON t.id = ct.track_id
JOIN course c
    ON c.id = ct.course_id
GROUP BY t.id, t.name;

DELIMITER $$

DROP PROCEDURE IF EXISTS all_courses $$

CREATE PROCEDURE all_courses()
BEGIN
    SELECT * FROM course;
END $$

DELIMITER ;

CALL all_courses();


-- login
DELIMITER $$

CREATE PROCEDURE login(
    IN p_username VARCHAR(255),
    IN p_password VARCHAR(255),
    OUT p_role VARCHAR(255)
)
BEGIN
    DECLARE v_role VARCHAR(255);
    DECLARE v_password VARCHAR(255);
    DECLARE v_isactive BOOLEAN;

    SELECT u.role, u.password, u.is_active
    INTO v_role, v_password, v_isactive
    FROM user u
    WHERE u.username = p_username;

    IF v_password IS NULL OR p_password <> v_password THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid credentials';
    END IF;

    IF v_isactive = FALSE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User is disabled';
    END IF;

    SET p_role = v_role;

END; $$






CALL login('Aishwarya', 'pass123', @role);
SELECT @role;

select * from user;
-- sign up

DELIMITER $$

DROP PROCEDURE IF EXISTS learner_signup $$

CREATE PROCEDURE learner_signup(

    IN p_username VARCHAR(255),
    IN p_password VARCHAR(255),
    IN p_primary_contact VARCHAR(45),
    IN p_main_email VARCHAR(45),
    IN p_learner_name VARCHAR(45)
)

BEGIN
	DECLARE v_user_id INT;
    DECLARE v_contact_id INT;
-- Step 1: Check whether username already exists
IF EXISTS (
        SELECT 1
        FROM `user`
        WHERE username = p_username) THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Username already exists';
END IF;
-- Step 2: Insert into user table
INSERT INTO `user`(username,password,role,is_active)
VALUES(p_username,p_password,'LEARNER',1);
-- Step 3: Get generated user ID
SET v_user_id = LAST_INSERT_ID();
-- Step 4: Insert into contact table
INSERT INTO contact(primary_contact,main_email)
VALUES(p_primary_contact,p_main_email);


    -- Step 5: Get generated contact ID

    SET v_contact_id = LAST_INSERT_ID();


    -- Step 6: Insert into learner table

    INSERT INTO learner(
        name,
        user_id,
        contact_id,
        address_id
    )
    VALUES(
        p_learner_name,
        v_user_id,
        v_contact_id,
        NULL
    );

    SELECT 'Learner signup successful' AS message;

END $$

DELIMITER ;

CALL learner_signup(
    'Arun',
    'arun123',
    '9876543212',
    'arun@gmail.com',
    'Arun Kumar'
);




-- Delimiter $$
-- create procedure signup(
-- in p_username varchar(255),
-- in p_password varchar(255),
-- out p_role varchar(255)
-- )
-- begin
-- -- Declare v_username varchar(255);
-- -- Declare v_password varchar(255);
-- -- Declare v_role varchar(255);
-- declare v_count int ;

-- select count(*) into v_count
-- from user 
-- WHERE username = p_username;
-- if v_count >0 then
-- signal sqlstate "45000" set message_text="User is already exist";

-- else 
-- insert into user(username, password,role)
-- value(p_username,p_password,p_role);
--  SELECT 'Signup successful' AS message;
-- end if;
-- end;
-- $$
-- call signup("Aishwarya","jsahj","Learner");



-- enrollment of learners
desc learner_course;
Delimiter  $$
create procedure enrollment(
in p_learner_id int,
in p_course_id int ,
in p_amount_paid double,
in p_coupon  varchar(255)
)
begin
insert into leaener_course(learner_id,course_id,date_of_enroll,amount_paid,coupon,discount)
values(p_learner_id,p_course_id,current_date(),p_amount_paid,p_coupon);
end;
$$


DELIMITER $$
create procedure enroll(
IN p_learner_id INT,
IN p_course_id INT,
IN p_amount_paid double,
IN p_coupon varchar(255))
BEGIN
declare v_discount double;
declare v_fee double;

-- validate learner_id
IF NOT EXISTS (select 1 from learner where id=p_learner_id) THEN
	SIGNAL SQLSTATE '45000' SET message_text = 'Leearner id invalid';
END IF; 

-- validate course_id
IF NOT EXISTS (select 1 from course where id=p_course_id) THEN
	SIGNAL SQLSTATE '45000' SET message_text = 'Course id invalid';
END IF; 

-- validate if already enrolled 
IF EXISTS (select 1 from learner_course where learner_id = p_learner_id AND course_id = p_course_id) THEN
	SIGNAL SQLSTATE '45000' set message_text = 'Learner already enrolled in the course'; 
END IF; 

-- compute discount given 
select fee into v_fee
from course 
where id = p_course_id; 

SET v_discount = v_fee - p_amount_paid; 

-- insert for enroll 
insert into learner_course(learner_id, course_id, date_of_enroll, amount_paid, coupon, discount)
values 
(p_learner_id, p_course_id, current_date(), p_amount_paid, p_coupon, v_discount); 
END;
$$

DESC learner_course;
-- veiw 
create view course_learner_stats AS
select c.name as 'course name', i.name as 'instructor name', count(l.id) as 'number_of_learners'
from learner l 
JOIN learner_course lc ON l.id = lc.learner_id
JOIN course c ON lc.course_id = c.id
JOIN instructor i ON i.id = c.instructor_id
group by c.id,c.name, i.name;

select * from course_learner_stats;

-- trigger (hapen without manula calling)
-- insert , update , delete 
-- create a trigger and connect it to 
-- 1.insert
-- 2. delete
-- 3. update

CREATE TABLE enrollment_audit_log (
  `id` INT NOT NULL AUTO_INCREMENT,
  `action` VARCHAR(45) NULL,
  `performed_by` VARCHAR(45) NULL,
  `performed_at` DATE NULL,
  `learner_id` INT NULL,
  `course_id` INT NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB;


delimiter $$
create trigger trg_enroll_audit_logs
after insert on learner_course
for each row
begin
insert into enrollment_audit_log
values('Enroll',user(),current_date(),new.learner_id,new.course_id);
end;
$$

select * from learner_course;
select * from learner;
select * from course;
select * from department;
CALL enroll(2, 2, 6000, 'OFF500'); -- Error Code: 1136. Column count doesn't match value count at row 1

insert into user 
values (7,"Veera","Admin123","ADMIN",1);

select * from learner;
select * from contact;
SHOW TABLES;
select * from user;
select * from instructor;
select * from address;
ALTER TABLE instructor MODIFY COLUMN lead_id INT NULL;
select * from learner_course;
select * from course;
desc learner_course;
INSERT INTO learner_course
( learner_id, course_id, date_of_enroll, amount_paid, coupon, discount)
VALUES
( 1, 1, '2025-12-21', 2499, NULL, NULL);

SHOW TRIGGERS LIKE 'learner_course';



DROP TRIGGER IF EXISTS trg_enroll_audit_logs;

DELIMITER $$

CREATE TRIGGER trg_enroll_audit_logs
AFTER INSERT ON learner_course
FOR EACH ROW
BEGIN
    INSERT INTO enrollment_audit_log
    (action, performed_by, performed_at, learner_id, course_id)
    VALUES
    ('Enroll', USER(), CURRENT_DATE(),
     NEW.learner_id, NEW.course_id);
END $$

DELIMITER ;
CALL enroll(2, 2, 2499, 'OFF500');

SELECT * FROM learner_course;

SELECT * FROM enrollment_audit_log;
CALL enroll(1, 2, 2499, 'OFF500');

select * from learner;
desc learner;

select * from learner;
select * from contact;


create table category(id int primary key not null,name varchar(255));

 
create table product(id int primary key not null,
name varchar(255) not null, 
price double ,category_id int ,
foreign key (category_id)
 references category(id));
 
  select p.id,p.name,p.price,c.name
                    from product p
                    left join category c
                    on p.category_id=c.id ;
                    
select * from user;   

select * from product; 

INSERT INTO category VALUES
(101, 'Electronics'),
(102, 'Accessories'),
(103, 'Furniture'),
(104, 'Stationery'),
(105, 'Clothing'); 

INSERT INTO product VALUES
(1, 'Laptop', 55000, 101),
(2, 'Mouse', 500, 102),
(3, 'Keyboard', 1200, 102),
(4, 'Chair', 7500, 103),
(5, 'Notebook', 100, 104);
  