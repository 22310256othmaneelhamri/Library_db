INSERT INTO Categories (category_id, category_name) VALUES
(1, 'Fiction'),
(2, 'Science'),
(3, 'History'),
(4, 'Fantasy'),
(5, 'Biography'),
(6, 'Self-Help'),
(7, 'Technology'),
(8, 'Poetry'),
(9, 'Art'),
(10, 'Travel');

-- Authors
INSERT INTO Authors (author_id, full_name) VALUES
(1, 'George Orwell'),
(2, 'Isaac Asimov'),
(3, 'Yuval Harari'),
(4, 'J.K. Rowling'),
(5, 'Stephen King'),
(6, 'Malcolm Gladwell'),
(7, 'Neil Gaiman'),
(8, 'Ernest Hemingway'),
(9, 'Agatha Christie'),
(10, 'Dan Brown');

-- Books
INSERT INTO Books (book_id, title, category_id) VALUES
(1, '1984', 1),
(2, 'Foundation', 2),
(3, 'Sapiens', 3),
(4, 'Harry Potter', 4),
(5, 'The Shining', 1),
(6, 'Outliers', 6),
(7, 'American Gods', 4),
(8, 'The Old Man and the Sea', 8),
(9, 'Murder on the Orient Express', 1),
(10, 'Inferno', 10);

-- BookAuthors
INSERT INTO BookAuthors (book_id, author_id) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

-- Members
INSERT INTO Members (member_id, full_name, phone, email) VALUES
(1, 'Alice Johnson', '0534001111', 'alice@email.com'),
(2, 'Bob Smith', '0534002222', 'bob@email.com'),
(3, 'Charlie Lee', '0534003333', 'charlie@email.com'),
(4, 'Diana King', '0534004444', 'diana@email.com'),
(5, 'Ethan Brown', '0534005555', 'ethan@email.com'),
(6, 'Fiona Green', '0534006666', 'fiona@email.com'),
(7, 'George White', '0534007777', 'george@email.com'),
(8, 'Hannah Black', '0534008888', 'hannah@email.com'),
(9, 'Ian Grey', '0534009999', 'ian@email.com'),
(10, 'Julia Blue', '0534010000', 'julia@email.com');

-- Employees
INSERT INTO Employees (employee_id, full_name, role) VALUES
(1, 'Librarian John', 'Librarian'),
(2, 'Librarian Mary', 'Assistant'),
(3, 'Librarian Paul', 'Librarian'),
(4, 'Librarian Anna', 'Assistant'),
(5, 'Librarian Tom', 'Librarian'),
(6, 'Librarian Emma', 'Assistant'),
(7, 'Librarian Luke', 'Librarian'),
(8, 'Librarian Grace', 'Assistant'),
(9, 'Librarian Jack', 'Librarian'),
(10, 'Librarian Olivia', 'Assistant');

-- Loans
INSERT INTO Loans (loan_id, book_id, member_id, employee_id, loan_date, return_date) VALUES
(1,1,1,1,'2025-12-01','2025-12-10'),
(2,2,2,2,'2025-12-02',NULL),
(3,3,3,3,'2025-12-03','2025-12-12'),
(4,4,4,4,'2025-12-04',NULL),
(5,5,5,5,'2025-12-05','2025-12-15'),
(6,6,6,6,'2025-12-06',NULL),
(7,7,7,7,'2025-12-07','2025-12-17'),
(8,8,8,8,'2025-12-08',NULL),
(9,9,9,9,'2025-12-09','2025-12-19'),
(10,10,10,10,'2025-12-10',NULL);

-- Payments (fines)
INSERT INTO Payments (payment_id, loan_id, amount, payment_date) VALUES
(1,1,0.00,'2025-12-11'),
(2,2,1.50,'2025-12-12'),
(3,3,0.00,'2025-12-13'),
(4,4,2.00,'2025-12-14'),
(5,5,0.00,'2025-12-15'),
(6,6,0.50,'2025-12-16'),
(7,7,0.00,'2025-12-17'),
(8,8,3.00,'2025-12-18'),
(9,9,0.00,'2025-12-19'),
(10,10,1.00,'2025-12-20');

UPDATE Members SET phone = '0534099999' WHERE member_id = 1;
UPDATE Employees SET role = 'Head Librarian' WHERE employee_id = 1;
UPDATE Books SET title = '1984 (Updated Edition)' WHERE book_id = 1;
UPDATE Payments SET amount = 0.75 WHERE payment_id = 2;

DELETE FROM Loans WHERE loan_id = 10;
DELETE FROM Members WHERE member_id = 10;
DELETE FROM Payments WHERE payment_id = 10;
