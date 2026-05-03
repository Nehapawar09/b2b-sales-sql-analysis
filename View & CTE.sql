#View
Create view Sales_Report as
select c.client_name, sum(s.revenue) as total_revenue, p.product_name from clients c
inner join sales s
on c.client_id=s.client_id
inner join products p
on s.product_id=p.product_id
group by c.client_name, p.product_name
having SUM(s.revenue) > 9000;
Select * from sales_report;

#CTE
#customers whose total purchase > 10,000
With customer_total as (
    Select client_id, SUM(revenue) as total_spend from sales
    group by client_id
)
select * from customer_total
Where total_spend > 10000;
#number of leads at each stage
With status_count as (
    select status, COUNT(*) as total_leads from leads
    group by status
)
Select * from status_count
order by total_leads desc;


