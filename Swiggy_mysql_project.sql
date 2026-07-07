--                   SWIGGY RESTAURANT DATA ANALYSIS — MySQL Project                       --
--                   Dataset: 61,425 Restaurants | 534 Cities | India                      --

--                            Author: [Janhvi Agrawal]                                     --
--                            Tool  : MySQL Workbench                                      --
--                   

 -- STEP 1 : DATABASE SETUP

CREATE DATABASE swiggy;
USE swiggy;

DROP TABLE IF EXISTS restaurants;

CREATE TABLE restaurants (
    id           INT            PRIMARY KEY,
    name         VARCHAR(255)   NOT NULL,
    city         VARCHAR(100)   NOT NULL,
    rating       DECIMAL(3,1),
    rating_count INT,
    cuisine      VARCHAR(100),
    cost         INT,
    link         TEXT
);

-- STEP 2 : IMPORT DATA
-- Method: MySQL Workbench Table Data Import Wizard
-- 1. Right-click on `restaurants` table
-- 2. Select "Table Data Import Wizard"
-- 3. Browse to restaurants.csv → Follow steps → Finish


-- SQL:Restaurant Dataset (Basic Question)

## Select all columns from the restaurant table.
Select * From restaurants;

## Display the names and cities of all restaurants.
Select name, city, cuisine, rating
From restaurants;

##Find all restaurants located in Bangalore.
SELECT * FROM restaurants
where city = 'Bangalore'
Order by rating DESC;

##List the names and ratings of restaurants with a rating greater than 4.0.
SELECT name, rating, city, cuisine
FROM restaurants
WHERE rating > 4.0
Order by rating DESC;

##Find restaurants where the cost is less than or equal to 300
Select * FROM restaurants
WHERE cost <= 300
Order By cost ASC ; 

##Display all distinct cuisine types available in the dataset.
SELECT DISTINCT cuisine
FROM restaurants
WHERE cuisine IS NOT NULL
ORDER BY cuisine;

##Find all restaurants serving Biryani cuisine.
SELECT name, city, rating, cost
FROM restaurants
WHERE cuisine = 'Biryani'
ORDER BY rating DESC;

##Show the top 5 restaurants with the highest ratings.
Select name, city, rating, cost
From restaurants
Order by rating DESC
Limit 5;

##List restaurants with a rating count greater than 1000.
Select * FROM restaurants
WHERE rating_count >1000
Order By rating_count DESC;

##Count the total number of restaurants in the dataset.
SELECT COUNT(name) AS total_restaurants FROM restaurants;

##Find the average cost of all restaurants.
Select AVG(cost) as Average_Cost From restaurants;

##Display restaurant names and costs ordered by cost in ascending order.
Select name, city, cost
FROM restaurants
Order BY cost ASC;

## Find the average rating of restaurants for each city.
Select city,
AVG(rating) as Average_Rating,
COUNT(*) as total_restaurants
From restaurants
Group By city
Order By Average_rating DESC;

##Count the number of restaurants available in each city.
Select city, COUNT(*) As res_count
From restaurants
Group BY city
Order by res_count DESC;

## Find the maximum and minimum cost of restaurants for each cuisine.
Select cuisine,
Max(cost) as max_cost,
MIN(cost) as min_cost
From restaurants
Group By cuisine ;

##List cuisines that have more than 10 restaurants.
Select cuisine,
COUNT(*) AS res_count
From restaurants
Group By cuisine
Having Count(*) > 10
Order By res_count DESC;

##Find the top 3 cities with the highest number of restaurants.
Select city,
COUNT(*) as res_count
From restaurants
Group by city
Order By res_count DESC
Limit 3;

##Display the average cost of restaurants for each cuisine.
Select cuisine,
Round(Avg(cost),2) as avg_cost
From restaurants
Group by cuisine
Order by avg_cost DESC ;

##Find cities where the average restaurant rating is greater than 4.0.
Select city,
Round(avg(rating),2) as avg_rating
From restaurants
Group By city
Having avg_rating>4.0 ;

-- SUBQUERIES (Intermediate-Advanced)

## List restaurants whose cost is higher than the average cost of all restaurants.
Select name, city, rating, cuisine
From restaurants
Where cost > (Select Avg(cost) From restaurants)
Order By cost DESC;

## Find the total number of ratings (rating_count) for each city.
Select city,
Sum(rating_count) As total_reviews,
count(*) As total_res
From restaurants
Group By city
Order By total_reviews6DESC ;

## Display cuisines ordered by their average rating in descending order.
Select cuisine,
Round(Avg(rating),2) as avg_rating,
COUNT(*) as count
From restaurants
Group By cuisine
Order by cuisine Desc;

-- CO-RELATED SUBQUERY

## Find restaurants that have the highest rating within their city.
SELECT r.city, r.name, r.rating, r.cuisine
FROM restaurants r
WHERE r.rating = (
    SELECT MAX(r2.rating)
    FROM restaurants r2
    WHERE r2.city = r.city
)
ORDER BY r.city;

## List cities that have more than one cuisine type available.
SELECT city, COUNT(DISTINCT cuisine) AS cuisine_variety
FROM restaurants
WHERE cuisine IS NOT NULL
GROUP BY city
HAVING COUNT(DISTINCT cuisine) > 1
ORDER BY cuisine_variety DESC;

## Find the restaurant(s) with the maximum rating_count in the dataset.
SELECT name, city, rating, rating_count, cuisine
FROM restaurants
WHERE rating_count = (SELECT MAX(rating_count) FROM restaurants);


-- Business Insights
-- Note: Revenue = cost	* rating_count

##1. Restaurant visited by least people in Abohar
Select *
From restaurants
Where city = 'Abohar'
Order By rating_count ASC
Limit 1 ;

#2. Restaurant with maximum estimated revenue across India
SELECT name, city, rating, cuisine, cost,
(cost*rating_count) As estimated_revenue
From restaurants 
Order by estimated_revenue DESC
Limit 1 ;

##3 How many restaurants have rating above average?
SELECT COUNT(*) AS count_above_avg
FROM restaurants
WHERE rating > (SELECT AVG(rating) FROM restaurants);

##4  Delhi restaurant with highest revenue
SELECT
    name, city, cuisine, cost, rating_count,
    (cost * rating_count) AS estimated_revenue
FROM restaurants
WHERE city = 'Delhi'
ORDER BY estimated_revenue DESC
LIMIT 1;

##5 Restaurant chain with most outlets
SELECT
    name,
    COUNT(*)              AS outlet_count,
    COUNT(DISTINCT city)  AS cities_present
FROM restaurants
GROUP BY name
ORDER BY outlet_count DESC
LIMIT 10;

##6 Restaurant chain with maximum total revenue
SELECT
    name,
    COUNT(*)                      AS outlets,
    SUM(cost * rating_count)      AS total_revenue
FROM restaurants
GROUP BY name
ORDER BY total_revenue DESC
LIMIT 10;

##7  City with maximum restaurants
SELECT city, COUNT(*) AS count
FROM restaurants
GROUP BY city
ORDER BY count DESC
LIMIT 1;

##8 City with maximum estimated revenue
SELECT
    city,
    SUM(cost * rating_count) AS total_revenue,
    COUNT(*)                 AS restaurants
FROM restaurants
GROUP BY city
ORDER BY total_revenue DESC
LIMIT 1;

##9 10 least expensive cuisines (avg cost)
SELECT
    cuisine,
    ROUND(AVG(cost), 0) AS avg_cost,
    COUNT(*)            AS count
FROM restaurants
WHERE cuisine IS NOT NULL
GROUP BY cuisine
HAVING COUNT(*) > 10
ORDER BY avg_cost ASC
LIMIT 10;

##10 City having most Biryani restaurants
SELECT city, COUNT(*) AS biryani_count
FROM restaurants
WHERE cuisine = 'Biryani'
GROUP BY city
ORDER BY biryani_count DESC
LIMIT 5;

-- Section F : SUMMARY DASHBOARD (Run at end)

SELECT
    (SELECT COUNT(*)                    FROM restaurants)                    AS total_restaurants,
    (SELECT COUNT(DISTINCT city)        FROM restaurants)                    AS cities_covered,
    (SELECT COUNT(DISTINCT cuisine)     FROM restaurants WHERE cuisine IS NOT NULL) AS cuisines,
    (SELECT ROUND(AVG(rating), 2)       FROM restaurants)                    AS overall_avg_rating,
    (SELECT ROUND(AVG(cost), 0)         FROM restaurants)                    AS overall_avg_cost,
    (SELECT city FROM restaurants GROUP BY city ORDER BY COUNT(*) DESC LIMIT 1) AS top_city,
    (SELECT cuisine FROM restaurants WHERE cuisine IS NOT NULL GROUP BY cuisine ORDER BY COUNT(*) DESC LIMIT 1) AS top_cuisine,
    (SELECT name FROM restaurants ORDER BY rating_count DESC LIMIT 1)        AS most_reviewed_restaurant;

