-- JOIN 1: Every loan with member and book
SELECT l.loan_id, m.full_name, b.title, l.loan_date
FROM loans l
INNER JOIN members m ON l.member_id = m.member_id
INNER JOIN books b ON l.book_id = b.book_id
ORDER BY l.loan_id;

-- JOIN 2: Every book with its author
SELECT b.title, a.author_name
FROM books b
INNER JOIN authors a ON b.author_id = a.author_id
ORDER BY a.author_name;

-- JOIN 3: Who has not returned what
SELECT m.full_name, b.title, l.due_date
FROM loans l
INNER JOIN members m ON l.member_id = m.member_id
INNER JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL
ORDER BY l.due_date;

-- JOIN 4: Who borrowed Fantasy books
SELECT m.full_name, b.title, a.author_name
FROM loans l
INNER JOIN members m ON l.member_id = m.member_id
INNER JOIN books b ON l.book_id = b.book_id
INNER JOIN authors a ON b.author_id = a.author_id
WHERE b.genres = 'Fantasy';

-- LEFT JOIN: Books never borrowed
SELECT b.title
FROM books b
LEFT JOIN loans l ON b.book_id = l.book_id
WHERE l.loan_id IS NULL;

-- GROUP BY 1: Members with more than 3 loans
SELECT m.full_name, COUNT(*) AS total_loans
FROM loans l
INNER JOIN members m ON l.member_id = m.member_id
GROUP BY m.member_id, m.full_name
HAVING COUNT(*) > 3;

-- GROUP BY 2: Top 5 most borrowed books
SELECT b.title, COUNT(*) AS times_borrowed
FROM loans l
INNER JOIN books b ON l.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC, b.title
LIMIT 5;

-- GROUP BY 3: Books in each genre
SELECT genres, COUNT(*) AS total_books
FROM books
GROUP BY genres
ORDER BY total_books DESC;

-- GROUP BY 4: Authors with more than one book
SELECT a.author_name, COUNT(*) AS total_books
FROM authors a
INNER JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.author_name
HAVING COUNT(*) > 1;
