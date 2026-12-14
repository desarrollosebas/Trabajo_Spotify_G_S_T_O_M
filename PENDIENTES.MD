# Checklist de Cierre y Entrega Final — Grupo 04

**Proyecto:** ¿Cómo me caracteriza mi música preferida?  
**Asignatura:** Estadística Descriptiva y Análisis Exploratorio de Datos (3006927) — UNAL  
**Estado actual:** `reporte/01_trabajo_final.qmd` compila limpio en modo offline ($n = 55$ participantes, $2.301$ canciones únicas).

---

## 1. Actualización y Sincronización de los Pósteres Científicos

El reporte principal (`01_trabajo_final.qmd`) ya apunta a las vistas previas en `reporte/figuras/poster_vertical_preview.png` y `reporte/figuras/poster_horizontal_preview.png`, pero es indispensable verificar que los archivos fuente reflejen las cifras finales de $n = 55$:

- [ ] **Verificar cifras dinámicas en `reporte/poster.qmd` (90 × 120 cm) y `reporte/poster_horizontal.qmd` (120 × 90 cm):**
  - Confirmar que el tamaño muestral diga **$n = 55$ participantes** y **$2.301$ pistas únicas** (y no cifras preliminares de $n = 10$ o $n = 30$).
  - Validar que los estadísticos de **E1** (Spearman $\rho$, Kruskal-Wallis $p$), **E2** ($V$ de Cramér y concentración en $1\text{–}4$ SMMLV) y **E3** (Mann-Whitney / Wilcoxon $p$) coincidan exactamente con los del bloque `conclusiones-cifras` de `01_trabajo_final.qmd`.
  - Asegurar que el gráfico de **idioma** (inglés vs. español vs. otros) esté visible e integrado con la paleta institucional (`#EAF4FC`, `#A9D3F5`, `#1F5FA8`, `#1F1B4D`, `#1E2A38`, `#FF6B2C`).
- [ ] **Recompilar los PDF y actualizar los PNG de vista previa:**
  - Compilar `poster.qmd` $\rightarrow$ `reporte/poster.pdf` / `reporte/poster_vertical.pdf`.
  - Compilar `poster_horizontal.qmd` $\rightarrow$ `reporte/poster_horizontal.pdf`.
  - Exportar las imágenes de alta resolución a `reporte/figuras/poster_vertical_preview.png` y `reporte/figuras/poster_horizontal_preview.png`.
- [ ] **Re-renderizar `01_trabajo_final.qmd`:** Ejecutar un último `quarto render reporte/01_trabajo_final.qmd` para que el HTML final incruste (`embed-resources: true`) los PNG recién actualizados.

---

## 2. Recomendaciones de Uso y Reproducibilidad (`README.md`)

Actualizar el `README.md` de la raíz del repositorio para que el profesor o cualquier evaluador pueda ejecutar el proyecto sin fricciones:

- [ ] **Instrucciones claras de ejecución offline (por defecto):**
  - Indicar que el proyecto se ancla mediante el archivo `.here` y debe abrirse desde la raíz del repositorio (nunca usando `setwd()`).
  - Documentar el comando exacto de renderizado:
    ```bash
    quarto render reporte/01_trabajo_final.qmd
    ```
  - Aclarar que `params: adquirir_datos: false` está activo por defecto para ejecutar **100 % offline** reconstruyendo todo desde los JSON crudos en `data/raw/{reccobeats,deezer,musicbrainz}/`.
- [ ] **Documentar dependencias de R y Typst:**
  - Listar los paquetes requeridos en R: `here`, `readr`, `readxl`, `dplyr`, `stringr`, `purrr`, `ggplot2`, `jsonlite`, `knitr`, `scales`, `nlme` (y opcionalmente `httr2` solo si se activa `adquirir_datos: true`, además de `tidyr` si se ejecuta `_analisis_resultados.qmd` de forma independiente).
  - Indicar que Quarto $\ge 1.4$ incluye Typst de forma nativa para compilar los pósteres sin instalar LaTeX pesado.
- [ ] **Mapa de carpetas del repositorio:** Documentar brevemente qué contiene `data/canciones/`, `data/raw/`, `data/codificacion_idioma.csv`, `reporte/01_trabajo_final.qmd`, los submódulos `_*.qmd` y los entregables compilados.

---

## 3. Gestión de Trabajo en Grupo, Git y Control de Versiones

Para evitar conflictos de última hora y dejar evidencia limpia de la colaboración en GitHub:

- [ ] **Limpieza de archivos temporales y conflictos:**
  - Verificar con `git status` que no existan archivos temporales de Office (`~$*.xlsx`), borradores duplicados (`01_trabajo_final (1)_2.qmd`, `_analisis_resultados_3.qmd`) ni archivos de conflicto sin resolver (`LISTA_DECLARED.xlsx` u otros).
  - Asegurar que los nombres de archivo en el repositorio coincidan exactamente con los llamados por `{{< include >}}`:
    - `reporte/01_trabajo_final.qmd`
    - `reporte/_graficas.qmd`
    - `reporte/_analisis_resultados.qmd`
    - `reporte/poster.qmd` y `reporte/poster_horizontal.qmd`
- [ ] **Integración de ramas (Pull Requests):**
  - Subir los últimos cambios de las ramas individuales (`Sebas`, etc.) hacia `main`.
  - Verificar que cada integrante del **Grupo 04** tenga commits visibles o su aporte documentado en el historial del repositorio.
- [ ] **Revisar declaración de uso de IA y roles (`#sec-anexo-ia`):**
  - Confirmar con todos los compañeros que están de acuerdo con la declaración grupal redactada en `#sec-anexo-ia` y, si la rúbrica exige desglose por integrante, añadir una línea con el rol técnico asumido por cada miembro del Grupo 04.

---

## 4. Auditoría Final Pre-Envío (Control de Calidad)

Antes de subir el archivo a la plataforma de entrega (Moodle / Campus Virtual) o enviar el enlace del repositorio:

- [ ] **Prueba de portabilidad ("prueba del computador ajeno"):**
  - Clonar el repositorio en una carpeta nueva (o probar en otra máquina del grupo) y correr `quarto render reporte/01_trabajo_final.qmd` desde cero para comprobar que no haya rutas rotas ni archivos faltantes ignorados por `.gitignore`.
- [ ] **Inspección visual del HTML generado (`01_trabajo_final.html`):**
  - Abrir el HTML en el navegador sin conexión a internet y revisar:
    1. Que todas las tablas (`kable`) tengan títulos claros y sin `NA` crudos.
    2. Que todas las gráficas carguen nítidas y sin texto superpuesto.
    3. Que las dos imágenes de los pósteres en el Anexo se visualicen completas y legibles.
- [ ] **Preparación para la sustentación / presentación del póster:**
  - Definir quién presenta cada bloque (1. Diseño y auditoría de datos; 2. Resultados E1, E2 y E3; 3. Estabilidad ICC/rarefacción y limitaciones).
  - Tener a la mano tanto el `01_trabajo_final.html` como `poster_vertical.pdf` y `poster_horizontal.pdf` descargados localmente el día de la exposición.