CREATE TABLE Author (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Genre (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE Book (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author_id INT,
    genre_id INT,
    FOREIGN KEY (author_id) REFERENCES Author(author_id),
    FOREIGN KEY (genre_id) REFERENCES Genre(genre_id)
);

CREATE TABLE Member (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    join_date DATE
);

CREATE TABLE Borrow (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    member_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id),
    FOREIGN KEY (member_id) REFERENCES Member(member_id)
);

INSERT INTO Author (name) VALUES 
('J.K. Rowling'),
('George Orwell'),
('Dan Brown');

INSERT INTO Genre (name) VALUES 
('Fantasy'),
('Thriller'),
('Science Fiction');

INSERT INTO Book (title, author_id, genre_id) VALUES 
('Harry Potter', 1, 1),
('1984', 2, 3),
('The Da Vinci Code', 3, 2);

INSERT INTO Member (name, join_date) VALUES 
('Preethi', '2025-08-01'),
('Arun', '2025-08-02'),
('Meena', '2025-08-03');

INSERT INTO Borrow (book_id, member_id, borrow_date, return_date) VALUES 
(1, 1, '2025-08-03', '2025-08-10'),
(2, 2, '2025-08-04', NULL),
(3, 3, '2025-08-05', NULL);

-- 1. View all books
SELECT * FROM Book;

-- 2. Members who joined after 2025-08-01
SELECT * FROM Member WHERE join_date > '2025-08-01';

-- 3. Books with 'Code' in title
SELECT * FROM Book WHERE title LIKE '%Code%';

-- 4. Borrow records where return_date is NULL
SELECT * FROM Borrow WHERE return_date IS NULL;

-- 5. Books with genre_id between 1 and 2
SELECT * FROM Book WHERE genre_id BETWEEN 1 AND 2;

-- 6. Authors in alphabetical order
SELECT * FROM Author ORDER BY name ASC;

-- 7. Top 2 latest borrowed books
SELECT * FROM Borrow ORDER BY borrow_date DESC LIMIT 2;

-- 8. Members with name Preethi or Meena R.
SELECT * FROM Member WHERE name = 'Preethi' OR name = 'Meena R.';
