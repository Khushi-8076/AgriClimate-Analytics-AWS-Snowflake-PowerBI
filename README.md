# 🌾 AgriClimate Analytics
### End-to-End Data Analytics Project | AWS S3 | Snowflake | SQL | Power BI

## 📊 Power BI Dashboard Screenshots

### 🌧️ Rainfall Analysis
![Rainfall Analysis](ScreenShot/rainfall.png)

### 🌡️ Temperature Analysis
![Temperature Analysis](ScreenShot/temperature.png)

### 💧 Humidity Analysis
![Humidity Analysis](ScreenShot/humidity.png)

### 🌾 Crop Yield Analysis
![Crop Yield Analysis](ScreenShot/yield.png)

## 📌 About the Project

AgriClimate Analytics is an end-to-end data analytics project focused on analyzing agricultural data and understanding the relationship between climate conditions and crop production.

In this project, I am working with AWS S3 for cloud storage, Snowflake for data warehousing and SQL-based data processing, and Power BI for data visualization.

The main objective is to analyze rainfall, temperature, humidity, and crop yield patterns to generate meaningful insights.

## 🎯 Project Objectives

- Analyze rainfall patterns across different locations.
- Compare temperature and humidity variations.
- Understand crop yield trends.
- Explore agricultural performance across different seasons.
- Generate insights using data analytics and visualization.

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| AWS S3 | Cloud data storage |
| Snowflake | Cloud data warehouse |
| SQL | Data loading and transformation |
| Power BI | Dashboard development |
| GitHub | Project management |

## ☁️ Project Architecture

```text
Agriculture Dataset (CSV)
          |
          v
       AWS S3
          |
          v
Snowflake Storage Integration
          |
          v
      External Stage
          |
          v
    Snowflake Tables
          |
          v
 SQL Data Processing
          |
          v
   Power BI Dashboard
          |
          v
    Business Insights
```

## 🔄 Project Workflow

1. Prepare the agricultural dataset.
2. Upload the dataset to AWS S3.
3. Configure AWS IAM Role and Snowflake Storage Integration.
4. Create an External Stage in Snowflake.
5. Load data using the COPY INTO command.
6. Create database, schema, and tables.
7. Perform data processing using SQL.
8. Create Year Groups and Rainfall Groups.
9. Connect Power BI with Snowflake.
10. Develop interactive dashboards.

## ❄️ Snowflake SQL Operations

- Storage Integration creation
- Database and Schema creation
- Table creation
- External Stage configuration
- Data loading using COPY INTO
- Working table creation
- Data modification operations
- Year Group feature engineering
- Rainfall Group feature engineering

## 📊 Power BI Dashboard

The dashboard focuses on four major analysis areas:

**1. Rainfall Analysis**
- Rainfall distribution
- Location-wise comparison
- Rainfall patterns

**2. Temperature Analysis**
- Temperature variations
- Regional comparison

**3. Humidity Analysis**
- Humidity distribution
- Location-wise comparison

**4. Crop Yield Analysis**
- Crop yield trends
- Agricultural performance

## 📂 Project Structure

```text
AgriClimate-Analytics/
│
├── Dataset/
│   └── data-season.csv
│
├── Snowflake/
│   └── snowflake_pipeline.sql
│
├── PowerBI/
│   └── AgriClimate_Analytics.pbix
│
└── README.md
```

## 💡 Skills Demonstrated

- AWS S3
- Snowflake
- SQL
- Cloud Data Warehousing
- Data Loading
- Data Cleaning
- Data Transformation
- Feature Engineering
- Power BI
- Data Visualization
- Dashboard Development
- Git & GitHub

## 📚 Key Learnings

- Understanding cloud data storage using AWS S3.
- Connecting AWS S3 with Snowflake.
- Loading data into Snowflake using External Stage.
- Writing SQL queries for data processing.
- Developing interactive Power BI dashboards.
- Understanding an end-to-end cloud analytics workflow.

## 🚀 Project OutcomesAttach files by dragging & dropping, selecting or pasting them.


This project demonstrates how cloud technologies and business intelligence tools can be combined to process agricultural data and generate meaningful analytical insights.

---

**Created as part of my Data Analytics learning and portfolio development.**
