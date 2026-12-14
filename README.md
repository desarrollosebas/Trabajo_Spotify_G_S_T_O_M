# Trabajo final — ¿Cómo me caracteriza mi música preferida?

**Asignatura:** Estadística Descriptiva y Análisis Exploratorio de Datos (3006927)  
**Institución:** Universidad Nacional de Colombia — Semestre 2026-2  
**Grupo:** Grupo 04 (`G04`)  
**Estado actual:** Cierre analítico y entregables compilados en modo offline (**55 participantes validados**, de los cuales **11 son estudiantes UNAL**, cumpliendo el tope autorizado de máximo 11; **2.292 canciones únicas retenidas** cubiertas al 100 % por las **2.301 filas auditadas** en `data/codificacion_idioma.csv`: 1.054 español, 1.016 inglés, 168 otro, 53 instrumental, 9 multilingüe y 1 desconocido).

---

## Objetivo del proyecto

Explorar y describir patrones estadísticos entre las preferencias musicales de los participantes (listas exportadas de Spotify o declaradas manualmente) y el contexto socioeconómico del hogar junto con su formación musical. Es un estudio **exploratorio y descriptivo** orientado a identificar tendencias y formular hipótesis; no establece relaciones causales.

## Preguntas de investigación

- **General:** ¿Las preferencias musicales presentan diferencias según el contexto socioeconómico del hogar y la formación musical de las personas? *(Estrato Col. F, ingreso Col. J y práctica instrumental Col. T vs. métricas musicales de `data/canciones/`)*
- **Específica 1 (E1):** ¿Qué estratos socioeconómicos presentan mayor proporción de canciones en inglés? *(Estrato de la vivienda Col. F + idioma de las canciones)*
- **Específica 2 (E2):** ¿Los géneros musicales predominantes varían según el nivel de ingreso mensual total del hogar? *(Ingreso mensual total del hogar Col. J + género predominante en Deezer)*
- **Específica 3 (E3):** ¿Existen diferencias en las preferencias musicales (idioma y género) entre quienes tocan o han tocado algún instrumento musical y quienes no? *(Práctica instrumental Col. T + idioma y género)*

*(La trazabilidad del replanteamiento metodológico realizado el 2026-12-09 sobre las columnas reales A–U del formulario y la autorización de ampliación de la muestra con máximo 11 estudiantes UNAL están documentadas en [`bitacora/decisiones.md`](bitacora/decisiones.md).)*

---

## Reproducibilidad y ejecución (100 % offline por defecto)

Todo el flujo está anclado mediante el archivo marcador `.here` en la raíz del proyecto y resuelve sus rutas con `here::here()`. **Abra siempre el proyecto desde la raíz del repositorio** (nunca usando `setwd()`).

1. **Modo offline reproducible (activo por defecto: `params: adquirir_datos: false`):**
   - No realiza peticiones HTTP a internet.
   - Reconstruye íntegramente las tablas, pruebas, gráficas y conclusiones desde las listas en `data/canciones/`, el formulario, `data/codificacion_idioma.csv` y las respuestas JSON crudas almacenadas en `data/raw/{reccobeats,deezer,musicbrainz}/`.
   ```bash
   quarto render reporte/01_trabajo_final.qmd -P adquirir_datos:false
   ```
   *(Genera el informe autónomo `reporte/01_trabajo_final.html` con `embed-resources: true`.)*

2. **Compilación del póster científico oficial (90 × 120 cm, Typst nativo en Quarto):**
   ```bash
   quarto render reporte/poster.qmd -P adquirir_datos:false
   ```
   Para exportar la vista previa PNG desde el `.typ` generado:
   ```bash
   quarto typst compile --format png --ppi 100 reporte/poster.typ reporte/figuras/poster_preview.png
   ```

3. **Modo de adquisición incremental en línea (opcional, `adquirir_datos: true`):**
   - Detecta canciones o artistas pendientes respecto a `data/raw/` (sin repetir consultas ya registradas en `data/raw/registro_consultas.csv`).
   - Consulta las APIs públicas (**ReccoBeats**, **Deezer** y **MusicBrainz**) usando `httr2` y `jsonlite`, guardando cada JSON crudo sin alteración.
   ```bash
   quarto render reporte/01_trabajo_final.qmd -P adquirir_datos:true
   ```

---

## Dependencias de R y Typst

- **Quarto ≥ 1.4:** incluye **Typst** de forma nativa (`quarto typst`) para compilar `reporte/poster.qmd` a PDF (`90 × 120 cm`) sin necesidad de instalar una distribución pesada de LaTeX.
- **Paquetes de R requeridos:** `here`, `readr`, `readxl`, `dplyr`, `stringr`, `purrr`, `ggplot2`, `jsonlite`, `knitr`, `scales`, `nlme`, `tidyr`.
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

## Mapa de carpetas y archivos del proyecto

```text
Trabajo_final_Spotify_G_S_T_O/
├── .here                                   # Marcador de raíz para rutas reproducibles con here::here()
├── .gitignore                              # Excluye consentimientos locales, temporales, HTML locales y caché
├── README.md                               # Guía de reproducibilidad, dependencias y mapa del proyecto
├── bitacora/
│   ├── bitacora.csv                        # Registro cronológico de actividades, responsables e hitos (CSV 7 cols.)
│   └── decisiones.md                       # Decisiones metodológicas, calidad de datos y reglas de APIs
├── consentimientos/                        # Consentimientos informados en PDF (solo local; excluidos de Git)
├── data/
│   ├── EDAED - Respuestas del estudio musical - Respuestas de formulario 1.csv  # Respuestas anonimizadas (A–U)
│   ├── codificacion_idioma.csv             # Codificación lingüística manual auditada (2.301 filas; 100 % cobertura)
│   ├── canciones/                          # Listas musicales anonimizadas (G04-P01 a G04-P55 en .csv/.txt)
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
    ├── poster.typ                          # Fuente Typst generada al compilar poster.qmd
    ├── poster.pdf                          # Póster científico oficial compilado en PDF (1 pág., 90 × 120 cm)
    ├── figuras/                            # Figuras exportadas en PNG (300 dpi) y vista previa del póster
    └── 01_trabajo_final.html               # Entregable HTML autónomo (generado localmente al ejecutar quarto render)
```

---

## Uso de herramientas de inteligencia artificial

- **Herramientas y tareas apoyadas:** durante el desarrollo usamos asistentes de IA (Gemini, Claude y Antigravity en Positron) para apoyar la escritura y depuración de código en R (`httr2`, `jsonlite`, `dplyr`, `ggplot2`), organizar la revisión de títulos/artistas en `data/codificacion_idioma.csv`, dar formato en Typst al póster de `90 × 120 cm` y revisar que no quedaran errores de código o cifras desincronizadas.
- **Verificación del grupo:** las respuestas del formulario y las 55 listas musicales son reales y recolectadas por los integrantes; revisamos manualmente la codificación de idiomas, las decisiones de limpieza y la coincidencia de los resultados entre el informe y el póster tras compilar todo sin conexión a internet.
