USE Ventas_Tech_DB;

-- ( CONSULTA 1 ) --

SELECT	
	COUNT(id_venta) AS cantidad_de_pedidos,
	SUM(cantidad * precio_unitario) AS total_facturado,
	CAST(AVG(precio_unitario)AS DECIMAL(10,2)) AS ticket_promedio
FROM ventas


-- ( CONSULTA 2 ) --

SELECT TOP 5 
    id_producto,
    SUM(cantidad) AS total_unidades_vendidas
FROM ventas
GROUP BY id_producto
ORDER BY SUM(cantidad) DESC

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
	COUNT(id_venta) AS cantidad_pedidos
FROM ventas
GROUP BY id_cliente
HAVING COUNT(id_venta)>1
ORDER BY SUM(cantidad) DESC

-- ( CONSULTA  4 ) --

WITH totales_producto AS(
	SELECT
		id_producto,
		SUM(precio_unitario * cantidad) AS total_facturado_producto,
		AVG(CAST(precio_unitario * cantidad AS DECIMAL(18,2))) AS promedio_venta_producto
	FROM ventas
	GROUP BY id_producto
)
SELECT 
	id_producto,
	CAST(total_facturado_producto AS DECIMAL(18,2))AS total_facturado_producto,
	promedio_venta_producto,
	CASE
		WHEN total_facturado_producto > promedio_venta_producto THEN 'Por encima'
		ELSE 'Por debajo'
	END AS comparacion
FROM totales_producto
ORDER BY id_producto ASC


-- ( Hallazgos ) --

-- El id_producto 2 tiene una venta superior al resto. Su porcentaje en el top 5 equivale a un 54% aproximadamente
-- Se nota un comportamiento parejo en los clientes en cuanto a numero de pedidos pero una gran brecha entre el que mas consume y el menor
-- La mayoria de productos superan su promedio de venta individual por lo cual es una buena noticia a nivel general pero habria que indagar por que llevan menos el producto 5 y 6