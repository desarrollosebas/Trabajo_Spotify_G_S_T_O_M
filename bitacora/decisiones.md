# Registro de decisiones metodológicas y hallazgos técnicos (Grupo 04)

> **Estado actual:** Fase de recolección abierta. Todo análisis numérico actual debe rotularse como **PRELIMINAR** hasta completar la muestra y adjuntar la base socioeconómica (`data/cuestionario.xlsx`).

## 1. Registro y trazabilidad de preguntas de investigación
- Las cuatro preguntas originales (general + específicas 1, 2 y 3) se conservan **intactas** sin modificaciones unilaterales.
- **Pendiente de verificación por el grupo:** confirmar con la fecha real del envío del formulario Google Forms / acta del grupo la fecha exacta de registro previo de las preguntas antes de iniciar la recolección.

## 2. Hallazgos en listas musicales (`data/canciones/`)
1. **`G04-P01.csv` (84 canciones, Exportify en español):** Ordenada de forma **ascendente** por `Añadido en` (2023-06-09 a 2026-11-11). Para tomar las 50 más recientes no se debe usar `head(50)`, sino ordenar descendentemente por fecha o conservar las filas 35–84. Contiene un ISRC repetido dentro del bloque reciente (`Sexy Bitch` con dos URIs distintos de Spotify, mismo ISRC `FRZID0900500`) y dos versiones de `Free` con distinto ISRC.
2. **`G04-P02.txt` (30 canciones, declarada):** Lista numerada separada por tabuladores; requiere búsqueda externa (p. ej. Deezer `/search` -> `/track/{id}` -> ISRC -> ReccoBeats) para obtener métricas de catálogo/audio.
3. **`G04-P03.txt` (38 canciones, declarada):** Excede el tope operativo de 30 canciones para listas declaradas (filas 31–38 adicionales). Se identifican además un guion interno en el nombre de artista en la fila 5 (`Lorraine-dietrich`) y una posible errata en la fila 33 (`Talj to me-zach templar`). **Decisión pendiente del grupo:** conservar las 30 primeras vs. analizar el efecto de incluir 38.
4. **`G04-P04.csv` y `G04-P09.csv` (50 canciones c/u):** Añadidas en intervalos cortos la noche del 2026-12-05 (81 min y 8 min), probablemente listas armadas para exportar sus 50 favoritas. Se conserva marca de verificación de orden real.
5. **`G04-P06.csv` (49 canciones):** Orden descendente; bajo la regla de 30–49 canciones se conservan las 49 completas.
6. **`G04-P07.csv` (30 canciones, declarada desde 4 capturas):** Incluye observaciones útiles (`posible_duplicado` en `Sexo Nama`, duraciones faltantes en 2 filas, enlaces explícitos de Spotify en 2 filas).
7. **`G04-P08.xlsx` (50 canciones, Exportify sin fila de encabezados):** Se debe leer con `col_names = FALSE` para no perder la primera canción (`Aston Martin Music`). La columna 9 (`Fecha de lanzamiento`) tiene mezcla de seriales numéricos de Excel (`40179..46346`) y un año de 4 dígitos (`2012`, `Swimming Pools`). El código distingue ambos casos para no convertir `2012` en fecha de 1905.
8. **`G04-P10.csv` (380 canciones) y `G04-P12.csv` (71 canciones):** Ordenadas descendentemente por `Added At`; se conservan las 50 más recientes. En `G04-P12.csv`, `Dopamine` de Milo Sutton aparece dos veces en el bloque de 50 (filas 31 y 34, distinto URI, mismo ISRC `GX5MY2649313`).

## 3. Estrategia verificada de APIs (`httr2` + `jsonlite`)
- **Spotify Web API:** Cambios de noviembre de 2024 restringieron `/v1/audio-features` para apps nuevas y cambios de febrero de 2026 limitan apps en modo desarrollo. Como los archivos Exportify ya traen URI de canción, duración, popularidad, explícito, ISRC y fecha de lanzamiento, **no es necesario depender de OAuth de Spotify**.
- **ReccoBeats (`https://api.reccobeats.com/v1/`):** Consultado en vivo el 2026-12-07. Acepta lotes de IDs de Spotify **y también ISRCs** en `/audio-features?ids=...` y `/track?ids=...`. Devuelve 11 atributos (`acousticness`, `danceability`, `energy`, `instrumentalness`, `key`, `liveness`, `loudness`, `mode`, `speechiness`, `tempo`, `valence`).
- **Deezer (`https://api.deezer.com/`):** Consultado en vivo el 2026-12-07. Sin llave API. `/track/isrc:{ISRC}` y `/search` -> `/track/{id}` aportan `rank`, `bpm` (filtrando `bpm == 0` como `NA`), `explicit_lyrics`, `duration`, `release_date` y `isrc` (puente clave para canciones declaradas hacia ReccoBeats). `/album/{album_id}` aporta etiquetas de género estructuradas incluso para música urbana colombiana donde MusicBrainz tuvo menor cobertura por ISRC.
- **MusicBrainz (`https://musicbrainz.org/ws/2/`):** Consultado en vivo el 2026-12-07. Sin llave API, exige `User-Agent` identificable, espera >= 1.3 s por consulta y reintentos ante `503`. No acepta `genres` en `/isrc/`, por lo que los géneros, tags y país/área del artista deben consultarse en `/artist/{mbid}?inc=genres+tags` o `/artist/?query=...`.

## 4. Tratamiento metodológico del idioma (Pregunta 1)
- Prohibido inferir el idioma por país del artista, género o reglas automáticas frágiles.
- El idioma debe codificarse manualmente por el equipo (`ingles`, `espanol`, `otro`, `instrumental`, `multilingue`, `desconocido`) mediante archivo reproducible (`data/codificacion_idioma.csv`), calculando la proporción individual de inglés sobre canciones efectivamente clasificadas y documentando aparte instrumentales, multilingües y desconocidas.
