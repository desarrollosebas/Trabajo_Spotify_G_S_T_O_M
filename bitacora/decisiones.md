# Decisiones metodológicas y notas de depuración — Grupo 04

**Estado al 2026-12-14:** Muestra cerrada en **55 participantes válidos** (`G04-P01` a `G04-P55`), con **11 estudiantes de la Universidad Nacional** y 44 externos (cumpliendo el tope de 11 autorizado por el profesor al ampliar la muestra). Tanto `reporte/01_trabajo_final.qmd` como `reporte/poster.qmd` (`90 × 120 cm`) compilan sin conexión a internet a partir de los JSON guardados en `data/raw/`.

## 1. Ajuste de las preguntas de investigación (2026-12-09)
- Antes de revisar la exportación definitiva del formulario, las preguntas iniciales mencionaban contexto familiar, tipo de familia y frecuencia con que los padres escuchan música.
- Al revisar las columnas reales del formulario aplicado (`EDAED - Respuestas del estudio musical`, columnas A–U), vimos que esas variables familiares no hacían parte del cuestionario, mientras que sí se midieron **estrato de la vivienda (Col. F)**, **ingreso mensual del hogar (Col. J)** y **práctica de algún instrumento musical (Col. T)**.
- Por coherencia con los datos recolectados, el 9 de diciembre dejamos intacta **E1** (estrato y proporción de inglés) y ajustamos la **Pregunta General**, **E2** (ingreso del hogar y género predominante) y **E3** (práctica instrumental frente a idioma y género). Las listas musicales se recogieron en archivos individuales dentro de `data/canciones/` porque las columnas Q–S del formulario venían vacías.

## 2. Limpieza del formulario y de las listas musicales
- **Consentimiento y duplicados en encuesta:** Solo entran registros con respuesta afirmativa en la Columna B (`Sí, acepto participar`). Cuando un mismo código envió el formulario dos veces (`G04-P01`, `G04-P28`, `G04-P30`, `G04-P31`), se conservó el envío más reciente según marca temporal. Las respuestas `"Prefiero no responder"` se tratan como `NA` sin imputar valores.
- **Orden y recorte de listas (`data/canciones/`):**
  - En exportaciones de Spotify (`Exportify`), se ordena por fecha de guardado descendente para tomar las **50 canciones más recientes** (corrige casos como `G04-P01.csv`, que venía ordenado de la más antigua a la más reciente). Si una persona tiene entre 30 y 49 guardadas (como `G04-P06.csv` con 49), se toman todas.
  - `G04-P08` venía originalmente en Excel sin encabezados y con mezcla de fechas seriales y años; se estandarizó en `G04-P08.csv` conservando sus 50 canciones, y el lector de R mantiene soporte para ambos formatos.
  - En listas declaradas (`.txt` y `G04-P07.csv`), se respeta el orden entregado por el participante y se descartan filas vacías o duplicadas dentro de la misma persona. En `G04-P03.txt` (38 canciones declaradas) se conservan sus canciones válidas y, para comparar diversidad sin sesgo por tamaño de lista, se aplica **rarefacción sin reemplazo a $k = 30$ canciones** ($B = 200$ repeticiones, semilla `3006927`).
  - Se detectaron 14 listas de Spotify armadas en menos de 2 horas ("listas en ráfaga"); no se excluyen, pero se comparan aparte frente a las listas orgánicas de Spotify y las declaradas.

## 3. Consulta de APIs (`httr2` + `jsonlite`) y valores faltantes
- **Spotify / Exportify:** Debido a las restricciones de Spotify Web API sobre `audio-features` (noviembre de 2024) y modo desarrollo (febrero de 2026), los archivos de Exportify se usan para recuperar IDs de canción, fechas de guardado, duración, contenido explícito, popularidad e ISRC sin depender de credenciales privadas.
- **ReccoBeats:** Devuelve los 9 rasgos acústicos (`acousticness`, `danceability`, `energy`, `instrumentalness`, `liveness`, `loudness`, `speechiness`, `tempo`, `valence`) consultando por lotes de Spotify ID o ISRC. No equivale a los valores internos de Spotify; el 22,6 % de pistas únicas no encontradas en ReccoBeats se mantiene como `NA`.
- **Deezer:** Sin llave de API; mediante `/track/isrc:{ISRC}`, `/search` (validando similitud de título y artista para canciones declaradas) y `/album/{id}` aporta ranking (`dz_rank`), BPM (`0` tratado como `NA`), fecha, explícito, ISRC puente y género principal del álbum. El género predominante de cada persona se define como la moda de `dz_genero_principal` en su lista.
- **MusicBrainz:** Consultado con `User-Agent` explícito y pausas $\ge 1,3\text{ s}$ por solicitud para obtener país o área del artista principal.

## 4. Clasificación manual de idioma
- No se dedujo el idioma por país ni nacionalidad del artista. Se revisaron manualmente las **2.301 filas** de `data/codificacion_idioma.csv` (cubriendo el 100 % de las **2.292 canciones únicas retenidas**).
- El 14 de diciembre Juan Sebastián Raigosa Gil verificó que un commit intermedio había sobreescrito varias etiquetas con valores erróneos y restauró la versión revisada del equipo (`1f45f2b`): **1.054 en español**, **1.016 en inglés**, **168 en otro idioma** (incluyendo K-Pop con frases cortas en inglés), **53 instrumentales**, **9 multilingües** y **1 desconocida**.
- Para cada participante, la proporción de canciones en inglés (`prop_ingles`) se calcula únicamente sobre sus canciones con idioma verbal clasificado (`ingles`, `espanol`, `otro`), dejando fuera del denominador las instrumentales, multilingües y desconocidas.

## 5. Cierre del análisis, limpieza y póster final (2026-12-14)
- Todo cruce socioeconómico se realizó a **nivel persona** ($n = 55$) con métodos descriptivos y no paramétricos (Spearman, Kruskal-Wallis, Mann-Whitney / Wilcoxon y $V$ de Cramér descriptiva cuando hay celdas esperadas $< 5$), complementados con **ICC + Spearman-Brown sobre los 9 rasgos de audio** y **PCA estandarizado + agrupamiento jerárquico de Ward**.
- Se eliminaron archivos temporales, respaldos repetidos y secciones duplicadas entre `01_trabajo_final.qmd`, `_graficas.qmd` y `_analisis_resultados.qmd`.
- Se unificó la estética visual oscura inspirada en Spotify (`#121212`, `#181818`, `#1DB954`) tanto en el informe HTML como en el póster único vertical de **90 × 120 cm** (`reporte/poster.qmd` → `reporte/poster.pdf`), integrando el escudo de la UNAL (`reporte/figuras/escudo_unal.png`), un código de color fijo por género musical (Pop `#FF4FA3`, Rock `#000000`, Rap/Hip Hop `#FFC300`, Latino `#FF7A00`, Alternativo `#9D4EDD`, Música Asiática `#00C2C7`, Otros `#8C8C8C`) y el caso concreto atípico **`G04-P29`**.
