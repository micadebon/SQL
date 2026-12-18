--select * from orders
--limit 2


select * from orders;

select order_id, customer_id, amount from orders; 

select order_id, amount importe_euros from orders;

select order_id, amount, 
   amount*0.10 as tasa_simulada
from orders;

select order_id, order_status, amount
from orders
where order_status like "pen%"; 

select order_id, order_status, amount 
from orders 
where order_status = "paid" and amount >=100;

select order_id, order_status, amount
from orders 
where (order_status = "pending" or order_status = "cancelled") 
and amount >= 50;

select order_id, order_status
from orders
--where not order_status = "cancelled";
--where order_status <> "cancelled";
where order_status != "cancelled";


SELECT order_id, amount
FROM orders
WHERE amount >= 100;


select order_id, order_status, amount 
from orders 
where order_status = "paid";


select order_id, region
from orders 
where region = "Norte";


select order_id, amount
from orders
where amount <60;

select order_id, order_status, amount
from orders
where order_status = "paid" and amount >100;

select order_id, order_status, amount
from orders
where (order_status = "pending" or order_status = "cancelled") and amount >=50;

select customer_id as cliente, 
   order_id as pedido,
   order_status as estado, 
   amount as importe_euros
from orders
where upper(region) = "SUR" 
    and lower(order_status) = "pending" 
    and amount >= 60;


select customer_id as cliente, 
   order_id as pedido,
   order_status as estado, 
   amount as importe_euros
from orders
where not (region != "Sur" 
    or lower(order_status) != "pending" 
    or amount < 60);



--SQL 02
--P1 

SELECT order_id, amount
from orders
where amount between 75 and 110;

select order_id, region
from orders 
where region in ("Sur","Oeste");

select customer_id, customer_name
from customers c 
where customer_name like "B%";


--Order By

select order_id, amount 
from orders 
order by amount DESC, order_id ASC 
limit 5;

--P2 Construir prioridades

select order_id, amount
from orders
order by amount ASC;

select order_id, amount
from orders o 
where order_status = "paid"
order by amount DESC 
limit 5;


--COALESCE

select customer_id,
coalesce (email, "Sin correo") as contacto 
from customers c 
where customer_id in(1,6);


--P3 Auditoria de complitud
--1 Clientes sin correo

select customer_id, customer_name, email
from customers c 
where email is null; 

--2 Clientes con correo
select customer_id, customer_name, email
from customers c 
where email is not null;

--3 Busca correos que terminan en @example.com

select customer_id, customer_name, email
from customers c 
where email like "%@example.com";

--4 Muestra todos los clientes con COALESCE y alias contacto.

select customer_id,
coalesce (email, "Sin correo") as contacto 
from customers c;

--5 Comprueba si existen pedidos con importe NULL

select *
from orders o 
where amount is null;

--Reto individual
--Prioriza los tres pedidos pendientes más caros de Sur o Norte, con importe entre 60 y
--150 euros (incluidos). Identifica también los clientes sin correo



--1 identificador, cliente e importe con alias; orden estable.


SELECT
    order_id AS identificador,
    amount AS importe_euros,
    order_status, 
    region
FROM orders 
WHERE order_status = 'pending'
  AND region  IN ('Sur', 'Norte')
  AND amount BETWEEN  60 and 150
  ORDER BY
    amount DESC,
    order_id ASC
LIMIT 3;


-- 2 Identificador y nombre de clientes sin correo 

SELECT
    customer_id AS identificador,
     customer_name AS nombre_cliente,
     email
FROM customers
WHERE email IS NULL;

-- 3 

















