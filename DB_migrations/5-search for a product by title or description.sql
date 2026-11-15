-- search for all products with word camer in the product name or descrpition 

select P.name, P.price , P.description , C.category_name
From "Product" P
INNER JOIN "Category" C ON C.category_id = P.category_id 
where P.name ILIKE '%camera%' or description ILIKE '%camera%'











