# Trabajo final — ¿Cómo me caracteriza mi música preferida?

**Asignatura:** Estadística Descriptiva y Análisis Exploratorio de Datos (3006927)  
**Institución:** Universidad Nacional de Colombia — Semestre 2026-2  
**Grupo:** Grupo 4 (`G04`)  
**Estado actual:** Fase de recolección abierta (**resultados preliminares**).

---

## Objetivo del proyecto

Explorar y describir patrones estadísticos entre las preferencias musicales de participantes (listas de sus canciones favoritas o más escuchadas recientemente en Spotify y listas declaradas) y sus características socioeconómicas y familiares. Es un estudio **exploratorio** que formula hipótesis y no prueba causalidad.

## Preguntas de investigación originales (sin modificar)

- **General:** ¿Las preferencias musicales presentan diferencias según el contexto familiar de las personas?
- **Específica 1:** ¿Qué estratos socioeconómicos presentan mayor proporción de canciones en ingles?
- **Específica 2:** ¿El género musical favorito está asociado con el tipo de familia (nuclear, monoparental, extensa)?
- **Específica 3:** ¿Existe la relación entre la frecuencia con la que los padres escuchan musica y las preferencias musicales de sus hijos?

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
│   ├── canciones/              # Listas musicales anonimizadas (G04-PXX.csv / .txt / .xlsx)
│   └── raw/                    # Respuestas JSON crudas sin editar de las APIs externas
│       ├── deezer/
│       ├── musicbrainz/
│       └── reccobeats/
└── reporte/
    └── 01_trabajo_final.qmd    # Documento Quarto único con importación, API, depuración y análisis
```

> **Nota sobre privacidad y archivos pendientes:** Actualmente se encuentran cargadas las listas musicales preliminares (`G04-P01` a `G04-P12`, sin `P05` ni `P11`). Aún falta exportar e integrar la base socioeconómica del formulario (`data/cuestionario.xlsx`) y verificar la ausencia de datos personales (correos o nombres) antes de versionar esa tabla en Git.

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

## Declaración de uso de Inteligencia Artificial

Durante el desarrollo técnico del repositorio y del documento reproducible se utilizó asistencia de un agente de IA (**Antigravity / Gemini 4**) como apoyo en:
- Auditoría de estructura de datos, detección de casos borde en archivos (`Exportify` en español/inglés, `.xlsx` sin encabezados y `.txt` declarados).
- Diseño e implementación comentada en español del flujo en Quarto/R (`here`, `httr2`, `jsonlite`, `dplyr`, `ggplot2`, `lme4`).
- Verificación en vivo de endpoints públicos de ReccoBeats, Deezer y MusicBrainz (sin fabricación de datos).

Todas las decisiones metodológicas, la recolección real de participantes, la codificación manual de idioma y la validación/sustentación de resultados estadísticos corresponden al **Grupo 04**, quien revisa y comprende íntegramente el código y sus supuestos.
