use customer_segmentation;
select * from `data`; 

select distinct Category, ROUND(SUM(Profit),2) as Total_revenue from `data`
group by Category
order by Total_revenue desc;

select distinct Sub_Category, ROUND(SUM(Profit),2) as Total_revenue_sub from `data`
group by Sub_Category
order by Total_revenue_sub desc;

select distinct Region, ROUND(MAX(Profit),2) as Most_Lucrative_region from `data`
group by Region
order by Most_Lucrative_region desc
limit 1;

ALTER TABLE `rfm` RENAME COLUMN `ï»¿Customer_name` TO Customer_name;

select * from `rfm`;
select Customer_name, ROUND((Recency+Frequency+Monetary)/3,2) as RFM_AVG from `rfm`
where  (Recency+Frequency+Monetary)/3 >= 7
order by RFM_AVG desc;

ALTER TABLE `data` RENAME COLUMN `Order date` TO Order_date;

select `data`.Customer_Name, ROUND(COUNT(DISTINCT STR_TO_DATE(`data`.Order_date, '%m-%d-%Y')),2) as AMT_REVENUE_DAYS, Revenue_per_customer from `data`
join aov on 
data.Customer_Name = aov.Customer_Name
GROUP BY data.Customer_Name, aov.Revenue_per_customer
ORDER BY AMT_REVENUE_DAYS DESC;

ALTER TABLE purchase_frequency
  RENAME COLUMN `ï»¿Row Labels` TO Customer_name;

select rfm.Customer_name,
case 
when purchase_frequency.`Purchase frequency` > 201
and rfm.Frequency >= 5
then 'repeat'

when 
 purchase_frequency.`Purchase frequency` < 201
and rfm.Frequency >=5
then 'active'

else 'Inactive'
end as segment
from rfm
join purchase_frequency on 
rfm.Customer_name = purchase_frequency.Customer_name;







