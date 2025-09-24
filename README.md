## Snowflake Customer Data Mini-Project

## Project Overview
This project demonstrates how to load, flatten, and analyze unstructured JSON customer data using **Snowflake**. It includes:

- Creating databases and schemas  
- Loading raw JSON data into a variant column  
- Flattening JSON data into structured tables  
- Performing basic analytics queries  

---

## Project Structure

Project_Folder/
├─ DATA/ # Contains JSON files used for the project
│ └─ customer_data.json
├─ SQL/ # SQL scripts to run the project
│ ├─ 01_create_db_and_schemas.sql
│ ├─ 02_create_raw_table.sql
│ ├─ 03_create_flatten_table.sql
│ ├─ 04_upload_data.sql
│ └─ 05_analysis_queries.sql
└─ DOC/ # Documentation, notes, or screenshots

---

## Setup Instructions

1. Open **Snowflake** Web UI or Snowsight.  
2. Create a worksheet for each step or copy-paste the SQL files in order:  
   1. `01_create_db_and_schemas.sql` → creates database and schemas  
   2. `02_create_raw_table.sql` → creates raw table with VARIANT column  
   3. `03_create_flatten_table.sql` → creates structured flatten table  
   4. `04_upload_data.sql` → uploads JSON data and copies it into raw table  
   5. `05_analysis_queries.sql` → runs data analysis queries  

3. Verify each step works by checking tables and query results.  

---

## Data Analysis

The analysis queries in `05_analysis_queries.sql` answer the following:

1. Total sales for each region  
2. Region with the highest total sales  
3. Total quantity sold for each product brand  
4. Product with the least quantity sold  
5. Customer with the highest purchase  
6. Product name and brand with the lowest unit price  
7. Top 5 best-selling products  
8. 5 countries with the lowest sales  

---

## Notes

- Null values are handled using `WHERE <column> IS NOT NULL` in queries  
- `VARIANT` type is used for storing raw JSON data  
- `LATERAL FLATTEN` is used to flatten JSON arrays into structured tables  
- All SQL scripts are modular and can be run independently  

---

## Author

Abdul (https://github.com/mtdon08)

