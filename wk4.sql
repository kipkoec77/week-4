-- Question 1:
-- Show the total payment amount for each payment date from payments table.
-- Display payment date and total amount, sort by paymentDate DESC, show top 5 latest dates.
SELECT paymentDate, SUM(amount) AS totalAmount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;


-- Question 2:
-- Find the average credit limit of each customer from customers table.
-- Display customer name, country, and average credit limit, grouped by customer name and country.
SELECT customerName, country, AVG(creditLimit) AS averageCreditLimit
FROM customers
GROUP BY customerName, country;


-- Question 3:
-- Find the total price of products ordered from orderdetails table.
-- Display product code, quantity ordered, and total price for each product.
-- (Assuming total price = quantityOrdered * priceEach)
SELECT productCode, quantityOrdered, (quantityOrdered * priceEach) AS totalPrice
FROM orderdetails
GROUP BY productCode, quantityOrdered, priceEach;


-- Question 4:
-- Find the highest payment amount for each check number from payments table.
-- Display check number and highest amount.
SELECT checkNumber, MAX(amount) AS highestAmount
FROM payments
GROUP BY checkNumber;
