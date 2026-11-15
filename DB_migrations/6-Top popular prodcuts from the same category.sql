
with top_selling_prodcuts_all_time AS (
  select C.customer_id , P.product_id , P.category_id , P.name as product_name , Cat.category_name, sum(OD.quantity) as Quantity_sold , sum(OD.unit_price * OD.quantity) as total_revenue
  from "Product" P 
  INNER join "Order_details" OD on OD.product_id = P.product_id
  INNER JOIN "Order" O on OD.order_id = O.order_id
  INNER JOIN "Category" Cat ON Cat.category_id = P.category_id
  INNER JOIN "Customer" C on C.customer_id = O.customer_id
  GROUP BY P.product_id , Cat.category_name ,C.customer_id
  ORDER by sum(OD.quantity) desc
)
SELECT * FROM top_selling_prodcuts_all_time
WHERE top_selling_prodcuts_all_time.category_id = 1 AND top_selling_prodcuts_all_time.customer_id != 1;



-- if there was an author then we will add it like category exactly


