# Exploratory Data Analysis w/ SQL: Job Market Analytics

![Project Overview](..\images\1_1_Project1_EDA.png)  

This project analyzes the data engineering job market using real-world job posting data and demonstrates my proficiency in writing analytical SQL, building efficient queries, and extracting actionable insights to support data-driven decision-making.

## Executive Summary 

### Executive Summary (For Hiring Managers)

 **Project scope:** Developed three analytical SQL queries to investigate important trends and patterns within the data engineering job market

 **Data modeling:** Leveraged joins across multiple fact and dimension tables to combine and analyze data from different sources

 **Analytics:** Utilized filtering, aggregations, and ordering techniques to identify the most in-demand, highest-paying, and most valuable technical skills

 **Outcomes:** Generated data-driven insights into salary trends, cloud technology adoption, and the continued demand for SQL and Python in the industry

Project Review: 

1. [Top demanded skills](1_EDA/01_top_demanded_skills.sql) - demand analysis with multi-table joins

2. [Top paying skills](1_EDA/02_highest_paying_skills.sql) - salary analysis with aggregations 

3. [Optimal skills](1_EDA/03_most_optimal_skills.sql) - combined demand/salary optimization query


## Problem and Context 

Professionals analyzing the job market often seek answers to questions such as:

 **Most in-demand:** Which technical skills are most frequently requested in data engineering job postings?

 **Highest paying:** Which skills are associated with the highest average salaries for data engineers?

 **Best balance:** Which skills provide the strongest combination of market demand and earning potential?

This project analyzes a data warehouse built using a star schema design. The warehouse structure consists of: 

![Data Warehouse](..\images\1_2_Data_Warehouse.png)

**Fact Table:** `job_postings_fact` – The primary table containing job posting information, including job titles, locations, salary details, posting dates, and other relevant attributes.

**Dimension Tables:**

* `company_dim` – Stores company-related information associated with each job posting.
* `skills_dim` – Contains a catalog of skills along with their classifications and types.

**Bridge Table:** `skills_job_dim` – Connects job postings and skills, enabling the representation of their many-to-many relationship.

By joining and analyzing data across these related tables, I uncovered insights into skill demand, compensation trends, and the most valuable skill combinations within the data engineering job market.


## Tech Stack

 **Query Engine:** DuckDB used to execute high-performance analytical queries on large datasets

 **Language:** SQL with ANSI-standard syntax and analytical functions for data exploration and reporting

**Data Model:** Star schema architecture consisting of fact, dimension, and bridge tables

 **Development Environment:** VS Code for query development and the DuckDB CLI through the terminal for execution and testing

**Version Control:** Git and GitHub used to manage, track, and maintain versioned SQL scripts throughout the project



## Analysis Overview 


### Query Structure

1. [Top demanded skills](1_EDA/01_top_demanded_skills.sql) – Identifies the 10 most in-demand skills for remote data engineer positions  
2. [Top paying skills](1_EDA/02_highest_paying_skills.sql) – Analyzes the 20 highest-paying skills with salary and demand metrics  
3. [Optimal skills](1_EDA/03_most_optimal_skills.sql) – Calculates an optimal score using natural log of demand combined with median salary to identify the most valuable skills to learn


### Key Insights
**Core languages**: SQL and Python each appear in ~29,000 job postings, making them the most demanded skills  
**Cloud platforms**: AWS and Azure are critical for modern data engineering roles  
**Infra & tooling**: Kubernetes, Docker, and Terraform are associated with premium salaries  
**Big data tools**: Apache Spark shows strong demand with competitive compensation



## SQL Skills Demonstrated 

### Query Design & Performance

**Complex Joins:** Utilized multiple `INNER JOIN` operations to combine data from `job_postings_fact`, `skills_job_dim`, and `skills_dim` for comprehensive analysis.

**Aggregations:** Applied functions such as `COUNT()`, `MEDIAN()`, and `ROUND()` to calculate demand metrics, salary statistics, and summarized insights.

**Filtering:** Implemented `WHERE` clauses with multiple conditions and boolean logic to focus on relevant records, including job title, remote work status, and valid salary data.

**Ranking & Selection:** Leveraged `ORDER BY DESC` and `LIMIT` clauses to rank results and identify the highest-performing skills across different metrics.  

### Data Analysis Techniques

**Categorical Aggregation:** Used `GROUP BY` to organize and analyze data across different skill categories.

**Mathematical Transformations:** Applied the `LN()` function to normalize demand metrics and reduce the impact of extreme values.

**Custom Metrics:** Created a derived scoring metric that combines log-transformed demand with median salary to evaluate the overall value of each skill.

**Aggregate Filtering:** Utilized the `HAVING` clause to retain only statistically meaningful results, including skills appearing in at least 100 job postings.

**Data Quality Management:** Filtered out incomplete records by excluding rows with missing salary information using `salary_year_avg IS NOT NULL`.







