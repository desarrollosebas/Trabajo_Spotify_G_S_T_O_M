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


#set page(
  width: 120cm,
  height: 90cm,
  margin: (x: 1.8cm, y: 1.55cm),
  fill: rgb("#EAF4FC"),
  numbering: none
)
#set text(
  font: "Arial",
  size: 24pt,
  fill: rgb("#1E2A38"),
  lang: "es"
)
#set par(leading: 0.44em, spacing: 0.50em, justify: false)

#let pal_ice    = rgb("#EAF4FC")
#let pal_sky    = rgb("#A9D3F5")
#let pal_blue   = rgb("#1F5FA8")
#let pal_indigo = rgb("#1F1B4D")
#let pal_slate  = rgb("#1E2A38")
#let pal_orange = rgb("#FF6B2C")
#let pal_muted  = rgb("#526071")

#let barra_onda(n_bars: 62) = {
  let alturas = (9pt, 18pt, 28pt, 13pt, 22pt, 32pt, 15pt, 26pt, 11pt, 30pt, 16pt, 20pt)
  rect(width: 100%, inset: (y: 2pt), stroke: none, fill: none)[
    #grid(
      columns: (1fr,) * n_bars,
      align: horizon + center,
      ..range(n_bars).map(i => {
        let h = alturas.at(calc.rem(i, alturas.len()))
        let col = if calc.rem(i, 2) == 0 { pal_blue } else { pal_orange }
        rect(width: 9pt, height: h, fill: col, radius: 4.5pt)
      })
    )
  ]
}

#let kpi_card(num, etq, fondo: pal_blue, es_split: false, n1: "", n2: "", num_size: 58pt) = {
  rect(
    width: 100%,
    height: 100%,
    fill: fondo,
    stroke: none,
    radius: 0.40cm,
    inset: (x: 0.65cm, y: 0.48cm),
  )[
    #align(left + horizon)[
      #if es_split [
        #text(font: "Arial", weight: "bold", size: num_size)[
          #text(fill: white)[#n1] #text(fill: pal_sky)[|] #text(fill: pal_orange)[#n2]
        ]
      ] else [
        #text(font: "Arial", fill: white, weight: "bold", size: num_size)[#num]
      ]
      #v(3pt)
      #text(fill: pal_ice, size: 22.5pt)[#etq]
    ]
  ]
}

#let tarjeta_fig(ruta, titulo, interp, nota_pie, es_principal: false) = {
  let borde = if es_principal { 2.6pt + pal_orange } else { 1.8pt + pal_indigo }
  rect(
    width: 100%,
    height: 100%,
    fill: white,
    stroke: borde,
    radius: 0.40cm,
    inset: 0.60cm,
  )[
    #grid(
      columns: 1fr,
      rows: (auto, 1fr, auto),
      row-gutter: 0.28cm,
      text(fill: pal_blue, weight: "bold", size: if es_principal { 29.5pt } else { 26.5pt })[#titulo],
      align(center + horizon)[#image(ruta, width: 100%, height: 100%, fit: "contain")],
      [
        #text(size: if es_principal { 24pt } else { 22pt }, fill: pal_slate)[#interp]
        #v(2pt)
        #text(size: 18pt, fill: pal_muted)[#nota_pie]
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
    radius: 0.40cm,
    inset: 0.68cm,
  )[
    #text(fill: tit_col, weight: "bold", size: 29pt)[#titulo]
    #v(8pt)
    #cuerpo
  ]
}

#let pill_h(txt, fondo: pal_ice, borde: pal_blue) = {
  box(
    fill: fondo,
    stroke: 1.4pt + borde,
    radius: 0.28cm,
    inset: (x: 0.45cm, y: 0.22cm),
  )[#text(size: 21pt, fill: pal_slate)[#txt]]
}

// ==================== MARCO EXTERIOR 120 x 90 cm HORIZONTAL (SIN VACÍOS) ====================
#grid(
  columns: 1fr,
  rows: (auto, auto, 1fr, 6.4cm, 10.4cm),
  row-gutter: 0.65cm,

  // 1. ENCABEZADO HERO (#1E2A38)
  rect(
    width: 100%,
    fill: pal_slate,
    radius: 0.50cm,
    inset: (x: 1.3cm, y: 0.95cm),
  )[
    #grid(
      columns: (1fr, auto),
      gutter: 1.2cm,
      align: horizon,
      [
        #rect(fill: pal_orange, radius: 0.22cm, inset: (x: 0.60cm, y: 0.16cm))[
          #text(fill: white, weight: "bold", size: 28pt)[G04]
        ]
        #v(8pt)
        #text(font: "Arial", fill: white, weight: "bold", size: 84pt)[
          #set par(leading: 0.30em)
          A mayor estrato, música de menor tempo: idioma y género en 55 jóvenes.
        ]
        #v(8pt)
        #text(fill: pal_orange, weight: "bold", size: 30pt)[
          ¿Suena tu playlist como tu hogar?
        ]
        #v(6pt)
        #text(fill: pal_sky, size: 21.5pt)[
          Estadística descriptiva y análisis exploratorio de datos (3006927) · Semestre 2026-2 · Universidad Nacional de Colombia
        ]
        #v(4pt)
        #text(fill: pal_ice, size: 21.5pt)[
          Juan Sebastián Raigosa Gil · Thomas Ortiz Taborda · Dilan Steven Matute Ospina · Sebastián Vanegas Sánchez · Celeny Mamian
        ]
      ],
      [
        #rect(fill: white, stroke: (paint: pal_sky, thickness: 2.0pt, dash: "dashed"), radius: 0.40cm, inset: 0.40cm)[
          #align(center)[
            #image("figuras/poster_qr_repo.png", width: 5.4cm)
            #v(3pt)
            #text(fill: pal_slate, weight: "bold", size: 15.5pt)[QR al repositorio de GitHub]
          ]
        ]
      ]
    )
  ],

  // 2. BARRA DE FORMA DE ONDA (COMO PDF HORIZONTAL)
  barra_onda(n_bars: 62),

  // 3. CUERPO CENTRAL 3 COLUMNAS (AMPLIO, ALINEADO 100% EN ALTURA)
  grid(
    columns: (24.3%, 1fr, 24.3%),
    gutter: 0.78cm,

    // Columna izquierda
    grid(
      columns: 1fr,
      rows: (15.4cm, 1fr),
      row-gutter: 0.70cm,
      caja_texto("Preguntas y muestra", [
        #text(size: 23.5pt)[
          *General:* ¿cambian las preferencias musicales con el contexto del hogar y la práctica instrumental?
          #v(5pt)
          *E1* estrato e inglés · *E2* ingreso y género · *E3* instrumento, idioma y género.
          #v(5pt)
          #emph[Replanteadas el 9 de diciembre (General, E2, E3).]
          #v(5pt)
          *Muestra:* 55 personas por conveniencia (11 de Universidad Nacional de Colombia). Sesgos: joven (15–27 años), urbana (94,5 %), mayoría hombres.
        ]
      ]),
      tarjeta_fig(
        "figuras/poster_h_fig1_idioma_estrato.png",
        "Fig. 1. E1: Idioma se comparte entre estratos",
        "Inglés (50,8 %) y español (42,1 %) dominan (ρ = 0,070, p = 0,621, KW p = 0,651).",
        "Figura hecha en R · n = 53"
      )
    ),

    // Columna central
    grid(
      columns: 1fr,
      rows: (6.3cm, 23.0cm, 1fr),
      row-gutter: 0.70cm,
      grid(
        columns: (1fr, 1fr, 1.18fr, 1.02fr),
        gutter: 0.65cm,
        kpi_card("55", "personas"),
        kpi_card("2.292", "canciones únicas"),
        kpi_card("50,8 | 42,1 %", "inglés | español", num_size: 38pt),
        kpi_card("", "Spotify | declarada", fondo: pal_indigo, es_split: true, n1: "34", n2: "21")
      ),
      tarjeta_fig(
        "figuras/poster_h_fig3_estrato_tempo.png",
        "Fig. 3. A mayor estrato, menor tempo mediano (figura principal)",
        "De 120,5 a 113,1 BPM entre estratos 1–2 y 4–5 (ρ = -0,356, p = 0,0088).",
        "Figura hecha en R · n = 53",
        es_principal: true
      ),
      grid(
        columns: (1fr, 1fr),
        gutter: 0.75cm,
        tarjeta_fig(
          "figuras/poster_h_fig4_ingreso_genero.png",
          "Fig. 4. Pop, rap y latino aparecen en todos los ingresos",
          "V de Cramér = 0,234; 77,4 % en 1–4 SMMLV (> 6 SMMLV: n = 4).",
          "Figura hecha en R · n = 53"
        ),
        tarjeta_fig(
          "figuras/poster_h_fig5_instrumento_confusion.png",
          "Fig. 5. Quienes tocan instrumento oyen menos tempo",
          "Inglés igual (Wilcoxon p = 0,749); 116,7 vs. 120,1 BPM; ingreso e instrumento se confunden.",
          "Figura hecha en R · n = 53"
        )
      )
    ),

    // Columna derecha
    grid(
      columns: 1fr,
      rows: (1fr, 1fr),
      row-gutter: 0.70cm,
      tarjeta_fig(
        "figuras/poster_h_fig2_origen_rafaga.png",
        "Fig. 2. Las listas declaradas son más diversas que las de Spotify",
        "Shannon 1,615 frente a 1,470; las listas en ráfaga repiten más artistas.",
        "Figura hecha en R · n = 53"
      ),
      tarjeta_fig(
        "figuras/poster_h_fig6_pca_clusters.png",
        "Fig. 6. Tres arquetipos separan perfiles urbanos y acústicos",
        "PCA con 65,1 % de varianza y Ward. G04-P29: 46 de 50 canciones de música asiática.",
        "Figura hecha en R · n = 55"
      )
    )
  ),

  // 4. FRANJA HORIZONTAL: DATOS Y MÉTODOS (COMO PDF HORIZONTAL)
  rect(
    width: 100%,
    height: 100%,
    fill: white,
    stroke: 1.8pt + pal_indigo,
    radius: 0.40cm,
    inset: (x: 0.75cm, y: 0.50cm),
  )[
    #align(horizon)[
      #stack(dir: ltr, spacing: 0.40cm,
        align(horizon)[#text(fill: pal_blue, weight: "bold", size: 28pt)[Datos y métodos]],
        pill_h([Listas: Spotify (34) y declaradas (21) + cuestionario]),
        align(horizon)[#text(fill: pal_blue, weight: "bold", size: 24pt)[→]],
        pill_h([ID / ISRC (2.292 únicas)], fondo: white, borde: pal_sky),
        align(horizon)[#text(fill: pal_blue, weight: "bold", size: 24pt)[→]],
        pill_h([*ReccoBeats:* audio (77,4 %, no es Spotify)], fondo: white, borde: pal_orange),
        pill_h([*Deezer:* popularidad, BPM, fecha, género], fondo: white, borde: pal_blue),
        pill_h([*MusicBrainz:* país y área], fondo: white, borde: pal_blue)
      )
      #v(0.32cm)
      #stack(dir: ltr, spacing: 0.40cm,
        pill_h([*Idioma:* 2.292/2.292 pistas codificadas (sin inferir por país)], fondo: white, borde: pal_orange),
        align(horizon)[#text(fill: pal_blue, weight: "bold", size: 24pt)[→]],
        pill_h([Tabla por persona (n = 55)], fondo: white, borde: pal_sky),
        align(horizon)[#text(fill: pal_blue, weight: "bold", size: 24pt)[→]],
        pill_h([Rarefacción k = 30 · Spearman, Wilcoxon, V de Cramér, PCA + Ward])
      )
    ]
  ],

  // 5. FRANJA INFERIOR (4 TARJETAS IGUALADAS COMO PDF)
  grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    gutter: 0.78cm,
    rect(width: 100%, height: 100%, fill: pal_indigo, stroke: none, radius: 0.40cm, inset: 0.68cm)[
      #text(fill: pal_orange, weight: "bold", size: 29pt)[Hallazgos principales]
      #v(8pt)
      #text(fill: white, size: 23pt)[
        1. Idioma y género se comparten entre estratos (50,8 % ing. · 42,1 % esp.). #linebreak()
        2. A mayor estrato, menor tempo (tendencia, no causa). #linebreak()
        3. Quien toca instrumento oye menos tempo; ingreso e instrumento se confunden.
      ]
    ],
    caja_texto("Limitaciones", [
      #text(size: 23pt)[
        Muestra por conveniencia, joven (15–27) y urbana (94,5 %), sin estrato 6. ReccoBeats no cubre 22,6 % de las pistas. En E2, 93,3 % de celdas < 5; 0 pistas en idioma desconocido.
      ]
    ]),
    caja_texto("Pregunta abierta", [
      #text(size: 23.5pt)[
        ¿Persiste la relación estrato–tempo en adultos de una muestra probabilística y surge brecha de idioma al controlar por edad y método de captura?
      ]
    ]),
    caja_texto("Fuentes", [
      #text(size: 23pt)[
        ReccoBeats, Deezer, MusicBrainz, Exportify (Ley 1622). Los rasgos de audio no equivalen a los de Spotify. Apoyo de IA en R, idioma y Typst validado por Grupo 04.
      ]
    ])
  )
)



