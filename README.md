# Dataman: Análisis de ventas de e-commerce con SQL

Análisis exploratorio de ventas del marketplace brasileño **Olist** (2016-2018) usando **SQL (SQLite)**. El objetivo es responder preguntas de negocio sobre la evolución de las ventas, las categorías más rentables y la distribución geográfica de los clientes.

**Herramientas:** SQL (SQLite) · DB Browser for SQLite · Git/GitHub

\---

## Preguntas de negocio

1. ¿Cómo evolucionaron los pedidos y las ventas mes a mes?
2. ¿Qué meses concentran más actividad y cuánto crecieron?
3. ¿Qué categorías generan más ingresos y cómo se comportan en volumen vs. valor?
4. ¿Qué estados concentran las ventas y cuál es su ticket promedio?

## Datos

* **Fuente:** [Brazilian E-Commerce Public Dataset by Olist (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
* **Tamaño:** 9 tablas relacionadas, con cerca de **99.441 pedidos** entre 2016 y 2018.
* **Moneda:** reales brasileños (R$).
* Los CSV no están incluidos en el repositorio por su tamaño. Para reproducir el análisis, descárgalos desde Kaggle y colócalos en la carpeta `data/`.

## Metodología

1. Importación de los 9 CSV a una base SQLite (`olist.db`).
2. Verificación de la carga: 99.441 filas en la tabla de pedidos.
3. Consultas SQL con `JOIN`, CTEs y *window functions* (`LAG`, `SUM() OVER`).
4. Para ventas mensuales y por estado se consideraron solo pedidos con estado `delivered`.

## Hallazgos clave

**1. Evolución en el tiempo**

* **Noviembre de 2017** fue el mes con más pedidos y también el de mayores ventas, coincidiendo con el Black Friday.
* Ese mes las ventas crecieron **52,4 %** respecto a octubre y luego cayeron **26,5 %** en diciembre, una normalización esperable tras un pico promocional.
* Los meses con más pedidos fueron: 2017-11, 2018-01, 2018-03, 2018-04 y 2018-05. Tras el pico de noviembre, 2018 se mantiene en niveles altos, lo que sugiere un negocio que ya había escalado.
* Los primeros meses de 2016 y los últimos de 2018 tienen muy pocos pedidos porque el dataset recién comienza o se corta, por lo que conviene excluirlos al interpretar tendencias.

**2. Categorías de producto**

* Las 3 categorías con más ventas son **health\_beauty**, **watches\_gifts** y **bed\_bath\_table**.
* La categoría con más ventas no es la que tiene más pedidos: `bed\_bath\_table` vende por **volumen** (muchos pedidos de menor valor), mientras que `watches\_gifts` vende por **valor**, con el mayor ventas por pedido del top 10 (R$ \[COMPLETAR] por pedido, frente a R$ \[COMPLETAR] en `bed\_bath\_table`).

**3. Geografía**

* **São Paulo (SP)** lidera las ventas y concentra el **38,3 %** del total.
* Los 3 principales estados suman el **63,3 %** de las ventas.
* SP no tiene el mayor ticket promedio, es decir, lidera por volumen de pedidos y no por gasto por pedido.
* !\[Ventas mensuales](images/ventas\_mensuales.png)

## Recomendaciones

* **Planificar campañas tipo Black Friday** con anticipación de inventario y logística, dado el fuerte efecto en noviembre.
* **Diversificar geográficamente:** la alta concentración en tres estados es una oportunidad de crecimiento en otras regiones, pero también un riesgo si la operación en SP se ve afectada.
* **Estrategias distintas por categoría:** promociones por volumen en `bed\_bath\_table` y enfoque en valor y margen en `watches\_gifts`.

## Limitaciones

* El análisis de categorías **no filtra** por estado del pedido (incluye todos), a diferencia de las ventas mensuales y por estado.
* Solo se consideró el precio de los productos (`price`), sin sumar el costo de envío.
* Los datos cubren 2016-2018 y pueden no reflejar la situación actual.

## Estructura del repositorio

```
Dataman/
├── README.md
├── .gitignore
├── data/                          # CSV descargados de Kaggle (no versionados)
└── sql/
    ├── 01\_pedidos\_por\_mes.sql
    ├── 02\_mes\_peak.sql
    ├── 03\_ventas\_por\_mes.sql
    ├── 04\_crecimiento\_mensual.sql
    ├── 05\_top\_categorias.sql
    ├── 06\_ventas\_por\_estado.sql
    └── 07\_participacion\_por\_estado.sql
```

## Cómo reproducirlo

1. Clona el repositorio.
2. Descarga el dataset desde Kaggle y colócalo en `data/`.
3. Importa los 9 CSV a una base SQLite (por ejemplo con DB Browser for SQLite), con una tabla por archivo.
4. Ejecuta las consultas de la carpeta `sql/` en orden.

## Próximos pasos

* Agregar gráficos con Python (pandas y matplotlib).
* Analizar tiempos de entrega y su relación con las reseñas.
* Medir la recompra de clientes.

