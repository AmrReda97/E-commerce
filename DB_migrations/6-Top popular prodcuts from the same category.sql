-- Goal : recommend top popular prodcuts the customer has not purchased yet 
-- popular means top sold by quantity if two are equal in quanity then total revenue is acended 
with top_selling_prodcuts_all_time AS (
  select  P.product_id , P.category_id , P.name as product_name , Cat.category_name, sum(OD.quantity) as Quantity_sold , sum(OD.unit_price * OD.quantity) as total_revenue
  from "Product" P 
  INNER join "Order_details" OD on OD.product_id = P.product_id
  INNER JOIN "Order" O on OD.order_id = O.order_id
  INNER JOIN "Category" Cat ON Cat.category_id = P.category_id
  GROUP BY P.product_id , Cat.category_name 
  ORDER by sum(OD.quantity) desc , sum(OD.unit_price * OD.quantity) desc
),
customer_pruchased_products As (
  select DISTINCT product_id 
  from "Order" O 
  INNER JOIN "Order_details" OD ON O.order_id = OD.order_id 
  INNER JOIN "Customer" C on O.customer_id = C.customer_id
  where C.customer_id = 3
)  
SELECT product_id, product_name, category_name , Quantity_sold, total_revenue  FROM top_selling_prodcuts_all_time
WHERE category_id = 1 AND product_id NOT IN 
  (Select * from customer_pruchased_products) ;



-- if there was an author then we will add it like category exactly
