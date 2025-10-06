
CREATE TABLE MyBooks(
    BookId INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    PublicationYear INT CHECK (PublicationYear BETWEEN 1000 AND YEAR(GETDATE()))
);
INSERT INTO MyBooks (Title, Author, PublicationYear)
VALUES
('The Alchemist', 'Paulo Coelho', 1988),
('Atomic Habits', 'James Clear', 2018),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 1997),
('Harry Potter and the Philosopher''s Stone', 'J.K. Rowling', 1997),
('The Power of Now', 'Eckhart Tolle', 2004),
('To Kill a Mockingbird', 'Harper Lee', 1960),
('Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 1998),
('Deep Work', 'Cal Newport', 2016);

SELECT * FROM MyBooks;

 DROP TABLE dbo.MyBooks;
 CREATE TABLE MyBooks(
    BookId INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    PublicationYear INT CHECK (PublicationYear BETWEEN 1000 AND YEAR(GETDATE()))
);

INSERT INTO MyBooks (Title, Author, PublicationYear)
VALUES
('The Alchemist', 'Paulo Coelho', 1988),
('Atomic Habits', 'Eckhart Tolle', 2018),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 1997),
('Harry Potter and the Philosopher''s Stone', 'J.K. Rowling', 1997),
('The Power of Now', 'Eckhart Tolle', 2004),
('To Kill a Mockingbird', 'Harper Lee', 1960),
('Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 1998),
('Deep Work', 'Cal Newport', 2016);

select * from MyBooks ;

select  DISTINCT Author from MyBooks;

select title,Author, PublicationYear from MyBooks where PublicationYear = 2016;


select title,Author, PublicationYear from MyBooks where Author = 'Eckhart Tolle';