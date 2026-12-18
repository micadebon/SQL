# SQL 03 · Laboratorio CASE WHEN

## De Python a SQL: primero transforma, después resume

Pregunta directora: ¿Cómo podemos contar pedidos pagados y pendientes y medir ventas por región sin perder los demás pedidos?

Usaremos la misma base de la sesión 03: 15 pedidos, 7 clientes y 4 regiones. Una fila de `orders` es un pedido. No confundas pedidos con clientes ni importe de pedidos con ventas cobradas. En esta práctica las ventas se definen como el importe de pedidos `paid`.

### 1. La traducción desde Python

```python
estado = 'paid'
if estado == 'paid':
    bandera = 1
else:
    bandera = 0
```

```sql
SELECT order_id, order_status,
       CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END AS bandera
FROM orders ORDER BY order_id;
```

En Python asignamos una variable; en SQL CASE es una **expresión** que devuelve un valor. WHEN equivale a if/elif, THEN al valor que devolvemos, ELSE al caso restante, END cierra la expresión. Se utiliza la primera condición verdadera. No modifica la base.

### 2. Simular una agregación con Python puro

```python
pedidos = [('paid', 120), ('pending', 30), ('paid', 100)]
banderas = []
importes = []
for estado, importe in pedidos:
    if estado == 'paid':
        banderas.append(1)
        importes.append(importe)
    else:
        banderas.append(0)
        importes.append(0)
print(sum(banderas))  # 2 pedidos
print(sum(importes))  # 220 euros
```

Estos tres pedidos son los de Norte. Antes de ejecutar SQL, completa mentalmente la transformación:

| order_id | estado | amount | bandera | importe pagado |
|---|---|---:|---:|---:|
|101|paid|120|1|120|
|105|pending|30|0|0|
|111|paid|100|1|100|
|**SUM**|||**2**|**220**|

```sql
SELECT region,
       SUM(CASE WHEN order_status = 'paid' THEN 1 ELSE 0 END) AS pagados,
       SUM(CASE WHEN order_status = 'paid' THEN amount ELSE 0 END) AS ventas
FROM orders
WHERE region = 'Norte'
GROUP BY region;
```

Modelo mental: dentro de cada región, CASE genera un valor por pedido; SUM reúne esos valores en un único número. Quita el WHERE para obtener todas las regiones. No necesitas escribir un bucle en SQL.

### 3. Cuatro patrones que debes distinguir

| Pregunta | Expresión | Qué hace con los no pagados |
|---|---|---|
| ¿Cuántos? | `SUM(CASE WHEN ... THEN 1 ELSE 0 END)` | Aporta 0 |
| ¿Cuántos? | `COUNT(CASE WHEN ... THEN 1 END)` | Aporta NULL, no se cuenta |
| ¿Cuánto? | `SUM(CASE WHEN ... THEN amount ELSE 0 END)` | Aporta 0 euros |
| ¿Qué media? | `AVG(CASE WHEN ... THEN amount END)` | Aporta NULL, no entra en denominador |

**Error crítico:** `COUNT(CASE WHEN ... THEN 1 ELSE 0 END)` cuenta también los ceros. `AVG(... ELSE 0 END)` incluye los ceros en el denominador. Si no hay pedidos pagados, el ticket medio correcto es NULL, no cero.

## Ejercicios
Para cada ejercicio: predice la granularidad y número de filas, escribe SQL en `mis_consultas.sql`, ejecuta en DBeaver, contrasta y explica el resultado. Los ejemplos no necesitan JOIN, HAVING ni CTE.

## A · CASE por fila (20 min, parejas)

### A1. Etiqueta binaria
Etiqueta cada pedido como Pagado o No pagado. Muestra ID, estado y etiqueta.

Pista: CASE WHEN estado = ... THEN ... ELSE ... END.

- Predicción: …
- Interpretación: …

### A2. Tres tramos
Clasifica importe: Alto (>=100), Medio (>=60 y <100), Bajo (<60).

Pista: Empieza por el umbral mayor.

- Predicción: …
- Interpretación: …

### A3. Prioridad compuesta
Marca Revisar si el pedido está pendiente y vale al menos 60 euros; Resto si no.

Pista: Combina condiciones dentro de WHEN con AND.

- Predicción: …
- Interpretación: …

### A4. Ausencias
Etiqueta clientes Sin correo o Con correo.

Pista: IS NULL, no = NULL.

- Predicción: …
- Interpretación: …

## B · Agregación condicional (30 min, guiada e individual)

### B1. Bandera numérica
Devuelve una columna es_pagado con 1 si está pagado y 0 si no. Mantén una fila por pedido.

Pista: THEN 1 ELSE 0, sin comillas.

- Predicción: …
- Interpretación: …

### B2. Importe condicionado
Devuelve amount y venta_pagada: el importe si está pagado, 0 si no.

Pista: THEN amount, no THEN 1.

- Predicción: …
- Interpretación: …

### B3. Sumar banderas
En una sola fila, cuenta todos los pedidos y los pagados sumando banderas.

Pista: SUM(CASE ... END) y COUNT(*).

- Predicción: …
- Interpretación: …

### B4. Contar sin sumar
Cuenta los pedidos pagados usando COUNT y CASE. Compara con COUNT de una bandera 1/0.

Pista: COUNT ignora NULL, pero cuenta ceros.

- Predicción: …
- Interpretación: …

### B5. Sumar importes
Calcula en una fila ventas pagadas e importe pendiente.

Pista: Dos SUM con condiciones diferentes; ELSE 0.

- Predicción: …
- Interpretación: …

### B6. Media condicionada
Compara ticket medio pagado con la media que incluye ceros de los no pagados. Explica denominadores.

Pista: AVG ignora NULL; no ignores los ceros en la segunda expresión.

- Predicción: …
- Interpretación: …

## C · Agregación por grupos (35 min, individual y contraste)

### C1. Conteos por región
Una fila por región: total pedidos, pagados, pendientes y cancelados.

Pista: GROUP BY region; tres SUM de banderas.

- Predicción: …
- Interpretación: …

### C2. Importes por región
Una fila por región: ventas pagadas e importe pendiente.

Pista: SUM de amount condicionado, no SUM de banderas.

- Predicción: …
- Interpretación: …

### C3. WHERE frente a CASE
Compara dos informes por región: primero filtra paid con WHERE y cuenta; segundo conserva todos y cuenta paid con CASE. Incluye total de pedidos en ambos.

Pista: WHERE elimina filas antes del grupo; CASE cambia el valor que entra en la métrica.

- Predicción: …
- Interpretación: …

### C4. Agrupar por categoría calculada
Cuenta pedidos por tramo Alto/Medio/Bajo usando las reglas A2.

Pista: Repite el CASE en GROUP BY (evita depender del alias).

- Predicción: …
- Interpretación: …

### C5. Clasificar después de agregar
Etiqueta cada región como Objetivo alcanzado si sus ventas pagadas llegan a 200 euros; si no, Por debajo.

Pista: CASE WHEN SUM(CASE ... END)>=200 THEN ... END. Aquí la condición se evalúa por grupo.

- Predicción: …
- Interpretación: …

### C6. Clientes distintos condicionados
Por región cuenta clientes distintos totales y clientes distintos con algún pedido pagado.

Pista: COUNT(DISTINCT CASE WHEN ... THEN customer_id END).

- Predicción: …
- Interpretación: …

## D · Reto individual (25 min)

### D1. Informe final
Construye un informe por región: total pedidos, pagados, pendientes, ventas pagadas, ticket medio pagado, clientes pagadores distintos y porcentaje de pedidos pagados. Ordena por ventas pagadas descendente y región. Explica dos conclusiones y verifica sumas globales.

Pista: 100.0 * SUM(bandera) / COUNT(*) evita división entera. AVG debe excluir no pagados.

- Predicción: …
- Interpretación: …

## Diagnóstico de errores (10 min, puesta en común)

Explica y corrige sin ejecutar primero:

```sql
SELECT COUNT(CASE WHEN order_status='paid' THEN 1 ELSE 0 END) FROM orders;
SELECT AVG(CASE WHEN order_status='paid' THEN amount ELSE 0 END) FROM orders;
SELECT order_id, CASE WHEN amount>=60 THEN 'Medio' WHEN amount>=100 THEN 'Alto' ELSE 'Bajo' END FROM orders;
```

## Ticket de salida (15 min)
1. ¿Qué devuelve CASE por cada pedido?
2. ¿Por qué SUM de unos y ceros cuenta pedidos?
3. ¿Por qué COUNT con ELSE 0 no sirve para contar solo pagados?
4. ¿Qué diferencia hay entre agrupar por CASE y poner CASE dentro de SUM?
5. ¿Cuándo usarías WHERE en vez de agregación condicional?

## Autoevaluación
- [ ] Distingo etiqueta, bandera e importe condicionado.
- [ ] Predigo la salida antes de agregar.
- [ ] Elijo SUM, COUNT o AVG según la pregunta.
- [ ] Explico cuándo usar cero y cuándo NULL.
- [ ] Identifico la granularidad y el denominador.
- [ ] Verifico el informe y comunico conclusiones.
