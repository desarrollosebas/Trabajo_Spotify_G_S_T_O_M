# Checklist de Cierre y Entrega Final — Grupo 04

**Proyecto:** ¿Cómo me caracteriza mi música preferida?  
**Asignatura:** Estadística Descriptiva y Análisis Exploratorio de Datos (3006927) — UNAL  
**Estado actual:** `reporte/01_trabajo_final.qmd`, `reporte/poster.qmd` y `reporte/poster_horizontal.qmd` compilan limpios en modo offline ($n = 55$ participantes, $2.292$ canciones únicas retenidas con cobertura 100 % sobre $2.301$ filas en `data/codificacion_idioma.csv`).

---

## 1. Actualización y Sincronización de los Pósteres Científicos

El reporte principal (`01_trabajo_final.qmd`) apunta a las vistas previas en `reporte/figuras/poster_vertical_preview.png` y `reporte/figuras/poster_horizontal_preview.png`, y ambos archivos fuente reflejan dinámicamente las cifras finales de $n = 55$:

- [x] **Verificar cifras dinámicas en `reporte/poster.qmd` (90 × 120 cm) y `reporte/poster_horizontal.qmd` (120 × 90 cm):**
  - Confirmado tamaño muestral dinámico de **$n = 55$ participantes** y **$2.292$ pistas únicas retenidas** ($2.292/2.292$ codificadas en idioma, $0$ desconocidas).
  - Validados los estadísticos de **E1** (Spearman $\rho = 0{,}070$, $p = 0{,}621$; Kruskal-Wallis $p = 0{,}651$; tempo $\rho = -0{,}356$, $p = 0{,}0088$), **E2** ($V = 0{,}234$ y concentración de $77{,}4\ \%$ en $1\text{–}4$ SMMLV) y **E3** (Wilcoxon `exact = FALSE` $p = 0{,}749$) en exacta coincidencia con `conclusiones-cifras`.
  - Gráfico de **idioma** visible e integrado en ambos pósteres con la paleta institucional (`#EAF4FC`, `#A9D3F5`, `#1F5FA8`, `#1F1B4D`, `#1E2A38`, `#FF6B2C`).
- [x] **Recompilar los PDF y actualizar los PNG de vista previa:**
  - Compilado `poster.qmd` $\rightarrow$ `reporte/poster.pdf` y `reporte/poster_vertical.pdf`.
  - Compilado `poster_horizontal.qmd` $\rightarrow$ `reporte/poster_horizontal.pdf`.
  - Exportadas las vistas previas PNG de alta resolución a `reporte/figuras/poster_vertical_preview.png` y `reporte/figuras/poster_horizontal_preview.png` (1 página cada uno).
- [x] **Re-renderizar `01_trabajo_final.qmd`:** Ejecutado `quarto render reporte/01_trabajo_final.qmd` incrustando (`embed-resources: true`) todas las figuras y los PNG actualizados.

---

## 2. Recomendaciones de Uso y Reproducibilidad (`README.md`)

Actualizado el `README.md` de la raíz del repositorio para ejecución reproducible sin fricciones:

- [x] **Instrucciones claras de ejecución offline (por defecto):**
  - Documentado el anclaje mediante `.here` desde la raíz del repositorio (sin `setwd()`).
  - Documentado el comando exacto `quarto render reporte/01_trabajo_final.qmd`.
  - Aclarado `params: adquirir_datos: false` por defecto para ejecución **100 % offline** desde `data/raw/{reccobeats,deezer,musicbrainz}/`.
- [x] **Documentar dependencias de R y Typst:**
  - Listados los paquetes de R (`here`, `readr`, `readxl`, `dplyr`, `stringr`, `purrr`, `ggplot2`, `jsonlite`, `knitr`, `scales`, `nlme`, y opcionales `httr2` / `tidyr`).
  - Documentado que Quarto $\ge 1.4$ incluye Typst nativo para compilar los pósteres sin instalar LaTeX pesado.
- [x] **Mapa de carpetas del repositorio:** Documentado el contenido de `data/canciones/`, `data/raw/`, `data/codificacion_idioma.csv`, `reporte/01_trabajo_final.qmd`, los submódulos `_*.qmd`, los pósteres y los entregables compilados.

---

## 3. Gestión de Trabajo en Grupo, Git y Control de Versiones

- [x] **Limpieza de archivos temporales y conflictos:**
  - Eliminados respaldos residuales (`poster-respaldo.qmd`, `poster-respaldo.rmarkdown`, `poster_horizontal_nuevo.pdf`, `poster_fig1_icc - copia.png`); verificado sin archivos `~$*.xlsx` ni duplicados.
  - Verificada la coincidencia exacta de los archivos llamados por `{{< include >}}`:
    - `reporte/01_trabajo_final.qmd`
    - `reporte/_graficas.qmd`
    - `reporte/_analisis_resultados.qmd`
    - `reporte/poster.qmd` y `reporte/poster_horizontal.qmd`
- [ ] **Integración de ramas (Pull Requests):** *(Pendiente de decisión / push del equipo)*
  - Subir los últimos cambios de las ramas individuales (`Seleny`, etc.) hacia `main`.
  - Verificar que cada integrante del **Grupo 04** tenga commits visibles o su aporte documentado en el historial del repositorio.
- [ ] **Revisar declaración de uso de IA y roles (`#sec-anexo-ia`):** *(Pendiente de confirmación entre integrantes)*
  - Confirmar con todos los compañeros que están de acuerdo con la declaración grupal redactada en `#sec-anexo-ia` y, si la rúbrica exige desglose por integrante, añadir una línea con el rol técnico asumido por cada miembro del Grupo 04.

---

## 4. Auditoría Final Pre-Envío (Control de Calidad)

- [x] **Prueba de portabilidad ("prueba del computador ajeno"):**
  - Verificada copia limpia aislada fuera del repositorio simulando clonación limpia sin `.git` ni artefactos locales ignorados por `.gitignore`, ejecutando `quarto render reporte/01_trabajo_final.qmd` desde cero sin errores.
- [x] **Inspección visual y estructural del HTML generado (`01_trabajo_final.html`):**
  - Verificado que todas las tablas (24 `<table>`) tengan títulos (`<caption>`) y 0 celdas `<td>NA</td>`.
  - Verificado que todas las gráficas (23 `<img>`) estén incrustadas en base64 sin errores de renderizado ni texto `PRELIMINAR` visible.
  - Verificado que las dos imágenes de los pósteres en el Anexo se visualicen completas y legibles.
- [ ] **Preparación para la sustentación / presentación del póster:** *(Pendiente de coordinación humana del grupo)*
  - Definir quién presenta cada bloque (1. Diseño y auditoría de datos; 2. Resultados E1, E2 y E3; 3. Estabilidad ICC/rarefacción y limitaciones).
  - Tener a la mano tanto el `01_trabajo_final.html` como `poster_vertical.pdf` y `poster_horizontal.pdf` descargados localmente el día de la exposición.
