---
pagetitle: "¿Cómo suena la estructura social? — Informe General de Resultados (Grupo 04)"
lang: es
format:
  html:
    toc: true
    toc-depth: 3
    toc-location: left
    toc-title: "Contenido"
    number-sections: false
    embed-resources: true
    theme: cosmo
    page-layout: full
    fig-align: center
    include-in-header:
      - text: |
          <style>
          :root {
            --pal-bg: #EAF4FC;
            --pal-light: #A9D3F5;
            --pal-mid: #A9D3F5;
            --pal-steel: #1F5FA8;
            --pal-navy: #1F1B4D;
          }
          body {
            color: var(--pal-navy);
            background-color: #FFFFFF;
            font-family: "Segoe UI", system-ui, -apple-system, BlinkMacSystemFont, "Helvetica Neue", Arial, sans-serif;
            line-height: 1.68;
          }
          main.content {
            max-width: 1040px;
          }
          /* Barra lateral de tabla de contenido */
          #TOC {
            border-right: 1px solid var(--pal-light);
            padding-right: 1rem;
          }
          #TOC .toc-title, #toc-title {
            color: var(--pal-steel);
            font-weight: 800;
            letter-spacing: 0.02em;
            text-transform: uppercase;
            font-size: 0.85rem;
          }
          .sidebar nav[role="doc-toc"] ul > li > a.active,
          .sidebar nav[role="doc-toc"] ul > li > ul > li > a.active {
            color: var(--pal-navy) !important;
            border-left-color: var(--pal-steel) !important;
            font-weight: 700;
          }
          .sidebar nav[role="doc-toc"] ul > li > a:hover {
            color: var(--pal-steel) !important;
          }
          a { color: var(--pal-steel); text-decoration: none; }
          a:hover { color: var(--pal-navy); text-decoration: underline; }

          /* Encabezados inspirados en informe editorial */
          h1, h2 {
            color: var(--pal-navy);
            font-weight: 800;
            letter-spacing: -0.01em;
            margin-top: 2.2rem;
            margin-bottom: 0.85rem;
          }
          h2 {
            font-size: 1.48rem;
            border-bottom: 2px solid var(--pal-steel);
            padding-bottom: 0.35rem;
          }
          h3 {
            color: var(--pal-steel);
            font-weight: 700;
            font-size: 1.16rem;
            margin-top: 1.65rem;
            border-left: 4px solid var(--pal-navy);
            padding-left: 0.65rem;
          }
          h4 {
            color: var(--pal-steel);
            font-weight: 700;
            font-size: 1.02rem;
            margin-top: 1.25rem;
          }
          strong { color: var(--pal-navy); }
          hr { border: 0; border-top: 1px solid var(--pal-light); margin: 2rem 0; }

          /* Portada estilo estudio editorial (guiada por PDF de referencia) */
          .portada-editorial {
            position: relative;
            background: #FFFFFF;
            border: 1px solid var(--pal-light);
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 10px 28px rgba(31, 27, 77, 0.09);
            margin-bottom: 2rem;
          }
          .portada-hero-svg {
            display: block;
            width: 100%;
            height: auto;
          }
          .portada-cuerpo {
            padding: 1.2rem 2.2rem 2rem 2.2rem;
            text-align: center;
          }
          .portada-kicker {
            display: inline-block;
            background: var(--pal-bg);
            color: var(--pal-navy);
            border: 1px solid var(--pal-steel);
            border-radius: 999px;
            padding: 0.22rem 0.9rem;
            font-size: 0.78rem;
            font-weight: 700;
            letter-spacing: 0.05em;
            text-transform: uppercase;
            margin-bottom: 0.85rem;
          }
          .portada-titulo {
            color: var(--pal-navy);
            font-size: 2.05rem;
            font-weight: 800;
            font-style: italic;
            line-height: 1.2;
            margin: 0.2rem 0 0.45rem 0;
          }
          .portada-subtitulo {
            color: var(--pal-steel);
            font-size: 1.15rem;
            font-weight: 600;
            margin: 0 auto 1.1rem auto;
            max-width: 680px;
          }
          .portada-meta-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 0.65rem;
            background: var(--pal-bg);
            border-radius: 10px;
            padding: 0.85rem 1rem;
            text-align: left;
            font-size: 0.84rem;
            border-left: 4px solid var(--pal-steel);
          }
          .portada-meta-grid span.etiq {
            display: block;
            font-size: 0.72rem;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            color: var(--pal-steel);
            font-weight: 700;
          }

          /* Página editorial de Contenido + Tabla de Ilustraciones */
          .indice-editorial {
            background: #FFFFFF;
            border: 1px solid var(--pal-light);
            border-top: 4px solid var(--pal-steel);
            border-radius: 10px;
            padding: 1.6rem 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 4px 16px rgba(31, 27, 77, 0.05);
          }
          .indice-editorial-cols {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(310px, 1fr));
            gap: 2rem;
          }
          .indice-titulo {
            color: var(--pal-steel);
            font-size: 1.15rem;
            font-weight: 800;
            margin-bottom: 0.75rem;
            border-bottom: 2px solid var(--pal-light);
            padding-bottom: 0.25rem;
          }
          .indice-lista {
            list-style: none;
            padding-left: 0;
            margin: 0;
            font-size: 0.88rem;
          }
          .indice-lista li {
            display: flex;
            align-items: baseline;
            justify-content: space-between;
            gap: 0.5rem;
            padding: 0.26rem 0;
            border-bottom: 1px dotted var(--pal-light);
          }
          .indice-lista li.sub {
            padding-left: 1.1rem;
            font-size: 0.83rem;
            color: var(--pal-navy);
          }
          .indice-lista li a {
            color: var(--pal-navy);
            font-weight: 600;
          }
          .indice-lista li.sub a {
            font-weight: 400;
          }
          .indice-lista li a:hover {
            color: var(--pal-steel);
          }
          .indice-tag {
            font-size: 0.75rem;
            font-weight: 700;
            color: var(--pal-steel);
            white-space: nowrap;
          }

          /* Franja ejecutiva de KPIs */
          .kpi-strip {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(145px, 1fr));
            gap: 0.75rem;
            margin: 1.35rem 0 1.65rem 0;
          }
          .kpi-card {
            background: var(--pal-bg);
            border-radius: 10px;
            padding: 0.85rem 0.9rem;
            border-top: 3px solid var(--pal-steel);
          }
          .kpi-card.destacado {
            background: var(--pal-navy);
            color: var(--pal-bg);
            border-top: 3px solid var(--pal-light);
          }
          .kpi-num {
            display: block;
            font-size: 1.55rem;
            font-weight: 800;
            color: var(--pal-navy);
            line-height: 1.15;
          }
          .kpi-card.destacado .kpi-num {
            color: var(--pal-light);
          }
          .kpi-label {
            display: block;
            font-size: 0.78rem;
            font-weight: 700;
            color: var(--pal-steel);
            margin-top: 0.2rem;
          }
          .kpi-card.destacado .kpi-label {
            color: var(--pal-bg);
          }
          .kpi-sub {
            display: block;
            font-size: 0.72rem;
            color: var(--pal-steel);
            opacity: 0.85;
            margin-top: 0.12rem;
          }
          .kpi-card.destacado .kpi-sub {
            color: var(--pal-light);
            opacity: 1;
          }

          /* Barras proporcionales tipo infografía (Ilustraciones 8 y 12 del PDF) */
          .bloque-barras-prop {
            background: var(--pal-bg);
            border-radius: 10px;
            padding: 1rem 1.25rem;
            margin: 1.3rem 0 1.6rem 0;
            border-left: 4px solid var(--pal-navy);
          }
          .prop-titulo {
            font-size: 0.88rem;
            font-weight: 800;
            color: var(--pal-navy);
            margin-bottom: 0.55rem;
          }
          .prop-fila { margin-bottom: 0.65rem; }
          .prop-fila:last-child { margin-bottom: 0; }
          .prop-etq {
            font-size: 0.78rem;
            font-weight: 700;
            color: var(--pal-navy);
            margin-bottom: 0.22rem;
            display: flex;
            justify-content: space-between;
          }
          .prop-track {
            display: flex;
            width: 100%;
            height: 24px;
            border-radius: 6px;
            overflow: hidden;
            font-size: 0.72rem;
            font-weight: 700;
            border: 1px solid #FFFFFF;
          }
          .prop-seg {
            display: flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            overflow: hidden;
            padding: 0 4px;
          }
          .seg-navy  { background: var(--pal-navy);  color: #EAF4FC; }
          .seg-steel { background: var(--pal-steel); color: #EAF4FC; }
          .seg-light { background: var(--pal-light); color: #1F1B4D; }
          .seg-mid   { background: var(--pal-bg);    color: #1F1B4D; border-left: 1px solid var(--pal-light); }

          /* Puntos críticos y cajas editoriales */
          .caja-critica {
            background: var(--pal-bg);
            border-left: 4px solid var(--pal-steel);
            border-radius: 0 8px 8px 0;
            padding: 0.9rem 1.2rem;
            margin: 1.1rem 0;
          }
          .caja-alerta {
            background: #FFFFFF;
            border: 1px solid var(--pal-light);
            border-left: 5px solid var(--pal-steel);
            border-radius: 8px;
            padding: 0.85rem 1.15rem;
            margin: 1rem 0;
          }
          .caja-pregunta-abierta {
            background: var(--pal-navy);
            color: var(--pal-bg);
            border-left: 5px solid var(--pal-light);
            border-radius: 10px;
            padding: 1.15rem 1.4rem;
            margin-top: 1.2rem;
            font-size: 0.98rem;
          }
          .caja-pregunta-abierta strong {
            color: var(--pal-light);
          }

          /* Tablas e indicadores tipo semáforo (Tabla 1 del PDF) */
          .tabla-wrap {
            overflow-x: auto;
            margin: 1rem 0 1.4rem 0;
          }
          main table {
            width: 100%;
            font-size: 0.85rem;
            border-collapse: collapse;
            margin: 0.9rem 0 1.3rem 0;
          }
          main table thead th {
            background-color: var(--pal-navy);
            color: var(--pal-bg);
            border-bottom: 3px solid var(--pal-steel);
            padding: 0.6rem 0.75rem;
            text-align: left;
            font-weight: 700;
          }
          main table tbody tr:nth-child(even) {
            background-color: var(--pal-bg);
          }
          main table td {
            padding: 0.52rem 0.75rem;
            border-bottom: 1px solid var(--pal-light);
            vertical-align: top;
          }
          .leyenda-semaforo {
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
            font-size: 0.8rem;
            background: var(--pal-bg);
            padding: 0.45rem 0.85rem;
            border-radius: 6px;
            margin-bottom: 0.5rem;
          }
          .dot {
            display: inline-block;
            font-size: 1.05rem;
            line-height: 1;
            vertical-align: middle;
          }
          .dot-steel { color: var(--pal-steel); }
          .dot-mid   { color: var(--pal-light); text-shadow: 0 0 1px var(--pal-navy); }
          .dot-navy  { color: var(--pal-navy); }

          /* Diseño lado a lado texto + ilustración (Página 8 del PDF) */
          .par-editorial {
            display: grid;
            grid-template-columns: 1.45fr 0.95fr;
            gap: 1.25rem;
            align-items: center;
            margin: 1.25rem 0 1.75rem 0;
          }
          .par-editorial.invertido {
            grid-template-columns: 0.95fr 1.45fr;
          }
          @media (max-width: 820px) {
            .par-editorial, .par-editorial.invertido {
              grid-template-columns: 1fr;
            }
          }
          .nota-lateral {
            background: var(--pal-bg);
            border-top: 3px solid var(--pal-steel);
            border-radius: 8px;
            padding: 0.95rem 1.1rem;
            font-size: 0.89rem;
          }
          .nota-lateral h4 {
            margin-top: 0;
            color: var(--pal-steel);
            font-size: 0.95rem;
          }

          /* Tarjetas de clústeres PCA/Ward */
          .cluster-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(235px, 1fr));
            gap: 0.9rem;
            margin: 1rem 0 1.4rem 0;
          }
          .cluster-card {
            background: #FFFFFF;
            border: 1px solid var(--pal-light);
            border-top: 4px solid var(--pal-light);
            border-radius: 8px;
            padding: 0.85rem 1rem;
            font-size: 0.87rem;
          }
          .cluster-card.c2 { border-top-color: var(--pal-steel); }
          .cluster-card.c3 { border-top-color: var(--pal-navy); background: var(--pal-bg); }
          .cluster-badge {
            display: inline-block;
            font-size: 0.72rem;
            font-weight: 800;
            text-transform: uppercase;
            padding: 0.14rem 0.5rem;
            border-radius: 4px;
            background: var(--pal-navy);
            color: #EAF4FC;
            margin-bottom: 0.45rem;
          }

          /* Ilustraciones y pies */
          .ilustracion-titulo {
            text-align: center;
            color: var(--pal-steel);
            font-weight: 700;
            font-style: italic;
            font-size: 0.94rem;
            margin: 1.2rem 0 0.45rem 0;
          }
          main img {
            max-width: 100%;
            height: auto;
            border: 1px solid var(--pal-light);
            border-radius: 8px;
            box-shadow: 0 3px 12px rgba(31, 27, 77, 0.06);
          }
          .nota-pie {
            border-top: 1px solid var(--pal-light);
            margin-top: 1.5rem;
            padding-top: 0.55rem;
            font-size: 0.78rem;
            color: var(--pal-steel);
          }
          </style>
---

::: {.portada-editorial}
```{=html}
<svg class="portada-hero-svg" viewBox="0 0 1000 220" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Encabezado gráfico del informe">
  <rect width="1000" height="220" fill="#FFFFFF"/>
  <!-- Curvas envolventes inspiradas en portada editorial -->
  <path d="M0,0 L760,0 C710,145 480,198 0,188 Z" fill="#EAF4FC"/>
  <path d="M0,0 L710,0 C660,128 450,175 0,165 Z" fill="#A9D3F5"/>
  <path d="M0,0 L655,0 C610,110 420,152 0,142 Z" fill="#1F1B4D"/>
  <path d="M0,0 L560,0 C515,72 340,104 0,98 Z" fill="#1F5FA8" opacity="0.68"/>
  <!-- Detalle curvo inferior derecho -->
  <path d="M845,220 C860,152 925,115 1000,112 L1000,220 Z" fill="#EAF4FC"/>
  <path d="M885,220 C898,170 945,142 1000,140 L1000,220 Z" fill="#1F5FA8"/>
  <!-- Matrices de puntos en esquinas -->
  <g fill="#A9D3F5" opacity="0.9">
    <circle cx="885" cy="28" r="3"/><circle cx="903" cy="28" r="3"/><circle cx="921" cy="28" r="3"/><circle cx="939" cy="28" r="3"/><circle cx="957" cy="28" r="3"/>
    <circle cx="885" cy="44" r="3"/><circle cx="903" cy="44" r="3"/><circle cx="921" cy="44" r="3"/><circle cx="939" cy="44" r="3"/><circle cx="957" cy="44" r="3"/>
    <circle cx="885" cy="60" r="3"/><circle cx="903" cy="60" r="3"/><circle cx="921" cy="60" r="3"/><circle cx="939" cy="60" r="3"/><circle cx="957" cy="60" r="3"/>
    <circle cx="38" cy="194" r="2.6"/><circle cx="54" cy="194" r="2.6"/><circle cx="70" cy="194" r="2.6"/><circle cx="86" cy="194" r="2.6"/><circle cx="102" cy="194" r="2.6"/>
    <circle cx="38" cy="208" r="2.6"/><circle cx="54" cy="208" r="2.6"/><circle cx="70" cy="208" r="2.6"/><circle cx="86" cy="208" r="2.6"/><circle cx="102" cy="208" r="2.6"/>
  </g>
  <!-- Ondas de señal acústica en banda superior -->
  <g fill="none" stroke="#EAF4FC" stroke-width="2.2" opacity="0.92">
    <rect x="64" y="48" width="6" height="36" rx="3"/>
    <rect x="78" y="34" width="6" height="64" rx="3" stroke="#A9D3F5"/>
    <rect x="92" y="24" width="6" height="84" rx="3"/>
    <rect x="106" y="40" width="6" height="52" rx="3" stroke="#A9D3F5"/>
    <rect x="120" y="30" width="6" height="72" rx="3"/>
    <rect x="134" y="50" width="6" height="32" rx="3"/>
  </g>
  <text x="164" y="59" fill="#EAF4FC" font-family="Segoe UI, Arial, sans-serif" font-size="15" font-weight="700" letter-spacing="1.2">GRUPO 04 · UNIVERSIDAD NACIONAL DE COLOMBIA</text>
  <text x="164" y="84" fill="#A9D3F5" font-family="Segoe UI, Arial, sans-serif" font-size="13" font-weight="600">Estadística Descriptiva y Análisis Exploratorio de Datos (3006927) · 2026-2</text>
</svg>
```

::: {.portada-cuerpo}
[Informe General de Resultados]{.portada-kicker}

::: {.portada-titulo}
¿Cómo suena la estructura social?
:::

::: {.portada-subtitulo}
Radiografía socio-acústica de preferencias musicales y condiciones socioeconómicas en cohorte ampliada ($n = 55$)
:::

::: {.portada-meta-grid}
<div><span class="etiq">Unidad analítica</span><strong>55 participantes pareados</strong> ($2{,}445$ filas; $2{,}301$ pistas únicas; $1{,}167$ artistas)</div>
<div><span class="etiq">Fuentes musicales</span>Listas Spotify ($34$) + Declaradas ($21$), ReccoBeats, Deezer y MusicBrainz</div>
<div><span class="etiq">Corte transversal</span>Exploratorio (sin datos imputados; `codificacion_idioma.csv` pendiente)</div>
:::
:::
:::

::: {.indice-editorial}
::: {.indice-editorial-cols}
<div>
<div class="indice-titulo">Contenido</div>
<ul class="indice-lista">
  <li><a href="#introduccion">1. Introducción: La radiografía socio-acústica</a><span class="indice-tag">Sec. 1</span></li>
  <li><a href="#diagnostico-metodologico">2. Diagnóstico metodológico y puntos críticos</a><span class="indice-tag">Sec. 2</span></li>
  <li class="sub"><a href="#tablero-indicadores">Tabla 1. Tablero sintético de indicadores</a><span class="indice-tag">Tabla 1</span></li>
  <li><a href="#condiciones-generales">3. Condiciones generales de la población y paisaje sonoro</a><span class="indice-tag">Sec. 3</span></li>
  <li class="sub"><a href="#perfil-cohorte">Perfil sociodemográfico y hábitos digitales</a><span class="indice-tag">3.1</span></li>
  <li class="sub"><a href="#paisaje-univariado">Paisaje univariado pista vs. persona</a><span class="indice-tag">3.2</span></li>
  <li><a href="#resultados-estrategicos">4. Resultados estratégicos: Ejes de convergencia</a><span class="indice-tag">Sec. 4</span></li>
  <li class="sub"><a href="#eje-1">Eje 1 · Cohesión intrapersonal (ICC y Spearman-Brown)</a><span class="indice-tag">4.1</span></li>
  <li class="sub"><a href="#eje-2">Eje 2 · Memoria declarada vs. rastro Spotify y ráfagas</a><span class="indice-tag">4.2</span></li>
  <li class="sub"><a href="#eje-3">Eje 3 · Justificación estadística y cruces E1, E2, E3</a><span class="indice-tag">4.3</span></li>
  <li class="sub"><a href="#eje-4">Eje 4 · Cartografía PCA, clústeres y nodos divergentes</a><span class="indice-tag">4.4</span></li>
  <li><a href="#conclusiones">5. Conclusiones, limitaciones y pregunta abierta</a><span class="indice-tag">Sec. 5</span></li>
</ul>
</div>

<div>
<div class="indice-titulo">Tabla de Ilustraciones y Tablas</div>
<ul class="indice-lista">
  <li><a href="#ilustracion-1">Ilustración 1. Estructura etaria de la cohorte encuestada</a><span class="indice-tag">Fig. 1</span></li>
  <li><a href="#ilustracion-2">Ilustración 2. Perfil sociodemográfico y digital integral</a><span class="indice-tag">Fig. 2</span></li>
  <li><a href="#ilustracion-3">Ilustración 3. Boxplots de rasgos ReccoBeats [0, 1]</a><span class="indice-tag">Fig. 3</span></li>
  <li><a href="#ilustracion-4">Ilustración 4. Boxplots de métricas físicas y catálogo</a><span class="indice-tag">Fig. 4</span></li>
  <li><a href="#ilustracion-5">Ilustración 5. Densidad comparada: pistas vs. personas</a><span class="indice-tag">Fig. 5</span></li>
  <li><a href="#ilustracion-6">Ilustración 6. ICC y fiabilidad Spearman-Brown (k = 30 vs 50)</a><span class="indice-tag">Fig. 6</span></li>
  <li><a href="#ilustracion-7">Ilustración 7. Diversidad por captura y listas ráfaga</a><span class="indice-tag">Fig. 7</span></li>
  <li><a href="#ilustracion-8">Ilustración 8. Peso de géneros según ingreso del hogar (E2)</a><span class="indice-tag">Fig. 8</span></li>
  <li><a href="#ilustracion-9">Ilustración 9. Géneros según práctica instrumental (E3)</a><span class="indice-tag">Fig. 9</span></li>
  <li><a href="#ilustracion-10">Ilustración 10. Tempo mediano según estrato agrupado</a><span class="indice-tag">Fig. 10</span></li>
  <li><a href="#ilustracion-11">Ilustración 11. Paradoja de escucha intensiva (>3 h/día)</a><span class="indice-tag">Fig. 11</span></li>
  <li><a href="#ilustracion-12">Ilustración 12. Confusión entre ingreso e instrumento</a><span class="indice-tag">Fig. 12</span></li>
  <li><a href="#ilustracion-13">Ilustración 13. Cartografía PCA y clústeres de Ward</a><span class="indice-tag">Fig. 13</span></li>
</ul>
</div>
:::
:::

::: {.kpi-strip}
::: {.kpi-card .destacado}
[55]{.kpi-num}
[Participantes pareados]{.kpi-label}
[Meta mínima superada (+83 % sobre 30)]{.kpi-sub}
:::
::: {.kpi-card}
[2,445]{.kpi-num}
[Filas canción–persona]{.kpi-label}
[2,301 pistas únicas · 1,167 artistas]{.kpi-sub}
:::
::: {.kpi-card}
[95.5 %]{.kpi-num}
[Cobertura Deezer]{.kpi-label}
[91.2 % en género · 90.1 % MusicBrainz]{.kpi-sub}
:::
::: {.kpi-card}
[77.4 %]{.kpi-num}
[Audio ReccoBeats]{.kpi-label}
[1,892 pistas · 22.6 % NA sin imputar]{.kpi-sub}
:::
::: {.kpi-card}
[20.0 %]{.kpi-num}
[Estudiantes UNAL]{.kpi-label}
[11 de 55 (bajo techo de 33.3 %)]{.kpi-sub}
:::
::: {.kpi-card}
[1.534]{.kpi-num}
[Entropía Shannon med.]{.kpi-label}
[23.89 artistas esperados (k = 30)]{.kpi-sub}
:::
:::

---

## 1. Introducción: La radiografía socio-acústica como lente exploratoria {#introduccion}

Tomar una fotografía cuantitativa rigurosa sobre qué escucha una cohorte y en qué condiciones sociales vive permite revelar fracturas, simetrías y tensiones que pasan inadvertidas a simple vista. Cuando se analiza el gusto musical cotidiano, el sentido común suele oscilar entre dos simplificaciones: asumir que las preferencias son puramente individuales, o suponer que el estrato socioeconómico dicta mecánicamente lo que suena en los audífonos.

Este informe sintetiza el análisis descriptivo y exploratorio del **Grupo 04** sobre una **muestra ampliada intencionalmente a $55$ personas** y **$2{,}445$ registros canción–persona**, articulada en cuatro ejes estratégicos que superan la lectura fragmentada variable por variable. El grupo decidió ampliar el tamaño muestral desde el umbral mínimo de $30$ encuestados con el propósito explícito de fortalecer la estabilidad de los resúmenes descriptivos y atenuar celdas vacías en cruces categóricos, manteniendo a los estudiantes de la Universidad Nacional en **$11$ de $55$ ($20.0\ \%$)** —proporción inferior al límite de un tercio ($10/30 = 33.3\ \%$)—. En estricto respeto por la estructura jerárquica de los datos, toda asociación con variables sociales, educativas, económicas o de práctica instrumental se evalúa **exclusivamente a nivel persona ($n = 55$)**, evitando tratar las $2{,}445$ canciones como observaciones independientes.

---

## 2. Diagnóstico metodológico: Puntos críticos, gobernanza muestral y trazabilidad {#diagnostico-metodologico}

Antes de interpretar cualquier patrón sustantivo, la auditoría integral sobre `data/canciones/`, `data/raw/` y el formulario aplicado identifica **cinco puntos críticos estructurales** que acotan el alcance de los hallazgos:

::: {.caja-critica}
- **Asimetría de cobertura entre APIs musicales:** Sobre las $2{,}445$ filas retenidas (tope de $50$ canciones por persona), **Deezer** ofrece la cobertura más robusta —**$95.5\ \%$** en ranking de popularidad (`dz_rank`) y **$91.2\ \%$** en género principal de álbum—, tras validar $645$ de $710$ búsquedas de listas declaradas y descartar $65$ emparejamientos de baja similitud léxica para evitar falsos positivos. **MusicBrainz** cubre el **$90.1\ \%$** en país o área del artista, mientras **ReccoBeats** alcanza un **$77.4\ \%$** de completitud acústica ($1{,}892$ pistas: $77.2\ \%$ en Spotify y $77.8\ \%$ en declaradas mediante puente ISRC recuperado vía Deezer), preservando el $22.6\ \%$ faltante como `NA` sin imputar.
- **Codificación lingüística completada (`data/codificacion_idioma.csv`):** Las $2{,}301$ canciones únicas ($2{,}445$ registros canción–persona) fueron clasificadas en **español ($1{,}054$; $45.8\ \%$)**, **inglés ($1{,}016$; $44.2\ \%$)**, **otro idioma ($168$; $7.3\ \%$)**, **instrumental ($53$; $2.3\ \%$)**, **multilingüe ($9$; $0.4\ \%$)** y **desconocido ($1$; $0.04\ \%$)**, evitando inferir idioma por país del artista. Con ello quedan resueltas empíricamente la **Pregunta Específica 1 (E1)** y el componente idiomático de **E3**.
- **Artefacto conductual de "listas ráfaga" en Spotify:** Al revisar los sellos temporales (`added_at`) de las $34$ listas exportadas desde Spotify, **$14$ participantes ($41.2\ \%$)** registran amplitudes inferiores a $2$ horas (`0.00` a `1.35` h), revelando compilación manual en una sola sesión bajo sesgo de disponibilidad inmediata.
- **Depuración auditable y trazabilidad de preguntas:** El formulario acumuló $57$ respuestas válidas con consentimiento; tras resolver el envío duplicado de `G04-P11` conservando el más reciente (`10/12/2026`), quedaron $56$ códigos únicos, de los cuales `G04-P56` carece de lista musical asociada, consolidando **$n = 55$ personas pareadas**. Asimismo, se documenta que el **9 de diciembre de 2026** se ajustaron las preguntas **General**, **E2** y **E3** para alinearlas con las columnas **F** (estrato), **J** (ingreso) y **T** (práctica instrumental) efectivamente medidas en el formulario.
- **Repertorio compartido y anomalías puntuales sin alteración de crudos:** Apenas **$132$ de $2{,}301$ pistas ($5.7\ \%$)** aparecen en dos o más participantes ($12$ compartidas por $3$ personas y $120$ por $2$). Se preservan sin manipulación: `G04-P33` con $25$ canciones declaradas ($< 30$, excluida de rarefacción $k = 30$), `G04-P53` con contradicción entre tipo de cuenta (*Gratuita*) y canciones guardadas (*"No utilizo Spotify"*, tratada como declarada), y $2$ no respuestas en estrato ($3.6\ \%$) y $2$ en ingreso ($3.6\ \%$), tratadas como `NA`.
:::

::: {.bloque-barras-prop}
<div class="prop-titulo">Composición estructural de la cohorte pareada (n = 55, proporción sobre el 100 %)</div>
<div class="prop-fila">
  <div class="prop-etq"><span>Vía efectiva de captura</span><span>Spotify orgánica 36.4 % · Ráfaga (&lt;2 h) 25.5 % · Declarada 38.2 %</span></div>
  <div class="prop-track">
    <div class="prop-seg seg-navy"  style="width: 36.4%;">Orgánica 20</div>
    <div class="prop-seg seg-steel" style="width: 25.4%;">Ráfaga 14</div>
    <div class="prop-seg seg-light" style="width: 38.2%;">Declarada 21</div>
  </div>
</div>
<div class="prop-fila">
  <div class="prop-etq"><span>Estratificación socioeconómica (Col. F)</span><span>Estratos 1–2: 40.0 % · Estrato 3: 36.4 % · Estratos 4–5: 20.0 % · NA: 3.6 %</span></div>
  <div class="prop-track">
    <div class="prop-seg seg-light" style="width: 40.0%;">Estratos 1–2 (22)</div>
    <div class="prop-seg seg-steel" style="width: 36.4%;">Estrato 3 (20)</div>
    <div class="prop-seg seg-navy"  style="width: 20.0%;">4–5 (11)</div>
    <div class="prop-seg seg-mid"   style="width: 3.6%;"></div>
  </div>
</div>
<div class="prop-fila">
  <div class="prop-etq"><span>Práctica instrumental (Col. T)</span><span>Actual 18.2 % · Anterior 34.5 % · Nunca 47.3 %</span></div>
  <div class="prop-track">
    <div class="prop-seg seg-navy"  style="width: 18.2%;">Actual 10</div>
    <div class="prop-seg seg-steel" style="width: 34.5%;">Anterior 19</div>
    <div class="prop-seg seg-light" style="width: 47.3%;">Nunca 26</div>
  </div>
</div>
:::

### Tabla 1. Tablero sintético de indicadores socioeconómicos y acústicos (Grupo 04, $n = 55$) {#tablero-indicadores}

::: {.leyenda-semaforo}
<span><span class="dot dot-steel">●</span> Cobertura / cumplimiento favorable</span>
<span><span class="dot dot-mid">●</span> Tendencia estructural o perfil predominante</span>
<span><span class="dot dot-navy">●</span> Brecha, sesgo muestral o punto crítico de atención</span>
:::

::: {.tabla-wrap}
<table>
  <thead>
    <tr>
      <th>Dimensión analítica</th>
      <th>Indicador empírico observado</th>
      <th style="text-align:center;">Estado</th>
      <th>Lectura diagnóstica</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong>Muestra pareada efectiva</strong></td>
      <td>55 personas (2,445 filas; 2,301 pistas únicas; 1,167 artistas)</td>
      <td style="text-align:center;"><span class="dot dot-steel">●</span></td>
      <td>Ampliación intencional sobre el mínimo de 30 con 5 formatos unificados</td>
    </tr>
    <tr>
      <td><strong>Vía de captura musical</strong></td>
      <td>34 Spotify (61.8 %) / 21 Declaradas (38.2 %)</td>
      <td style="text-align:center;"><span class="dot dot-navy">●</span></td>
      <td>14 listas Spotify (41.2 %) son listas ráfaga (&lt; 2 h de amplitud temporal)</td>
    </tr>
    <tr>
      <td><strong>Participación universitaria (UNAL)</strong></td>
      <td>11 / 55 (20.0 %) UNAL vs. 44 / 55 (80.0 %) externos</td>
      <td style="text-align:center;"><span class="dot dot-steel">●</span></td>
      <td>Alta apertura externa (80.0 %), por debajo del techo proporcional de 1/3</td>
    </tr>
    <tr>
      <td><strong>Territorialidad y urbanización</strong></td>
      <td>94.5 % urbana (52) / 5.5 % rural (3); Medellín 52.7 %</td>
      <td style="text-align:center;"><span class="dot dot-navy">●</span></td>
      <td>Fuerte concentración en el Valle de Aburrá (69.1 %); baja cobertura rural</td>
    </tr>
    <tr>
      <td><strong>Estructura etaria</strong></td>
      <td>Mediana 19 años (RIC 4); Media 20.29 (DE 2.87); asimetría 0.62</td>
      <td style="text-align:center;"><span class="dot dot-navy">●</span></td>
      <td>Cohorte joven (15–27 años); restringe comparaciones intergeneracionales</td>
    </tr>
    <tr>
      <td><strong>Distribución por sexo</strong></td>
      <td>34 Hombres (61.8 %) / 20 Mujeres (36.4 %) / 1 NR (1.8 %)</td>
      <td style="text-align:center;"><span class="dot dot-mid">●</span></td>
      <td>Predominio masculino muestral que exige cautela en cruces por sexo</td>
    </tr>
    <tr>
      <td><strong>Estratificación de la vivienda</strong></td>
      <td>Estratos 1–3: 42 / 53 válidos (76.4 %); 4–5: 11 (20.0 %); 2 NA</td>
      <td style="text-align:center;"><span class="dot dot-mid">●</span></td>
      <td>Base concentrada en estratos bajos y medios; sin representación de estrato 6</td>
    </tr>
    <tr>
      <td><strong>Ingreso mensual del hogar</strong></td>
      <td>1–4 SMMLV: 41 / 53 válidos (74.5 %); &lt;1: 4; &gt;4: 8; 2 NA</td>
      <td style="text-align:center;"><span class="dot dot-mid">●</span></td>
      <td>Concentración en ingresos medio-bajos (40.0 % en 1–2 SMMLV)</td>
    </tr>
    <tr>
      <td><strong>Ocupación y capital educativo</strong></td>
      <td>72.7 % estudia; 21.8 % trabaja; 32.7 % padres con educación superior</td>
      <td style="text-align:center;"><span class="dot dot-mid">●</span></td>
      <td>Capital educativo parental superior duplica al propio por juventud de la cohorte</td>
    </tr>
    <tr>
      <td><strong>Acceso digital a Spotify</strong></td>
      <td>27 Premium (49.1 %) / 16 Gratuita (29.1 %) / 12 No usa (21.8 %)</td>
      <td style="text-align:center;"><span class="dot dot-steel">●</span></td>
      <td>Casi la mitad posee suscripción paga; 2 cuentas Premium tienen &lt;30 guardadas</td>
    </tr>
    <tr>
      <td><strong>Intensidad y contexto de escucha</strong></td>
      <td>89.1 % escucha &gt; 1 h/día (38.2 % &gt; 3 h); 27.3 % en desplazamientos</td>
      <td style="text-align:center;"><span class="dot dot-mid">●</span></td>
      <td>La música acompaña principalmente movilidad urbana (27.3 %) y estudio (21.8 %)</td>
    </tr>
    <tr>
      <td><strong>Formación musical (Col. T)</strong></td>
      <td>29 Sí (34.5 % antes, 18.2 % actual) vs. 26 Nunca (47.3 %)</td>
      <td style="text-align:center;"><span class="dot dot-steel">●</span></td>
      <td>Balance casi paritario; fuertemente asociado con el tramo de ingreso</td>
    </tr>
    <tr>
      <td><strong>Cobertura de fuentes musicales</strong></td>
      <td>Deezer 95.5 % rank / 91.2 % género · MB 90.1 % · ReccoBeats 77.4 %</td>
      <td style="text-align:center;"><span class="dot dot-steel">●</span></td>
      <td>Alta cobertura de catálogo y origen; 22.6 % sin rasgos de audio queda como NA</td>
    </tr>
    <tr>
      <td><strong>Codificación de idioma</strong></td>
      <td>2,301 / 2,301 pistas únicas (45.8 % esp. · 44.2 % ing. · 7.3 % otro)</td>
      <td style="text-align:center;"><span class="dot dot-steel">●</span></td>
      <td>Habilita E1 y E3; mediana personal de inglés = 52.2 %</td>
    </tr>
    <tr>
      <td><strong>Diversidad y época (k = 30)</strong></td>
      <td>Artistas esperados med. = 23.89; Shannon med. = 1.534; Año med. = 2016</td>
      <td style="text-align:center;"><span class="dot dot-mid">●</span></td>
      <td>Alta diversidad intra-lista (94.3 % de pistas no se repiten entre participantes)</td>
    </tr>
  </tbody>
</table>
:::

---

## 3. Condiciones generales de la población y paisaje sonoro (Análisis univariado) {#condiciones-generales}

### 3.1. Perfil sociodemográfico y digital completo de la cohorte ($n = 55$) {#perfil-cohorte}

La caracterización poblacional configura un **ecosistema juvenil predominantemente urbano y estudiantil**, centrado en edades entre **$18$ y $22$ años** (mediana **$19$**, Q25 $= 18$, Q75 $= 22$, RIC $= 4$; media **$20.29$**, DE $= 2.87$, asimetría $= 0.62$, rango $15\text{–}27$). Territorialmente, el núcleo gravita en el Valle de Aburrá —**Medellín ($29$, $52.7\ \%$)**, **Bello ($7$, $12.7\ \%$)**, San Antonio de Prado ($2$, $3.6\ \%$), Envigado ($1$, $1.8\ \%$), La Estrella ($1$, $1.8\ \%$) y Antioquia sin municipio específico ($3$, $5.5\ \%$)—, complementado con Bogotá ($4$, $7.3\ \%$), Cali ($2$, $3.6\ \%$), Puerto Nare, Santa Marta, Valledupar, La Vega (Cundinamarca), Santa Mónica y Mar Chiquita, Argentina (`G04-P42`). Apenas $3$ participantes residen en zona rural ($5.5\ \%$: `G04-P07`, `G04-P38` y `G04-P42`).

::: {.par-editorial}
<div>
<a id="ilustracion-1"></a>
<div class="ilustracion-titulo">Ilustración 1. Estructura etaria de la cohorte encuestada (n = 55)</div>

![](figuras/F1a_estructura_etaria.png)
</div>

::: {.nota-lateral}
#### Lectura demográfica clave
La concentración juvenil (75 % con $\le 22$ años y asimetría positiva `0.62`) explica la alta proporción de estudiantes (**$72.7\ \%$**) y el salto educativo intergeneracional: mientras la cohorte aún cursa secundaria, media, técnica, tecnología o pregrado, el **$32.7\ \%$** de sus madres o padres ya completó educación superior o posgrado. La ausencia de mayores de 27 años acota el alcance etario de las comparaciones de nostalgia musical.
:::
:::

En el plano socioeconómico, **tres de cada cuatro participantes válidos** pertenecen a **estratos $1\text{–}3$** ($18.2\ \%$ estrato $1$, $21.8\ \%$ estrato $2$, $36.4\ \%$ estrato $3$; estrato $4 = 16.4\ \%$, estrato $5 = 3.6\ \%$, $2$ NR/no aplica $= 3.6\ \%$) y declaran ingresos familiares entre **$1$ y $4$ SMMLV** ($40.0\ \%$ en $1\text{–}2$ SMMLV y $34.5\ \%$ en $2\text{–}4$ SMMLV; extremos $<1$, $4\text{–}6$ y $>6$ SMMLV con $7.3\ \%$ cada uno; $2$ NR $= 3.6\ \%$). En ocupación predomina el estudio ($72.7\ \%$), seguido por empleo ($12.7\ \%$), independiente ($9.1\ \%$), desempleo ($3.6\ \%$) y hogar ($1.8\ \%$). El nivel educativo propio se reparte entre secundaria ($23.6\ \%$), media ($23.6\ \%$), técnico ($18.2\ \%$), tecnológico ($16.4\ \%$), universitario ($14.5\ \%$) y especialización ($1.8\ \%$); el nivel parental más alto alcanza educación superior o posgrado en **$32.7\ \%$** ($20.0\ \%$ universitario, $7.3\ \%$ especialización, $5.5\ \%$ maestría), junto a primaria ($12.7\ \%$), secundaria ($21.8\ \%$), media ($12.7\ \%$), técnico ($7.3\ \%$), tecnológico ($9.1\ \%$) y NR ($3.6\ \%$).

En **hábitos digitales y variables propias del grupo**, el acceso combina **Premium ($49.1\ \%$)**, **Gratuita ($29.1\ \%$)** y **no usuarios ($21.8\ \%$)**; las canciones guardadas se distribuyen en $50$ o más ($65.5\ \%$), $30\text{–}49$ ($7.3\ \%$), $<30$ ($3.6\ \%$) y no utiliza ($23.6\ \%$). La exposición sonora diaria supera $1\text{ h}$ en **$89.1\ \%$** ($50.9\ \%$ de $1\text{–}3\text{ h}$; $38.2\ \% > 3\text{ h}$), concentrándose en **desplazamientos ($27.3\ \%$)**, **estudio ($21.8\ \%$)**, tareas del hogar ($16.4\ \%$), ocio/descanso ($14.5\ \%$), trabajo ($7.3\ \%$), actividad física ($5.5\ \%$), otra situación ($5.5\ \%$) e independiente ($1.8\ \%$). La **práctica instrumental** divide casi por mitades al grupo: **$29$ con experiencia ($19$ antes, $10$ actual)** frente a **$26$ nunca ($47.3\ \%$)**.

<a id="ilustracion-2"></a>
<div class="ilustracion-titulo">Ilustración 2. Perfil sociodemográfico y digital integral de los participantes (n = 55)</div>

![](figuras/F1_perfil_sociodemografico.png)

### 3.2. Paisaje univariado de métricas musicales ($n_{\text{pistas}} = 2{,}301$ vs. $n_{\text{personas}} = 55$) {#paisaje-univariado}

El examen conjunto de ReccoBeats, Deezer y MusicBrainz revela un **ecosistema sonoro contemporáneo, vocal y de alta energía**, con fuerte contraste entre la variabilidad extrema de pistas individuales y la compresión de promedios al agregar por persona:

- **Pistas únicas ($n = 2{,}301$):** Predominan danzabilidad (**mediana `0.661`**, media `0.635`, DE `0.156`, RIC `0.223`, asimetría `-0.46`), energía (**`0.699`**, media `0.672`, RIC `0.272`, `-0.63`), valencia (**`0.575`**, RIC `0.400`, `-0.20`), tempo (**`119.08 BPM`**, media `121.67`, RIC `43.00`, `+0.54`), sonoridad (**`-6.215 dB`**, `-2.90`) y duración (**`3.61 min`**, RIC `1.08`). Por el contrario, `instrumentalness` (`mediana 0.000`, asimetría `+3.68`), `speechiness` (`0.052`, `+2.55`), `liveness` (`0.124`, `+2.14`) y `acousticness` (`0.158`, `+1.01`) muestran marcada asimetría positiva hacia colas de nicho. El repertorio es reciente (año mediano **`2017`**, Q25 `2009`, Q75 `2023`, rango `1959–2026`) y vigente (`popularidad_spotify` mediana `70`; `dz_rank` `504,626`).
- **Cartografía de géneros, idiomas y países:** En idioma (`data/codificacion_idioma.csv`), el repertorio único se reparte entre **español ($1{,}054$; $45.8\ \%$)** e **inglés ($1{,}016$; $44.2\ \%$)**, seguidos por **otro idioma ($168$; $7.3\ \%$)**, **instrumental ($53$; $2.3\ \%$)**, **multilingüe ($9$)** y **desconocido ($1$)**. Deezer concentra **Pop** ($518$ pistas únicas), **Rap/Hip Hop** ($338$), **Latino** ($323$), **Alternativo** ($290$), **Rock** ($174$), **Música Asiática** ($124$), **Reggaetón** ($85$), **Electro** ($77$), **R&B** ($65$), **Dance** ($63$), **Películas/Juegos** ($51$) y **Música Mexicana** ($38$). MusicBrainz ancla el origen en **Estados Unidos** ($520$, $22.6\ \%$), **Puerto Rico** ($274$, $11.9\ \%$), **Colombia** ($238$, $10.3\ \%$), **Reino Unido** ($166$, $7.2\ \%$) y **Corea del Sur** ($129$, $5.6\ \%$), seguidos por México ($90$) y Canadá ($73$).

<a id="ilustracion-2b"></a>
<div class="ilustracion-titulo">Ilustración 2B. Distribución univariada del idioma de las canciones (n = 2,301 pistas únicas)</div>

![](figuras/F2c_idioma_univariado.png)
- **Compresión ecológica a nivel persona ($n = 55$):** Al resumir por participante (medias, DE, medianas y RIC en la `Tabla 2B` del documento técnico), la media de `media_danceability` es **`0.635`** (DE `0.065`; mediana de medianas `0.649`), `media_energy` **`0.672`** (DE `0.071`; mediana `0.702`), `media_valence` **`0.569`** (DE `0.108`; mediana `0.567`), `mediana_tempo` **`119.60 BPM`** (RIC `11.85`) y `prop_explicito` **`0.143`** (RIC `0.180`, rango `0.000`–`0.820`).

<a id="ilustracion-3"></a>
<div class="ilustracion-titulo">Ilustración 3. Dispersión de los rasgos ReccoBeats en escala [0, 1] sobre pistas únicas</div>

![](figuras/F2a_boxplots_rasgos_01.png)

<a id="ilustracion-4"></a>
<div class="ilustracion-titulo">Ilustración 4. Diagramas de caja de métricas físicas, temporalidad y popularidad de catálogo</div>

![](figuras/F2b_boxplots_escala_libre.png)

::: {.par-editorial .invertido}
::: {.nota-lateral}
#### Efecto de agregación pista vs. persona
Al pasar del nivel pista ($n \le 2{,}301$) al nivel persona ($n = 55$), desaparecen los valores atípicos extremos (como canciones puramente instrumentales o lanzamientos de los años 60). Las curvas de densidad personal se estrechan alrededor de la zona central (`danceability ~ 0.65`, `energy ~ 0.70`, `año ~ 2016`), confirmando por qué la unidad de análisis socioeconómica debe ser exclusivamente la persona.
:::

<div>
<a id="ilustracion-5"></a>
<div class="ilustracion-titulo">Ilustración 5. Compresión ecológica del gusto: comparación de densidades pista vs. persona</div>

![](figuras/F2_paisaje_acustico_univariado.png)
</div>
:::

---

## 4. Resultados estratégicos: Ejes de convergencia socio-acústica {#resultados-estrategicos}

### 4.1. Eje 1 — Cohesión intrapersonal frente a firma identitaria {#eje-1}

La descomposición de varianza mediante modelos lineales mixtos nulos responde una pregunta metodológica central: **¿qué rasgo distingue realmente a una persona de otra, y cuántas canciones bastan para estabilizar su perfil?**

1. **Predominio de la variación dentro de cada lista en rasgos físicos:** Los **ICC** de ReccoBeats oscilan entre **`0.009`** (`liveness`) y **`0.027`** (`tempo`), llegando apenas a **`0.106`–`0.160`** en `loudness` (`0.106`), `energy` (`0.120`), `instrumentalness` (`0.120`), `danceability` (`0.150`), `speechiness` (`0.154`), `valence` (`0.155`) y `acousticness` (`0.160`). Una misma persona combina pistas acústicas suaves y cortes bailables en una misma lista.
2. **La época y el grado de masividad son la verdadera huella personal:** Los mayores ICC corresponden a **`dz_rank` (`0.327`)** y **`anio_efectivo` (`0.260`)**: los oyentes se diferencian mucho más por la década de su repertorio y su cercanía al *mainstream* que por el tempo promedio.
3. **Estabilidad de la ventana de 30 frente a 50 canciones:** Con la fórmula de **Spearman-Brown**, $k = 30$ canciones alcanzan fiabilidades de **`0.781` a `0.851`** en rasgos centrales (y **`0.913`–`0.936`** en año y ranking), subiendo a **`0.856`–`0.905`** en $k = 50$. En los $29$ usuarios Spotify con lista completa de $50$ temas, las correlaciones entre primeras $30$ vs. $50$ canciones alcanzan **$r = 0.925$ a $0.956$** (Spearman `0.898`–`0.953`) y diferencias absolutas medias $< 0.032$ en $[0,1]$; solo `tempo` ($r = 0.857$) y `liveness` muestran menor estabilidad.

<a id="ilustracion-6"></a>
<div class="ilustracion-titulo">Ilustración 6. Coeficiente de correlación intraclase (ICC) y proyección Spearman-Brown (k = 30 vs. k = 50)</div>

![](figuras/F3a_icc_spearman_brown.png)

### 4.2. Eje 2 — Memoria declarada frente a rastro algorítmico (y listas ráfaga) {#eje-2}

Al comparar las listas exportadas de **Spotify ($n = 34$)** con las listas **declaradas de memoria ($n = 21$)**, **los promedios acústicos resultan estadísticamente indistinguibles**: danzabilidad (`0.645` vs. `0.678`, Wilcoxon $p = 0.82$), energía (`0.694` vs. `0.711`, $p = 0.82$), valencia (`0.561` vs. `0.588`, $p = 0.38$), duración (`3.70` vs. `3.72 min`, $p = 0.34$), contenido explícito (`0.160` vs. `0.138`, $p = 0.68$) y año (`2017` vs. `2015`, $p = 0.52$).

Las brechas emergen en la **diversidad rarefactada ($k = 30$)**:

- **Mayor amplitud genérica en la memoria declarada:** Entre las listas con cobertura $\ge 30$ en Deezer, las **declaradas ($n = 9$)** alcanzan mayor entropía de Shannon que **Spotify ($n = 34$)** (**`1.615`** vs. **`1.470`**, Wilcoxon $p = 0.0493$) y mayor riqueza de artistas (**`26.68`** vs. **`23.42`**, $p = 0.113$). Quien recuerda sus favoritas evoca un mapa amplio de su identidad musical, mientras Spotify captura rachas concentradas.
- **Compresión en las "listas ráfaga" de Spotify:** Dentro de Spotify, las **$14$ listas armadas en menos de $2$ horas** caen frente a las $20$ listas orgánicas ($\ge 2$ h) tanto en artistas esperados (**`19.77`** vs. **`23.80`**) como en entropía de géneros (**`1.187`** vs. **`1.550`**).

<a id="ilustracion-7"></a>
<div class="ilustracion-titulo">Ilustración 7. Riqueza artística rarefactada (k = 30) según vía efectiva de recolección y efecto ráfaga</div>

![](figuras/F3b_diversidad_origen_rafaga.png)

### 4.3. Eje 3 — Justificación estadística y convergencias socio-acústicas {#eje-3}

#### Tabla 2. Matriz de justificación metodológica de gráficos y medidas de asociación

| Relación bivariada | Gráfico y medida elegida | Por qué esta medida y no otra (sustentación) |
|:---|:---|:---|
| **E1:** Estrato (ordinal) $\times$ % inglés / Tempo (cuantitativa) | Cajas por estrato + correlación de **Spearman ($\rho$)** | Estrato es ordinal y las métricas son acotadas o asimétricas; Spearman evalúa monotonía sin exigir normalidad ni linealidad (frente a Pearson). |
| **E2:** Ingreso (ordinal) $\times$ Género modal (nominal) | Mapa de calor + tabla + **V de Cramér descriptiva** | Con $n = 53$ y $93.3\ \%$ de celdas esperadas $< 5$, una prueba $\chi^2$ formal sería inválida; V de Cramér resume únicamente magnitud descriptiva. |
| **E3a:** Práctica instrumental $\times$ Género modal | Barras agrupadas + **V de Cramér descriptiva** | Ante $75\ \%$ de celdas esperadas $< 5$, evita inferencias asintóticas espurias y mide solo intensidad relativa. |
| **E3b / Origen:** Grupos independientes $\times$ Métricas continuas | Cajas con puntos + **medianas + Wilcoxon-Mann-Whitney** | Las distribuciones por persona presentan asimetría y tamaños desiguales; Wilcoxon compara rangos sin normalidad ni homocedasticidad (frente a $t$). |
| **Horas diarias de música** (ordinal) $\times$ Antigüedad y Shannon | Cajas con puntos + **Spearman ($\rho$)** | Escala ordinal de $3$ categorías frente a variables continuas asimétricas; captura dirección monotónica sin asumir intervalos equidistantes. |

#### Cruces principales a nivel persona ($n = 55$)

- **E1 (Estrato socioeconómico e idioma / acústica):** Con las $2{,}301$ canciones únicas codificadas ($n = 53$ válidos en estrato), **no se observa relación monotónica entre el estrato y la proporción en inglés** (Spearman **$\rho = -0.005$, $p = 0.972$**; Kruskal–Wallis $p = 0.900$): los estratos `1–2` ($n = 22$, mediana **`51.6 %`**), `3` ($n = 20$, **`56.4 %`**) y `4–5` ($n = 11$, **`52.2 %`**) comparten niveles muy cercanos de escucha angloparlante. En cambio, al cruzar el estrato agrupado con el **tempo mediano** surge una relación negativa nítida (Spearman **$\rho = -0.361$, $p = 0.0079$**): estratos `1–2` escuchan ritmos más rápidos (**`120.5 BPM`**), seguidos por estrato `3` (**`117.3 BPM`**) y estratos `4–5` (**`113.1 BPM`**).

<a id="ilustracion-7b"></a>
<div class="ilustracion-titulo">Ilustración 7B. E1: Proporción de canciones en inglés por estrato socioeconómico agrupado (n = 53)</div>

![](figuras/F4d_estrato_ingles.png)
- **E2 (Ingreso mensual del hogar y género predominante):** Sobre $n = 53$ válidos ($2$ NR), la relación ingreso $\times$ género modal arroja **V de Cramér descriptiva `0.234`** ($93.3\ \%$ de celdas esperadas $< 5$). El **Pop** domina los tramos intermedios (`40.9 %` modal en `1–2 SMMLV`, `36.8 %` en `2–4 SMMLV` y `75.0 %` en `4–6 SMMLV`), mientras `< 1 SMMLV` ($n = 4$) se inclina en peso medio hacia **Alternativo** (`31 %`) y Pop (`29 %`), y en `> 6 SMMLV` ($n = 4$) desaparece el Pop modal (`0` listas; `8 %` de peso) frente a **Música Asiática** (`24 %`) y **Alternativo** (`19 %`).

::: {.par-editorial}
<div>
<a id="ilustracion-8"></a>
<div class="ilustracion-titulo">Ilustración 8. Peso promedio de cada género (Deezer) según ingreso mensual del hogar (E2)</div>

![](figuras/E2b_generos_ingreso_calor.png)
</div>

::: {.nota-lateral}
#### Lectura transversal de E2
El mapa de calor muestra que el consumo musical no se fragmenta en guetos estancos: **Pop, Rap/Hip Hop y Latino** aparecen en todos los tramos de ingreso. La bifurcación ocurre en los extremos: `< 1 SMMLV` amplifica **Alternativo**, mientras `> 6 SMMLV` desplaza el centro hacia **Música Asiática** (`24 %`) y **Alternativo** (`19 %`), reflejando nichos culturales específicos en grupos pequeños ($n = 4$).
:::
:::

- **E3 (Práctica instrumental, género, idioma y confusión económica):** En la comparación binaria ($n = 29$ con práctica vs. $n = 26$ sin práctica), tampoco difieren ni el género modal (**V de Cramér = `0.111`**; Pop lidera con `37.9 %` vs. `34.6 %`) ni la proporción de canciones en inglés (**`52.2 %`** vs. **`53.0 %`**, Wilcoxon $p = 0.748$). Sin embargo, al separar los tres niveles, el **$40.0\ \%$ ($4/10$) de quienes tocan actualmente** converge en **Alternativo**, y el grupo con experiencia instrumental escucha canciones con **tempo mediano significativamente menor (`116.7` vs. `120.1 BPM`, Wilcoxon $p = 0.0466$)**.

::: {.caja-alerta}
**Alerta metodológica de confusión (Ingreso $\times$ Instrumento):** El **$100\ \%$ ($4/4$) en `> 6 SMMLV`** y el **$75\ \%$ ($3/4$) en `4–6 SMMLV`** tocan o han tocado instrumento, frente a solo **$31.6\ \%$ ($6/19$) en `2–4 SMMLV`**. Parte de las diferencias atribuidas a formación musical co-varían con el capital económico del hogar.
:::

<a id="ilustracion-9"></a>
<div class="ilustracion-titulo">Ilustración 9. Peso promedio de cada género (Deezer) según práctica instrumental (E3)</div>

![](figuras/E3c_generos_instrumento.png)

- **Hallazgos transversales adicionales — La "Paradoja de la Escucha Intensiva", edad, sexo y UNAL:**
  - **Paradoja de horas diarias de escucha:** Quienes escuchan **$> 3\text{ h/día}$ ($n = 21$)** oyen música significativamente **más reciente** ($\rho = +0.335, p = 0.012$; mediana `2018` vs. `2014` en $< 1\text{ h/día}$; antigüedad media `9.14` vs. `14.21` años, $\rho = -0.352, p = 0.008$) y exhiben **menor diversidad tanto de géneros** (Shannon bruto $\rho = -0.313, p = 0.0198$: `1.229` vs. `1.616`) **como de artistas** ($k = 30$, $\rho = -0.284, p = 0.0375$: `21.02` vs. `25.96`).
  - **Brecha UNAL vs. externos:** Los estudiantes UNAL ($n = 11$) muestran mayor **entropía de Shannon rarefactada** que los externos (**`1.645`** vs. **`1.470`**, Wilcoxon $p = 0.0336$), sin diferencias en estrato ni ingreso.
  - **Edad y sexo:** A mayor edad ($15\text{–}27$) crece ligeramente la instrumentalidad ($\rho = +0.311, p = 0.0209$) y tiende a bajar la valencia ($\rho = -0.254, p = 0.062$). Los hombres presentan mayor duración mediana (`3.81` vs. `3.63 min`, $p = 0.0275$) y las mujeres mayor sonoridad (`-5.93` vs. `-6.28 dB`, $p = 0.0369$).

<a id="ilustracion-10"></a>
<div class="ilustracion-titulo">Ilustración 10. Descenso del tempo mediano a medida que aumenta el estrato agrupado</div>

![](figuras/F4a_estrato_tempo.png)

<a id="ilustracion-11"></a>
<div class="ilustracion-titulo">Ilustración 11. Paradoja de la escucha intensiva: más de 3 horas diarias reduce la entropía de géneros</div>

![](figuras/F4b_paradoja_horas_shannon.png)

<a id="ilustracion-12"></a>
<div class="ilustracion-titulo">Ilustración 12. Confusión socioeconómica entre tramo de ingreso y práctica instrumental</div>

![](figuras/F4c_confusion_ingreso_instrumento.png)

### 4.4. Eje 4 — Cartografía multivariada (PCA y Clústeres de Ward) y nodos divergentes {#eje-4}

El **Análisis de Componentes Principales (PCA)** sobre $10$ métricas musicales agregadas por persona ($n = 55$) condensa el **$65.0\ \%$** de la varianza total en tres ejes (**PC1 = `26.6 %`**, **PC2 = `23.7 %`**, **PC3 = `14.7 %`**):

- **PC1 (*Vitalidad Mainstream vs. Contemplación Acústico-Instrumental*):** Cargas negativas en sonoridad (`-0.458`), danzabilidad (`-0.451`), valencia (`-0.380`) y energía (`-0.366`), opuestas a instrumentalidad (`+0.323`) y acusticidad (`+0.230`).
- **PC2 (*Narrativa Urbana Explícita vs. Ritmo Veloz/Energético*):** Cargas positivas en acusticidad (`+0.436`), locuacidad (`+0.434`), proporción explícita (`+0.345`) y danzabilidad (`+0.306`), opuestas a energía (`-0.430`) y tempo (`-0.367`).

::: {.cluster-grid}
::: {.cluster-card}
[Clúster 1 · n = 37 (67.3 %)]{.cluster-badge}
**Pulso Urbano-Pop de Alta Energía**  
Máxima danzabilidad (`0.681`), energía (`0.731`), valencia (`0.623`) y volumen (`-5.84 dB`). Dominado por Pop ($13$), Latino ($8$) y Alternativo ($6$). Solo `43.2 %` reporta práctica instrumental.
:::
::: {.cluster-card .c2}
[Clúster 2 · n = 16 (29.1 %)]{.cluster-badge}
**Ecosistema Acústico-Narrativo**  
Menor energía (`0.605`) y valencia (`0.494`), mayor acusticidad (`0.302`) y menor compresión (`-7.30 dB`). Reúne Pop ($7$) y Rap/Hip Hop ($5$), con **`68.8 %` (`11/16`) con formación musical**.
:::
::: {.cluster-card .c3}
[Clúster 3 · n = 2 (3.6 %)]{.cluster-badge}
**Vanguardia Atmosférica-Instrumental**  
Extremo derecho de PC1 (`G04-P03` y `G04-P35`). Única agrupación con instrumentalidad mediana no nula (`0.0524`), baja valencia (`0.394`), **`100 %` Alternativo** y **`100 %` práctica instrumental**.
:::
:::

<a id="ilustracion-13"></a>
<div class="ilustracion-titulo">Ilustración 13. Cartografía multivariada (PCA y clústeres jerárquicos de Ward, k = 3) con nodos divergentes</div>

![](figuras/F5_cartografia_pca_clusters.png)

#### Tabla 3. Nodos divergentes identificados con contexto empírico de entrevista

| Código | Perfil socioeconómico | Métrica extrema / contraste | Contexto musical observado |
|:---|:---|:---|:---|
| **`G04-P09`** | 17 años, hombre, estrato 2, `1–2` SMMLV, UNAL, toca instrumento | **Año mediano `1988`** (más antiguo de toda la muestra) | A contramano de la hipótesis etaria, su lista Spotify ($0.14\text{ h}$) prioriza rock y pop clásico (*Guns N' Roses*, *10cc*, *Hall & Oates*, *America*) |
| **`G04-P29`** | 18 años, mujer, estrato 3, `> 6` SMMLV, Medellín, ex-música | **Entropía mínima (`0.230`)** y PC1 más negativo (`-3.01`) | $46$ de sus $50$ pistas ($92\ \%$) pertenecen a *Música Asiática* (*Stray Kids*, *TXT*, *BTS*, *TWICE*), con apenas $2\ \%$ explícito |
| **`G04-P34`** | 18 años, hombre, estrato 4, `4–6` SMMLV, Bello, ex-músico | **Entropía máxima (`2.414`, 15 géneros)** y `0 %` explícito | Lista declarada enciclopédica: bandas sonoras (*John Williams*), jazz (*Miles Davis*), neoclásico (*Einaudi*), *Bob Marley* y metal |
| **`G04-P35`** | 21 años, hombre, estrato 3, `> 6` SMMLV, Antioquia, ex-músico | **PC1 máximo (`+5.67`)** y menor valencia (`0.312`) | Núcleo del Clúster 3: atmósfera melancólica e introspectiva (*Lana Del Rey*, *Cigarettes After Sex*, *Mac DeMarco*, *Radiohead*) |
| **`G04-P03`** | 21 años, hombre, Bello, estrato/ingreso NR, toca actualmente | **Mayor instrumentalidad (`0.063`)** y menor duración (`2.63 min`) | Segundo nodo del Clúster 3 ($38$ pistas declaradas): escena independiente alternativa/instrumental (*kintsuki*, *marQ*, *Lorraine-dietrich*) |
| **`G04-P02`** | 21 años, hombre, estrato 3, `1–2` SMMLV, declarada, nunca tocó | **Menor riqueza artística (`7` artistas en 30 pistas)** y PC2 máximo (`+4.37`) | Hiper-lealtad urbana: $15$ temas de *Bad Bunny* y $8$ de *Buhodermia* concentran el $77\ \%$ de su lista |
| **`G04-P07`** | 20 años, hombre, **Rural** (Santa Mónica), estrato 3, `1–2` SMMLV | **$76.9\ \%$ explícito**, año mediano **`2026`**, 10 artistas | Lista declarada vía capturas de pantalla: fuerte concentración en reguetón/trap reciente ($17/30$ pistas de *Anuel AA*, más *Xavi*) |
| **`G04-P42`** | 18 años, mujer, **Rural (Mar Chiquita, Argentina)**, estrato 5, `1–2` SMMLV | Caso rural transnacional con **$50\ \%$ explícito** y alta energía (`0.725`) | Rompe la asociación ruralidad–música tradicional al centrarse en trap y urbano latino contemporáneo (*ROA*, *Farruko*, *Ñengo Flow*, *Cazzu*) |

---

## 5. Conclusiones, limitaciones y pregunta abierta para un estudio futuro {#conclusiones}

### Síntesis de hallazgos estructurales

1. **La identidad musical reside más en la época y la masividad que en la física acústica aislada:** La varianza intrapersonal domina la danzabilidad, energía y tempo (ICC $< 0.16$), mientras que la antigüedad del repertorio (ICC `0.260`) y la jerarquía de popularidad en Deezer (`0.327`) separan de forma mucho más estable a unos oyentes de otros.
2. **Transversalidad masiva con fisuras rítmicas y de diversidad:** Tanto el eje Pop–Urbano–Latino como la escucha bilingüe español–inglés (`45.8 %` y `44.2 %`) atraviesan los estratos (`E1`: $\rho = -0.005, p = 0.972$) y la práctica instrumental (`E3`: $p = 0.748$). Las diferencias sociales aparecen en el tempo (menor en estratos altos y músicos), la mayor presencia de inglés y diversidad genérica en estudiantes UNAL (`59.2 %` vs. `34.2 %`, $p = 0.056$; Shannon `1.645` vs. `1.470`) y la contracción de variedad bajo escucha intensiva ($> 3\text{ h/día}$).
3. **El método importa en la diversidad, no en el promedio acústico:** Recordar canciones favoritas produce promedios de energía, valencia y baile casi idénticos a los exportados por Spotify, pero infla la variedad de géneros y artistas frente a la exportación reciente —y especialmente frente a las listas armadas en ráfaga ($< 2\text{ h}$)—.

### Limitaciones y reclutamiento

- **Muestreo no probabilístico por conveniencia:** El reclutamiento mediante redes cercanas de los cinco integrantes del grupo (ampliado intencionalmente a $n = 55$) concentra jóvenes urbanos (`94.5 %`), hombres (`61.8 %`) y estudiantes (`72.7 %`), limitando la generalización hacia adultos mayores o zonas rurales dispersas ($n = 3$).
- **Incompletitud de ReccoBeats y criterio lingüístico:** El $22.6\ \%$ de pistas sin rasgos en ReccoBeats se mantiene como `NA`; en `data/codificacion_idioma.csv`, los temas K-Pop con estribillos cortos en inglés se asignaron a su idioma principal (`otro`) y persiste $1$ pista sin artista identificado (`desconocido`).
- **Confusión socioeconómica y baja potencia en tablas cruzadas:** Con $n = 55$, los cruces de contingencia género $\times$ ingreso acumulan $93.3\ \%$ de celdas esperadas $< 5$, y la fuerte concentración de práctica instrumental en ingresos altos ($100\ \%$ en $> 6\text{ SMMLV}$) impide aislar el efecto puro de la formación musical frente al privilegio económico del hogar.





::: {.nota-pie}
<sup>1</sup> Las métricas acústicas provienen de <strong>ReccoBeats</strong> (no de la API retirada de Spotify); el ranking y género provienen de <strong>Deezer</strong>; y el país o área de artista proviene de <strong>MusicBrainz</strong>. La diversidad rarefactada (<code>k = 30</code>) excluye a <code>G04-P33</code> (25 canciones).<br>
<sup>2</sup> Paleta editorial aplicada en gráficos y diseño: <code>#EAF4FC</code>, <code>#A9D3F5</code>, <code>#1F5FA8</code> y <code>#1F1B4D</code>. Todo cálculo se ejecuta a nivel persona (<code>n = 55</code>) a partir de archivos JSON crudos almacenados en <code>data/raw/</code>; el flujo completo en R y las tablas detalladas (<code>Tabla 1A</code>–<code>Tabla 6</code>) residen en <a href="01_trabajo_final.html"><code>01_trabajo_final.html</code></a>.
:::
