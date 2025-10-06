USE StudyDB;
GO

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name NVARCHAR(50),
    Age INT,
    Grade NVARCHAR(5)
);


INSERT INTO Students (StudentID, Name, Age, Grade)
VALUES 
(1, 'Alice', 20, 'A'),
(2, 'Bob', 21, 'B'),
(3, 'Charlie', 19, 'A');

SELECT * FROM Students;
                  