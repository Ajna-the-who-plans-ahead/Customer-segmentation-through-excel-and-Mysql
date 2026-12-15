First started by downloading a data set off the web. Some things I specifically looked for were imperfections to find new ways to raise my skills.


This was the original .csv file and it wasn't sql friendly nor would i count as a proper customer segmentation

<img width="1919" height="1020" alt="image" src="https://github.com/user-attachments/assets/7d7e43ad-bf8d-41cb-a76b-435c270704a6" />


So I performed data cleaning by formatting the dates, deleting useless columns, changing the sub category and category portions to be more readable and sql friendly. Along with also changing the Order ID to become more 
proper for Mysql usage for the customer segmentation prjt.

I also converted the currency formats to usd instead of the INR because it was so much more easier to work with.

This was the final result, a clean sheet that showed the raw data. Now what i need to do is use it for customer segmentation
<img width="1919" height="1079" alt="image" src="https://github.com/user-attachments/assets/26fc1329-5893-44cc-8030-45d616f0ba7c" />


I first started by looking for RFM. Recency, frequency and monetary. This was a ranking that I learned how to compile together and it was based on how often customers came to the store and whether they were inactive

<img width="1919" height="1079" alt="image" src="https://github.com/user-attachments/assets/d69863be-2233-4890-9248-a50b0bf1fc2f" />

Average order value conveyed how much a specific custoemr spends during their time periods

<img width="1919" height="1079" alt="image" src="https://github.com/user-attachments/assets/4e8b81e8-b697-495b-bd84-9fdf7bc54ce5" />

Purchase frequency shows how many purchases customers have made

<img width="1919" height="1079" alt="image" src="https://github.com/user-attachments/assets/d08a9263-00c8-49a0-abcb-62ee032b8394" />

A bonus I also made was put bin groups using the frequency function in excel it revealed >= or <= how many total transactions have been made by every amt of customers.

<img width="1919" height="1079" alt="image" src="https://github.com/user-attachments/assets/ff4e0acd-86cd-4ef9-bb04-4f0f6e804c14" />

---
Now I can compile all of this into mysql and answer questions for stakeholders

Product categories with the most revenue
<img width="1237" height="699" alt="Product categories with the most revenue" src="https://github.com/user-attachments/assets/fbed8198-d9c6-4cf4-b46f-3a83e6980f18" />
Sub categories with the highest revenue
<img width="1225" height="702" alt="Sub category with the most revenue" src="https://github.com/user-attachments/assets/afa4c45d-a008-498c-af73-f44e5c5c4d16" />
VIP customers essentially the customers with the highest recency and spending
<img width="1221" height="682" alt="VIP customers" src="https://github.com/user-attachments/assets/e7c5dd7d-63ef-4f6f-98c8-252d6fa29a3a" />
Amount of days it took that customer to spend X amt of money<img width="1917" height="1077" alt="Repeat inactive and active customers" src="https://github.com/user-attachments/assets/1682ba8c-e7ff-408b-b36f-a90d99899eec" />
Repeat, inactive and active customer within our data set
<img width="1222" height="686" alt="How much days it took for the customer to spend that amt of money" src="https://github.com/user-attachments/assets/8b605da0-8ab2-4bfb-b759-5c6aef47cb62" />


What I learned:

Join functions
aggregates 
and case when








