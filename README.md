# Proyecto RetailPro – Análisis de Ventas

Proyecto del curso de Analista de Datos (Coderhouse). Analiza las ventas de RetailPro, una empresa de tecnología, usando SQL Server para la base de datos y Power BI para la limpieza, el modelado y la visualización.

## Objetivo
Responder la pregunta de negocio del proyecto: **¿qué factores explican la disminución de las ventas de RetailPro y qué regiones y categorías de productos tienen mayor influencia en esa caída?**

Para eso se siguen 4 KPIs: total de ventas, variación de ventas (%), ticket promedio y margen bruto (%).

## Herramientas utilizadas
- SQL Server y SQL Server Management Studio (SSMS)
- Power BI Desktop (Power Query, lenguaje M y DAX)
- GitHub / GitHub Desktop

## Estructura del repositorio
| Archivo | Descripción |
|---|---|
| `RetailPro/ventas_tech_db.sql` | Crea la base Ventas_Tech_DB con las tablas categorias, clientes, productos y ventas, y carga datos de prueba |
| `RetailPro/m4_consultas_negocio.sql` | Consultas de negocio: resumen mensual, ranking de productos, clientes recurrentes y productos vs. promedio |
| `RetailPro/m5_consultas_joins.sql` | Consultas con INNER JOIN, LEFT JOIN y UNION ALL |
| `RetailPro/Pipeline_ETL_García_Barcia_Juan_Cruz.pbix` | Limpieza y transformación de datos con Power Query |
| `RetailPro/García_Barcia_Juan_Cruz_Checkpoint2.pbix` | Modelo estrella, tabla calendario y medidas DAX |

## Cómo ejecutar los scripts SQL
1. Abrí SSMS y conectate a tu instancia de SQL Server.
2. Abrí `ventas_tech_db.sql` y ejecutalo (F5). Crea la base y carga los datos.
3. Ejecutá `m4_consultas_negocio.sql` para ver las consultas de negocio.
4. Ejecutá `m5_consultas_joins.sql` para ver las consultas con JOIN.

> **Importante sobre el script del módulo 5:** antes de las consultas, este script **agrega datos a la base**: un cliente nuevo (id 6, Diego Fernández) y un producto nuevo (id 7, Webcam HD), los dos sin ventas. Están ahí para que las consultas con LEFT JOIN de clientes y productos sin ventas devuelvan un resultado. Usa `IF NOT EXISTS`, así que si lo corrés más de una vez no se duplican.

> Nota: los scripts están pensados para SQL Server. En otro motor (MySQL, PostgreSQL) puede que haya que adaptar la sintaxis.

## Cómo abrir los archivos de Power BI
Descargá el archivo .pbix y abrilo con Power BI Desktop. Los datos ya vienen guardados adentro del archivo, así que se pueden ver sin hacer nada más.

> **Ojo con "Actualizar":** los .pbix toman los datos de un Excel (`Pipeline_ETL_Dataset.xlsx`) que está guardado en mi computadora y no en este repositorio. Si tocás **Actualizar**, Power BI va a dar error porque no encuentra ese archivo. Para actualizar hay que tener el Excel y cambiar la ruta en **Transformar datos → Configuración de origen de datos**.

## Autor
Juan Cruz García Barcia
