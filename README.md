# Swiggy Restaurant Data Analysis — SQL Project

A MySQL project analyzing 61,425 restaurants across 534 cities in India, using data sourced from Swiggy. The project covers everything from basic SELECT queries to subqueries, correlated subqueries, and business-insight questions like revenue estimation and top-performing cities and cuisines.

## Dataset

| Column | Description |
|---|---|
| `id` | Unique restaurant ID |
| `name` | Restaurant name |
| `city` | City the restaurant is located in |
| `rating` | Average customer rating (out of 5) |
| `rating_count` | Number of ratings received |
| `cuisine` | Primary cuisine type |
| `cost` | Approximate cost for two people (₹) |
| `link` | Swiggy listing URL |

**Size:** 61,425 rows | 534 unique cities | 108 unique cuisines

## Files in This Repo

| File | Description |
|---|---|
| `Swiggy_mysql_project.sql` | All SQL queries — table setup, import steps, and analysis |
| `Restaurants_Dataset.xlsx` | Raw and cleaned restaurant data |
| `Restaurant_Data_Summary.pptx` | Visual summary dashboard of key metrics |

## Tools Used

- **MySQL Workbench** — database creation, data import, and querying
- **Excel** — data cleaning and summary tables
- **PowerPoint** — final dashboard presentation

## Project Structure

The SQL file is organized into sections:

1. **Database Setup** — creating the `swiggy` database and `restaurants` table, importing data via MySQL Workbench's Table Data Import Wizard
2. **Basic Queries** — filtering, sorting, and simple aggregations (e.g., restaurants by city, rating, cost, cuisine)
3. **Grouped Aggregations** — average rating/cost by city and cuisine, restaurant counts per city, cuisines with more than 10 restaurants
4. **Subqueries** — restaurants priced above the average cost, total reviews per city
5. **Correlated Subqueries** — top-rated restaurant per city, cities with more than one cuisine, restaurant(s) with the most reviews
6. **Business Insights** — estimated revenue (`cost × rating_count`), top-earning restaurants and cities, restaurant chains with the most outlets, cheapest cuisines on average
7. **Summary Dashboard Query** — a single query returning all headline KPIs in one row

## Key Insights

- **61,425** restaurants across **534** cities and **108** cuisines
- Overall average rating: **3.89 / 5**
- Overall average cost for two: **₹298**
- **Bangalore** has the highest number of restaurants
- **North Indian** is the most common cuisine
- **Mujtaba Grill** is the most-reviewed restaurant in the dataset

## How to Run

1. Open MySQL Workbench and run the `CREATE DATABASE` and `CREATE TABLE` statements at the top of `Swiggy_mysql_project.sql`
2. Import `Restaurants_Dataset.xlsx` (or a CSV export of it) into the `restaurants` table using the Table Data Import Wizard
3. Run the queries section by section, or jump straight to the **Summary Dashboard** query at the end for the headline metrics

## Dashboard

See `Restaurant_Data_Summary.pptx` for a visual summary of the key metrics above.

---

**Author:** Janhvi Agrawal
