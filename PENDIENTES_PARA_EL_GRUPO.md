# Estado de entrega y pendientes para el equipo — Grupo 04 (EDAED 2026-2)

> **Nota importante:** este archivo es una guía interna de coordinación para los integrantes del grupo en GitHub. **No debe incluirse dentro del comprimido final `EDAED_G04.zip`** ni junto a la carpeta temporal `Guia poster/`.

---

## 1. Lo que ya está listo y verificado en `main`

1. **Base de datos y trazabilidad sin internet (`data/`):**
   - **55 participantes válidos** (`G04-P01` a `G04-P55`), todos con encuesta completa y archivo musical en `data/canciones/` (incluyendo `G04-P39.TXT`).
   - Muestra ampliada con **11 estudiantes de la UNAL** (`Sí = 11`, `No = 44`), dentro del ajuste informado por el grupo para la muestra ampliada.
   - **2.435 filas persona-canción** y **2.292 canciones únicas retenidas**.
   - **Codificación de idioma (`data/codificacion_idioma.csv`):** 2.301 registros sin `NA` (`espanol = 1.054`, `ingles = 1.016`, `otro = 168`, `instrumental = 53`, `multilingue = 9`, `desconocido = 1`), cubriendo las 2.292 canciones únicas retenidas sin valores faltantes.
   - **Respuestas JSON crudas (`data/raw/`):** 164 archivos de ReccoBeats, 6.957 de Deezer y 1.721 de MusicBrainz (ninguno vacío).

2. **Informe único en Quarto (`reporte/01_trabajo_final.qmd` + módulos):**
   - Configurado con `here::here()`, `.here` y parámetro `adquirir_datos: false` por defecto para reproducibilidad 100 % offline.
   - Renderizado verificado sin errores (`reporte/01_trabajo_final.html` generado con los 83 bloques ejecutados).
   - Incluye análisis univariado, variabilidad intrapersonal/interpersonal, ICC y Spearman-Brown para los **9 rasgos de ReccoBeats**, comparación de 30 vs. 50 canciones, rarefacción e índice de Shannon, análisis bivariado de las preguntas de investigación, comparación por origen (`spotify` vs. `declarada`), exploración multivariada (PCA + agrupamiento jerárquico de Ward + caso atípico `G04-P29`) y estética oscura inspirada en Spotify.

3. **Póster científico (`reporte/poster.qmd` -> `reporte/poster.pdf`):**
   - Compilado con Quarto + Typst en formato **PDF de 1 página, dimensiones exactas 90 × 120 cm**.
   - Diseño oscuro estilo Spotify con identidad UNAL (`reporte/figuras/escudo_unal.png`), colores diferenciados por género musical, 5 figuras generadas en R, caso atípico `G04-P29`, estadísticas dinámicas e identificador del Grupo 04 con código QR al repositorio.

4. **Documentación y bitácora:**
   - `bitacora/bitacora.csv` (13 registros con fechas reales `2026-11-27` a `2026-12-14` y trazabilidad del equipo), `bitacora/decisiones.md`, `README.md` (con instrucciones offline y declaración de uso de IA) y `.gitignore` actualizado.

---

## 2. Qué falta por resolver antes de armar `EDAED_G04.zip` (cierre: 14 de dic. de 2026, 23:59)

### Pendiente CRÍTICO — Pieza 4: Consentimientos en PDF (`consentimientos/`)
- **Situación actual:** la carpeta `consentimientos/` solo contiene `.gitkeep` (no hay PDFs individuales firmados porque el consentimiento se recogió mediante la pregunta *"¿Acepta participar voluntariamente en el estudio?"* del Google Form, donde **55 de 55** participantes marcaron *"Sí, acepto participar"*).
- **Alerta adicional (menores de edad):** en el cuestionario hay **7 participantes menores de 18 años**:
  - `G04-P09` (17 años)
  - `G04-P11` (17 años)
  - `G04-P14` (17 años)
  - `G04-P27` (17 años)
  - `G04-P48` (16 años)
  - `G04-P52` (17 años)
  - `G04-P53` (15 años)
- **Qué debemos hacer antes de entregar el ZIP:**
  1. **Confirmar con el profesor** (o revisar su indicación escrita) si el consentimiento recogido dentro del Google Form puede entregarse exportado como **PDF de respaldo / resumen de aceptaciones del formulario** dentro de `consentimientos/` (sin exponer datos sensibles innecesarios si no aplica).
  2. **Revisar específicamente el caso de los 7 menores de edad:** validar si el curso exige autorización adicional firmada para participantes `< 18` años o cómo debe respaldarse en `consentimientos/`. **Nunca fabricar ni alterar firmas o PDFs.**
  3. **Regla de privacidad en GitHub:** si agregan PDFs en `consentimientos/`, háganlo **únicamente de forma local** al momento de crear `EDAED_G04.zip`. El archivo `.gitignore` bloquea los PDFs de `consentimientos/` para evitar que se publiquen en GitHub.

### Pendiente de verificación final del equipo (checklist rápido)
1. **Actualizar su copia local desde `main`:**
   ```bash
   git checkout main
   git pull origin main
   ```
2. **Probar reproducción offline en otro computador del grupo:**
   - Abrir el proyecto desde la raíz (donde está `.here`), ejecutar en terminal o desde Positron:
     ```bash
     quarto render reporte/01_trabajo_final.qmd -P adquirir_datos:false
     ```
   - Verificar que `01_trabajo_final.qmd` compile sin conexión a internet y sin usar rutas absolutas personales.
3. **Revisión visual rápida de `reporte/poster.pdf`:**
   - Comprobar que abre bien en lector PDF en 1 página de `90 × 120 cm`.
   - Verificar ortografía de los **nombres completos de todos los integrantes**, asignatura (`3006927`), semestre (`2026-2`), grupo (`Grupo 04` / `G04`) y que el QR escanea correctamente hacia `https://github.com/desarrollosebas/Trabajo_Spotify_G_S_T_O_M`.

---

## 3. Cómo armar el archivo comprimido final `EDAED_G04.zip`

Una vez resuelta la carpeta `consentimientos/`, el archivo **`EDAED_G04.zip`** debe incluir exactamente las **4 piezas oficiales**:

1. **Pieza 1 — Póster:** `reporte/poster.pdf` (`90 × 120 cm`).
2. **Pieza 2 — Proyecto en R:**
   - `reporte/01_trabajo_final.qmd`, `reporte/_analisis_resultados.qmd`, `reporte/_graficas.qmd`, `reporte/poster.qmd`, `reporte/poster.typ`, `reporte/figuras/` (y opcionalmente `reporte/01_trabajo_final.html` si desean adjuntar la versión ya renderizada).
   - Carpeta `data/` completa (`data/canciones/`, `data/raw/` con todos los JSON, `data/EDAED - Respuestas del estudio musical - Respuestas de formulario 1.csv` y `data/codificacion_idioma.csv`).
   - `.here` y `README.md`.
3. **Pieza 3 — Bitácora:** carpeta `bitacora/` (`bitacora.csv` y `decisiones.md`).
4. **Pieza 4 — Consentimientos:** carpeta `consentimientos/` con los PDFs de respaldo/consentimiento aprobados (eliminando `.gitkeep` del paquete si no hace falta).

**Archivos que deben EXCLUIRSE de `EDAED_G04.zip`:**
- `Guia poster/` (carpeta temporal con las guías del profesor).
- `.git/` (carpeta interna de Git, salvo que entreguen copia limpia fuera de `.git` o sigan la indicación del profesor sobre historial).
- `reporte/.quarto/`, cachés temporales y `Rplots.pdf`.
- Este archivo `PENDIENTES_PARA_EL_GRUPO.md`.
- Credenciales, tokens o archivos `.env`.

---

## 4. Preparación para la sustentación (10 minutos) y Moodle

- **Estructura:** 5 minutos de presentación + 5 minutos de preguntas (el profesor elige al azar quién responde cada pregunta e incluye una tarea práctica en vivo).
- **Lo que cada integrante debe poder explicar y modificar en vivo:**
  1. **Reproducibilidad y datos:** cómo funciona `here::here()`, qué hace `adquirir_datos: false`, y cómo se leen los JSON guardados en `data/raw/reccobeats/`, `data/raw/deezer/` y `data/raw/musicbrainz/`.
  2. **Niveles de análisis (seudorreplicación):** diferencia entre la tabla nivel canción (`2.435` filas / `2.292` canciones únicas) y la tabla nivel persona (`n = 55`); por qué las hipótesis socioeconómicas se analizan a nivel persona.
  3. **Métricas clave:** interpretación de la **ICC** (`0,009` a `0,329` en los 9 rasgos), fórmula de **Spearman-Brown** (`k = 30` y `k = 50`), comparación empírica de medias con 30 vs. 50 canciones en Spotify, **rarefacción** sin reemplazo (`k = 30`), **índice de Shannon**, correlación de **Spearman**, **V de Cramér**, **PCA** + agrupamiento de **Ward** y caso atípico **`G04-P29`**.
  4. **Práctica rápida en R/Quarto:** ubicar un chunk por `#| label: ...` en `01_trabajo_final.qmd` / `_graficas.qmd` / `poster.qmd`, filtrar una observación, cambiar una variable socioeconómica o calcular una métrica nueva (por ejemplo, el coeficiente de variación del tempo: `sd(tempo, na.rm = TRUE) / mean(tempo, na.rm = TRUE)`).
- **Moodle:** recordar que cada estudiante debe enviar su ranking de los pósteres en Moodle (incluido el nuestro) de manera honesta y objetiva.
