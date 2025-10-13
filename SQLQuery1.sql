CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY IDENTITY(1,1),
    AuthorName VARCHAR(100) NOT NULL,
    Country VARCHAR(50)
);
CREATE TABLE Publishers (
    PublisherID INT PRIMARY KEY IDENTITY(1,1),
    PublisherName VARCHAR(100) NOT NULL,
    City VARCHAR(50)
);
CREATE TABLE Books (
    BookID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(150) NOT NULL,
    Genre VARCHAR(50),
    Price DECIMAL(10,2) CHECK (Price > 0),
    AuthorID INT,
    PublisherID INT,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (PublisherID) REFERENCES Publishers(PublisherID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
INSERT INTO Authors (AuthorName, Country) VALUES
('J.K. Rowling', 'UK'),
('George R.R. Martin', 'USA'),
('Chetan Bhagat', 'India');

INSERT INTO Publishers (PublisherName, City) VALUES
('Bloomsbury', 'London'),
('Bantam Books', 'New York'),
('Rupa Publications', 'Delhi');
INSERT INTO Books (Title, Genre, Price, AuthorID, PublisherID) VALUES
('Harry Potter', 'Fantasy', 499.99, 1, 1),
('Game of Thrones', 'Fantasy', 599.99, 2, 2),
('2 States', 'Romance', 299.99, 3, 3),
('Half Girlfriend', 'Romance', 259.99, 3, 3);


SELECT 
    b.BookID,
    b.Title,
    a.AuthorName,
    p.PublisherName,
    b.Price
FROM Books b
INNER JOIN Authors a ON b.AuthorID = a.AuthorID
INNER JOIN Publishers p ON b.PublisherID = p.PublisherID;

SELECT 
    b.Title,
    a.AuthorName,
    p.PublisherName
FROM Books b
LEFT JOIN Authors a ON b.AuthorID = a.AuthorID
LEFT JOIN Publishers p ON b.PublisherID = p.PublisherID;

SELECT 
    b.Title,
    a.AuthorName
FROM Books b
RIGHT JOIN Authors a ON b.AuthorID = a.AuthorID;

SELECT 
    b.Title,
    a.AuthorName,
    p.PublisherName
FROM Books b
FULL OUTER JOIN Authors a ON b.AuthorID = a.AuthorID
FULL OUTER JOIN Publishers p ON b.PublisherID = p.PublisherID;

UPDATE Publishers SET PublisherID = 10 WHERE PublisherID = 1;

SELECT Title FROM Books
UNION ALL
SELECT PublisherName FROM Publishers;
