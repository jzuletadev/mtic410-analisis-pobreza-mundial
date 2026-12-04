"""Aplicación predictora de la tasa de pobreza (Streamlit).
Ejecutar: pip install streamlit scikit-learn pandas
          streamlit run app_prediccion.py
Requiere dataset_integrado_preliminar.csv en la misma carpeta."""
import numpy as np, pandas as pd, streamlit as st
from sklearn.ensemble import RandomForestRegressor
from sklearn.impute import SimpleImputer
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler
 
REGIONES = {"East Asia & Pacific": "east_asia_pacific", "Europe & Central Asia": "europe_central_asia",
            "Latin America & Caribbean": "latin_america_caribbean",
            "Middle East & North Africa": "middle_east_north_africa", "South Asia": "south_asia",
            "Sub-Saharan Africa": None}
INGRESO = {"Low income": 1, "Lower middle income": 2, "Upper middle income": 3, "High income": 4}
COLS = ["gini_index", "gdp_growth", "tertiary_enrollment", "school_enrollment_parity",
        "log10_gdp_per_capita", "log10_population", "income_group_code"] + \
       ["region_" + v for v in REGIONES.values() if v]
 
def preparar(df):
    df = df.copy()
    df["log10_gdp_per_capita"] = np.log10(df.gdp_per_capita_current_usd)
    df["log10_population"] = np.log10(df.population)
    df["income_group_code"] = df.income_group.map(INGRESO)
    for r, n in REGIONES.items():
        if n: df["region_" + n] = (df.region == r).astype(int)
    return df
 
@st.cache_resource
def entrenar():
    d = preparar(pd.read_csv("dataset_integrado_preliminar.csv"))
    m = Pipeline([("imp", SimpleImputer(strategy="median")), ("esc", StandardScaler()),
                  ("rf", RandomForestRegressor(n_estimators=300, max_depth=10, min_samples_leaf=5,
                                               max_features=0.5, random_state=42))])
    return m.fit(d[COLS], d.poverty_rate)
 
st.title("Estimación de la tasa de pobreza nacional")
st.caption("Bosque aleatorio entrenado con 1,024 observaciones país-año (2000-2023). "
           "Error típico en países nuevos: MAE ≈ 5 puntos porcentuales. Resultado orientativo, no causal.")
c1, c2 = st.columns(2)
region = c1.selectbox("Región", list(REGIONES))
ingreso = c1.selectbox("Grupo de ingreso", list(INGRESO), index=1)
pib_pc = c1.number_input("PIB per cápita (USD corrientes)", 100.0, 200000.0, 4000.0, step=100.0)
poblacion = c1.number_input("Población", 10000.0, 2e9, 1e7, step=1e5)
gini = c2.number_input("Índice de Gini", 20.0, 70.0, 45.0)
crec = c2.number_input("Crecimiento del PIB (%)", -20.0, 30.0, 3.0)
matric = c2.number_input("Matriculación en educación superior (%)", 0.0, 160.0, 25.0)
paridad = c2.number_input("Índice de paridad escolar", 0.5, 1.2, 1.0)
if st.button("Estimar"):
    fila = preparar(pd.DataFrame([{"region": region, "income_group": ingreso,
        "gdp_per_capita_current_usd": pib_pc, "population": poblacion, "gini_index": gini,
        "gdp_growth": crec, "tertiary_enrollment": matric, "school_enrollment_parity": paridad}]))
    p = float(entrenar().predict(fila[COLS])[0])
    st.metric("Tasa de pobreza estimada", f"{p:.1f} %")
    st.write(f"Rango orientativo (± MAE de prueba 5.15 pp): {max(p-5.15,0):.1f} % a {p+5.15:.1f} %")
    if p > 25.2:
        st.warning("Pobreza alta (tercil superior > 25.2 %): país candidato a priorización.")
 

