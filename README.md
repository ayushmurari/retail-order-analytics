# retail-order-analytics
"SQL and Python-based ETL pipeline for analyzing retail order data using MySQL and SQL Server."

## 📊 Features

- SQL-based analysis of product, region, and time-based sales trends
- ETL pipeline from MySQL to SQL Server using Python and Pandas
- Custom business insights, including:
  - Top-selling products
  - Month-over-month sales comparison (2022 vs 2023)
  - Category-level peak sales months
  - Sub-category profit growth trends
  - Regional product performance

## 🗃️ Technologies Used

- **MySQL** – Source database for raw retail orders
- **SQL Server** – Target database for processed data
- **Python** – ETL logic using pandas
- **SQLAlchemy + PyMySQL + PyODBC** – For connecting to databases
- **Pandas** – For data manipulation

## 🔁 ETL Flow

1. **Extract**: Load dataset using Kaggle API  
2. **Transform**: Data cleaning and preparation with Pandas
3. **Load**: Insert cleaned data into MySQL
4. **Migrate**: Push data from MySQL to SQL Server via Python