# Cuaderno de prácticas — sesión 01

**Regla de trabajo:** escribe una predicción breve antes de ejecutar cada consulta. No uses `JOIN`, `GROUP BY`, `ORDER BY` ni `LIMIT`: se estudiarán después. Guarda tus respuestas en `mis_consultas.sql`.

## P1 · Explorar la base (parejas, 20 min)
1. Abre `orders`. Indica qué representa **una fila**.
2. Identifica los campos `order_id`, `customer_id`, `region`, `amount`, `order_status`. ¿Cuáles son números, textos o identificadores?
3. Busca las filas con `order_id` 101 y 102. ¿Pertenecen al mismo cliente? ¿Es un error que se repita `customer_id`?
4. Abre `customers`. Dibuja en papel una relación entre una fila de `customers` y varias de `orders`.
5. Explica por qué `amount` no indica cuántos productos tiene un pedido.

## P2 · Seleccionar columnas (30 min)
**Ejemplo acompañado**
```sql
SELECT order_id, amount
FROM orders;
```
**Ahora te toca**
1. Muestra `order_id` y `order_status`.
2. Muestra `order_id`, `region` y `amount`.
3. Renombra `amount` como `importe_euros`.
4. Calcula un 5% hipotético del importe y llámalo `recargo_simulado`. Incluye también `order_id` y `amount`.
5. En una frase, explica la diferencia entre seleccionar una columna y calcular una columna.

## P3 · Filtrar pedidos (35 min)
**Ejemplo acompañado**
```sql
SELECT order_id, amount
FROM orders
WHERE amount >= 100;
```
**Ahora te toca**
1. Muestra los pedidos cuyo estado sea `paid`.
2. Muestra los pedidos de región `Norte`.
3. Muestra los pedidos con importe inferior a 60 €.
4. Muestra los pedidos `paid` de importe superior a 100 €.
5. Muestra los pedidos pendientes o cancelados que tengan importe de al menos 50 €. Usa paréntesis.
6. Explica cuál de las consultas anteriores necesita `OR` y por qué.

## Reto final individual (25 min)
La persona responsable de Atención al Cliente necesita **identificador, cliente, estado e importe** de pedidos de la región `Sur`, con estado `pending` e importe >= 60. Da un alias claro al importe.

**Entrega:** consulta, número de resultados y dos frases de interpretación y posible utilidad.

## Autocomprobación
- [ ] Puedo decir qué representa cada fila.
- [ ] Todas mis consultas se ejecutan sin error.
- [ ] Sé cuándo usar comillas simples.
- [ ] Distingo `AND` de `OR`.
- [ ] Puedo justificar mi selección de columnas y filtros.
