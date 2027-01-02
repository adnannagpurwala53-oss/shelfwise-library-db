INSERT INTO authors VALUES
(1,'Robert C. Martin'),(2,'Andrew Hunt'),(3,'Thomas H. Cormen'),
(4,'Abraham Silberschatz'),(5,'Erich Gamma'),(6,'J.R.R. Tolkien'),
(7,'George R.R. Martin'),(8,'Patrick Rothfuss'),(9,'Frank Herbert'),
(10,'Isaac Asimov'),(11,'Andy Weir'),(12,'George Orwell'),
(13,'Harper Lee'),(14,'Paulo Coelho'),(15,'Yuval Noah Harari'),
(16,'James Clear'),(17,'Cal Newport'),(18,'Dan Brown'),
(19,'Gillian Flynn');

INSERT INTO books VALUES
(1,'Clean Code',1,'Programming',2008),
(2,'The Pragmatic Programmer',2,'Programming',1999),
(3,'Introduction to Algorithms',3,'Computer Science',1990),
(4,'Database System Concepts',4,'Computer Science',1986),
(5,'Design Patterns',5,'Programming',1994),
(6,'The Hobbit',6,'Fantasy',1937),
(7,'A Game of Thrones',7,'Fantasy',1996),
(8,'The Name of the Wind',8,'Fantasy',2007),
(9,'Dune',9,'Science Fiction',1965),
(10,'Foundation',10,'Science Fiction',1951),
(11,'The Martian',11,'Science Fiction',2011),
(12,'Project Hail Mary',11,'Science Fiction',2021),
(13,'1984',12,'Fiction',1949),
(14,'To Kill a Mockingbird',13,'Fiction',1960),
(15,'The Alchemist',14,'Fiction',1988),
(16,'Sapiens',15,'Nonfiction',2011),
(17,'Atomic Habits',16,'Nonfiction',2018),
(18,'Deep Work',17,'Nonfiction',2016),
(19,'The Da Vinci Code',18,'Mystery',2003),
(20,'Gone Girl',19,'Mystery',2012),
(21,'I, Robot',10,'Science Fiction',1950),
(22,'Animal Farm',12,'Fiction',1945);

INSERT INTO members VALUES
(1,'Aisha Khan','aisha@gmail.com','2026-01-12'),
(2,'Omar Hassan','omar@gmail.com','2026-02-03'),
(3,'Priya Nair','priya@gmail.com','2026-02-20'),
(4,'Daniel Joseph','daniel@yahoo.com','2026-03-08'),
(5,'Sara Ali','sara@yahoo.com','2026-04-15'),
(6,'Rohan Mehta','rohan@outlook.com','2026-05-01'),
(7,'Fatima Noor','fatima@hotmail.com','2026-05-22'),
(8,'Liam Carter','liam@outlook.com','2026-06-10'),
(9,'Mei Chen','mei@yahoo.com','2026-07-04'),
(10,'Yusuf Rahman','yusuf@hotmail.com','2026-08-19');

INSERT INTO loans VALUES
(1,1,1,'2026-09-01','2026-09-15','2026-09-12'),
(2,2,2,'2026-09-03','2026-09-17','2026-09-16'),
(3,3,3,'2026-09-05','2026-09-19','2026-09-25'),
(4,4,4,'2026-09-08','2026-09-22','2026-09-20'),
(5,5,5,'2026-09-10','2026-09-24','2026-09-23'),
(6,6,6,'2026-09-14','2026-09-28','2026-09-27'),
(7,7,7,'2026-09-18','2026-10-02','2026-10-05'),
(8,8,8,'2026-09-22','2026-10-06','2026-10-01'),
(9,9,9,'2026-09-27','2026-10-11','2026-10-10'),
(10,10,10,'2026-10-01','2026-10-15','2026-10-14'),
(11,11,1,'2026-10-05','2026-10-19','2026-10-18'),
(12,12,2,'2026-10-09','2026-10-23','2026-10-30'),
(13,13,3,'2026-10-13','2026-10-27','2026-10-25'),
(14,14,4,'2026-10-17','2026-10-31','2026-10-29'),
(15,15,5,'2026-10-21','2026-11-04','2026-11-02'),
(16,1,6,'2026-10-26','2026-11-09','2026-11-08'),
(17,2,7,'2026-11-02','2026-11-16','2026-11-15'),
(18,16,8,'2026-11-10','2026-11-24','2026-11-22'),
(19,17,9,'2026-11-18','2026-12-02','2026-12-01'),
(20,3,10,'2026-11-25','2026-12-09','2026-12-08'),
(21,18,1,'2026-12-05','2026-12-19',NULL),
(22,1,2,'2026-12-12','2026-12-26',NULL),
(23,19,3,'2026-12-20','2027-01-03',NULL),
(24,5,4,'2026-12-24','2027-01-07',NULL),
(25,20,5,'2026-12-28','2027-01-11',NULL),
(26,9,1,'2026-11-01','2026-11-15','2026-11-12'),
(27,10,2,'2026-11-05','2026-11-19','2026-11-18');

WITH RECURSIVE n(i) AS (
  SELECT 28
  UNION ALL
  SELECT i + 1 FROM n WHERE i < 220
)
INSERT INTO loans
SELECT i,
  (i * 7) % 20 + 1,
  CASE WHEN i % 4 = 0 THEN 1
       WHEN i % 7 = 0 THEN 2
       ELSE i % 10 + 1 END,
  date('2026-09-01', '+' || (i % 100) || ' days'),
  date('2026-09-01', '+' || (i % 100 + 14) || ' days'),
  date('2026-09-01', '+' || (i % 100 + 3 + i % 15) || ' days')
FROM n;
