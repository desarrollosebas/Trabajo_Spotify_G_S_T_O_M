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
  toc_title: [Tabla de contenidos],
  toc_depth: 3,
  doc,
)

function (save = "default", status = 0, runLast = TRUE) \.Internal(quit(save, status, runLast)) \<bytecode: 0x0000018f553971c0\> \<environment: namespace:base\>

#set page(
  width: 90cm,
  height: 120cm,
  margin: (x: 2.0cm, y: 1.9cm),
  fill: rgb("#EAF4FC"),
  numbering: none
)
#set text(
  font: "Arial",
  size: 26.5pt,
  fill: rgb("#1E2A38"),
  lang: "es"
)
#set par(leading: 0.45em, spacing: 0.55em, justify: false)

#let pal_ice    = rgb("#EAF4FC")
#let pal_sky    = rgb("#A9D3F5")
#let pal_blue   = rgb("#1F5FA8")
#let pal_indigo = rgb("#1F1B4D")
#let pal_slate  = rgb("#1E2A38")
#let pal_orange = rgb("#FF6B2C")
#let pal_muted  = rgb("#526071")

#let kpi_card(num, etq, fondo: pal_blue, es_split: false, n1: "", n2: "", num_size: 76pt) = {
  rect(
    width: 100%,
    height: 100%,
    fill: fondo,
    stroke: none,
    radius: 0.45cm,
    inset: (x: 0.85cm, y: 0.65cm),
  )[
    #align(left + horizon)[
      #if es_split [
        #text(font: "Arial", weight: "bold", size: num_size)[
          #text(fill: white)[#n1] #text(fill: pal_sky)[|] #text(fill: pal_orange)[#n2]
        ]
      ] else [
        #text(font: "Arial", fill: white, weight: "bold", size: num_size)[#num]
      ]
      #v(4pt)
      #text(fill: pal_ice, size: 28pt)[#etq]
    ]
  ]
}

#let etiqueta_e(txt, fondo: pal_blue) = {
  box(
    fill: fondo,
    radius: 0.28cm,
    inset: (x: 0.55cm, y: 0.26cm),
  )[#text(fill: white, weight: "bold", size: 30pt)[#txt]]
}

#let tarjeta_fig(ruta, etq, num, titulo, interp, nota_pie, es_principal: false) = {
  let borde = if es_principal { 2.8pt + pal_orange } else { 1.8pt + pal_indigo }
  let fondo_etq = if es_principal { pal_orange } else { pal_blue }
  rect(
    width: 100%,
    height: 100%,
    fill: white,
    stroke: borde,
    radius: 0.45cm,
    inset: 0.72cm,
  )[
    #grid(
      columns: 1fr,
      rows: (auto, 1fr, auto),
      row-gutter: 0.35cm,
      grid(
        columns: (auto, 1fr),
        column-gutter: 0.55cm,
        align: horizon,
        etiqueta_e(etq, fondo: fondo_etq),
        text(fill: pal_blue, weight: "bold", size: if es_principal { 33pt } else { 30pt })[Fig. #num. #titulo]
      ),
      align(center + horizon)[#image(ruta, width: 100%, height: 100%, fit: "contain")],
      [
        #text(size: if es_principal { 27pt } else { 24.5pt }, fill: pal_slate)[#interp]
        #v(3pt)
        #text(size: 19.5pt, fill: pal_muted)[#nota_pie]
      ]
    )
  ]
}

#let caja_texto(titulo, cuerpo, fondo: white, borde: pal_indigo, tit_col: pal_blue) = {
  rect(
    width: 100%,
    height: 100%,
    fill: fondo,
    stroke: 1.8pt + borde,
    radius: 0.45cm,
    inset: 0.80cm,
  )[
    #text(fill: tit_col, weight: "bold", size: 32pt)[#titulo]
    #v(10pt)
    #cuerpo
  ]
}

#let pill_m(txt, fondo: pal_ice, borde: pal_blue) = {
  box(
    fill: fondo,
    stroke: 1.4pt + borde,
    radius: 0.32cm,
    inset: (x: 0.50cm, y: 0.32cm),
  )[#text(size: 34pt, fill: pal_slate)[#txt]]
}

// ==================== MARCO EXTERIOR 90 x 120 cm VERTICAL (SIN VACÍOS) ====================
#grid(
  columns: 1fr,
  rows: (auto, 8.6cm, 1fr, 11.8cm),
  row-gutter: 0.90cm,

  // 1. ENCABEZADO HERO (#1E2A38)
  rect(
    width: 100%,
    fill: pal_slate,
    radius: 0.55cm,
    inset: (x: 1.4cm, y: 1.15cm),
  )[
    #grid(
      columns: (1fr, auto),
      gutter: 1.2cm,
      align: horizon,
      [
        #rect(fill: pal_orange, radius: 0.25cm, inset: (x: 0.65cm, y: 0.18cm))[
          #text(fill: white, weight: "bold", size: 32pt)[G04]
        ]
        #v(10pt)
        #text(font: "Arial", fill: white, weight: "bold", size: 80pt)[
          #set par(leading: 0.32em)
          A mayor estrato, música de menor tempo: idioma y género en 55 jóvenes colombianos
        ]
        #v(10pt)
        #text(fill: pal_orange, weight: "bold", size: 34pt)[
          ¿Suena tu playlist como tu hogar?
        ]
        #v(8pt)
        #text(fill: pal_sky, size: 23.5pt)[
          Estadística descriptiva y análisis exploratorio de datos (3006927) · Semestre 2026-2 · Universidad Nacional de Colombia
        ]
        #v(4pt)
        #text(fill: pal_ice, size: 23.5pt)[
          Juan Sebastián Raigosa Gil · Thomas Ortiz Taborda · Dilan Steven Matute Ospina · Sebastián Vanegas Sánchez · Celeny Mamian
        ]
      ],
      [
        #rect(fill: white, stroke: (paint: pal_sky, thickness: 2.2pt, dash: "dashed"), radius: 0.45cm, inset: 0.45cm)[
          #align(center)[
            #image("figuras/poster_qr_repo.png", width: 6.4cm)
            #v(4pt)
            #text(fill: pal_slate, weight: "bold", size: 17pt)[QR al repositorio de GitHub]
          ]
        ]
      ]
    )
  ],

  // 2. FRANJA KPI (4 COLUMNAS IGUALES COMO PDF)
  grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    gutter: 0.9cm,
    kpi_card("55", "personas"),
    kpi_card("2.292", "canciones únicas"),
    kpi_card("42,1 | 50,8 %", "español | inglés", num_size: 54pt),
    kpi_card("", "Spotify | declarada", fondo: pal_indigo, es_split: true, n1: "34", n2: "21")
  ),

  // 3. CUERPO CENTRAL 2 COLUMNAS (AMBAS 100% DE ALTURA 1fr)
  grid(
    columns: (32.2%, 1fr),
    gutter: 0.95cm,
    // Columna izquierda
    grid(
      columns: 1fr,
      rows: (24.0cm, 31.5cm, 1fr),
      row-gutter: 0.85cm,
      caja_texto("Preguntas y muestra", [
        #text(size: 34pt)[
          *General:* ¿cambian las preferencias musicales con el contexto del hogar y la práctica instrumental?
          #v(8pt)
          #etiqueta_e("E1") estrato e inglés → Fig. 2
          #v(5pt)
          #etiqueta_e("E2") ingreso y género → Fig. 3
          #v(5pt)
          #etiqueta_e("E3") instrumento, idioma y género → Figs. 4 y 5
          #v(8pt)
          #emph[Replanteadas el 9 de diciembre (General, E2, E3).]
          #v(8pt)
          *Muestra:* 55 personas por conveniencia (11 de Universidad Nacional de Colombia). Sesgos: joven (15–27 años), urbana (94,5 %), mayoría hombres.
        ]
      ]),
      caja_texto("Datos y métodos: fuente de cada métrica", [
        #stack(dir: ttb, spacing: 0.95cm,
          pill_m([Listas: Spotify (34) y declaradas (21)]),
          pill_m([Cuestionario socioeconómico (F, J, T)]),
          pill_m([↓ ID / puente ISRC (2.292 canciones)], fondo: white, borde: pal_sky),
          pill_m([*ReccoBeats:* audio (77,3 %, no es Spotify)], fondo: white, borde: pal_orange),
          pill_m([*Deezer:* popularidad, BPM, fecha, género], fondo: white, borde: pal_blue),
          pill_m([*MusicBrainz:* país y área (90,1 %)], fondo: white, borde: pal_blue),
          pill_m([*Idioma:* 2.292/2.292 pistas codificadas], fondo: white, borde: pal_orange),
          pill_m([↓ Tabla por persona (n = 55)], fondo: white, borde: pal_sky),
          pill_m([Spearman, Wilcoxon, V de Cramér], fondo: pal_ice, borde: pal_blue)
        )
      ]),
      rect(width: 100%, height: 100%, fill: pal_indigo, stroke: none, radius: 0.45cm, inset: 0.80cm)[
        #align(horizon)[
          #text(fill: pal_orange, weight: "bold", size: 34pt)[Hallazgos principales]
          #v(12pt)
          #text(fill: white, size: 34pt)[
            *1.* A mayor estrato, menor tempo: tendencia, no causa (Fig. 1).
            #v(12pt)
            *2.* Idioma y género se comparten entre estratos e ingresos: 42,1 % esp. · 50,8 % ing. (Figs. 2 y 3).
            #v(12pt)
            *3.* Quien toca instrumento oye menos tempo; ingreso e instrumento se confunden (Figs. 4 y 5).
          ]
        ]
      ]
    ),
    // Columna derecha: se lee de arriba hacia abajo, en el orden de las figuras (1 → 5)
    grid(
      columns: 1fr,
      rows: (26.5cm, 1fr, 1fr),
      row-gutter: 0.85cm,
      tarjeta_fig(
        "figuras/poster_fig1_estrato_tempo.png",
        "General", "1",
        "A mayor estrato, menor tempo mediano",
        "De 120,5 a 113,1 BPM entre estratos 1–2 y 4–5 (ρ = -0,356, p = 0,0088).",
        "Figura principal · hecha en R · n = 53",
        es_principal: true
      ),
      grid(
        columns: (1fr, 1fr),
        gutter: 0.9cm,
        tarjeta_fig(
          "figuras/poster_fig2_idioma_estrato.png",
          "E1", "2",
          "El idioma se comparte entre estratos",
          "El inglés no muestra relación clara con el estrato (ρ = 0,070, p = 0,621).",
          "Promedio por persona · n = 53"
        ),
        tarjeta_fig(
          "figuras/poster_fig3_ingreso_genero.png",
          "E2", "3",
          "Género musical según ingreso",
          "V de Cramér = 0,234; en más de 6 SMMLV solo hay 4 personas. Recuadro: género modal.",
          "Género de Deezer · n = 53"
        )
      ),
      grid(
        columns: (1fr, 1fr),
        gutter: 0.9cm,
        tarjeta_fig(
          "figuras/poster_fig4_idioma_instrumento.png",
          "E3", "4",
          "Idioma según práctica instrumental",
          "Inglés similar (medianas 56,0 vs. 63,2 %). Quienes tocan: tempo 116,7 frente a 120,1 BPM.",
          "Promedio por persona"
        ),
        tarjeta_fig(
          "figuras/poster_fig5_genero_instrumento.png",
          "E3", "5",
          "Género según práctica instrumental",
          "Comparación descriptiva: ingreso e instrumento se confunden (en más de 6 SMMLV toca el 100 %).",
          "Género de Deezer · promedio por persona"
        )
      )
    )
  ),

  // 4. FRANJA INFERIOR (3 TARJETAS)
  grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 0.9cm,
    caja_texto("Limitaciones", [
      #text(size: 34pt)[
        Muestra por conveniencia, joven (15–27) y urbana (94,5 %), sin estrato 6. ReccoBeats no cubre 22,7 % de las pistas. En E2, 93,3 % de celdas < 5; 1 pista en idioma desconocido.
      ]
    ]),
    caja_texto("Pregunta abierta", [
      #text(size: 34pt)[
        ¿Persiste la relación estrato–tempo en adultos de una muestra probabilística y aparece una brecha de idioma al controlar por edad y captura?
      ]
    ]),
    caja_texto("Fuentes", [
      #text(size: 34pt)[
        ReccoBeats, Deezer, MusicBrainz, Exportify (Ley 1622). Los rasgos de audio no equivalen a los de Spotify. Apoyo de IA en R, idioma y Typst validado por Grupo 04.
      ]
    ])
  )
)



