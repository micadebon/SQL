select region, order_status, round(avg(amount), 2) as ticket_medio from orders group by region, order_status order by region, order_status;


select order_status, 
   sum(amount),
   sum(case when region = "Norte" then amount ) as Amount_Norte,	
   sum(case when region  = "Sur" then amount ) as Amount_Sur,
   sum(case when region = "Este" then amount ) as Amount_Este,	
   sum(case when region = "Oeste" then amount ) as Amount_Oeste
from orders 
group by order_status;


   select
    order_status,
    sum(amount) as total_amount,
    sum(case when region = 'Norte' then amount else 0 end) as amount_norte,
    sum(case when region = 'Sur'   then amount else 0 end) as amount_sur,
    sum(case when region = 'Este'  then amount else 0 end) as amount_este,
    sum(case when region = 'Oeste' then amount else 0 end) as amount_oeste
from orders
group by order_status;

select count (distinct order_status)
from orders 

select region, 	
   sum(amount) total
from orders 
group by region 
union 
select Total

select distinct order_status, region 
from orders
order by order_status, region;

SELECT
    COUNT(*) AS total_filas,
    COUNT(DISTINCT order_id) AS pedidos_distintos,
    COUNT(DISTINCT customer_id) AS clientes_distintos,
    SUM(CASE WHEN amount IS NULL THEN 1 ELSE 0 END) AS amount_nulos
FROM orders;

SELECT 
    region,
    COUNT(order_id) AS pedidos, --cuenta pedidos en esa region
    COUNT(DISTINCT customer_id) AS clientes_distintos,--cuenta clientes diferentes
    count (customer_id) as cliente_nodist, 
    SUM(amount) AS ventas, --suma todo el dinero de amount en esa region
    AVG(amount) AS ticket_medio -- calcula promedio de amount para la region
FROM orders
WHERE lower(order_status) = 'paid' --filtra los pagados
GROUP BY region --junta todas las filas de la misma region 
ORDER BY ventas DESC; --ordena de mayor a menor segun ventas




















   
   
   
   
   