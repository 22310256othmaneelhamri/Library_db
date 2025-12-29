--Q1: List all loans with member and employee names
SELECT l.loan_id, m.full_name AS member, e.full_name AS employee, l.loan_date, l.return_date
FROM Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Employees e ON l.employee_id = e.employee_id;

--Q2: Books currently loaned out
SELECT b.title, m.full_name AS member
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date IS NULL;

--Q3: Count of books per category
SELECT c.category_name, COUNT(b.book_id) AS total_books
FROM Categories c
LEFT JOIN Books b ON b.category_id = c.category_id
GROUP BY c.category_name;

--Q4: Authors and their books
SELECT a.full_name AS author, GROUP_CONCAT(b.title) AS books
FROM Authors a
JOIN BookAuthors ba ON a.author_id = ba.author_id
JOIN Books b ON ba.book_id = b.book_id
GROUP BY a.full_name;

--Q5: Members with number of loans
SELECT m.full_name, COUNT(l.loan_id) AS total_loans
FROM Members m
LEFT JOIN Loans l ON m.member_id = l.member_id
GROUP BY m.full_name;

--Q6: Books never loaned
SELECT b.title
FROM Books b
LEFT JOIN Loans l ON b.book_id = l.book_id
WHERE l.loan_id IS NULL;

--Q7: Loans processed by a specific employee
SELECT e.full_name AS employee, l.loan_id, b.title AS book
FROM Employees e
JOIN Loans l ON e.employee_id = l.employee_id
JOIN Books b ON l.book_id = b.book_id
WHERE e.full_name = 'Librarian John';

--Q8: Total fines collected
SELECT SUM(amount) AS total_fines FROM Payments;

--Q9: Overdue loans (return_date < today)
SELECT l.loan_id, b.title, m.full_name, l.return_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date < CURRENT_DATE;

--Q10: Books with multiple authors
SELECT b.title, COUNT(ba.author_id) AS num_authors
FROM Books b
JOIN BookAuthors ba ON b.book_id = ba.book_id
GROUP BY b.title
HAVING COUNT(ba.author_id) > 1;

--Q11: Average loans per member
SELECT AVG(total_loans) AS avg_loans
FROM (SELECT COUNT(loan_id) AS total_loans FROM Loans GROUP BY member_id) AS sub;

--Q12: Most borrowed book
SELECT b.title, COUNT(l.loan_id) AS times_borrowed
FROM Books b
JOIN Loans l ON b.book_id = l.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC
LIMIT 1;

--Q13: Employees who processed more than 1 loan
SELECT e.full_name, COUNT(l.loan_id) AS loans_processed
FROM Employees e
JOIN Loans l ON e.employee_id = l.employee_id
GROUP BY e.full_name
HAVING COUNT(l.loan_id) > 1;

--Q14: Total loans per category
SELECT c.category_name, COUNT(l.loan_id) AS total_loans
FROM Categories c
JOIN Books b ON b.category_id = c.category_id
JOIN Loans l ON l.book_id = b.book_id
GROUP BY c.category_name;

--Q15: Members who never borrowed a book
SELECT m.full_name
FROM Members m
LEFT JOIN Loans l ON m.member_id = l.member_id
WHERE l.loan_id IS NULL;












