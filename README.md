# Análisis de la pobreza mundial — MTIC410 (Grupo 1)

Proyecto final del curso **MTIC410 Análisis de Información (2026)**. Analiza la relación entre pobreza, desigualdad y desarrollo económico con datos públicos del Banco Mundial (cubos BI_Mundo), agrupa países con k-medias y predice la tasa de pobreza con un bosque aleatorio.

## Contenido
| Archivo / carpeta | Descripción |
|---|---|
| `proyecto_pobreza.py` | Preparación de datos, clustering, entrenamiento y evaluación de modelos |
| `app_prediccion.py` | App en Streamlit para predecir la pobreza con datos nuevos |
| `Hoja_predictora_pobreza.xlsx` | Hoja de cálculo predictora (alternativa sin código) |
| `dataset_integrado_preliminar.csv` | Dataset integrado usado por el modelo |
| `resultados/` | Grupos de países, predicciones y métricas de los modelos |
| `csv_dashboards/` | Cubos BI_Mundo en CSV que alimentan el tablero |
| `Dashboard_Proyecto_Grupo1_MTIC410.pbix` / `.pdf` | Tablero de Power BI y su versión en PDF |
| `WDI/` | Datos fuente de World Development Indicators (Banco Mundial): subcarpetas `Economy/`, `People/` y `Poverty/`, y scripts SQL de la base de datos (`#4_DDL(General).sql` crea las tablas y `#4_country_DML.sql` carga la tabla de países) |

## Fuente de datos
Los datos provienen de los World Development Indicators (WDI) del Banco Mundial. La carpeta `WDI/` contiene los archivos originales por tema y los scripts SQL con los que se construyó la base de datos; a partir de ella se generaron los cubos de `csv_dashboards/` y el dataset integrado.

## Cómo ejecutarlo
Desde la carpeta raíz del repositorio:

    pip install pandas numpy scikit-learn streamlit
    python proyecto_pobreza.py
    streamlit run app_prediccion.py

## Resultados principales
- 4 grupos de países según pobreza, desigualdad e ingreso.
- Bosque aleatorio en el conjunto de prueba: MAE 5.15 pp y R² 0.82, es decir, 63.6 % menos error que predecir la mediana.
