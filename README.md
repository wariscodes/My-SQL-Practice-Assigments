MySQL Practice & Assignments
A personal, hands-on repository for learning and practising MySQL through SQL assignments, query exercises, and interview preparation.

I use this repository to save the queries I practise, work through topic-wise assignments, strengthen my SQL fundamentals, and keep track of new concepts as I learn them. The repository is updated regularly with more practice work.
What I'm Practising
- Database and table management: databases, tables, constraints, and schema changes.
- Data manipulation: inserting, updating, and deleting records.
- Aggregate queries: COUNT(), SUM(), AVG(), MIN(), MAX(), GROUP BY, and HAVING.
- Built-in functions: string, numeric, and date functions.
- Joins: INNER JOIN, LEFT JOIN, RIGHT JOIN, CROSS JOIN, self joins, and combining join results.
- Subqueries: practical queries using nested and correlated subqueries.
- Transactions: COMMIT, ROLLBACK, and SAVEPOINT.
- Interview preparation: theoretical SQL and database questions.
Repository Contents
File	Topics / Focus
[DDL-Assigment1.sql](./DDL-Assigment1.sql)	DDL practice: creating databases and tables, primary and foreign keys, constraints, and altering table/database structure.
[Groupby_Having_Assigment2.sql](./Groupby_Having_Assigment2.sql)	Aggregate functions, GROUP BY, grouping by multiple columns, WHERE, HAVING, and sorting grouped results.
[Built_In_Function_Assigment3.sql](./Built_In_Function_Assigment3.sql)	MySQL string, numeric, and date functions, with practical exercises.
[Joins_Assigment4.sql](./Joins_Assigment4.sql)	Join practice using sample tables: inner, left, right, cross, self joins, unmatched records, and full-outer-join-style results using UNION.
[Assigment5.sql](./Assigment5.sql)	Data changes and transactions: INSERT, UPDATE, DELETE, ALTER TABLE, table renaming, COMMIT, ROLLBACK, and SAVEPOINT.
[MySQL-JOINs_Assigment6.sql](./MySQL-JOINs_Assigment6.sql)	Employee/department join scenarios, unmatched records, joins with aggregates, subqueries, and self-join practice.
[Interview_questionAssigment7.ipynb](./Interview_questionAssigment7.ipynb)	15 theoretical SQL interview questions covering SQL vs MySQL, database basics, SQL command types, keys, constraints, filtering, and more.


How to Use
1. Clone or download this repository.
2. Open the required .sql file in MySQL Workbench or another MySQL-compatible SQL client.
3. Read the question/task comments and execute the relevant SQL statements against your local practice database.
4. Open the .ipynb file in Jupyter Notebook or GitHub to review the interview theory questions.
git clone https://github.com/wariscodes/My-SQL-Practice-Assigments.git
cd My-SQL-Practice-Assigments
Tools
- MySQL – database and SQL practice
- MySQL Workbench – writing and executing queries
- Jupyter Notebook – reviewing the interview-question notebook
- Git and GitHub – version control and sharing practice work
Important Note Before Running SQL Files
Some scripts create or reset practice databases and tables. Before executing a complete file, review statements such as DROP DATABASE, DROP TABLE, DELETE, and TRUNCATE. Run these scripts only in a local practice environment—not against important or production data.
Ongoing Practice
This is a learning repository, so new assignments, queries, and SQL topics will be added as I continue practising and learning MySQL.
