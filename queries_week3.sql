-- Subquery 1: Members who borrowed more than the average member
SELECT m.full_name, COUNT(*) AS total_loans
FROM loans l
INNER JOIN members m ON l.member_id = m.member_id
GROUP BY m.member_id, m.full_name
HAVING COUNT(*) > (
  SELECT COUNT(*) * 1.0 / (SELECT COUNT(*) FROM members) FROM loans
);

-- Subquery 2: Members who still have a book
SELECT full_name FROM members
WHERE member_id IN (
  SELECT member_id FROM loans WHERE return_date IS NULL
);

-- Subquery 3: Books newer than the average publication year
SELECT title, publication_year FROM books
WHERE publication_year > (SELECT AVG(publication_year) FROM books)
ORDER BY publication_year;

-- CTE version of subquery 1
WITH member_totals AS (
  SELECT m.full_name, COUNT(l.loan_id) AS total_loans
  FROM members m
  LEFT JOIN loans l ON m.member_id = l.member_id
  GROUP BY m.member_id, m.full_name
)
SELECT full_name, total_loans
FROM member_totals
WHERE total_loans > (SELECT AVG(total_loans) FROM member_totals);

-- Views
DROP VIEW IF EXISTS overdue_loans;
CREATE VIEW overdue_loans AS
SELECT l.loan_id, m.full_name, b.title, l.due_date
FROM loans l
INNER JOIN members m ON l.member_id = m.member_id
INNER JOIN books b ON l.book_id = b.book_id
WHERE l.return_date IS NULL AND l.due_date < date('now');

DROP VIEW IF EXISTS member_activity;
CREATE VIEW member_activity AS
SELECT m.member_id, m.full_name,
  COUNT(l.loan_id) AS total_loans,
  MAX(l.loan_date) AS last_loan_date
FROM members m
LEFT JOIN loans l ON m.member_id = l.member_id
GROUP BY m.member_id, m.full_name;

SELECT * FROM overdue_loans ORDER BY due_date;
SELECT * FROM member_activity ORDER BY total_loans DESC;

-- Index: compare the plan before and after
DROP INDEX IF EXISTS idx_loans_member;
EXPLAIN QUERY PLAN SELECT * FROM loans WHERE member_id = 3;
CREATE INDEX idx_loans_member ON loans(member_id);
EXPLAIN QUERY PLAN SELECT * FROM loans WHERE member_id = 3;
