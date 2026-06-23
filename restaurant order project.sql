-- combine the menu_items and order_details table
select*
from order_details od left join menu_items mi
	ON od.item_id = mi.menu_item_id;



-- what were the least and most ordered items? what categories were they in

select item_name, category, count(order_details_id) as num_purchases
from order_details od left join menu_items mi
	ON od.item_id = mi.menu_item_id
group by item_name, category
order by num_purchases;

-- what were the top 5 orders that spent the most money
select order_id, sum(price) as total_spend
from order_details od left join menu_items mi
	ON od.item_id = mi.menu_item_id
group by order_id
order by total_spend desc
Limit 5;


-- view the details of the highest spend order. what insights can you gather from the 
select category, count(item_id) as num_items
from order_details od left join menu_items mi
	ON od.item_id = mi.menu_item_id
where order_id = 440
group by category;    


-- top 5 of above 
select order_id, category, count(item_id) as num_items
from order_details od left join menu_items mi
	ON od.item_id = mi.menu_item_id
where order_id in (440, 2075, 1957, 330, 2675)
group by order_id, category;  