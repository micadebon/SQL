SELECT
    order_id,
    order_status,
    CASE
        WHEN order_status = 'paid' THEN 'Pagado'
        ELSE 'No pagado'
    END AS etiqueta
FROM orders
ORDER BY order_id;


SELECT
    order_id,
    amount,
    CASE
        WHEN amount >= 100 THEN 'Alto'
        WHEN amount >= 60 THEN 'Medio'
        ELSE 'Bajo'
    END AS tramo_importe
FROM orders
ORDER BY order_id;


SELECT
    order_id,
    order_status,
    amount,
    CASE
        WHEN order_status = 'pending' AND amount >= 60 THEN 'Revisar'
        ELSE 'Resto'
    END AS prioridad
FROM orders
ORDER BY order_id;


SELECT
    customer_id,
    email,
    CASE
        WHEN email IS NULL THEN 'Sin correo'
        ELSE 'Con correo'
    END AS estado_correo
FROM customers
ORDER BY customer_id;

SELECT
    order_id,
    order_status,
    CASE
        WHEN order_status = 'paid' THEN 1
        ELSE 0
    END AS pagado
FROM orders
ORDER BY order_id;

SELECT
    order_id,
    amount,
    CASE
        WHEN order_status = 'paid' THEN amount
        ELSE 0
    END AS venta_pagada
FROM orders
ORDER BY order_id;


SELECT
    COUNT(*) AS total_pedidos,
    SUM(CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END) AS pedidos_pagados
FROM orders;


SELECT
    count(CASE WHEN order_status = 'paid' THEN amount ELSE 0 END) AS ventas_pagadas,
    count(CASE WHEN order_status = 'pending' THEN amount ELSE 0 END) AS ventas_no_pagadas
FROM orders;

SELECT
    COUNT(CASE WHEN order_status = 'paid' THEN 1 END) AS count_case_pagados,
    COUNT(CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END) AS count_bandera_1_0,
    SUM(CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END) AS sum_bandera_1_0
FROM orders;


SELECT
    AVG(CASE WHEN order_status = 'paid' THEN amount END) AS ticket_medio_pagado,
    AVG(CASE WHEN order_status = 'paid' THEN amount ELSE 0 END) AS media_con_ceros
FROM orders;


SELECT
    region,
    COUNT(*) AS total_pedidos,
    SUM(CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END) AS pagados,
    SUM(CASE WHEN order_status = 'pending' THEN 1 ELSE 0 END) AS pendientes,
    SUM(CASE WHEN order_status = 'cancelled' THEN 1 ELSE 0 END) AS cancelados
FROM orders
GROUP BY region
ORDER BY region;



SELECT
    region,
    SUM(CASE WHEN order_status = 'paid' THEN amount ELSE 0 END) AS ventas_pagadas,
    SUM(CASE WHEN order_status = 'pending' THEN amount ELSE 0 END) AS importe_pendiente
FROM orders
GROUP BY region
ORDER BY region;


SELECT
    region,
    COUNT(*) AS total_pedidos,
    COUNT(*) AS pagados
FROM orders
WHERE order_status = 'paid'
GROUP BY region
ORDER BY region;





