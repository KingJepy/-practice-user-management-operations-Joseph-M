USE testdb;
-- step 1 create single users
INSERT INTO users (username, firstName, lastName, age) VALUES ('jdoe', 'John', 'Doe', 30), ('asmith', 'Alice', 'Smith', 44);

-- step 2 creat many users
INSERT INTO users (username, firstName, lastName, age)
VALUES
 ('asmith', 'Alice', 'Smith', 20),
 ('bdoe', 'Bob', 'Doe', 33),
 ('cjohnson', 'Charlie', 'Johnson', 41),
 ('dlee', 'David', 'Lee', 19),
 ('ejones', 'Eve', 'Jones', 30),
 ('fkim', 'Frank', 'Kim', 15),
 ('gwhite', 'Grace', 'White', 22),
 ('hwang', 'Henry', 'Wang', 19),
 ('ijones', 'Ivy', 'Jones', 50),
 ('jdoe', 'John', 'Doe', 65),
 ('klee', 'Kevin', 'Lee', 62),
 ('lchen', 'Linda', 'Chen', 24),
 ('mlee', 'Michael', 'Lee', 29),
 ('nkim', 'Nancy', 'Kim', 18),
 ('ojohnson', 'Oscar', 'Johnson', 40),
 ('pchen', 'Peter', 'Chen', 55),
 ('qwang', 'Quincy', 'Wang', 28),
 ('rjones', 'Rachel', 'Jones', 37),
 ('slee', 'Sam', 'Lee', 21),
 ('tkim', 'Tina', 'Kim', 26);
 
 -- step 3 view users
 SELECT * FROM users;
 
 -- step 4 update data on table
 SET SQL_SAFE_UPDATES = 0;
 UPDATE users SET firstName = 'Jane', lastName = 'Doe' WHERE username = 'jdoe';
 
 -- step 5 update name
 UPDATE users Set firstName = 'Jane' where lastName = 'Doe'
 
 -- step 6 delete all jdoe users
 DELETE FROM users WHERE username = 'jdoe';
 
 -- step 7 retrieve all doe names
 SELECT firstName, lastName FROM users WHERE lastName = 'Doe';
 
 -- step 8 
 Select * FROM users;
 
 -- step 9 select john doe
 Select * FROM users Where firstName = 'John' AND lastName = 'Doe'; 
 
 -- step 10 select all users with either doe or johm
 Select * from users where lastName = 'Doe' OR firstName = 'John';
 
 -- Step 11 all users with doe not john
 select * from users where firstName = 'John' and not lastName = 'Doe';
 
 -- Step 12 john or jane doe
 select * from users where lastName = 'Doe' and (firstName = 'John' or 'Jane');
 
 -- Step 13 alias
 Select firstName as first , lastName as last From users;
 
 -- Step 14 select username and age in 10 years
 Select username, age + 10 as ageIn10Years from users;
 
 -- Step 15 concat first and last
 select firstName, " ", lastName as fullName from users;
 
 -- Step 16 select all users desc by age
 select * from users Order by age desc;
 
 -- Step 17 display users asc last then first
 select * from users Order by lastName, firstName;
 
 -- Step 18 only 5 useers
 select * from users limit 5;
 
 -- Step 19 select 5 starting at 6
 select * from users limit 5 offset 5;
 
 -- step 20 users 21 - 30 by lastname
 select * from users order by lastName limit 10 offset 20;
 
 SET SQL_SAFE_UPDATES = 1;