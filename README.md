# Análisis de la pobreza mundial — MTIC410

Proyecto final del curso **MTIC410 Análisis de Información (2026)**. Analiza la relación entre pobreza, desigualdad y desarrollo económico con datos públicos del Banco Mundial (cubos BI_Mundo), agrupa países con k-medias y predice la tasa de pobreza con un bosque aleatorio.

## Contenido
| Ruta | Descripción |
|------|-------------|
| `codigo/proyecto_pobreza.py` | Preparación de datos, clustering, entrenamiento y evaluación de modelos |
| `codigo/app_prediccion.py` | App en Streamlit para predecir la pobreza con datos nuevos |
| `codigo/resultados/` | Grupos de países, predicciones y métricas de los modelos |
| `datos/` | Cubos BI_Mundo en CSV |
| `BI_Mundo.pbix` | Tablero de Power BI |
| `Informe_Tecnico_Final.docx` | Informe técnico final |

## Cómo ejecutarlo
pip install pandas numpy scikit-learn streamlit
python codigo/proyecto_pobreza.py
streamlit run codigo/app_prediccion.py

## Resultados principales
- 4 grupos de países según pobreza, desigualdad e ingreso.
- Bosque aleatorio en el conjunto de prueba: MAE 5.15 pp y R² 0.82, es decir, 63.6 % menos error que predecir la mediana.
