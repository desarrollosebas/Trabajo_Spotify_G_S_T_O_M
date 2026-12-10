# Trabajo final — ¿Cómo me caracteriza mi música preferida?

**Asignatura:** Estadística Descriptiva y Análisis Exploratorio de Datos (3006927)  
**Institución:** Universidad Nacional de Colombia — Semestre 2026-2  
**Grupo:** Grupo 4 (`G04`)  
<!-- [NUEVO - 2026-12-09] Actualización de estado, preguntas replanteadas y esquema real del formulario -->
**Estado actual:** Fase de recolección activa (**54 registros / 50 participantes únicos en formulario** y **10 listas musicales preliminares** integradas; flujo preparado para escalar de 10 a 100+ participantes).

---

## Objetivo del proyecto

Explorar y describir patrones estadísticos entre las preferencias musicales de participantes (listas de sus canciones favoritas o más escuchadas recientemente en Spotify y listas declaradas) y su contexto socioeconómico del hogar y formación musical. Es un estudio **exploratorio** que formula hipótesis y no prueba causalidad.

## Preguntas de investigación (replanteadas sobre el formulario real)

<!-- [NUEVO - 2026-12-09] Preguntas actualizadas para alinearlas con las columnas reales F, J, T y Q–S del formulario -->
- **General:** ¿Las preferencias musicales presentan diferencias según el contexto socioeconómico del hogar y la formación musical de las personas? *(Variables del hogar: estrato Col. F, ingreso Col. J + práctica instrumental Col. T vs. canciones Cols. Q–S)*
- **Específica 1:** ¿Qué estratos socioeconómicos presentan mayor proporción de canciones en inglés? *(Estrato de la vivienda Col. F + idioma de las canciones Cols. Q–S)*
- **Específica 2:** ¿Los géneros musicales predominantes varían según el nivel de ingreso mensual total del hogar? *(Ingreso mensual total del hogar Col. J + género predominante Cols. Q–S)*
- **Específica 3:** ¿Existen diferencias en las preferencias musicales (idioma y género) entre quienes tocan o han tocado algún instrumento musical y quienes no? *(Práctica instrumental Col. T + idioma y género Cols. Q–S)*

*(Nota de trazabilidad: antes del ajuste de variables del formulario, E2 y E3 indagaban por tipo de familia y frecuencia de escucha parental; el cambio queda documentado en `bitacora/decisiones.md`.)*

---

## Estructura del repositorio

```text
Trabajo_final_Spotify_G_S_T_O/
├── .here                       # Marcador de raíz para rutas reproducibles con here::here()
├── .gitignore                  # Excluye consentimientos, temporales, credenciales y PDFs locales
├── README.md                   # Documentación general y declaración de uso de IA
├── bitacora/
│   ├── bitacora.csv            # Registro cronológico de actividades y hitos reales
│   └── decisiones.md           # Decisiones metodológicas, calidad de datos y pruebas de API
├── consentimientos/            # Consentimientos informados firmados (SOLO local; excluidos de Git)
├── data/
│   ├── EDAED - Respuestas del estudio musical - Respuestas de formulario 1.csv  # [NUEVO] Respuestas reales del formulario (A–U)
│   ├── canciones/              # Listas musicales anonimizadas (G04-PXX.csv / .txt / .xlsx)
│   └── raw/                    # Respuestas JSON crudas sin editar de las APIs externas
│       ├── deezer/
│       ├── musicbrainz/
│       └── reccobeats/
└── reporte/
    └── 01_trabajo_final.qmd    # Documento Quarto único con importación, API, depuración y análisis
```

<!-- [NUEVO - 2026-12-09] Nota actualizada sobre el estado del formulario y listas pendientes -->
> **Nota sobre privacidad y archivos:** Se encuentra incorporada la exportación anonimizada del formulario (`data/EDAED - Respuestas del estudio musical - Respuestas de formulario 1.csv`, 54 filas / 50 códigos únicos `G04-PXX`), aunque las columnas `Q–S` vienen vacías en la hoja de respuestas. Las listas musicales actualmente cargadas en `data/canciones/` corresponden a 10 participantes (`G04-P01` a `G04-P12`, sin `P05` ni `P11`); a medida que se agreguen las listas restantes y `data/codificacion_idioma.csv`, el flujo en R se recalculará automáticamente sin importar si son 10 o 100 participantes.

## Declaración de uso de herramientas de IA

- **Herramientas empleadas:** Asistentes de modelos de lenguaje (Gemini / agentes de desarrollo en IDE) como apoyo para estructuración de código reproducible en R (`httr2`, `jsonlite`, `dplyr`, `ggplot2`), auditoría de calidad de datos y redacción técnica.
- **Supervisión y validación:** Todas las decisiones metodológicas, limpieza de datos, ejecución de scripts, verificación de APIs y validación estadística fueron revisadas y aprobadas directamente por los integrantes del **Grupo 04**. No se utilizaron herramientas de IA para generar datos sintéticos ni para clasificar automáticamente el idioma de las canciones.
---

## Reproducibilidad y ejecución (`reporte/01_trabajo_final.qmd`)

Todo el flujo en R está unificado en [reporte/01_trabajo_final.qmd](reporte/01_trabajo_final.qmd) mediante rutas relativas resueltas con `.here` + `here::here()` (sin rutas absolutas ni `setwd()`).

1. **Modo offline reproducible (por defecto, `adquirir_datos: false`):**
   - No realiza peticiones HTTP a internet.
   - Lee directamente los archivos en `data/canciones/` y los JSON crudos almacenados en `data/raw/`.
   ```powershell
   quarto render reporte/01_trabajo_final.qmd
   ```

2. **Modo de adquisición incremental en línea (`adquirir_datos: true`):**
   - Detecta canciones o artistas pendientes respecto a `data/raw/` (evita repetir consultas exitosas ya guardadas).
   - Consulta en lotes/pausas controladas las APIs públicas sin credenciales de usuario (**ReccoBeats**, **Deezer** y **MusicBrainz**) usando exclusivamente `httr2` y `jsonlite`, y guarda cada respuesta cruda sin modificarla.
   ```powershell
   quarto render reporte/01_trabajo_final.qmd -P adquirir_datos:true
   ```

---

