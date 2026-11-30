
-- 1 transaction to lock fild "stock_quantity" with prodcut_id = 211 from being updated 

begin;

-- note about mysql and posgresql and sql server have no native column/filed locks so this code will also lock the whole row 
-- newer rdbms have no column/field locks anymore

-- lock the stock_quantiy column before updating it for this product 
select stock_quantity  
  from "Product" p
  where p.id = 211
  for update ;

-- Perform the required operation here

commit;

-- ------------------------------------------------------------------------------------------------

-- 2 transaction to lock fild "quantity" with prodcut_id = 211 from being updated

begin;

-- lock the entire row before updating it for this product
select * 
  form "Product" p 
  where p.id = 211
  for update ;

-- Perform the required operation here

commit;


