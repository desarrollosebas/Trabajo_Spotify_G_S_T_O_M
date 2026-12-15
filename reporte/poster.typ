// Simple numbering for non-book documents
#let equation-numbering = "(1)"
#let callout-numbering = "1"
#let subfloat-numbering(n-super, subfloat-idx) = {
  numbering("1a", n-super, subfloat-idx)
}

// Theorem configuration for theorion
// Simple numbering for non-book documents (no heading inheritance)
#let theorem-inherited-levels = 0

// Theorem numbering format (can be overridden by extensions for appendix support)
// This function returns the numbering pattern to use
#let theorem-numbering(loc) = "1.1"

// Default theorem render function
#let theorem-render(prefix: none, title: "", full-title: auto, body) = {
  if full-title != "" and full-title != auto and full-title != none {
    strong[#full-title.]
    h(0.5em)
  }
  body
}
// Some definitions presupposed by pandoc's typst output.
#let content-to-string(content) = {
  if content.has("text") {
    content.text
  } else if content.has("children") {
    content.children.map(content-to-string).join("")
  } else if content.has("body") {
    content-to-string(content.body)
  } else if content == [ ] {
    " "
  }
}

#let horizontalrule = line(start: (25%,0%), end: (75%,0%))

#let endnote(num, contents) = [
  #stack(dir: ltr, spacing: 3pt, super[#num], contents)
]

#show terms.item: it => block(breakable: false)[
  #text(weight: "bold")[#it.term]
  #block(inset: (left: 1.5em, top: -0.4em))[#it.description]
]

// Some quarto-specific definitions.

#show raw.where(block: true): set block(
    fill: luma(230),
    width: 100%,
    inset: 8pt,
    radius: 2pt
  )

#let block_with_new_content(old_block, new_content) = {
  let fields = old_block.fields()
  let _ = fields.remove("body")
  if fields.at("below", default: none) != none {
    // TODO: this is a hack because below is a "synthesized element"
    // according to the experts in the typst discord...
    fields.below = fields.below.abs
  }
  block.with(..fields)(new_content)
}

#let empty(v) = {
  if type(v) == str {
    // two dollar signs here because we're technically inside
    // a Pandoc template :grimace:
    v.matches(regex("^\\s*$")).at(0, default: none) != none
  } else if type(v) == content {
    if v.at("text", default: none) != none {
      return empty(v.text)
    }
    for child in v.at("children", default: ()) {
      if not empty(child) {
        return false
      }
    }
    return true
  }

}

// Subfloats
// This is a technique that we adapted from https://github.com/tingerrr/subpar/
#let quartosubfloatcounter = counter("quartosubfloatcounter")

#let quarto_super(
  kind: str,
  caption: none,
  label: none,
  supplement: str,
  position: none,
  subcapnumbering: "(a)",
  body,
) = {
  context {
    let figcounter = counter(figure.where(kind: kind))
    let n-super = figcounter.get().first() + 1
    set figure.caption(position: position)
    [#figure(
      kind: kind,
      supplement: supplement,
      caption: caption,
      {
        show figure.where(kind: kind): set figure(numbering: _ => {
          let subfloat-idx = quartosubfloatcounter.get().first() + 1
          subfloat-numbering(n-super, subfloat-idx)
        })
        show figure.where(kind: kind): set figure.caption(position: position)

        show figure: it => {
          let num = numbering(subcapnumbering, n-super, quartosubfloatcounter.get().first() + 1)
          show figure.caption: it => block({
            num.slice(2) // I don't understand why the numbering contains output that it really shouldn't, but this fixes it shrug?
            [ ]
            it.body
          })

          quartosubfloatcounter.step()
          it
          counter(figure.where(kind: it.kind)).update(n => n - 1)
        }

        quartosubfloatcounter.update(0)
        body
      }
    )#label]
  }
}

// callout rendering
// this is a figure show rule because callouts are crossreferenceable
#show figure: it => {
  if type(it.kind) != str {
    return it
  }
  let kind_match = it.kind.matches(regex("^quarto-callout-(.*)")).at(0, default: none)
  if kind_match == none {
    return it
  }
  let kind = kind_match.captures.at(0, default: "other")
  kind = upper(kind.first()) + kind.slice(1)
  // now we pull apart the callout and reassemble it with the crossref name and counter

  // when we cleanup pandoc's emitted code to avoid spaces this will have to change
  let old_callout = it.body.children.at(1).body.children.at(1)
  let old_title_block = old_callout.body.children.at(0)
  let children = old_title_block.body.body.children
  let old_title = if children.len() == 1 {
    children.at(0)  // no icon: title at index 0
  } else {
    children.at(1)  // with icon: title at index 1
  }

  // TODO use custom separator if available
  // Use the figure's counter display which handles chapter-based numbering
  // (when numbering is a function that includes the heading counter)
  let callout_num = it.counter.display(it.numbering)
  let new_title = if empty(old_title) {
    [#kind #callout_num]
  } else {
    [#kind #callout_num: #old_title]
  }

  let new_title_block = block_with_new_content(
    old_title_block,
    block_with_new_content(
      old_title_block.body,
      if children.len() == 1 {
        new_title  // no icon: just the title
      } else {
        children.at(0) + new_title  // with icon: preserve icon block + new title
      }))

  align(left, block_with_new_content(old_callout,
    block(below: 0pt, new_title_block) +
    old_callout.body.children.at(1)))
}

// 2023-10-09: #fa-icon("fa-info") is not working, so we'll eval "#fa-info()" instead
#let callout(body: [], title: "Callout", background_color: rgb("#dddddd"), icon: none, icon_color: black, body_background_color: white) = {
  block(
    breakable: false, 
    fill: background_color, 
    stroke: (paint: icon_color, thickness: 0.5pt, cap: "round"), 
    width: 100%, 
    radius: 2pt,
    block(
      inset: 1pt,
      width: 100%, 
      below: 0pt, 
      block(
        fill: background_color,
        width: 100%,
        inset: 8pt)[#if icon != none [#text(icon_color, weight: 900)[#icon] ]#title]) +
      if(body != []){
        block(
          inset: 1pt, 
          width: 100%, 
          block(fill: body_background_color, width: 100%, inset: 8pt, body))
      }
    )
}




#let article(
  title: none,
  subtitle: none,
  authors: none,
  keywords: (),
  date: none,
  abstract-title: none,
  abstract: none,
  thanks: none,
  cols: 1,
  lang: "en",
  region: "US",
  font: none,
  fontsize: 11pt,
  title-size: 1.5em,
  subtitle-size: 1.25em,
  heading-family: none,
  heading-weight: "bold",
  heading-style: "normal",
  heading-color: black,
  heading-line-height: 0.65em,
  mathfont: none,
  codefont: none,
  linestretch: 1,
  sectionnumbering: none,
  linkcolor: none,
  citecolor: none,
  filecolor: none,
  toc: false,
  toc_title: none,
  toc_depth: none,
  toc_indent: 1.5em,
  doc,
) = {
  // Set document metadata for PDF accessibility
  set document(title: title, keywords: keywords)
  set document(
    author: authors.map(author => content-to-string(author.name)).join(", ", last: " & "),
  ) if authors != none and authors != ()
  set par(
    justify: true,
    leading: linestretch * 0.65em
  )
  set text(lang: lang,
           region: region,
           size: fontsize)
  set text(font: font) if font != none
  show math.equation: set text(font: mathfont) if mathfont != none
  show raw: set text(font: codefont) if codefont != none

  set heading(numbering: sectionnumbering)

  show link: set text(fill: rgb(content-to-string(linkcolor))) if linkcolor != none
  show ref: set text(fill: rgb(content-to-string(citecolor))) if citecolor != none
  show link: this => {
    if filecolor != none and type(this.dest) == label {
      text(this, fill: rgb(content-to-string(filecolor)))
    } else {
      text(this)
    }
   }

  let has-title-block = title != none or (authors != none and authors != ()) or date != none or abstract != none
  if has-title-block {
    place(
      top,
      float: true,
      scope: "parent",
      clearance: 4mm,
      block(below: 1em, width: 100%)[

        #if title != none {
          align(center, block(inset: 2em)[
            #set par(leading: heading-line-height) if heading-line-height != none
            #set text(font: heading-family) if heading-family != none
            #set text(weight: heading-weight)
            #set text(style: heading-style) if heading-style != "normal"
            #set text(fill: heading-color) if heading-color != black

            #text(size: title-size)[#title #if thanks != none {
              footnote(thanks, numbering: "*")
              counter(footnote).update(n => n - 1)
            }]
            #(if subtitle != none {
              parbreak()
              text(size: subtitle-size)[#subtitle]
            })
          ])
        }

        #if authors != none and authors != () {
          let count = authors.len()
          let ncols = calc.min(count, 3)
          grid(
            columns: (1fr,) * ncols,
            row-gutter: 1.5em,
            ..authors.map(author =>
                align(center)[
                  #author.name \
                  #author.affiliation \
                  #author.email
                ]
            )
          )
        }

        #if date != none {
          align(center)[#block(inset: 1em)[
            #date
          ]]
        }

        #if abstract != none {
          block(inset: 2em)[
          #text(weight: "semibold")[#abstract-title] #h(1em) #abstract
          ]
        }
      ]
    )
  }

  if toc {
    let title = if toc_title == none {
      auto
    } else {
      toc_title
    }
    block(above: 0em, below: 2em)[
    #outline(
      title: toc_title,
      depth: toc_depth,
      indent: toc_indent
    );
    ]
  }

  doc
}

#set table(
  inset: 6pt,
  stroke: none
)
#let brand-color = (:)
#let brand-color-background = (:)
#let brand-logo = (:)

#set page(
  paper: "us-letter",
  margin: (x: 1.25in, y: 1.25in),
  numbering: "1",
  columns: 1,
)

#show: doc => article(
  lang: "es",
  font: ("Segoe UI",),
  toc_title: [Tabla de contenidos],
  toc_depth: 3,
  doc,
)


#set page(
  width: 90cm,
  height: 120cm,
  margin: (x: 1.9cm, y: 1.8cm),
  fill: rgb("#121212"),
  numbering: none
)
#set text(
  font: "Segoe UI",
  size: 22pt,
  fill: rgb("#E6E6E6"),
  lang: "es"
)
#set par(leading: 0.44em, spacing: 0.48em, justify: false)

#let col_fondo     = rgb("#121212")
#let col_tarjeta   = rgb("#181818")
#let col_flujo     = rgb("#202020")
#let col_borde     = rgb("#2A2A2A")
#let col_negro     = rgb("#000000")
#let col_verde     = rgb("#1DB954")
#let col_verde_osc = rgb("#0F6E31")
#let col_pop       = rgb("#FF4FA3")
#let col_asiatica  = rgb("#00C2C7")
#let col_caso_bg   = rgb("#0E2A2B")
#let col_blanco    = rgb("#FFFFFF")
#let col_texto     = rgb("#E6E6E6")
#let col_gris      = rgb("#B3B3B3")

// Emblema vectorial de disco de vinilo (respaldo si no existe escudo_unal.png)
#let emblema_vinilo(tam: 8.2cm) = box(width: tam, height: tam)[
  #place(center + horizon, circle(radius: tam / 2, fill: rgb("#0B0B0B"), stroke: 2.2pt + col_verde))
  #place(center + horizon, circle(radius: tam * 0.41, fill: none, stroke: 0.9pt + rgb("#2A2A2A")))
  #place(center + horizon, circle(radius: tam * 0.33, fill: none, stroke: 0.9pt + rgb("#2A2A2A")))
  #place(center + horizon, circle(radius: tam * 0.25, fill: none, stroke: 0.9pt + rgb("#2A2A2A")))
  #place(center + horizon, circle(radius: tam * 0.17, fill: col_verde, stroke: 1.5pt + col_blanco))
  #place(center + horizon, circle(radius: tam * 0.045, fill: col_negro))
]

// Barras vectoriales decorativas de ecualizador con los colores de los géneros
#let barras_ecualizador() = {
  let alturas = (2.0cm, 3.8cm, 5.6cm, 4.1cm, 6.8cm, 4.9cm, 3.1cm, 6.0cm, 3.9cm, 5.2cm, 3.4cm, 2.2cm)
  let cols = (rgb("#FF4FA3"), rgb("#FFC300"), rgb("#FF7A00"), rgb("#9D4EDD"), rgb("#000000"), rgb("#00C2C7"), rgb("#8C8C8C"), rgb("#FF4FA3"), rgb("#FFC300"), rgb("#FF7A00"), rgb("#9D4EDD"), rgb("#000000"))
  stack(
    dir: ltr,
    spacing: 0.28cm,
    ..alturas.enumerate().map(((i, h)) => {
      let c = cols.at(i)
      let borde_b = if c == rgb("#000000") { 1.2pt + col_blanco } else { none }
      align(bottom, rect(width: 0.40cm, height: h, radius: 0.20cm, fill: c, stroke: borde_b))
    })
  )
}

// Reproductor decorativo vectorial estilo Spotify
#let barra_reproductor() = box(width: 100%, inset: (top: 4pt))[
  #grid(
    columns: (auto, 1fr, auto),
    gutter: 0.65cm,
    align: horizon,
    box(width: 2.0cm, height: 2.0cm)[
      #place(center + horizon, circle(radius: 1.0cm, fill: col_verde))
      #place(center + horizon, dx: 0.08cm, polygon(fill: col_negro, (-0.30cm, -0.42cm), (-0.30cm, 0.42cm), (0.45cm, 0cm)))
    ],
    box(width: 100%, height: 1.1cm)[
      #place(left + horizon, rect(width: 100%, height: 0.22cm, radius: 0.11cm, fill: rgb("#535353")))
      #place(left + horizon, rect(width: 62%, height: 0.22cm, radius: 0.11cm, fill: col_verde))
      #place(left + horizon, dx: 62% - 0.34cm, circle(radius: 0.34cm, fill: col_blanco, stroke: 1.5pt + col_negro))
    ],
    text(fill: col_gris, size: 17pt, weight: "bold")[55 · 2.292 pistas]
  )
]

// Chip indicador de color por género musical
#let chip_genero(nombre, color_chip, es_rock: false) = box(
  fill: rgb("#202020"),
  stroke: 1pt + col_borde,
  radius: 0.45cm,
  inset: (x: 0.48cm, y: 0.22cm),
)[
  #stack(
    dir: ltr,
    spacing: 0.32cm,
    align(horizon, circle(
      radius: 0.32cm,
      fill: color_chip,
      stroke: if es_rock { 1.8pt + col_blanco } else { none }
    )),
    align(horizon, text(fill: col_blanco, weight: "bold", size: 19pt)[#nombre])
  )
]

#let tarjeta_editorial(titulo, cuerpo, acento: col_verde, fondo: col_tarjeta) = {
  rect(
    width: 100%,
    height: 100%,
    fill: fondo,
    stroke: (top: 5pt + acento, rest: 1.1pt + col_borde),
    radius: 0.40cm,
    inset: (x: 0.85cm, y: 0.70cm),
  )[
    #text(fill: acento, weight: "bold", size: 27pt)[#titulo]
    #v(5pt)
    #line(length: 100%, stroke: 0.9pt + col_borde)
    #v(7pt)
    #cuerpo
  ]
}

#let tarjeta_figura(ruta, titulo, interp, nota, destacada: false, acento: col_verde) = {
  let b_acento = if destacada { col_verde } else { acento }
  rect(
    width: 100%,
    height: 100%,
    fill: col_tarjeta,
    stroke: (top: 5pt + b_acento, rest: 1.1pt + col_borde),
    radius: 0.40cm,
    inset: (x: 0.75cm, y: 0.62cm),
  )[
    #grid(
      columns: 1fr,
      rows: (auto, 1fr, auto),
      row-gutter: 0.30cm,
      [
        #if destacada [
          #box(fill: col_verde, radius: 0.18cm, inset: (x: 0.35cm, y: 0.11cm))[
            #text(fill: col_negro, weight: "bold", size: 17pt)[HALLAZGO E1 · FIGURA PRINCIPAL]
          ]
          #h(0.35cm)
        ]
        #text(fill: col_blanco, weight: "bold", size: if destacada { 27pt } else { 24pt })[#titulo]
      ],
      align(center + horizon)[#image(ruta, width: 100%, height: 100%, fit: "contain")],
      [
        #text(size: 20.5pt, fill: col_texto)[#interp]
        #v(2pt)
        #text(size: 17.5pt, fill: col_gris)[#nota]
      ]
    )
  ]
}

#let paso_flujo(num, tit, desc, borde: col_verde) = {
  rect(
    width: 100%,
    height: 100%,
    fill: col_flujo,
    stroke: 1.2pt + borde,
    radius: 0.30cm,
    inset: (x: 0.45cm, y: 0.38cm),
  )[
    #text(fill: col_verde, weight: "bold", size: 20pt)[#num · #tit]
    #v(4pt)
    #text(size: 18.5pt, fill: col_texto)[#desc]
  ]
}

// Vinilos decorativos sutiles en esquinas inferiores (sin tapar contenido)
#place(bottom + left, dx: -1.2cm, dy: 1.2cm, emblema_vinilo(tam: 4.0cm))
#place(bottom + right, dx: 1.2cm, dy: 1.2cm, emblema_vinilo(tam: 4.0cm))

// ==================== COMPOSICIÓN VERTICAL 90 x 120 cm (1 PÁGINA) ====================
#grid(
  columns: 1fr,
  rows: (auto, 2.7cm, 3.8cm, 14.2cm, 1fr, 13.0cm),
  row-gutter: 0.72cm,

  // 1. ENCABEZADO OSCURO SPOTIFY + LOGO UNAL / VINILO + ECUALIZADOR + REPRODUCTOR
  rect(
    width: 100%,
    fill: col_negro,
    stroke: (bottom: 6pt + col_verde, rest: none),
    radius: 0.45cm,
    inset: (x: 1.3cm, y: 0.90cm),
  )[
    #grid(
      columns: (auto, 1fr, auto),
      gutter: 1.1cm,
      align: horizon,
      rect(fill: col_blanco, stroke: 2pt + col_verde, radius: 0.45cm, inset: 0.42cm)[#image("figuras/escudo_unal.png", height: 7.4cm)],
      [
        #text(fill: col_verde, weight: "bold", size: 21pt)[
          Universidad Nacional de Colombia · Estadística Descriptiva y Análisis Exploratorio de Datos (3006927) · Semestre 2026-2 · Grupo 04 (G04)
        ]
        #v(4pt)
        #text(fill: col_blanco, weight: "bold", size: 24pt)[
          Trabajo final — ¿Cómo me caracteriza mi música preferida?
        ]
        #v(6pt)
        #text(fill: col_blanco, weight: "bold", size: 48pt)[
          #set par(leading: 0.26em)
          Idioma y género no varían por estrato: la captura, el tempo y perfiles atípicos distinguen más a los oyentes
        ]
        #v(8pt)
        #text(fill: col_gris, size: 20.5pt)[
          Juan Sebastián Raigosa Gil · Thomas Ortiz Taborda · Dilan Steven Matute Ospina · Sebastián Vanegas Sánchez · Seleny Mamian
        ]
        #v(6pt)
        #barra_reproductor()
      ],
      barras_ecualizador()
    )
  ],

  // 2. CÓDIGO DE COLOR FIJO POR GÉNERO MUSICAL
  rect(
    width: 100%,
    height: 100%,
    fill: col_tarjeta,
    stroke: 1.1pt + col_borde,
    radius: 0.35cm,
    inset: (x: 0.9cm, y: 0.35cm),
  )[
    #align(left + horizon)[
      #stack(
        dir: ttb,
        spacing: 0.22cm,
        text(fill: col_gris, weight: "bold", size: 17.5pt)[
          Código de color fijo por género musical (Figs. 2 y 3 · turquesa = caso G04-P29):
        ],
        stack(
          dir: ltr,
          spacing: 0.55cm,
          chip_genero("Pop", rgb("#FF4FA3"), es_rock: false),
      chip_genero("Rap/Hip Hop", rgb("#FFC300"), es_rock: false),
      chip_genero("Latino", rgb("#FF7A00"), es_rock: false),
      chip_genero("Alternativo", rgb("#9D4EDD"), es_rock: false),
      chip_genero("Rock", rgb("#000000"), es_rock: true),
      chip_genero("Música Asiática", rgb("#00C2C7"), es_rock: false),
      chip_genero("Otros géneros", rgb("#8C8C8C"), es_rock: false)
        )
      )
    ]
  ],

  // 3. FRANJA DE CIFRAS CLAVE
  rect(
    width: 100%,
    height: 100%,
    fill: col_tarjeta,
    stroke: (y: 1.6pt + col_borde),
    inset: (x: 1.0cm, y: 0.35cm),
  )[
    #grid(
      columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr),
      gutter: 0.7cm,
      align: center + horizon,
      [
        #text(fill: col_verde, weight: "bold", size: 44pt)[55 personas]
        #v(2pt)
        #text(fill: col_gris, size: 19.5pt)[11 estudiantes UNAL (tope 11) · 44 externos]
      ],
      line(angle: 90deg, length: 2.5cm, stroke: 1.2pt + col_borde),
      [
        #text(fill: col_blanco, weight: "bold", size: 44pt)[2.292 pistas]
        #v(2pt)
        #text(fill: col_gris, size: 19.5pt)[2.435 registros totales · 1.164 artistas]
      ],
      line(angle: 90deg, length: 2.5cm, stroke: 1.2pt + col_borde),
      [
        #text(fill: col_verde, weight: "bold", size: 42pt)[45,6 % · 44,3 %]
        #v(2pt)
        #text(fill: col_gris, size: 19.5pt)[Español e inglés en pistas únicas (100 % codificado)]
      ],
      line(angle: 90deg, length: 2.5cm, stroke: 1.2pt + col_borde),
      [
        #text(fill: col_blanco, weight: "bold", size: 44pt)[34 vs. 21]
        #v(2pt)
        #text(fill: col_gris, size: 19.5pt)[Listas Spotify (14 ráfaga) frente a declaradas]
      ]
    )
  ],

  // 4. FRANJA DE CONTEXTO: PREGUNTAS Y MUESTRA | DIAGRAMA DE DATOS, FUENTES Y MÉTODOS
  grid(
    columns: (41%, 1fr),
    gutter: 0.85cm,
    tarjeta_editorial("Preguntas de investigación y muestra", [
      #text(size: 20pt)[
        *General:* ¿Las preferencias musicales cambian según el contexto socioeconómico del hogar y la formación musical? #linebreak()
        *E1:* ¿Qué estratos presentan mayor proporción de canciones en inglés? #linebreak()
        *E2:* ¿Los géneros predominantes varían según el ingreso mensual del hogar? #linebreak()
        *E3:* ¿Cambian el idioma y el género según la práctica instrumental?
        #v(4pt)
        #text(size: 18pt, fill: col_gris)[_Trazabilidad: el 9 de diciembre se alinearon General, E2 y E3 a las columnas reales del formulario._]
        #v(6pt)
        *Reclutamiento:* Muestreo no probabilístico por conveniencia (conocidos, compañeros y abordaje en calle). Muestra ampliada autorizada hasta 55 participantes cumpliendo el máximo de 11 estudiantes UNAL (edad 15–27 años, 94,5 % urbana, 61,8 % hombres).
      ]
    ], acento: col_verde),
    tarjeta_editorial("Diagrama de datos, fuentes de métricas y métodos", [
      #grid(
        columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr),
        rows: (5.2cm, auto),
        gutter: 0.35cm,
        align: horizon,
        paso_flujo("1", "Recolección", [Encuesta socioeconómica + 34 listas Spotify (Exportify) y 21 declaradas.], borde: col_verde),
        text(fill: col_verde, weight: "bold", size: 30pt)[→],
        paso_flujo("2", "APIs e Idioma", [Consulta con `httr2` y `jsonlite`; guardado en `data/raw/` e idioma manual.], borde: col_pop),
        text(fill: col_verde, weight: "bold", size: 30pt)[→],
        paso_flujo("3", "Nivel Persona", [Resumen por participante (`n = 55`) + rarefacción a `k = 30`.], borde: col_verde),
        text(fill: col_verde, weight: "bold", size: 30pt)[→],
        paso_flujo("4", "Análisis", [Spearman, Kruskal-Wallis, Wilcoxon, V de Cramér e ICC.], borde: col_asiatica),
        grid.cell(colspan: 7)[
          #v(4pt)
          #rect(width: 100%, fill: col_flujo, stroke: 1pt + col_borde, radius: 0.25cm, inset: (x: 0.65cm, y: 0.42cm))[
            #text(size: 18.5pt, fill: col_texto)[
              *Fuente exacta de cada métrica:* *Spotify / Exportify* aporta IDs de pista, fecha de guardado y popularidad (`34` listas). *ReccoBeats* (`77,4 %` de pistas únicas; no equivale a Spotify) entrega los 9 rasgos acústicos. *Deezer* aporta ranking de popularidad, BPM, duración, explícito, año, ISRC y géneros de álbum (`91,1 %`). *MusicBrainz* aporta país/área del artista (`89,7 %`). *Grupo 04* clasificó manualmente las `2.292` pistas únicas del estudio (`data/codificacion_idioma.csv`).
            ]
          ]
        ]
      )
    ], acento: col_verde)
  ),

  // 5. GALERÍA PRINCIPAL DE RESULTADOS (4 FIGURAS EN R + CONCLUSIONES + TARJETA CASO ATÍPICO G04-P29)
  grid(
    columns: 1fr,
    rows: (27.5cm, 1fr),
    row-gutter: 0.78cm,
    // Subfila superior: E1 (Destacada) + E2
    grid(
      columns: (57%, 1fr),
      gutter: 0.85cm,
      tarjeta_figura(
        "figuras/poster_fig1_estrato_ingles.png",
        "Fig. 1. La proporción de canciones en inglés no varía con el estrato (E1)",
        "La dispersión dentro de cada estrato (RIC entre 47 y 57 pp) supera las diferencias entre medianas; también se observó menor tempo mediano a mayor estrato (ρ = -0,356, p = 0,0088).",
        "Elaboración propia en R · Nivel persona · n = 53 válidos (estratos 1–5)",
        destacada: true
      ),
      tarjeta_figura(
        "figuras/poster_fig2_ingreso_genero.png",
        "Fig. 2. Pop, rap y latino predominan transversalmente según ingreso (E2)",
        "El 77,4 % se concentra entre 1 y 4 SMMLV; en > 6 SMMLV (n = 4) destaca música asiática por casos puntuales.",
        "Elaboración propia en R (géneros Deezer) · n = 53 válidos",
        acento: col_pop
      )
    ),
    // Subfila inferior: E3 + Captura/ICC + Conclusiones y Caso Atípico G04-P29
    grid(
      columns: (1fr, 1fr, 1.04fr),
      gutter: 0.85cm,
      tarjeta_figura(
        "figuras/poster_fig3_instrumento.png",
        "Fig. 3. Sin brecha de idioma ni género por práctica instrumental (E3)",
        "Inglés similar (p = 0,636) y géneros parecidos (V = 0,111); el tempo tampoco difiere (p = 0,056). La práctica varía de 31,6 % a 100,0 % según ingreso (confusión).",
        "Elaboración propia en R · n = 55 (29 Sí vs. 26 No)",
        acento: col_pop
      ),
      tarjeta_figura(
        "figuras/poster_fig4_origen_diversidad.png",
        "Fig. 4. Listas declaradas exhiben mayor diversidad de géneros que Spotify",
        "Las listas en ráfaga (< 2 h, n = 14) concentran menos artistas distintos; ICC entre 0,009 y 0,329.",
        "Elaboración propia en R (rarefacción k = 30) · n = 43 listas con género",
        acento: col_verde
      ),
      grid(
        columns: 1fr,
        rows: (1fr, auto),
        row-gutter: 0.58cm,
        tarjeta_editorial("Conclusiones", [
          #text(size: 19pt)[
            *General:* con esta muestra no hay diferencias sistemáticas de idioma ni de género según el contexto del hogar ni la práctica instrumental. El único patrón es un menor tempo a mayor estrato (ρ = -0,356), exploratorio y sin implicar causa. #linebreak()
            *E1:* el inglés se reparte de forma pareja entre estratos (ρ = -0,023); ningún estrato muestra una proporción claramente mayor. #linebreak()
            *E2:* pop, rap y latino predominan en todos los ingresos. La excepción en más de 6 SMMLV (n = 4) responde a casos puntuales, como G04-P29. #linebreak()
            *E3:* quienes tocan y quienes no tocan instrumento son similares en idioma (p = 0,636) y en género (V = 0,111). #linebreak()
            #text(size: 17pt, fill: col_gris)[_Resultados descriptivos de una muestra pequeña por conveniencia: no ver diferencias no prueba que no existan._]
          ]
        ], acento: col_verde),
        rect(
          width: 100%,
          fill: col_caso_bg,
          stroke: (left: 6pt + col_asiatica, rest: 1.1pt + col_asiatica),
          radius: 0.32cm,
          inset: (x: 0.70cm, y: 0.52cm),
        )[
          #text(fill: col_asiatica, weight: "bold", size: 22pt)[Caso concreto atípico: G04-P29]
          #v(4pt)
          #text(size: 18.8pt, fill: col_texto)[
            Participante mujer de 18 años en Medellin (estrato 3, hogar Más de 6 SMMLV, Spotify gratuita, más de 3 horas, tocó instrumento). En su lista de 50 canciones, *46 son de música asiática* y *43 están en otro idioma* (frente a 6 en inglés), lo que explica su peso aislado en el tramo de ingreso más alto.
          ]
        ]
      )
    )
  ),

  // 6. FRANJA INFERIOR: HALLAZGOS (VERDE SPOTIFY), LIMITACIONES, PREGUNTA ABIERTA Y QR SOBRE BLANCO
  grid(
    columns: (1.05fr, 1.05fr, 0.90fr, auto),
    gutter: 0.85cm,
    rect(width: 100%, height: 100%, fill: col_verde, radius: 0.40cm, inset: (x: 0.85cm, y: 0.68cm))[
      #text(fill: col_negro, weight: "bold", size: 27pt)[Hallazgos principales]
      #v(7pt)
      #text(fill: col_negro, size: 20pt)[
        *1.* No hay evidencia de diferencias de idioma inglés según estrato (ρ = -0,023) ni práctica instrumental (p = 0,636). #linebreak()
        *2.* En E2 los géneros populares se comparten entre ingresos; solo destaca un patrón de menor tempo a mayor estrato (ρ = -0,356). #linebreak()
        *3.* El método de captura influye en la diversidad medida (Shannon declarada 1,61 vs. Spotify 1,47).
      ]
    ],
    tarjeta_editorial("Limitaciones del estudio", [
      #text(size: 19pt)[
        • Muestra por conveniencia, joven (15–27) y urbana (94,5 %), sin estrato 6 ni aleatorización. #linebreak()
        • Celdas pequeñas en E2 (93,3 % esperadas < 5) y confusión entre ingreso, edad y captura. #linebreak()
        • ReccoBeats no cubre 22,6 % de pistas únicas (dejadas como `NA`); temas K-Pop con estribillos en inglés se codificaron como `otro`; 1 pista en idioma `desconocido`. #linebreak()
        • Se descartaron algunas preguntas iniciales: exigían un trabajo bastante más extenso, complicaban el análisis global y no se enfocaban del todo en la pregunta general.
      ]
    ], acento: col_pop),
    tarjeta_editorial("Pregunta abierta futura", [
      #text(size: 20pt)[
        En una muestra probabilística de adultos con control explícito de edad, formación musical y método de captura, ¿persiste la ausencia de brechas idiomáticas por estrato o emerge una asociación en el tempo?
      ]
    ], acento: col_asiatica),
    rect(
      width: 11.4cm,
      height: 100%,
      fill: col_blanco,
      stroke: 2pt + col_verde,
      radius: 0.40cm,
      inset: 0.50cm,
    )[
      #align(center + horizon)[
        #image("figuras/poster_qr_repo.png", width: 7.1cm)
        #v(5pt)
        #text(fill: col_fondo, weight: "bold", size: 19pt)[Repositorio reproducible]
        #v(2pt)
        #text(fill: rgb("#333333"), size: 14.2pt)[github.com/desarrollosebas/\nTrabajo_Spotify_G_S_T_O_M]
      ]
    ]
  )
)



