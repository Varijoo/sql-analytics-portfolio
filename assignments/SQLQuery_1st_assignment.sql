--part -1
CREATE TABLE products (
    product_category VARCHAR(50),
    product_cost DECIMAL(10, 2),
    stocked VARCHAR(3)
);
-- Inserting a single row of data
INSERT INTO products (product_category, product_cost, stocked)
VALUES ('Electronics', 499.99, 'Yes');

-- Inserting multiple rows of data
INSERT INTO products (product_category, product_cost, stocked)
VALUES 
    ('Clothing', 39.99, 'Yes'),
    ('Electronics', 799.99, 'No'),
    ('Home Goods', 29.99, 'Yes'),
    ('Clothing', 49.99, 'Yes'),
    ('Electronics', 999.99, 'Yes');


---% Q1 Create a query to determine the mean cost of every product category, considering only stocked items and 
---create a visualiza<on of the output using Excel.%

SELECT 
    product_category,
    AVG(product_cost) AS mean_cost
FROM 
    products
WHERE 
    stocked = 'Yes'
GROUP BY 
    product_category;


	--part-2

-- Create the orders table
CREATE TABLE orders (
    state VARCHAR(50),
    customer_gender VARCHAR(10),
    order_id INT
);

-- Insert sample data into the orders table
INSERT INTO orders (state, customer_gender, order_id)
VALUES 
    ('California', 'Male', 101),
    ('California', 'Female', 102),
    ('California', 'Male', 103),
    ('New York', 'Female', 104),
    ('New York', 'Male', 105),
    ('Texas', 'Female', 106),
    ('Texas', 'Female', 107),
    ('Texas', 'Male', 108);

---Q2Create a query to find the state in which the number of orders placed by male customers is greater than the
---number placed by female customers and create a graph to visualize the data with a clustered column chart. 

SELECT 
    state,
    SUM(CASE WHEN customer_gender = 'Male' THEN 1 ELSE 0 END) AS male_orders,
    SUM(CASE WHEN customer_gender = 'Female' THEN 1 ELSE 0 END) AS female_orders
FROM 
    orders
GROUP BY 
    state
HAVING 
    SUM(CASE WHEN customer_gender = 'Male' THEN 1 ELSE 0 END) > SUM(CASE WHEN customer_gender = 'Female' THEN 1 ELSE 0 END);



	--Part-3
-- Create the population_data table
CREATE TABLE population_data (
    state VARCHAR(50),
    zip_code VARCHAR(10),
    population_density DECIMAL(10, 2)
);

-- Insert sample data into the population_data table
INSERT INTO population_data (state, zip_code, population_density)
VALUES 
    ('New York', '10001', 1200.50),
    ('New York', '10002', 1300.75),
    ('New York', '10003', 1100.25),
    ('California', '90001', 900.30),
    ('California', '90002', 950.60),
    ('California', '90003', 850.20),
    ('Texas', '75001', 700.80),
    ('Texas', '75002', 750.90),
    ('Texas', '75003', 720.45);


---Q3 Create a query to find the average popula<on density of the state and the zip codes in each state having a
---popula<on density less than the average popula<on density and greater than the popula<on density. Visualize
---the results in Excel.

WITH avg_density AS (
    SELECT
        state,
        AVG(population_density) AS avg_population_density
    FROM
        population_data
    GROUP BY
        state
)
SELECT
    p.state,
    p.zip_code,
    p.population_density
FROM
    population_data p
JOIN
    avg_density a ON p.state = a.state
WHERE
    p.population_density < a.avg_population_density
