# Trabajo final — ¿Cómo me caracteriza mi música preferida?

**Asignatura:** Estadística Descriptiva y Análisis Exploratorio de Datos (3006927)  
**Institución:** Universidad Nacional de Colombia — Semestre 2026-2  
**Grupo:** Grupo 04 (`G04`)  
**Estado actual:** Cierre analítico y entregables compilados en modo offline (**55 participantes validados**, **2.435 registros canción–persona**, **2.292 canciones únicas retenidas**, **1.164 artistas principales** y **100 % de cobertura en `data/codificacion_idioma.csv`**).

---

## Objetivo del proyecto

Explorar y describir patrones estadísticos entre las preferencias musicales de los participantes (listas exportadas de Spotify o declaradas manualmente) y el contexto socioeconómico del hogar junto con su formación musical. Es un estudio **exploratorio y descriptivo** orientado a identificar tendencias y formular hipótesis; no establece relaciones causales.

## Preguntas de investigación

- **General:** ¿Las preferencias musicales presentan diferencias según el contexto socioeconómico del hogar y la formación musical de las personas? *(Estrato Col. F, ingreso Col. J y práctica instrumental Col. T vs. métricas musicales de `data/canciones/`)*
- **Específica 1 (E1):** ¿Qué estratos socioeconómicos presentan mayor proporción de canciones en inglés? *(Estrato de la vivienda Col. F + idioma de las canciones)*
- **Específica 2 (E2):** ¿Los géneros musicales predominantes varían según el nivel de ingreso mensual total del hogar? *(Ingreso mensual total del hogar Col. J + género predominante en Deezer)*
- **Específica 3 (E3):** ¿Existen diferencias en las preferencias musicales (idioma y género) entre quienes tocan o han tocado algún instrumento musical y quienes no? *(Práctica instrumental Col. T + idioma y género)*

*(La trazabilidad del replanteamiento metodológico realizado el 2026-12-09 sobre las columnas reales A–U del formulario está documentada en [`bitacora/decisiones.md`](bitacora/decisiones.md).)*

---

## Reproducibilidad y ejecución (100 % offline por defecto)

Todo el flujo está anclado mediante el archivo marcador `.here` en la raíz del repositorio y resuelve sus rutas con `here::here()`. **Abra siempre el proyecto desde la raíz del repositorio** (nunca usando `setwd()`).

1. **Modo offline reproducible (activo por defecto: `params: adquirir_datos: false`):**
   - No realiza peticiones HTTP a internet.
   - Reconstruye íntegramente las tablas, pruebas, gráficas y conclusiones desde las listas en `data/canciones/`, el formulario, `data/codificacion_idioma.csv` y las respuestas JSON crudas almacenadas en `data/raw/{reccobeats,deezer,musicbrainz}/`.
   ```bash
   quarto render reporte/01_trabajo_final.qmd
   ```
   *(Genera el informe autónomo `reporte/01_trabajo_final.html` con `embed-resources: true`.)*

2. **Compilación de los pósteres científicos (Typst nativo en Quarto):**
   ```bash
   quarto render reporte/poster.qmd
   quarto render reporte/poster_horizontal.qmd
   ```
   Para exportar vistas previas PNG de alta resolución a partir de los `.typ` generados:
   ```bash
   quarto typst compile reporte/poster.typ reporte/figuras/poster_vertical_preview.png --format png --ppi 144
   quarto typst compile reporte/poster_horizontal.typ reporte/figuras/poster_horizontal_preview.png --format png --ppi 144
   ```

3. **Modo de adquisición incremental en línea (opcional, `adquirir_datos: true`):**
   - Detecta canciones o artistas pendientes respecto a `data/raw/` (sin repetir consultas ya registradas en `data/raw/registro_consultas.csv`).
   - Consulta las APIs públicas (**ReccoBeats**, **Deezer** y **MusicBrainz**) usando `httr2` y `jsonlite`, guardando cada JSON crudo sin alteración.
   ```bash
   quarto render reporte/01_trabajo_final.qmd -P adquirir_datos:true
   ```

---

## Dependencias de R y Typst

- **Quarto ≥ 1.4:** incluye **Typst** de forma nativa (`quarto typst`) para compilar `reporte/poster.qmd` y `reporte/poster_horizontal.qmd` a PDF sin necesidad de instalar una distribución pesada de LaTeX.
- **Paquetes de R requeridos:** `here`, `readr`, `readxl`, `dplyr`, `stringr`, `purrr`, `ggplot2`, `jsonlite`, `knitr`, `scales`, `nlme`, `tidyr` *(utilizado en el submódulo incluido `reporte/_analisis_resultados.qmd`)*.
- **Paquetes opcionales según el modo de ejecución:**
  - `httr2`: solo si se ejecuta con `-P adquirir_datos:true`.

Instalación rápida en R:
```r
install.packages(c(
  "here", "readr", "readxl", "dplyr", "stringr", "purrr",
  "ggplot2", "jsonlite", "knitr", "scales", "nlme", "tidyr", "httr2"
))
```

---

## Mapa de carpetas y archivos del repositorio

```text
Trabajo_Spotify_G_S_T_O_M/
├── .here                                   # Marcador de raíz para rutas reproducibles con here::here()
├── .gitignore                              # Excluye consentimientos locales, temporales, HTML locales y caché
├── README.md                               # Guía de reproducibilidad, dependencias y mapa del repositorio
├── PENDIENTES.MD                           # Checklist de cierre y control de calidad del Grupo 04
├── bitacora/
│   ├── bitacora.csv                        # Registro cronológico de actividades, responsables e hitos
│   └── decisiones.md                       # Decisiones metodológicas, calidad de datos y reglas de APIs
├── consentimientos/                        # Consentimientos informados (solo local; excluidos de Git salvo .gitkeep)
├── data/
│   ├── EDAED - Respuestas del estudio musical - Respuestas de formulario 1.csv  # Respuestas anonimizadas (A–U)
│   ├── codificacion_idioma.csv             # Codificación lingüística manual (2.301 filas; 100 % cobertura)
│   ├── canciones/                          # Listas musicales anonimizadas (G04-P01 a G04-P55 en .csv/.txt/.xlsx)
│   └── raw/                                # Respuestas JSON crudas sin editar de APIs externas
│       ├── deezer/                         # Búsquedas, pistas (/track), ISRC y géneros (/album)
│       ├── musicbrainz/                    # País, área y etiquetas por artista principal
│       ├── reccobeats/                     # Atributos de audio (/audio-features y /track)
│       └── registro_consultas.csv          # Bitácora incremental de consultas API
└── reporte/
    ├── 01_trabajo_final.qmd                # Documento Quarto principal (importación, auditoría, análisis e includes)
    ├── _graficas.qmd                       # Submódulo incluido con gráficas complementarias E1, E2 y E3
    ├── _analisis_resultados.qmd            # Submódulo incluido con análisis descriptivo y pruebas no paramétricas
    ├── poster.qmd                          # Código fuente del póster científico vertical (90 × 120 cm, Typst)
    ├── poster_horizontal.qmd               # Código fuente del póster científico horizontal (120 × 90 cm, Typst)
    ├── poster.pdf                          # Póster vertical compilado en PDF
    ├── poster_vertical.pdf                 # Copia entregable del póster vertical en PDF
    ├── poster_horizontal.pdf               # Póster horizontal compilado en PDF
    ├── figuras/                            # Figuras exportadas en PNG (300 dpi) y vistas previas de pósteres
    └── 01_trabajo_final.html               # Entregable HTML autónomo (generado localmente al ejecutar quarto render)
```

---

## Declaración de uso de herramientas de IA

- **Herramientas empleadas (Grupo 04):** el grupo usó asistentes de modelos de lenguaje (Gemini, Claude y Antigravity en el IDE) como apoyo para estructurar y depurar el código reproducible en R (`httr2`, `jsonlite`, `dplyr`, `ggplot2`), completar la clasificación lingüística por título y artista (`data/codificacion_idioma.csv`, sin reglas frágiles por país), incorporar los gráficos de idioma, actualizar el análisis descriptivo, maquetar en Typst los pósteres vertical y horizontal y auditar la consistencia numérica. El grupo verificó manualmente las métricas y los resultados reproducidos.
- **Límites éticos y verificación:** no se generaron datos sintéticos ni se alteraron los archivos crudos de las APIs o del formulario; todas las cifras y pruebas fueron validadas tras la ejecución reproducible en R.
