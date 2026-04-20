/* Before you run the code below create a database 'JoinDemo'*/

USE JoinDemo

-- Create sample tables
CREATE TABLE Table1 (
    ID INT PRIMARY KEY,
    Value VARCHAR(50)
);

CREATE TABLE Table2 (
    ID INT PRIMARY KEY,
    Value VARCHAR(50)
);

-- Insert sample data
INSERT INTO Table1 (ID, Value)
VALUES
    (1, 'A'),
    (2, 'B'),
    (3, 'C'), 
	(4, 'D');

INSERT INTO Table2 (ID, Value)
VALUES
    (1, 'X'),
    (4, 'Y'),
    (6, 'Z');

SELECT * from Table1;

SELECT * from Table2;

/* CROSS JOIN * - Cartesian product of tables */
Select * from Table1 t1 
CROSS JOIN
Table2 as t2;

/* INNER JOIN   */
SELECT *
FROM Table1 as t1
INNER JOIN 
Table2 as t2 ON t1.id < t2.id;

/* INNER JOIN   */
SELECT *
FROM Table1 as t1
INNER JOIN 
Table2 as t2 ON t1.id <> t2.id;

/* EQUI JOIN   */
SELECT *
FROM Table1 as t1
JOIN 
Table2 as t2 ON t1.id = t2.id;

SELECT * 
FROM Table1 as t1 , Table2 as t2
WHERE t1.id = t2.id;


/*SELF JOIN*/
SELECT t1.id AS ID1, t1.value AS VAL1, t2.id AS ID2, t2.value AS VAL2
FROM Table1 t1
JOIN Table1 t2 ON t1.id = t2.id;

/*FULL JOIN*/
SELECT *
FROM Table1 t1
FULL JOIN Table2 t2 ON t1.id = t2.id;
