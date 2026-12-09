select * from sales_transaction;
select * from product_inventory;
select * from customer_profiles;

Alter table customer_profiles
Rename column ï»¿CustomerID to CustomerID;

Alter table product_inventory
Rename column ï»¿ProductID to ProductID;

Alter table sales_transaction 
Rename column ï»¿TransactionID to TransactionID;

Desc sales_transaction;
Desc product_inventory;
Desc customer_profiles;
--------------------------------------------------------------------------------------------------
/*
Q1.
Write a query to identify the number of duplicates in "sales_transaction" table. Also, create a separate table containing the unique values and remove the the original table 
from the databases and replace the name of the new table with the original name.

Hint:

Use the “Sales_transaction” table.
There will be two resulting tables in the output. First, the table where the count of duplicates will be identified and in the second table we can check if the duplicates 
were removed or not by selecting the whole table.
*/

select TransactionID, count(*)
from sales_transaction
group by 1
having count(*)>1;

Create table sales_transaction_unique as
Select Distinct *
from sales_transaction;

Drop table sales_transaction;

Rename table sales_transaction_unique TO sales_transaction;

select * from sales_transaction_unique;



/*
Q2.
Write a query to identify the discrepancies in the price of the same product in "sales_transaction" and "product_inventory" tables. Also, update those discrepancies 
to match the price in both the tables.

Hint:
Use the "sales_transaction" and the "product_inventory" tables.
There will be two resulting tables in the output. First, the table where the discrepancies will be identified and in the second table we can check if the discrepancies 
were updated or not.
*/

select st.TransactionID , st.Price as TransactionPrice , pt.price as InventoryPrice
from sales_transaction st
join product_inventory pt ON st.productID=pt.productID
where st.price<>pt.price;

UPDATE sales_transaction st
SET st.price = (
  SELECT pt.price
  FROM product_inventory pt
  WHERE st.productID = pt.productID
)
WHERE EXISTS (
  SELECT 1
  FROM product_inventory pt
  WHERE st.productID = pt.productID AND st.price <> pt.price
);

select *
from sales_transaction;

/*Q3.
Write a SQL query to identify the null values in the dataset and replace those by “Unknown”.

Hint:

Use the customer_profiles table.
Identify the columns which contains null values and count the number of cells containing null values. Update those values with “unknown” and showcase 
the changes that the query has created.
*/
select * from customer_profiles;
/*
select count(*)
from customer_profiles
where Location IS NULL;

Update customer_profiles
SET Location = 'Unknown'
WHERE Location IS NULL;
*/
select count(*)
from customer_profiles
where Location IS NULL;

Update customer_profiles
SET Location = 'Unknown'
WHERE Location IS NULL;

Select location 
from customer_profiles
where Location= 'Unknown';

select * from customer_profiles;

/*
Q4.
Write a SQL query to clean the DATE column in the dataset.

Steps:
Create a separate table and change the data type of the date column as it is in TEXT format and name it as you wish to.
Remove the original table from the database.
Change the name of the new table and replace it with the original name of the table.

Hint:
Use the “Sales_transaction” tables.
The resulting table will display a separate column named TransactionDate_updated.
*/

Create table sales_transaction_clean as
select TransactionID, CustomerID, ProductID, QuantityPurchased,TransactionDate , Price, Str_to_date(TransactionDate, '%Y-%m-%d') as TransactionDate_updated
from sales_transaction;

Drop table sales_transaction;

Rename table sales_transaction_clean to sales_transaction;

Select * from sales_transaction;


/*
Q5.
Write a SQL query to summarize the total sales and quantities sold per product by the company.

(Here, the data has been already cleaned in the previous steps and from here we will be understanding the different types of data analysis from the given dataset.)

Hint:
Use the “Sales_transaction” table.
The resulting table will display the total quantity purchased by the customers and the total sales done by the company to evaluate the product performance.
Return the result table in descending order corresponding to Total Sales Column.
*/

select * from sales_transaction;

-- Total sales= quantitypurchased*price
-- Total Quantity  then Group by ProductID 

select ProductID, sum(QuantityPurchased) as TotalUnitsSold , round(sum(price*quantitypurchased),2) as TotalSales
from sales_transaction
group by 1
order by TotalSales desc;


/*
Q6.
Write a SQL query to count the number of transactions per customer to understand purchase frequency.

Hint:
Use the “Sales_transaction” table.
The resulting table will be counting the number of transactions corresponding to each customerID.
Return the result table ordered by NumberOfTransactions in descending order.
*/

select * from sales_transaction;

select customerID, count(transactionID) as NumberofTransactions
from sales_transaction
group by 1
order by NumberofTransactions desc;


/*
Q7.
Write a SQL query to evaluate the performance of the product categories based on the total sales which help us understand the product categories which needs to be promoted in the marketing campaigns.

Hint:

Use the “Sales_transaction” and "product_inventory" table.
The resulting table must display product categories, the aggregated count of units sold for each category, and the total sales value per category.
Return the result table ordering by TotalSales in descending order.
*/

select * from sales_transaction;

select pt.Category, sum(st.QuantityPurchased) as TotalUnitsSold, sum(st.price*st.QuantityPurchased) as TotalSales 
from product_inventory pt
join sales_transaction st ON pt.productID=st.productID
group by 1
order by TotalSales desc;


/*
Q8.
Write a SQL query to find the top 10 products with the highest total sales revenue from the sales transactions. This will help the company to identify the 
High sales products which needs to be focused to increase the revenue of the company.

Hint:

Use the “Sales_transaction” table.
The resulting table should be limited to 10 productIDs whose TotalRevenue (Product of Price and QuantityPurchased) is the highest.
Return the result table ordering by TotalRevenue in descending order.
*/

select * from sales_transaction;

select ProductID, sum(Price*QuantityPurchased) as TotalRevenue
from sales_transaction 
group by 1
order by TotalRevenue desc 
Limit 10;

/*
Q9.
Write a SQL query to find the ten products with the least amount of units sold from the sales transactions, provided that at least one unit was sold for those products.

Hint:

Use the “Sales_transaction” table.
The resulting table should be limited to 10 productIDs whose TotalUnitsSold (sum of QuantityPurchased) is the least. (The limit value can be adjusted accordingly)
Return the result table ordering by TotalUnitsSold in ascending order.

*/

select ProductID, sum(QuantityPurchased) as TotalUnitsSold
from sales_transaction
group by 1
having sum(quantitypurchased) > 0
order by TotalUnitsSold asc
Limit 10;

/*
Q10.
Write a SQL query to identify the sales trend to understand the revenue pattern of the company.

Hint:
Use the “sales_transaction” table.
The resulting table must have DATETRANS in date format, count the number of transaction on that particular date, total units sold and the total sales took place.
Return the result table ordered by datetrans in descending order.
*/

select str_to_date(TransactionDate,'%Y/%m/%d') as DATETRANS, 
            count(transactionID) as Transaction_count,
            sum(QuantityPurchased) as TotalUnitsSold,
            round(sum(price*QuantityPurchased),2) as TotalSales
from sales_transaction
group by 1
order by DATETRANS desc;

/*
Q11.
Write a SQL query to understand the month on month growth rate of sales of the company which will help understand the growth trend of the company.

Hint:
Use the “sales_transaction” table.
The resulting table must extract the month from the transactiondate and then the Month on month growth percentange should be calculated. (Total sales present month - total sales previous month/ total sales previous month * 100)
Round all numerical answers to 2 decimal places
Return the result table ordering by month.
*/


select month(transactiondate) as Month, round(sum(price*quantitypurchased),2) as Total_Sales, 
            lag(round(sum(price*quantitypurchased),2) ) over (order by month(transactiondate)) as Previous_month_sales,
           round( (round(sum(price*quantitypurchased),2)-  lag(round(sum(price*quantitypurchased),2) ) over (order by month(transactiondate)))/ (lag(round(sum(price*quantitypurchased),2) ) over (order by month(transactiondate)))*100,2) as mom_growth_percentage
from sales_transaction
group by 1
order by month;

/*
Q12.
Write a SQL query that describes the number of transaction along with the total amount spent by each customer which are on the higher side and will help us understand the customers who are the high frequency purchase customers in the company.

Hint:
Use the “sales_transaction” table.
The resulting table must have number of transactions more than 10 and TotalSpent more than 1000 on those transactions by the corresponding customers.
Return the result table on the “TotalSpent” in descending order.
*/

select CustomerID, count(transactionID) as NumberOfTransactions, sum(Price*Quantitypurchased) as TotalSpent
from sales_transaction
group by 1
having count(transactionID) > 10 and TotalSpent > 1000
order by Totalspent desc;

/*
Q13.
Write a SQL query that describes the number of transaction along with the total amount spent by each customer, which will help us understand the customers who are occasional customers or have low purchase frequency in the company.

Hint:
Use the “Sales_transaction” table.
The resulting table must have number of transactions less than or equal to 2 and corresponding total amount spent on those transactions by related customers.
Return the result table of “NumberOfTransactions” in ascending order and “TotalSpent” in descending order.
*/

select customerID, count(transactionID) as NumberOfTransactions, sum(price*quantitypurchased) as TotalSpent
from sales_transaction
group by 1
having count(transactionID)<=2
order by NumberOfTransactions , TotalSpent desc;

/*
Q14.
Write a SQL query that describes the total number of purchases made by each customer against each productID to understand the repeat customers in the company.

Hint:
Use the “Sales_transaction” table.
The resulting table must have "CustomerID", "ProductID" and the number of times that particular customer have purchases the product.
The number of times the customer has purchased should be more than once.
Return the result table in descending order corresponding to the TimesPurchased column.
*/

select customerID, productID, count(transactionID) as TImesPurchased
from sales_transaction
group by 1,2
having count(transactionID)>1
order by TImesPurchased desc;

/*
Q15.
Write a SQL query that describes the duration between the first and the last purchase of the customer in that particular company to understand the loyalty of the customer.

Hints:
Use the "Sales_transaction" table.
The DATE column will be majorly in use in the question and the TransactionDate column in Sales_transaction is in text format. Thus, the format of the TransactionDate column should be changed.
The resulting table must have the first date of purchase, the last date of purchase and the difference between the first and the last date of purchase.
The difference between the first and the last date of purchase should be more than 0.
Return the table in descending order corresponding to DaysBetweenPurchases.
*/

select customerID, min(str_to_date(transactiondate, '%Y/%m/%d')) as FirstPurchase,
				   max(str_to_date(transactiondate, '%Y/%m/%d')) as LastPurchase,
                   datediff(max(str_to_date(transactiondate, '%Y/%m/%d')),min(str_to_date(transactiondate, '%Y/%m/%d'))) as DaysBetweenPurchases
from sales_transaction
group by 1
having datediff(max(str_to_date(transactiondate, '%Y/%m/%d')),min(str_to_date(transactiondate, '%Y/%m/%d'))) > 0
order by DaysBetweenPurchases desc;

/*
Q16.
Write an SQL query that segments customers based on the total quantity of products they have purchased. Also, count the number of customers in each segment which will help us target a particular segment for marketing.


Hint:
Use the customer_profiles and sales_transaction tables.
Create a separate table named customer_segment and create the segments on the total quantity of the purchased products.
To segment customers based on their purchasing behavior for targeted marketing campaigns. Create Customer segments on the following criteria-
Total Quantity of products purchased		Customer segment
1-10											Low
11-30											Med
>30												High

The resulting table should count the number of customers in different customer segments.
Return the result table in any order.

*/
-- Do not run unless required
Create table customer_segment as
select
		Case 
			WHEN sum(st.quantitypurchased)<11 THEN 'Low'
            WHEN sum(st.quantitypurchased) between 11 and 30 THEN 'Med'
            ELSE 'High'
		END as CustomerSegment
from sales_transaction st
join customer_profiles cp ON st.customerID=cp.customerID
group by cp.customerID;

select  CustomerSegment, count(*)
from customer_segment
group by 1;