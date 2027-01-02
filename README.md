# ShelfWise Library Database
SkillMe SQL Internship. A SQLite library database.

## Files
- schema.sql: creates the authors, books, members and loans tables
- seed.sql: adds 19 authors, 22 books, 10 members and 220 loans
- queries_week1.sql: filtering and sorting queries
- queries_week2.sql: JOIN and GROUP BY queries
- queries_week3.sql: subqueries, a CTE, views and an index test
- shelfwise.db: the finished database

## Run
1. Open SQLite Online (sqliteonline.com).
2. Run schema.sql, then seed.sql.
3. Run the queries one at a time.

## Week 2: Normalisation
**Before:** books stored the author name as text, so names such as Andy Weir were repeated.

**After:** each author is stored once in an authors table, and books links to it using author_id.

## Constraints
- Foreign keys link books to authors, and loans to books and members
- Member emails are UNIQUE
- A CHECK stops a return date being earlier than the loan date
- Run PRAGMA foreign_keys = ON; to enforce foreign keys

## Week 3: Subqueries, Views and Indexes
- Increased the data to 220 loans
- Added queries_week3.sql with subqueries, a CTE and two views
- The CTE is easier to read because it names the member totals before filtering them

### Index result
Query: loans filtered by member_id
- Before the index: SCAN loans
- After the index: SEARCH loans using idx_loans_member

### When an index is not worth it
On a very small table, such as members with 10 rows, scanning is already fast. An extra index takes up space and must be updated on every insert or change.
