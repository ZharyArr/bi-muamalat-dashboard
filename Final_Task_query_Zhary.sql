SELECT
o.Date AS order_date,
pc.CategoryName AS category_name,
p.ProdName AS product_name,
p.Price AS product_price,
o.Quantity AS order_qty,
(p.Price * o.Quantity) AS total_sales,
c.CustomerEmail AS cust_email,
c.CustomerCity AS cust_city,
FROM `bi_muamalat.orders` AS o
LEFT JOIN `bi_muamalat.customers` AS c ON o.CustomerID = c.CustomerID
LEFT JOIN `bi_muamalat.Product_dataset5` AS p ON o.ProdNumber = p.ProdNumber
LEFT JOIN `bi_muamalat.Product_category` AS pc ON p.Category = pc.CategoryID
ORDER BY o.Date ASC
