"""Proyecto MTIC410 - Análisis multidimensional de la pobreza.
Script reproducible: desde el dataset integrado hasta los resultados de
preparación, relaciones, agrupación y predicción (Python 3, pandas, SciPy, scikit-learn).
Uso: python proyecto_pobreza.py dataset_integrado_preliminar.csv
"""
import sys
import numpy as np
import pandas as pd
from scipy import stats
from sklearn.cluster import KMeans
from sklearn.dummy import DummyRegressor
from sklearn.ensemble import RandomForestRegressor
from sklearn.impute import SimpleImputer
from sklearn.linear_model import LinearRegression
from sklearn.metrics import (mean_absolute_error, mean_squared_error,
                             r2_score, silhouette_score)
from sklearn.model_selection import GroupKFold, GroupShuffleSplit, cross_val_score
from sklearn.neighbors import KNeighborsRegressor
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.svm import SVR
from sklearn.tree import DecisionTreeRegressor
 
SEMILLA = 42
ruta = sys.argv[1] if len(sys.argv) > 1 else "dataset_integrado_preliminar.csv"
 
# ---------------------------------------------------------------- 1. Carga
d = pd.read_csv(ruta)
print("Dimensiones:", d.shape, "| países:", d.country_code.nunique(),
      "| periodo:", d.year.min(), "-", d.year.max())
assert not d.duplicated(["country_code", "year"]).any()
 
# ---------------------------------------------------------------- 2. Limpieza
faltantes = d.isna().mean().mul(100).round(2)
print("\n% faltantes por variable:\n", faltantes)
# Variables con más de 50 % de faltantes se excluyen del análisis principal
excluir = faltantes[faltantes > 50].index.tolist()
print("Excluidas:", excluir)
 
# Atípicos por IQR (se conservan; solo se reportan)
def atipicos_iqr(s):
    q1, q3 = s.quantile([.25, .75]); iqr = q3 - q1
    return ((s < q1 - 1.5 * iqr) | (s > q3 + 1.5 * iqr)).sum()
 
# ---------------------------------------------------------------- 3. Transformación
d["log10_gdp_per_capita"] = np.log10(d.gdp_per_capita_current_usd)
d["log10_population"] = np.log10(d.population)
d["income_group_code"] = d.income_group.map({
    "Low income": 1, "Lower middle income": 2,
    "Upper middle income": 3, "High income": 4})
regiones = {"East Asia & Pacific": "east_asia_pacific",
            "Europe & Central Asia": "europe_central_asia",
            "Latin America & Caribbean": "latin_america_caribbean",
            "Middle East & North Africa": "middle_east_north_africa",
            "South Asia": "south_asia"}          # referencia: Sub-Saharan Africa
for r, n in regiones.items():
    d["region_" + n] = (d.region == r).astype(int)
d["growth_category"] = np.where(d.gdp_growth < 0, "Contracción",
                         np.where(d.gdp_growth > 0, "Expansión", None))
print("\nAsimetría PIB pc:", round(d.gdp_per_capita_current_usd.skew(), 4),
      "->", round(d.log10_gdp_per_capita.skew(), 4))
 
# ---------------------------------------------------------------- 4. Descripción
num = ["poverty_rate", "gini_index", "gdp_growth", "tertiary_enrollment",
       "school_enrollment_parity", "gdp_per_capita_current_usd"]
desc = d[num].agg(["count", "mean", "median", "std", "min", "max", "skew", "kurt"]).T
print("\nEstadística descriptiva:\n", desc.round(3))
 
# ---------------------------------------------------------------- 5. Relaciones
desc_rel = ["gini_index", "log10_gdp_per_capita", "tertiary_enrollment",
            "school_enrollment_parity", "gdp_growth", "log10_population"]
pais = d.groupby("country_code")[desc_rel + ["poverty_rate"]].mean()
print("\nSpearman con la pobreza (país-año | promedio por país):")
for v in desc_rel:
    a = d[[v, "poverty_rate"]].dropna(); b = pais[[v, "poverty_rate"]].dropna()
    r1, p1 = stats.spearmanr(a[v], a.poverty_rate)
    r2, p2 = stats.spearmanr(b[v], b.poverty_rate)
    print(f"  {v:28s} rho={r1:+.3f} p={p1:.3g} | rho_pais={r2:+.3f} p={p2:.3g}")
for cat in ["region", "income_group"]:
    grupos = [g.poverty_rate.values for _, g in d.dropna(subset=[cat]).groupby(cat)]
    print(f"Kruskal-Wallis {cat}:", stats.kruskal(*grupos))
terciles = pd.qcut(d.poverty_rate, 3, labels=["Baja", "Media", "Alta"])
for cat in ["income_group", "region", "growth_category"]:
    tab = pd.crosstab(d[cat], terciles)
    chi2, p, gl, _ = stats.chi2_contingency(tab)
    v = np.sqrt(chi2 / (tab.values.sum() * (min(tab.shape) - 1)))
    print(f"Chi-cuadrado {cat}: chi2={chi2:.2f} gl={gl} p={p:.3g} V={v:.3f}")
 
# ---------------------------------------------------------------- 6. Agrupación
var_g = ["gini_index", "gdp_growth", "tertiary_enrollment",
         "school_enrollment_parity", "log10_gdp_per_capita"]
perf = d.groupby(["country_code", "country_name", "region"], as_index=False)[
    var_g + ["poverty_rate", "electricity_access_pct"]].mean()
for c in var_g:   # imputación con la mediana de la región
    perf[c] = perf[c].fillna(perf.groupby("region")[c].transform("median"))
Z = StandardScaler().fit_transform(perf[var_g])
for k in range(2, 9):
    km = KMeans(n_clusters=k, n_init=50, random_state=SEMILLA).fit(Z)
    print(f"k={k} SSE={km.inertia_:.1f} silueta={silhouette_score(Z, km.labels_):.3f}")
perf["grupo"] = KMeans(n_clusters=4, n_init=50, random_state=SEMILLA).fit_predict(Z)
print(perf.groupby("grupo").agg(paises=("country_code", "size"),
      gini=("gini_index", "mean"), pobreza_mediana=("poverty_rate", "median"),
      electricidad=("electricity_access_pct", "mean")).round(1))
print("KW pobreza entre grupos:",
      stats.kruskal(*[g.poverty_rate for _, g in perf.groupby("grupo")]))
 
# ---------------------------------------------------------------- 7. Predicción
X_cols = ["gini_index", "gdp_growth", "tertiary_enrollment",
          "school_enrollment_parity", "log10_gdp_per_capita", "log10_population",
          "income_group_code"] + ["region_" + n for n in regiones.values()]
X, y, g = d[X_cols], d.poverty_rate, d.country_code
tr, te = next(GroupShuffleSplit(n_splits=1, test_size=0.2,
                                random_state=SEMILLA).split(X, y, g))
assert set(g.iloc[tr]).isdisjoint(set(g.iloc[te]))
print(f"\nEntrenamiento: {len(tr)} obs / {g.iloc[tr].nunique()} países; "
      f"prueba: {len(te)} obs / {g.iloc[te].nunique()} países")
 
def pipe(m):
    return Pipeline([("imp", SimpleImputer(strategy="median")),
                     ("esc", StandardScaler()), ("modelo", m)])
 
modelos = {
    "Línea base (media)": DummyRegressor(strategy="mean"),
    "Línea base (mediana)": DummyRegressor(strategy="median"),
    "Regresión lineal": LinearRegression(),
    "k vecinos (k=15)": KNeighborsRegressor(n_neighbors=15, weights="distance"),
    "Árbol de regresión": DecisionTreeRegressor(max_depth=8, min_samples_leaf=20,
                                                random_state=SEMILLA),
    "Bosque aleatorio": RandomForestRegressor(n_estimators=300, max_depth=10,
                         min_samples_leaf=5, max_features=0.5, random_state=SEMILLA),
    "SVR (RBF)": SVR(C=30, epsilon=1, gamma=0.05),
}
res = []
for nombre, m in modelos.items():
    p = pipe(m)
    cv = -cross_val_score(p, X.iloc[tr], y.iloc[tr], groups=g.iloc[tr],
                          cv=GroupKFold(5), scoring="neg_root_mean_squared_error")
    p.fit(X.iloc[tr], y.iloc[tr]); pred = p.predict(X.iloc[te]); obs = y.iloc[te]
    alta_o, alta_p = obs > 25.2, pred > 25.2
    res.append({"modelo": nombre, "RMSE_VC": cv.mean(),
                "RMSE_prueba": np.sqrt(mean_squared_error(obs, pred)),
                "MAE_prueba": mean_absolute_error(obs, pred),
                "R2_prueba": r2_score(obs, pred), "sesgo": (obs - pred).mean(),
                "sensibilidad": (alta_o & alta_p).sum() / alta_o.sum(),
                "especificidad": (~alta_o & ~alta_p).sum() / (~alta_o).sum()})
res = pd.DataFrame(res).set_index("modelo")
mae_med = res.loc["Línea base (mediana)", "MAE_prueba"]
res["reduccion_MAE_vs_mediana_%"] = 100 * (mae_med - res.MAE_prueba) / mae_med
print(res.round(3))
 
# ---------------------------------------------------------------- 8. Modelo elegido y salidas para el despliegue
import os
os.makedirs("resultados", exist_ok=True)
rf = pipe(modelos["Bosque aleatorio"]).fit(X.iloc[tr], y.iloc[tr])
d["conjunto"] = "entrenamiento"; d.loc[d.index[te], "conjunto"] = "prueba"
d["pobreza_predicha_eval"] = rf.predict(X)           # modelo de la evaluación (solo entrenamiento)
pt = d.iloc[te]
err = (pt.assign(e=pt.poverty_rate - pt.pobreza_predicha_eval)
         .groupby("region").e.agg(n="size", RMSE=lambda e: np.sqrt((e**2).mean()),
                                  MAE=lambda e: e.abs().mean(), sesgo="mean"))
print("\nError del bosque aleatorio por región (prueba):\n", err.round(2))
 
# Nombres de los grupos según su perfil (k-medias, k = 4)
c = perf.groupby("grupo")[["log10_gdp_per_capita", "gini_index"]].mean()
g1, g4 = c.log10_gdp_per_capita.idxmax(), c.log10_gdp_per_capita.idxmin()
resto = c.drop([g1, g4]); g2 = resto.gini_index.idxmax(); g3 = resto.gini_index.idxmin()
nombres = {g1: "G1. Mayor ingreso y baja desigualdad", g2: "G2. Ingreso medio con alta desigualdad",
           g3: "G3. Ingreso medio-bajo en expansión", g4: "G4. Ingreso bajo con brecha educativa"}
perf["grupo_nombre"] = perf.grupo.map(nombres)
perf.to_csv("resultados/grupos_paises.csv", index=False)
 
# Modelo de despliegue: mismo bosque aleatorio reentrenado con todas las observaciones
rf_final = pipe(modelos["Bosque aleatorio"]).fit(X, y)
d["pobreza_predicha_final"] = rf_final.predict(X)
d.merge(perf[["country_code", "grupo_nombre"]], on="country_code", how="left")[
    ["country_code", "country_name", "region", "income_group", "year", "poverty_rate",
     "pobreza_predicha_eval", "pobreza_predicha_final", "conjunto", "grupo_nombre"]
].to_csv("resultados/predicciones.csv", index=False)
res.round(4).to_csv("resultados/metricas_modelos.csv")
print("Archivos generados en ./resultados")
 

