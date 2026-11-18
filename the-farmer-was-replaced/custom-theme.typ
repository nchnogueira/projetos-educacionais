// =====================================================================
//  Tema Visual Typst — The Farmer Was Replaced (Guia do Aluno / CERT)
//  Versão Eco-Print de Alta Legibilidade (Capa Light, Sem Contracapa,
//  Header em Degradê Verde Intenso e Amplo Respiro Tipográfico)
// =====================================================================

#let primary-green = rgb("#166944")
#let dark-green    = rgb("#0D422A")
#let light-green   = rgb("#E8F5EE")
#let accent-gold   = rgb("#D96B27")
#let code-bg       = rgb("#F2F7F4")
#let term-bg       = rgb("#134E32")
#let text-color    = rgb("#1E2421")

// Caixas de alerta e mediação didática (sem emojis, com tags tipográficas limpas e amplo respiro)
#let callout(body, title: "Nota", bg: rgb("#e8f4f8"), border: rgb("#2b7a9b"), label-tag: "[ i ]") = {
  block(
    fill: bg,
    stroke: (left: 4pt + border),
    inset: (x: 13pt, y: 9.5pt),
    radius: (right: 5pt),
    width: 100%,
    breakable: false,
    above: 0.9em,
    below: 0.9em,
    [
      #text(weight: "bold", size: 9.8pt, fill: border, font: ("Segoe UI", "Arial"))[#label-tag #h(4pt) #title]
      #v(3pt)
      #set text(size: 9.6pt)
      #body
    ]
  )
}

#let nota(body, title: "Conceito da Fazenda") = callout(body, title: title, bg: rgb("#edf6f9"), border: rgb("#1d6f8a"), label-tag: "[CONCEITO]")
#let dica(body, title: "Pista de Raciocínio") = callout(body, title: title, bg: rgb("#e9f5ee"), border: rgb("#1b7347"), label-tag: "[PISTA]")
#let importante(body, title: "Regra da Mecânica") = callout(body, title: title, bg: rgb("#f3eefc"), border: rgb("#6a3fb5"), label-tag: "[MECÂNICA]")
#let cuidado(body, title: "Armadilha Comum de Código") = callout(body, title: title, bg: rgb("#fff6e5"), border: rgb("#c77700"), label-tag: "[ATENÇÃO]")

// Bloco de Progressão na Árvore de Tecnologias (Unlocks) com leitura confortável
#let arvore-skills(titulo: "Árvore de Tecnologias (Unlocks) — O que comprar nesta etapa", etapas) = {
  block(
    width: 100%,
    fill: rgb("#f4faf6"),
    stroke: 1.2pt + rgb("#2d9364"),
    radius: 6pt,
    inset: (x: 13pt, y: 9.5pt),
    breakable: false,
    above: 0.85em,
    below: 0.85em,
    [
      #grid(
        columns: (auto, 1fr),
        column-gutter: 10pt,
        align: (left + horizon, left + horizon),
        box(
          fill: gradient.linear(rgb("#145a38"), rgb("#2b8a5c")),
          inset: (x: 7pt, y: 3pt),
          radius: 3.5pt,
          text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: white)[SKILL TREE]
        ),
        text(font: ("Segoe UI", "Arial"), size: 9.8pt, weight: "bold", fill: rgb("#114b2f"))[#titulo]
      )
      #v(5pt)
      #set text(size: 9.5pt)
      #for (idx, item) in etapas.enumerate() [
        #pad(y: 2.5pt)[
          #grid(
            columns: (auto, 1fr),
            column-gutter: 8pt,
            align: (left + top, left + top),
            box(
              width: 15pt,
              height: 15pt,
              fill: rgb("#d8f3dc"),
              stroke: 1pt + rgb("#218355"),
              radius: 3.5pt,
              align(center + horizon)[#text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: rgb("#0d422a"))[#(idx + 1)]],
            ),
            item
          )
        ]
      ]
    ]
  )
}

// =====================================================================
//  Componentes Visuais: Achievements da Steam e Selos de Adesivos
// =====================================================================

#let badge-steam(img-path, title: "", desc: "", api-name: "") = {
  block(
    width: 100%,
    fill: rgb("#1a2b23"),
    stroke: 1.2pt + rgb("#388e3c"),
    radius: 6pt,
    inset: (x: 10pt, y: 7pt),
    breakable: false,
    above: 0.6em,
    below: 0.6em,
    [
      #grid(
        columns: (42pt, 1fr),
        column-gutter: 10pt,
        align: (center + horizon, left + horizon),
        box(
          width: 40pt,
          height: 40pt,
          radius: 4pt,
          clip: true,
          stroke: 1pt + rgb("#81c784"),
          image(img-path, width: 40pt, height: 40pt, fit: "cover")
        ),
        [
          #grid(
            columns: (1fr, auto),
            align: (left + horizon, right + horizon),
            text(font: ("Segoe UI", "Arial"), size: 10pt, weight: "bold", fill: rgb("#e8f5e9"))[#title],
            box(
              fill: rgb("#2e7d32"),
              inset: (x: 5pt, y: 2pt),
              radius: 3pt,
              text(font: "IBM Plex Mono", size: 6.8pt, weight: "bold", fill: white)[STEAM ACHIEVEMENT]
            )
          )
          #v(2pt)
          #text(size: 8.4pt, fill: rgb("#c8e6c9"))[#desc]
        ]
      )
    ]
  )
}

#let espaco-adesivo(
  titulo-conquista: "Selo de Conquista",
  instrucao: "Cole aqui o seu adesivo correspondente!",
  badge-img: "",
  crop-img: "",
  codigo-destaque: "",
  cor-destaque: primary-green
) = {
  block(
    width: 100%,
    stroke: (thickness: 1.5pt, paint: cor-destaque.lighten(30%), dash: "dashed"),
    fill: rgb("#f6faf8"),
    radius: 10pt,
    inset: (x: 14pt, y: 12pt),
    breakable: false,
    above: 0.8em,
    below: 0.8em,
    [
      #grid(
        columns: (68pt, 1fr),
        column-gutter: 14pt,
        align: (center + horizon, left + horizon),
        
        // Selo Circular Elegante com Diâmetro Generoso
        box(
          width: 64pt,
          height: 64pt,
          radius: 32pt,
          fill: white,
          stroke: (thickness: 1.8pt, paint: cor-destaque, dash: "dashed"),
          clip: true,
          align(center + horizon)[
            #if crop-img != "" or badge-img != "" {
              box(
                width: 58pt,
                height: 58pt,
                radius: 29pt,
                fill: cor-destaque.lighten(88%),
                align(center + horizon)[
                  #if crop-img != "" {
                    image(crop-img, width: 34pt, height: 34pt, fit: "contain")
                  } else {
                    image(badge-img, width: 36pt, height: 36pt, fit: "cover")
                  }
                ]
              )
            } else {
              align(center)[
                #text(size: 7.2pt, fill: cor-destaque, weight: "bold")[COLE\ AQUI]
              ]
            }
          ]
        ),
        
        // Textos explicativos com destaque
        [
          #grid(
            columns: (1fr, auto),
            align: (left + horizon, right + horizon),
            text(font: ("Segoe UI", "Arial"), size: 10.5pt, weight: "bold", fill: dark-green)[#titulo-conquista],
            if codigo-destaque != "" {
              box(
                fill: cor-destaque.lighten(85%),
                stroke: 0.8pt + cor-destaque.lighten(40%),
                inset: (x: 6pt, y: 2pt),
                radius: 4pt,
                text(font: "IBM Plex Mono", size: 7.8pt, weight: "bold", fill: cor-destaque)[#codigo-destaque]
              )
            }
          )
          #v(3pt)
          #text(size: 8.8pt, fill: luma(85))[#instrucao]
          #v(2pt)
          #text(font: "IBM Plex Mono", size: 7.2pt, fill: cor-destaque.lighten(20%), weight: "medium")[
            [Área de Validação com Monitor • Selo Colecionável Circular Oficial]
          ]
        ]
      )
    ]
  )
}

// Caixa padronizada para o Esquema do Tabuleiro com amplo espaço interno
#let esquema-tabuleiro(titulo: "Esquema do Tabuleiro", objetivo: "", body) = {
  block(
    width: 100%,
    fill: rgb("#f8fcf9"),
    stroke: 1.2pt + rgb("#52b788"),
    radius: 6pt,
    inset: (x: 13pt, y: 10pt),
    breakable: false,
    above: 0.9em,
    below: 0.9em,
    [
      #block(
        width: 100%,
        stroke: (bottom: 0.6pt + rgb("#b7e4c7")),
        inset: (bottom: 5pt),
        below: 8pt,
        [
          #text(font: "IBM Plex Mono", size: 8.2pt, weight: "bold", fill: rgb("#166944"))[[ESQUEMA DO TABULEIRO] ]
          #text(font: ("Segoe UI", "Arial"), size: 10pt, weight: "bold", fill: dark-green)[#titulo]
          #if objetivo != "" [
            #v(3.5pt)
            #box(
              fill: rgb("#fff3cd"),
              stroke: 0.8pt + rgb("#d97706"),
              inset: (x: 8pt, y: 3pt),
              radius: 3.5pt,
              text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: rgb("#78350f"))[Objetivo Final no Tabuleiro: #objetivo]
            )
          ]
        ]
      )
      #align(center)[#body]
    ]
  )
}

// Cabeçalho de Conquista com Degradê Verde Intenso
#let conquista-header(numero: "01", titulo: "", subtitulo: "", planta: "", recompensa: "", dificuldade: 1, pagina-tag: "") = {
  block(
    width: 100%,
    stroke: 1.5pt + rgb("#1b7347"),
    radius: 6pt,
    clip: true,
    breakable: false,
    above: 0.6em,
    below: 0.85em,
    [
      // Cabeçalho em degradê de verde intenso (verde escuro mais claro que o anterior -> verde esmeralda vivo)
      #block(
        width: 100%,
        fill: gradient.linear(rgb("#145a38"), rgb("#218355"), rgb("#35a773"), angle: 12deg),
        inset: (x: 15pt, y: 10.5pt),
        below: 0pt,
        [
          #grid(
            columns: (auto, 1fr, auto),
            column-gutter: 13pt,
            align: (center + horizon, left + horizon, right + horizon),
            box(
              width: 42pt,
              height: 42pt,
              fill: rgb("#0f472c"),
              stroke: 1.5pt + rgb("#95d5b2"),
              radius: 5pt,
              align(center + horizon)[
                #text(font: "IBM Plex Mono", weight: "bold", size: 13.5pt, fill: rgb("#ffd166"))[#"#"#numero]
              ]
            ),
            [
              #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: rgb("#c7f9cc"), tracking: 0.6pt)[
                CONQUISTA DESBLOQUEÁVEL • FASE #numero (#planta) #if pagina-tag != "" [• #pagina-tag]
              ]
              #v(2.5pt)
              #text(font: ("Segoe UI", "Arial"), size: 13.2pt, weight: "bold", fill: white)[#titulo]
              #if subtitulo != "" [
                #v(2pt)
                #text(font: ("Segoe UI", "Arial"), size: 9.2pt, style: "italic", fill: rgb("#e8f8ef"))[#subtitulo]
              ]
            ],
            [
              #box(
                fill: rgb("#114f31"),
                stroke: 1pt + rgb("#95d5b2"),
                inset: (x: 8pt, y: 4.5pt),
                radius: 4pt,
                [
                  #text(font: "IBM Plex Mono", size: 8pt, fill: rgb("#d8f3dc"))[Nível: ]
                  #text(font: "IBM Plex Mono", size: 9pt, weight: "bold", fill: rgb("#ffd166"))[
                    #("I", "II", "III", "IV", "V", "VI").at(calc.min(5, calc.max(0, dificuldade - 1)))
                  ]
                ]
              )
            ]
          )
        ]
      )
      // Faixa de ferramentas desbloqueadas
      #block(
        width: 100%,
        fill: rgb("#e3f4ea"),
        inset: (x: 15pt, y: 6pt),
        below: 0pt,
        [
          #text(font: "IBM Plex Mono", size: 8.2pt, weight: "bold", fill: rgb("#0d422a"))[PEÇAS DO QUEBRA-CABEÇA: ]
          #text(font: "IBM Plex Mono", size: 8.2pt, fill: rgb("#145a38"))[#recompensa]
        ]
      )
    ]
  )
}

// Caixa de Registro da Dupla (Checklist sem entregar código pronto)
#let checkpoint-dupla(perguntas) = {
  block(
    width: 100%,
    fill: rgb("#fafdfb"),
    stroke: (paint: primary-green.lighten(25%), thickness: 1.1pt, dash: "dashed"),
    inset: (x: 13pt, y: 9.5pt),
    radius: 5pt,
    breakable: false,
    above: 0.85em,
    below: 0.4em,
    [
      #text(font: ("Segoe UI", "Arial"), weight: "bold", size: 9.8pt, fill: dark-green)[Diário de Depuração da Equipe (Marque ao validar no celular)]
      #v(4.5pt)
      #for p in perguntas [
        #pad(y: 2pt)[
          #grid(
            columns: (auto, 1fr),
            column-gutter: 8pt,
            align: (left + top, left + top),
            box(width: 9pt, height: 9pt, stroke: 1.1pt + primary-green, radius: 1.5pt, inset: 0pt),
            text(size: 9.3pt)[#p]
          )
        ]
      ]
    ]
  )
}

#let apply-farmer-theme(body) = {
  set document(
    title: "The Farmer Was Replaced: Caderno de Conquistas e Desafios de Programação",
    author: ("Nícolas Chenquel Nogueira",)
  )
  set page(
    paper: "a4",
    margin: (top: 2.3cm, bottom: 2.1cm, inside: 2.35cm, outside: 2.35cm),
    background: context {
      let pg = here().page()
      if pg > 1 {
        let side = if calc.odd(pg) { "right" } else { "left" }
        let idx = calc.rem(pg - 2, 15) + 1
        image("images/margins/" + side + "_" + str(idx) + ".png", width: 100%, height: 100%)
      }
    },
    header: context {
      let pg = here().page()
      if pg > 2 {
        set text(font: ("Segoe UI", "Arial"), size: 8.5pt, fill: luma(95))
        grid(
          columns: (1fr, auto),
          align(left)[#emph[The Farmer Was Replaced • Oficina Colaborativa de Programação (CERT)]],
          align(right)[#emph[Prof. Nícolas Chenquel Nogueira]]
        )
        v(-5pt)
        line(length: 100%, stroke: 0.4pt + primary-green.lighten(55%))
      }
    },
    footer: context {
      let pg = here().page()
      if pg > 1 {
        set text(font: ("Segoe UI", "Arial"), size: 9pt, fill: dark-green)
        line(length: 100%, stroke: 0.4pt + luma(210))
        v(3pt)
        grid(
          columns: (1fr, auto),
          align(left)[#text(size: 8.2pt, fill: luma(105))[Centro Educacional Rico Talento • Ciências da Natureza]],
          align(right)[#strong[#pg]]
        )
      }
    }
  )

  set text(
    font: ("Segoe UI", "Arial"),
    size: 10pt,
    fill: text-color,
    lang: "pt",
    region: "br"
  )

  set par(
    justify: true,
    leading: 0.65em,
    spacing: 0.95em
  )

  set heading(numbering: "1.1")
  show heading: set text(font: ("Segoe UI", "Arial"), fill: dark-green, weight: "bold")
  show strong: set text(font: ("Segoe UI", "Arial"), weight: "bold", fill: rgb("#0d3521"))

  show heading.where(level: 1): it => {
    v(0.2em)
    block(
      width: 100%,
      stroke: (bottom: 2pt + primary-green),
      inset: (bottom: 5pt),
      below: 0.8em,
      [
        #if it.numbering != none {
          text(size: 9.5pt, weight: "bold", fill: primary-green, tracking: 1pt)[SEÇÃO #counter(heading).display() #h(6pt)]
        }
        #text(size: 15.2pt, weight: "bold", fill: dark-green)[#it.body]
      ]
    )
  }

  show heading.where(level: 2): it => {
    v(0.45em)
    block(below: 0.55em, [
      #text(size: 11.8pt, fill: primary-green)[
        #if it.numbering != none [#counter(heading).display() #h(4pt)]
        #it.body
      ]
    ])
  }

  show heading.where(level: 3): it => {
    v(0.35em)
    block(below: 0.45em, [
      #text(size: 10.5pt, fill: dark-green)[#it.body]
    ])
  }

  // Blocos de código (sintaxe Python do jogo)
  show raw.where(block: true): it => {
    block(
      fill: code-bg,
      stroke: (left: 3.5pt + primary-green, rest: 0.5pt + luma(210)),
      inset: (x: 11pt, y: 8.5pt),
      radius: (right: 4pt),
      width: 100%,
      breakable: false,
      above: 0.75em,
      below: 0.75em,
      text(font: "IBM Plex Mono", size: 8.8pt, fill: rgb("#11261b"), it)
    )
  }

  show raw.where(block: false): it => {
    box(
      fill: rgb("#e5f2eb"),
      inset: (x: 4pt, y: 0pt),
      outset: (y: 2.2pt),
      radius: 2.5pt,
      text(font: "IBM Plex Mono", size: 8.8pt, weight: "medium", fill: rgb("#0b4d2c"), it)
    )
  }

  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: set text(size: 8.8pt, fill: luma(80), style: "italic")
  set table(
    stroke: (_, y) => (
      top: if y == 0 { 1.3pt + primary-green } else if y == 1 { 0.8pt + primary-green } else { 0.4pt + luma(215) },
      bottom: 1.2pt + primary-green,
      left: none,
      right: none,
    ),
    fill: (_, y) => if y == 0 { light-green } else if calc.odd(y) { white } else { rgb("#f8fbf9") },
    inset: (x: 8pt, y: 6pt),
  )
  show table.cell.where(y: 0): set text(weight: "bold", fill: dark-green, size: 9pt)

  // ================= CAPA LIGHT 16-BIT (PÁGINA 1 — SEM CONTRACAPA NO FINAL) =================
  page(
    margin: 0cm,
    header: none,
    footer: none,
    background: image("images/cover.png", width: 100%, height: 100%, fit: "cover"),
  )[
    #place(
      bottom + center,
      dy: -1.1cm,
      block(
        width: 82%,
        fill: rgb(255, 255, 255, 95%),
        stroke: 1.8pt + rgb("#218355"),
        radius: 8pt,
        inset: (x: 18pt, y: 10pt),
        grid(
          columns: (auto, 1fr),
          column-gutter: 16pt,
          align: (center + horizon, left + horizon),
          image("images/logo_cert.png", height: 1.75cm),
          [
            #text(font: ("Segoe UI", "Arial"), size: 12pt, weight: "bold", fill: dark-green)[CENTRO EDUCACIONAL RICO TALENTO (CERT)]
            #v(2pt)
            #text(font: ("Segoe UI", "Arial"), size: 9.5pt, fill: rgb("#1b4332"))[Oficina de Fim de Ano • Pensamento Computacional e Ciências da Natureza • Novembro de 2026]
          ]
        )
      )
    )
  ]

  body
}
