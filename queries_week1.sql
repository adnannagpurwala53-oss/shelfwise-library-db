-- 1. Which Fantasy books do we have, oldest first?
SELECT title, publication_year FROM books
WHERE genres = 'Fantasy' ORDER BY publication_year;

-- 2. Which books were published after 2010?
SELECT title, publication_year FROM books
WHERE publication_year > 2010 ORDER BY publication_year DESC;

-- 3. What are the 5 oldest books?
SELECT title, publication_year FROM books
ORDER BY publication_year LIMIT 5;

-- 4. Which titles start with "The"?
SELECT title FROM books WHERE title LIKE 'The %' ORDER BY title;

-- 5. Which books are by an author named Martin?
SELECT b.title, a.author_name
FROM books b
INNER JOIN authors a ON b.author_id = a.author_id
WHERE a.author_name LIKE '%Martin%';

-- 6. Which loans are not returned yet?
SELECT * FROM loans WHERE return_date IS NULL ORDER BY due_date;

-- 7. Which loans were overdue on 1 Jan 2027?
SELECT * FROM loans
WHERE return_date IS NULL AND due_date < '2027-01-01'
ORDER BY due_date;

-- 8. What are the 3 most recent loans?
SELECT * FROM loans ORDER BY loan_date DESC LIMIT 3;
