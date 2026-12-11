USE Ventas_Tech_DB;

-- ( CONSULTA 1 ) --

SELECT	
	COUNT(DISTINCT id_venta) AS cantidad_de_pedidos,
	SUM(cantidad * precio_unitario) AS total_facturado,
	CAST(SUM(cantidad*precio_unitario)*1.0/COUNT(DISTINCT id_venta) AS DECIMAL(10,2)) AS ticket_promedio
FROM ventas


-- ( CONSULTA 2 ) --

SELECT TOP 5 
    id_producto,
    SUM(cantidad) AS total_unidades_vendidas,
	SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY SUM(cantidad*precio_unitario) DESC

SELECT 
    MONTH(fecha_venta) AS mes,
    SUM(cantidad) AS total_unidades_vendidas
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes


-- ( CONSULTA 3 ) --

SELECT 
	id_cliente,
	SUM(cantidad) AS total_productos_comprados,
	SUM(cantidad * precio_unitario) AS total_facturado,
	COUNT(id_venta) AS cantidad_pedidos
FROM ventas
GROUP BY id_cliente
HAVING COUNT(id_venta)>1
ORDER BY SUM(cantidad) DESC

-- ( CONSULTA  4 ) --

WITH totales_por_producto AS (
	SELECT
		id_producto,
		SUM(precio_unitario * cantidad) AS total_facturado_producto
	FROM ventas
	GROUP BY id_producto
),
promedio_general AS (
	SELECT	
		AVG(total_facturado_producto) AS promedio_global_productos
		FROM totales_por_producto
)
SELECT 
	t.id_producto,
	CAST(t.total_facturado_producto AS DECIMAL(18,2))AS total_facturado,
	CAST(p.promedio_global_productos AS DECIMAL(18,2)) AS promedio_general,
	CASE
		WHEN t.total_facturado_producto > p.promedio_global_productos THEN 'Por encima'
		ELSE 'Por debajo'
	END AS comparacion
FROM totales_por_producto t
CROSS JOIN promedio_general p
ORDER BY t.id_producto ASC;


-- ( Hallazgos ) --

-- El id_producto 1 tiene una venta superior al resto. Su porcentaje en el top 5 equivale a un 59% aproximadamente
-- Se nota un comportamiento parejo en los clientes en cuanto a numero de pedidos pero aquel que mas productos llevó no necesariamente es el que mayor facturacion tiene 
-- La mayoria de productos no superan el promedio general de venta, solamente los id_producto 1 y 3 se encuentran por encima del promedio general de venta