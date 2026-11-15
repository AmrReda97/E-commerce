
with top_selling_prodcuts_all_time AS (
  select P.product_id , P.category_id , P.name as product_name , C.category_name, sum(OD.quantity) as Quantity_sold , sum(OD.unit_price * OD.quantity) as total_revenue
  from "Product" P 
  INNER join "Order_details" OD on OD.product_id = P.product_id
  INNER JOIN "Category" C ON C.category_id = P.category_id
  GROUP BY P.product_id , C.category_name
  ORDER by sum(OD.quantity) desc
)
SELECT * FROM top_selling_prodcuts_all_time
WHERE top_selling_prodcuts_all_time.category_id = 1;



-- if there was an author then we will add it like category exactly 