# Chinook Music Store Business Performance

## Project Overview

I SQLite in DBeaver to analyze the Chinook database that we used in a past assignment. My goal was to examine business performance by looking at sales across different countries, employee sales, invoice dates, music genres, and average invoice amounts.

## Motivating Question

How can SQL be utilized to extract valuable insights from a dataset? SQL can used to filter down large datasets using different functions in order to understand the data better and make decisions based on the data.

## Dataset Description

The Chinook database contains information about a digital music store. It includes customers, employees, invoices, tracks, albums, artists, and genres.

I used multiple related tables to perform SQL queries and analyze the store's sales performance.

## SQL Queries and Findings

### Problem 1: Revenue per Country

This query joined the Customer and Invoice tables to calculate total revenue for each country.

**Top findings:**
- USA generated the highest revenue at $523.06.
- Canada came in second at $303.96.
- France, Brazil, and Germany completed the top five.

**Insight:** The USA was the largest revenue contributor among the countries in the dataset.

### Problem 2: Employee Sales

This query joined the Employee, Customer, and Invoice tables to calculate total sales associated with each employee.

**Results:**
- Jane Peacock: $833.04
- Margaret Park: $775.40
- Steve Johnson: $720.16

**Insight:** Jane Peacock generated the highest sales, while Steve Johnson generated the lowest sales among the three employees.

### Problem 3: Invoice Sales

This query grouped invoices by invoice date and calculated the total sales for each date during 2013.

**Top findings:**
- November 13, 2013: $25.86
- August 5, 2012: $23.86
- April 28, 2011: $21.86

**Insight:** November 13, 2013, had the highest total invoice sales among the dates returned.

### Problem 4: Revenue per Genre

This query joined the Genre, Track, and InvoiceLine tables to calculate revenue for each music genre.

**Top findings:**
- Rock: $826.65
- Latin: $382.14
- Metal: $261.36
- Alternative & Punk: $241.56
- TV Shows: $93.53

**Insight:** Rock was the highest revenue-generating genre, significantly exceeding the other genres.

### Problem 5: Average Invoice per Country

This query used a Common Table Expression (CTE) to calculate the average invoice amount for each country.

**Top findings:**
- Chile: $6.66
- Hungary: $6.52
- Ireland: $6.52
- Czech Republic: $6.45
- Austria: $6.09

**Insight:** Chile had the highest average invoice amount among the countries returned.

## Conclusion

This project helped demonstrate how SQL can be used to analyze business performance and find useful information in a relational database. By using JOINs, aggregate functions, GROUP BY, ORDER BY, and a CTE, I was able to examine sales from different perspectives.

The results showed that the USA generated the most total revenue, Jane Peacock had the highest employee sales, and Rock was the most profitable music genre based on the query results.
