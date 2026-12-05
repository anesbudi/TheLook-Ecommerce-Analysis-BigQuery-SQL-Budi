-- CASE THEN
SELECT
  order_id,
  num_of_item,
  CASE 
    WHEN num_of_item <= 2 THEN 'Sedikit'
    WHEN num_of_item <= 4 THEN 'Sedang'
    ELSE 'Banyak'
  END AS item_category
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 30;

-- CASE THEN bertingkat AND
SELECT
  order_id,
  status,
  num_of_item,
  CASE 
    WHEN status ='Complete' 
      AND num_of_item >= 3 THEN 'Complete - Item Banyak'
    WHEN status ='Complete' THEN 'Complete - Item Sedikit'
    ELSE 'Status lain'
  END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status IN ('Complete','Shipped')
LIMIT 50;

-- CASE THEN bertingkat OR
SELECT
  order_id,
  status,
  num_of_item,
  CASE 
    WHEN status ='Complete' OR status ='Shipped' 
      THEN 'Order Selesai/Dikirim'
    WHEN status ='Cancelled' OR status ='Returned' 
      THEN 'Order Bermasalah'
    ELSE 'Order Diproses'
  END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status IN ('Complete','Returned');

SELECT COUNT(DISTINCT id) jumlah_user_id, COUNT(*) jumlah_baris
FROM bigquery-public-data.thelook_ecommerce.users;

SELECT COUNT(DISTINCT user_id) jumlah_user_id, COUNT(user_id) jumlah_baris
FROM bigquery-public-data.thelook_ecommerce.orders;

-- INNER JOIN
SELECT
  o.order_id,
  o.status,
  u.first_name,
  u.last_name,
  CASE
    WHEN o.status ='Complete' THEN 'Selesai'
    WHEN o.status ='Shipped' THEN 'Dalam Pengiriman'
    WHEN o.status ='Processing' THEN 'Diproses'
    WHEN o.status ='Cancelled' THEN 'Dibatalkan'
    ELSE 'Lainnya'
  END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders` o
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` u
  ON o.user_id = u.id 
LIMIT 10;