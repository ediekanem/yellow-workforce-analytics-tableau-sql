# Yellow Workforce Analytics: HR Dashboard and SQL Insights

## Overview

This project analyzes workforce data for Yellow using Tableau and SQL to explore salary trends, workforce demographics, attrition patterns, and employee experience factors. The work combines interactive dashboarding with deeper SQL analysis to support HR decision-making around compensation, retention, training, and workforce planning.

## Business Problem

Yellow wanted to better understand employee attrition, salary distribution, and workforce composition in order to improve retention and planning decisions. The project focused on identifying key HR patterns related to department, job role, overtime, job satisfaction, training, work-life balance, and employee income.

## Tools Used

- Tableau
- SQL
- Table joins
- KPI reporting
- Trend analysis
- Forecasting
- Aggregation queries
- CASE statements
- Dashboard design
- HR analytics
- Data visualization

## Dataset Overview

The project uses three related HR tables:

- Employee Details
- Job and Salary Details
- Work History

These tables were joined using the employee identifier to support combined analysis across demographics, compensation, performance, and work history.

## Project Workflow

- Built an interactive Tableau dashboard to track salary, attrition, demographic, and department-level workforce patterns.
- Joined the three HR tables in SQL to create a combined employee dataset.
- Used SQL queries to answer workforce questions related to pay, attrition, training, overtime, work-life balance, promotions, and employee risk.
- Interpreted the Tableau and SQL outputs together to generate practical HR insights and recommendations.

## Tableau Dashboard Preview

![Yellow HR Analytics Dashboard Preview](Yellow_HR_Analytics_Dashboard_Preview.png)

Interactive Tableau dashboard showing attrition, salary KPIs, income trends, demographic distribution, role-level salary patterns, and department-wise HR summaries.

[Click here to view the Yellow HR Analytics Dashboard on Tableau Public](https://public.tableau.com/app/profile/edidiong.ekanem/viz/YellowHRAnalyticsDashboard_17721656125960/HRAnalyticsDashboard)

## SQL Analysis

The SQL component extends the dashboard analysis by answering deeper workforce questions through joins, aggregations, and CASE-based logic. It covers areas such as top salaries, department-level income, attrition rate, job satisfaction, overtime, training impact, work-life balance, promotion history, and attrition risk categorization.

![Yellow HR ERD Diagram](Yellow_HR_ERD_Diagram.jpg)

ERD diagram showing the structure and relationships between the three HR tables used in the SQL analysis.

## Key Insights

- Yellow's Tableau dashboard showed an overall attrition rate of 16.1% and an attrition count of 237, alongside salary and workforce KPIs.
- SQL results showed that Sales had the highest attrition rate at 20%, followed by HR at 19%, while R&D had the lowest at 13%.
- Department-level salary analysis showed that Sales and HR had slightly higher average monthly income than R&D.
- The SQL output showed a weak negative correlation between job satisfaction and attrition, suggesting that attrition is influenced by more than job satisfaction alone.
- Overtime patterns were fairly similar across departments, with Sales and R&D at 28% and HR at 26%.
- The most common employee exit year in the SQL output was 2021.

## Recommendations

- Prioritize retention efforts in Sales and HR, where attrition rates were highest.
- Review overtime and work-life balance patterns together to identify possible burnout risks.
- Use salary and department insights to assess compensation consistency and retention implications.
- Strengthen career development and promotion planning by combining training, performance, and promotion-history indicators.
- Use the attrition risk categorization output as a starting point for targeted HR follow-up and workforce planning.

## Files Included

- `Yellow_Workforce_Analytics_Project_Overview.docx`
- `Yellow_HR_Table_1-Employee_Details.xlsx`
- `Yellow_HR_Table_2-Job_Salary_Details.xlsx`
- `Yellow_HR_Table_3-Work_History.xlsx`
- `Yellow_HR_Analytics_Dashboard_Preview.png`
- `Yellow_HR_ERD_Diagram.jpg`
- `Yellow_Workforce_SQL_Analysis.sql`
- `README.md`

## What This Project Demonstrates

This project demonstrates the ability to combine Tableau and SQL in one workflow to analyze workforce data, build KPI-driven dashboards, answer deeper business questions with SQL, and translate HR data into practical insights for decision-making.
