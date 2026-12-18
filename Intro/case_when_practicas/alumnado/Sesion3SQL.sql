-- SQL 03 | Completa cada consulta y ejecútala individualmente.
-- Solo SELECT. No modificar tienda.db.

-- A1. Etiqueta binaria
-- Etiqueta cada pedido como Pagado o No pagado. Muestra ID, estado y etiqueta.
-- Escribe tu consulta aquí:

--SQL: 
SELECT
    order_id,
    order_status,
    CASE
        WHEN order_status = 'paid' THEN 'Pagado'
        ELSE 'No pagado'
    END AS etiqueta
FROM orders
ORDER BY order_id;





-- A2. Tres tramos
-- Clasifica importe: Alto (>=100), Medio (>=60 y <100), Bajo (<60).
-- Escribe tu consulta aquí:

--SQL:
SELECT
    order_id,
    amount,
    CASE
        WHEN amount >= 100 THEN 'Alto'
        WHEN amount >= 60 THEN 'Medio'
        WHEN amount >= 0 THEN 'Bajo'
        ELSE 'Error'
    END AS tramo_importe
FROM orders
ORDER BY order_id;



-- A3. Prioridad compuesta
-- Marca Revisar si el pedido está pendiente y vale al menos 60 euros; Resto si no.
-- Escribe tu consulta aquí:


--SQL:
SELECT
    order_id,
    order_status,
    amount,
    CASE WHEN order_status = 'pending' AND amount >= 60 THEN 'Revisar'
        ELSE 'Resto'
    END AS prioridad
FROM orders;




-- A4. Ausencias
-- Etiqueta clientes Sin correo o Con correo.
-- Escribe tu consulta aquí:

--SQL:
SELECT
    customer_id,
    email,
    CASE WHEN email IS NULL THEN 'Sin correo'
        ELSE 'Con correo'
    END AS estado_correo
FROM customers;



-- B1. Bandera numérica
-- Devuelve una columna es_pagado con 1 si está pagado y 0 si no. Mantén una fila por pedido.
-- Escribe tu consulta aquí:

--SQL:
SELECT
    order_id,
    order_status,
    CASE WHEN order_status = 'paid' THEN 1
        ELSE 0
    END AS pagado
FROM orders
ORDER BY order_id;




-- B2. Importe condicionado
-- Devuelve amount y venta_pagada: el importe si está pagado, 0 si no.
-- Escribe tu consulta aquí:


--SQL:
SELECT
    order_id,
    amount,
    order_status,
    CASE WHEN order_status = 'paid' THEN amount
        ELSE 0
    END AS venta_pagada
FROM orders
ORDER BY order_id;



-- B3. Sumar banderas
-- En una sola fila, cuenta todos los pedidos y los pagados sumando banderas.
-- Escribe tu consulta aquí:


SELECT
    COUNT(*) AS total_pedidos,
    SUM(CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END) AS pedidos_pagados
FROM orders;



-- B4. Contar sin sumar
-- Cuenta los pedidos pagados usando COUNT y CASE. Compara con COUNT de una bandera 1/0.
-- Escribe tu consulta aquí:


SELECT
    COUNT(*) AS total_pedidos,
    count(CASE WHEN order_status = 'paid' THEN 1 END) AS ventas_pagadas,
    count(CASE WHEN order_status = 'pending' THEN 1 ELSE 0 END) AS ventas_no_pagadas
FROM orders;



-- B5. Sumar importes
-- Calcula en una fila ventas pagadas e importe pendiente.
-- Escribe tu consulta aquí:

SELECT
   sum(case when order_status = 'paid' then amount else 0 end) as ventas_pagadas,
   sum(case when order_status = 'pending' then amount else 0 end) as importe_pendiente
FROM orders;

--CTE tabla temporal



WITH variables_dummies AS (
SELECT order_id,
		order_status,
		CASE WHEN order_Status = 'paid' THEN 1
			ELSE 0 END paid_dummie,
		CASE WHEN order_status = 'pending' THEN 1
			ELSE 0 END pending_dummie,
		CASE WHEN order_status = 'cancelled' THEN 1
			ELSE 0 END cancelled_dummie,
		case when order_status is null then 1 
			else 0 end status_null_dummie
FROM orders ) 
select count(*) pedidos,
		sum(a.amount) total_amount,
		sum(d.paid_dummie) pedidos_pagados,
		sum(a.amount*d.paid_dummie) as paid_amount
from orders as a
inner join variables_dummies as d
on a.order_id = d.order_id








-- B6. Media condicionada
-- Compara ticket medio pagado con la media que incluye ceros de los no pagados. Explica denominadores.
-- Escribe tu consulta aquí:

SELECT
    AVG(CASE WHEN order_status = 'paid' THEN amount END) AS ticket_medio_pagado,
    AVG(CASE WHEN order_status = 'paid' THEN amount ELSE 0 END) AS media_con_ceros
FROM orders;



-- C1. Conteos por región
-- Una fila por región: total pedidos, pagados, pendientes y cancelados.
-- Escribe tu consulta aquí:

SELECT
    region,
    COUNT(*) AS total_pedidos,
    SUM(CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END) AS pagados,
    SUM(CASE WHEN order_status = 'pending' THEN 1 ELSE 0 END) AS pendientes,
    SUM(CASE WHEN order_status = 'cancelled' THEN 1 ELSE 0 END) AS cancelados
FROM orders
GROUP BY region
ORDER BY region;



-- C2. Importes por región
-- Una fila por región: ventas pagadas e importe pendiente.
-- Escribe tu consulta aquí:

SELECT
    region,
    SUM(CASE WHEN order_status = 'paid' THEN amount ELSE 0 END) AS ventas_pagadas,
    SUM(CASE WHEN order_status = 'pending' THEN amount ELSE 0 END) AS importe_pendiente
FROM orders
GROUP BY region
ORDER BY region;

-- C3. WHERE frente a CASE
-- Compara dos informes por región: primero filtra paid con WHERE y cuenta; segundo conserva todos y cuenta paid con CASE. Incluye total de pedidos en ambos.
-- Escribe tu consulta aquí:

--WHERE elimina filas no pagadas antes de agrupar
SELECT
    region,
    COUNT(*) AS total_pedidos,
    COUNT(*) AS pagados
FROM orders
WHERE order_status = 'paid'
GROUP BY region
ORDER BY region;


--CASE conserva todas las filas y regiones
SELECT
    region,
    COUNT(*) AS total_pedidos,
    SUM(CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END) AS pagados
FROM orders
GROUP BY region
ORDER BY region;



-- C4. Agrupar por categoría calculada
-- Cuenta pedidos por tramo Alto/Medio/Bajo usando las reglas A2.
-- Escribe tu consulta aquí:

SELECT
    CASE
        WHEN amount >= 100 THEN 'Alto'
        WHEN amount >= 60 THEN 'Medio'
        ELSE 'Bajo'
    END AS tramo_importe,
    COUNT(*) AS total_pedidos
FROM orders
GROUP BY tramo_importe
ORDER BY total_pedidos DESC;




-- C5. Clasificar después de agregar
-- Etiqueta cada región como Objetivo alcanzado si sus ventas pagadas llegan a 200 euros; si no, Por debajo.
-- Escribe tu consulta aquí:




-- C6. Clientes distintos condicionados
-- Por región cuenta clientes distintos totales y clientes distintos con algún pedido pagado.
-- Escribe tu consulta aquí:

SELECT
    region,
    COUNT(DISTINCT customer_id) AS clientes_totales,
    COUNT(DISTINCT CASE WHEN order_status = 'paid' THEN customer_id END) AS clientes_pagadores
FROM orders
GROUP BY region
ORDER BY region;





-- D1. Informe final
-- Construye un informe por región: total pedidos, pagados, pendientes, ventas pagadas, ticket medio pagado, clientes pagadores distintos y porcentaje de pedidos pagados. Ordena por ventas pagadas descendente y región. Explica dos conclusiones y verifica sumas globales.
-- Escribe tu consulta aquí:

--Region Sur tiene muchos pagos pendientes, 
--mientras que region Oeste tiene el mayo ticket medio y ventas pagadas con 1 solo pendiente. 

SELECT
    region,
    COUNT(*) AS total_pedidos,
    SUM(CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END) AS pagados,
    SUM(CASE WHEN order_status = 'pending' THEN 1 ELSE 0 END) AS pendientes,
    SUM(CASE WHEN order_status = 'paid' THEN amount ELSE 0 END) AS ventas_pagadas,
    AVG(CASE WHEN order_status = 'paid' THEN amount END) AS ticket_medio_pagado,
    COUNT(DISTINCT CASE WHEN order_status = 'paid' THEN customer_id END) AS clientes_pagadores,
    100.0 * SUM(CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END) / COUNT(*) AS porct_pagados
FROM orders
GROUP BY region
ORDER BY ventas_pagadas DESC, region;

