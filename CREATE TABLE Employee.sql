CREATE TABLE Product (
    ProductID NUMBER PRIMARY KEY,
    Name VARCHAR2(50),
    Category VARCHAR2(30),
    Price NUMBER(10,2),
    Stock NUMBER
);

INSERT INTO Product (ProductID, Name, Category, Price, Stock)
VALUES (1, 'Pro Keyboard', 'Electronics', 1200, 25);

INSERT INTO Product (ProductID, Name, Category, Price, Stock)
VALUES (2, 'Office Chair', 'Furniture', 800, 10);

INSERT INTO Product (ProductID, Name, Category, Price, Stock)
VALUES (3, 'Gaming Monitor', 'Electronics', 2500, 15);

INSERT INTO Product (ProductID, Name, Category, Price, Stock)
VALUES (4, 'Protein Shake', 'Grocery', 600, 40);

COMMIT;

SELECT * 
FROM Product
WHERE Price > 1000;

SELECT * 
FROM Product
WHERE (Name LIKE '%Pro%' AND Price BETWEEN 500 AND 2000)
   OR Category IN ('Electronics', 'Furniture');

SELECT 
    ProductID,
    Name,
    Category,
    Price,
    Stock,
    CASE 
        WHEN Price < 1000 THEN 'Low Level'
        WHEN Price BETWEEN 1000 AND 2000 THEN 'Medium Level'
        ELSE 'High Level'
    END AS Product_Level
FROM Product;
