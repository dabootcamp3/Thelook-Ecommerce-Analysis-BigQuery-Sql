SELECT
  order_id,
  num_of_item,
  CASE
    WHEN num_of_item <= 2 Then 'Sedikit'
    WHEN num_of_item <= 4 THEN 'Sedang'
    ELSE 'Banyak'
  END AS item_category
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 20;

SELECT
  order_id,
  status,
  num_of_item,
  CASE
    WHEN status = 'Complete' AND num_of_item >= 3 Then 'Complete - Item Banyak'
    WHEN status = 'Complete' THEN 'Complete - Item Sedikit'
    ELSE 'Status Lain'
  END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status IN ('Complete','Shipped')
LIMIT 20;

SELECT
  order_id,
  status,
  CASE
    WHEN status IN ('Complete','Shipped') Then 'Order Selesai/Dikirim'
    WHEN status = 'Cancelled' OR status = 'Returned' THEN 'Order Bermasalah'
    ELSE 'Order Diproses'
  END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE status IN ('Complete','Returned');

Select COUNT(DISTINCT id) jumlah_user_unik, COUNT(*) jumlah_baris
FROM bigquery-public-data.thelook_ecommerce.users;

Select COUNT(DISTINCT user_id) jumlah_user_unik, COUNT(user_id) jumlah_baris
FROM bigquery-public-data.thelook_ecommerce.orders;

SELECT 
  o.order_id,
  o.status,
  u.first_name,
  u.last_name
FROM bigquery-public-data.thelook_ecommerce.orders o
INNER JOIN bigquery-public-data.thelook_ecommerce.users u
ON o.user_id = u.id;

select COUNT(DISTINCT order_id) jumlah_order, COUNT(*) jumlah_baris
FROM bigquery-public-data.thelook_ecommerce.orders;

select  COUNT(DISTINCT id) jumlah_oi, COUNT(DISTINCT order_id) jumlah_order, COUNT(*) jumlah_baris
FROM bigquery-public-data.thelook_ecommerce.order_items;

-- Latihan
-- Okta 
select
 o.order_id,
 u.first_name,
 u.last_name,
 o.status,
case
when status='Complete' then 'Selesai'
when status='Shipped' then 'Dalam Pengiriman'
when status='Processing' then 'Diproses'
when status LIKE 'Cancel%' or status='Returned' then 'Order Bermasalah'
else 'lainnya'
end as order_category
from bigquery-public-data.thelook_ecommerce.orders as o
inner join bigquery-public-data.thelook_ecommerce.users as u
on o.user_id=u.id;

-- Jessica
SELECT o.order_id, u.first_name, u.last_name, o.status,
  CASE
    WHEN status = 'Complete' THEN 'Selesai'
    WHEN status = 'Shipped' THEN 'Dikirim'
    WHEN status = 'Processing' THEN 'Diproses'
    WHEN status = 'Cancelled' THEN 'Dibatalkan'
    WHEN status = 'Returned' THEN 'Dikembalikan'
    ELSE 'Status Lain'
  END AS order_category
FROM bigquery-public-data.thelook_ecommerce.orders o
INNER JOIN bigquery-public-data.thelook_ecommerce.users u
ON o.user_id = u.id
LIMIT 10;

-- Budi
SELECT
  o.order_id,
  o.status,
  u.first_name,
  u.last_name,
  CASE
    WHEN status ='Complete' THEN 'Selesai'
    WHEN status ='Shipped' THEN 'Dalam Pengiriman'
    WHEN status ='Processing' THEN 'Diproses'
    WHEN status ='Cancelled' THEN 'Dibatalkan'
    ELSE 'Lainnya'
  END AS order_category
FROM `bigquery-public-data.thelook_ecommerce.orders` o
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` u
  ON o.user_id = u.id 
LIMIT 10;

-- Ika
SELECT 
  o.order_id,
  u.first_name,
  u.last_name,
  o.status,
  CASE 
  WHEN o.status = 'Complete' THEN 'Selesai'
  WHEN o.status = 'Shipped' THEN 'Dalam Pengiriman'
  WHEN o.status = 'Processing' THEN 'Diproses'
  WHEN o.status = 'Cancelled' THEN 'Dibatalkan'
  ELSE 'Lainnya'
  END AS order_category
FROM 
  `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN 
  `bigquery-public-data.thelook_ecommerce.users` AS u
ON 
  o.user_id = u.id
  LIMIT 15;

-- Khoridah
Select
 o.order_id,
u.first_name,
u.last_name,
o.status,
Case
when status = 'Complete' Then 'Selesai'
when status = 'Shipped' Then 'Dalam Pengiriman'
when status = 'Processing' Then 'Diproses'
when status = 'Cancelled' Then 'Dibatalkan'
else 'lainnya'
end as order_category
from bigquery-public-data.thelook_ecommerce.orders o
inner join bigquery-public-data.thelook_ecommerce.users u
on o.user_id = u.id
limit 10;
