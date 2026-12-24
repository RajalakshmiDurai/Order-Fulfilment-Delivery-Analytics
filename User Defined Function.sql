use marksdb;
CREATE VIEW studentmarks AS 
SELECT student_id,student_name,marks from students;
select * FROM studentmarks;
#Update StudentMarks
UPDATE studentmarks SET marks = '92' WHERE student_id = '101';
select * from studentmarks where student_id = '101';


#user defined function
delimiter //
CREATE FUNCTION calculatemark(marks INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN marks + 5;
END
delimiter ;

SELECT student_id, student_name, marks, calculatemark(marks) AS Updatemarks from students;

delimiter //
CREATE FUNCTION minusmark(marks INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN marks - 3;
END
delimiter ;

SELECT student_id, student_name, marks, minusmark(marks) AS Minusmarks from students;

delimiter //
CREATE FUNCTION calculategrade(marks INT)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    DECLARE grade VARCHAR(10);

    if marks >= 90 then
     SET grade = 'A';
    elseif marks >= 80 then
     SET grade = 'B';
    elseif marks >= 70 then
     SET grade = 'C';
    elseif marks >= 50 then
     SET grade = 'D';
    else
     SET grade = 'F';
    end if;
    RETURN grade;

END
delimiter ;

SELECT student_id,student_name,marks,calculatemark(marks) AS updatemarks,minusmark(marks) AS Minusmarks,calculategrade(marks) as Grade from students;

#Upper
SELECT UPPER(student_name) FROM students;

#Lower
SELECT Lower(student_name) FROM students;

#Concat
SELECT Concat(student_name,"-",department) FROM students;

#Currentdate
SELECT CURDATE();

#now
SELECT NOW();

