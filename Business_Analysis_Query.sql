#SQl analysis
#Total Revenue
select sum(revenue) from sales;
#Revenue by City
select a.city, sum(revenue) from clients as a
inner join sales as b
on a.client_id=b.client_id
group by city;
#Top Clients
select a.client_name, sum(revenue) from clients as a
inner join sales as b
on a.client_id=b.client_id
group by a.client_name
limit 5;
#Lead Conversion
SELECT status, COUNT(*) FROM Leads GROUP BY status;
#Best-Selling Product
SELECT a.product_name, sum(revenue) from products as a
left join sales as b
on a.product_id=b.product_id
group by a.product_name
order by sum(revenue) desc
limit 5;
#Monthly Sales
SELECT MONTH(sale_date), SUM(revenue) from Sales 
GROUP BY MONTH(sale_date);
#Competitor Pricing Comparison
select p.product_name, p.price, c.competitor_price, price - competitor_price AS price_difference from products p
left join competitors c
on p.product_name=c.product_name;