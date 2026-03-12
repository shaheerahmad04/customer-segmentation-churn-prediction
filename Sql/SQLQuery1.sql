Select * from retail_transactions

-- Checking the total number of rows in the table 
SELECT COUNT(*)
FROM retail_transactions;

SELECT TOP 10 *
FROM retail_transactions;

-- Rows with missing customers.
SELECT COUNT(*)
FROM retail_transactions
WHERE CustomerID IS NULL;

-- Deleting rows where CustomerID is null
DELETE FROM retail_transactions
WHERE CustomerID IS NULL;

-- Verify the Clean Data
SELECT COUNT(*)
FROM retail_transactions;

-- Rows with Cancelled Orders
SELECT COUNT(*)
FROM retail_transactions
WHERE InvoiceNo LIKE 'C%';

-- Deleting rows where Transacations are Cancelled 
DELETE FROM retail_transactions
WHERE InvoiceNo LIKE 'C%';

-- Checking if there is any negative value in Quantity 
Select COUNT(*)
FROM retail_transactions 
WHERE Quantity < 0;

-- Adding Revenue Column
ALTER TABLE retail_transactions
ADD Revenue FLOAT;

-- Giving value to the Revenue Column
UPDATE retail_transactions
SET Revenue = Quantity * UnitPrice;

SELECT  Top 10 *
FROM retail_transactions;

SELECT MAX(InvoiceDate) AS LastTransactionDate
FROM retail_transactions;

-- Creating Customer RFM Table
SELECT
    CustomerID,
    MAX(InvoiceDate) AS LastPurchaseDate,
    COUNT(DISTINCT InvoiceNo) AS Frequency,
    SUM(Revenue) AS Monetary
FROM retail_transactions
GROUP BY CustomerID;

-- Save The above values into a New Table
SELECT 
	CustomerID,
	MAX(InvoiceDate) AS LastPurchaseDate,
	COUNT(DISTINCT InvoiceNo) AS Frequency,
	SUM(Revenue) AS Monetary
INTO customer_rfm
FROM retail_transactions
GROUP BY CustomerID;

-- Verify the Table 
SELECT TOP 10 *
FROM customer_rfm;

-- Checking total customers
SELECT COUNT(*)
FROM customer_rfm;

-- The latest transaction date.
SELECT MAX(InvoiceDate)
FROM retail_transactions;

-- Add Recency Column
ALTER Table customer_rfm
ADD Recency INT;

-- Adding Recency Value (Recency = Current Date - Last Purchase Date)
UPDATE customer_rfm
SET Recency = DATEDIFF(day, LastPurchaseDate, '2011-12-09');

-- Verify Recency 
SELECT *
FROM customer_rfm
ORDER BY Recency ASC;

-- RFM Scoring Table
SELECT
    CustomerID,
    Recency,
    Frequency,
    Monetary,

    NTILE(5) OVER (ORDER BY Recency DESC) AS R_Score,
    NTILE(5) OVER (ORDER BY Frequency ASC) AS F_Score,
    NTILE(5) OVER (ORDER BY Monetary ASC) AS M_Score

INTO customer_rfm_scores
FROM customer_rfm;

-- Verify the Scores
SELECT *
FROM customer_rfm_scores;

-- Combined RFM Score
ALTER Table customer_rfm_scores
ADD RFM_score VARCHAR(10);

-- Adding values to the combined RFM Scores 
UPDATE customer_rfm_scores
SET RFM_Score = CONCAT(R_Score, F_Score, M_Score);

-- Verify the Results
SELECT TOP 10
CustomerID,
Recency,
Frequency,
Monetary,
R_Score,
F_Score,
M_Score,
RFM_Score
FROM customer_rfm_scores;

-- Adding Customer Segment Column 
ALTER TABLE customer_rfm_scores
ADD Customer_Segment VARCHAR(50);

-- Assign Segments into Customer Segment Columns
UPDATE customer_rfm_scores
SET Customer_Segment =
CASE
    WHEN R_Score >= 4 AND F_Score >= 4 AND M_Score >= 4 THEN 'Champions'
	WHEN R_Score >= 3 AND F_Score >= 4 THEN 'Loyal Customers'
    WHEN R_Score >= 4 AND F_Score <= 2 THEN 'Potential Loyalists'
    WHEN R_Score >= 3 AND F_Score <= 2 THEN 'New Customers'
    WHEN R_Score = 2 AND F_Score >= 3 THEN 'Needs Attention'
    WHEN R_Score <= 2 AND F_Score >= 4 THEN 'At Risk'
    WHEN R_Score = 1 AND F_Score >= 4 THEN 'Cannot Lose Them'
    WHEN R_Score <= 2 AND F_Score <= 2 THEN 'Lost Customers'
    ELSE 'Others'
END;

-- Checking the Customer_Segment where customer_segment = 'Champions' 
SELECT * 
FROM customer_rfm_scores
WHERE Customer_Segment = 'Champions';

-- Check the Segmentation
SELECT TOP 20
CustomerID,
R_Score,
F_Score,
M_Score,
RFM_Score,
Customer_Segment
FROM customer_rfm_scores;
			
-- Count Customers Per Segment
SELECT 
	Customer_segment,
	COUNT (*) AS Total_Customers
	FROM customer_rfm_scores
	GROUP BY Customer_Segment 
	ORDER BY Total_Customers DESC
	
	