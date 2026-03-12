# Customer Segmentation & Retention Analysis

## Project Overview
This project focuses on analyzing customer purchasing behavior and segmenting customers into meaningful groups. The goal is to help businesses understand their customers better and design targeted marketing strategies to improve customer retention.

The project uses the Online Retail dataset and applies RFM analysis along with machine learning techniques to identify different customer segments.

## Business Problem

Businesses often struggle with questions such as:

- Which customers are the most valuable?
- Which customers are at risk of leaving?
- How can we target customers with personalized marketing?

This project answers these questions by analyzing customer behavior and creating data-driven customer segments.


## Dataset

Dataset used: **Online Retail Dataset**

The dataset contains transaction-level information including:

- InvoiceNo
- StockCode
- Description
- Quantity
- InvoiceDate
- UnitPrice
- CustomerID
- Country

## Tools & Technologies

The following tools were used in this project:

- SQL Server
- Python
- Pandas
- Jupyter Notebook
- Visual Studio Code

## Project Workflow

The project follows a structured data science pipeline.

### 1. Data Ingestion
The raw dataset was imported into SQL Server for structured querying and analysis.

### 2. Data Cleaning
Data cleaning steps included:
- Removing cancelled orders
- Handling missing CustomerID values
- Removing negative quantities
- Creating a revenue column

### 3. RFM Analysis

RFM stands for:

- **Recency** – How recently a customer made a purchase
- **Frequency** – How often a customer purchases
- **Monetary** – How much money the customer spends

RFM scores were calculated to evaluate customer value.

### 4. Customer Segmentation

Customer segmentation was performed using **K-Means clustering** based on RFM scores.

Customers were grouped into the following segments:

- VIP Customers
- Potential Loyalists
- At Risk Customers
- Low Value Customers

### 5. Business Insights

The segmentation helps businesses:

- Reward loyal customers
- Re-engage customers who are at risk
- Design targeted marketing campaigns

## Key Results

- Total Customers Analyzed: **4339**
- Customer behavior was successfully segmented into meaningful clusters.
- Churn prediction model used for identifying customers at risk of leaving.

## Future Improvements

- Build interactive dashboards
- Deploy the model for real-time segmentation


## Author

Muhammad Shaheer Ahmad Chishty  
Data Scientist / Data Analyst