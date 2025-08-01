create database Examples
use Examples
CREATE TABLE Stud(
reg_no INT PRIMARY KEY,
name VARCHAR(20) NOT NULL,
department VARCHAR(40) NOT NULL,
year INT NOT NULL);
INSERT INTO Stud(reg_no,name,department,year) VALUES
(111,'Kumaran','CSE',4),
(122,'Muzamil','AI&DS',3),
(124,'Jeeva','IT',3),
(130,'Yasher','ECE',1);
SELECT * FROM Stud;
UPDATE Stud
SET name='abc',
department='BCA',
year=3 WHERE reg_no=111;

INSERT INTO Stud(reg_no,name,department,year)
VALUES (145,'sdfj','MSC cs',2);



ALTER TABLE Stud
ADD phone_num VARCHAR(13);
UPDATE Stud 
SET phone_num = '9363147033' WHERE reg_no = 111; 
UPDATE Stud 
SET phone_num = '1234567899' WHERE reg_no = 122; 
UPDATE Stud 
SET phone_num = '9025030655' WHERE reg_no = 124; 
UPDATE Stud 
SET phone_num = '9042599560' WHERE reg_no = 130; 
UPDATE Stud 
SET phone_num = '9363147033' WHERE reg_no = 145; 

SELECT COUNT(*) AS tot_Student FROM Stud; 

SELECT MAX(year) AS max_yr FROM stud;

SELECT MIN(year) AS min_yr FROM stud;

SELECT AVG(year) AS av_yr FROM stud;

SELECT department,COUNT(*) AS dep_Count FROM Stud GROUP BY department;

SELECT department,MAX(year) AS max_yr FROM Stud
GROUP BY department;

SELECT * FROM Stud
ORDER BY year ASC;

SELECT * FROM Stud
ORDER BY name;

SELECT * FROM Stud
ORDER BY department DESC;

SELECT UPPER(department) AS dep_upr FROM Stud;

SELECT LOWER(department) AS dep_low FROM Stud;

SELECT UPPER(name) AS name_up FROM Stud;
SELECT LOWER(name) AS name_lo FROM Stud;

SELECT LEFT(name,2) AS srt FROM Stud; 
SELECT name,LENGTH(name) AS name_ln FROM Stud;
SELECT CONCAT(name,' - ',department)AS combine
FROM Stud;

SELECT name,year,year + 1 AS nx_yr FROM stud;
SELECT reg_no,MOD(reg_no,2) AS odr FROM stud;

ALTER TABLE Stud
ADD Date_Detail DATE;



UPDATE Stud SET Date_Detail='2025-08-08' WHERE reg_no=111;
UPDATE Stud SET Date_Detail='2025-04-09' WHERE reg_no=122;
UPDATE Stud SET Date_Detail='2025-05-10' WHERE reg_no=124;
UPDATE Stud SET Date_Detail='2025-06-11' WHERE reg_no=130;
UPDATE Stud SET Date_Detail='2025-07-12' WHERE reg_no=145;

SELECT CURDATE();
SELECT CURTIME();

SELECT reg_no,name,YEAR(Date_Detail) AS yr FROM Stud;




 

