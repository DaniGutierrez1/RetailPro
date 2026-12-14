# RetailPro — Análisis de Datos Comerciales

Proyecto integral de análisis de datos para la empresa de retail tecnológico **RetailPro**. El objetivo es estructurar, modelar y consultar la información transaccional para responder a preguntas clave del negocio sobre facturación, comportamiento de clientes y rendimiento del catálogo de productos.

---

## 📁 Estructura del Repositorio

- `m1_brief_retailpro.pdf`: Brief inicial con los objetivos de negocio y preguntas analíticas.
- `m2_modelo_datos.pdf`: Diagrama Entidad-Relación (ER) normalizado en 3NF y justificación del modelo.
- `ventas_tech_db.sql`: Script DDL y DML para la creación de la base de datos `Ventas_Tech_DB`, definición de tablas y carga de datos iniciales.
- `m4_consultas_negocio.sql`: Consultas SQL analíticas (resumen ejecutivo mensual, ranking de productos, clientes recurrentes y segmentación con `CASE WHEN`).

---

## 🛠️ Tecnologías Utilizadas

- **Base de Datos:** SQL Server / T-SQL (o el motor que hayas utilizado).
- **Lenguaje:** SQL.
- **Herramientas de Modelado:** dbdiagram.io / Draw.io.

---

## 🚀 Cómo Ejecutar el Proyecto

1. Clonar el repositorio:
   ```bash
   git clone https://github.com/tu-usuario/retailpro-data-analytics.git
  
2. Abrir el cliente de base de datos (por ejemplo, SQL Server Management Studio o DBeaver).

3. Ejecutar primero ventas_tech_db.sql para levantar la estructura y poblar los datos.

4.Ejecutar m4_consultas_negocio.sql para obtener las métricas de negocio. 

---

##  Principales Hallazgos de Negocio
Concentración de ventas: El Top 5 de productos explica la mayor parte de la facturación total.
Frecuencia de compra: Se identificaron clientes recurrentes clave que impulsan el ticket promedio mensual.
Rendimiento: Ciertos productos de alta rotación quedaron catalogados 'Por encima del promedio', siendo el foco estratégico para reposición de stock.

