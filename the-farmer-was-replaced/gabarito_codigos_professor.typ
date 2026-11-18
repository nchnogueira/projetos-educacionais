// =====================================================================
//  CADERNO GABARITO DO PROFESSOR E MONITORES — THE FARMER WAS REPLACED
//  Versões Progressivas de Código por Problema Proposto no Jogo
//  Estética idêntica ao Caderno do Aluno (custom-theme.typ)
//  Portfólio Docente • Prof. Nícolas Chenquel Nogueira
// =====================================================================

#import "custom-theme.typ": *

// Tema adaptado para o Gabarito mantendo 100% da identidade visual do Guia
#let apply-gabarito-theme(body) = {
  set document(
    title: "The Farmer Was Replaced: Caderno Gabarito e Versões Progressivas de Código",
    author: ("Nícolas Chenquel Nogueira",),
  )
  set page(
    paper: "a4",
    margin: (top: 2.2cm, bottom: 2.0cm, inside: 2.3cm, outside: 2.3cm),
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
          align(left)[#emph[The Farmer Was Replaced • Caderno Gabarito e Versões de Código]],
          align(right)[#emph[Prof. Nícolas Chenquel Nogueira]],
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
          align(left)[#text(
            size: 8.2pt,
            fill: luma(105),
          )[Portfólio Docente • Gabarito Comentado de Implementações em Python]],
          align(right)[#strong[#pg]],
        )
      }
    },
  )

  set text(
    font: ("Segoe UI", "Arial"),
    size: 9.8pt,
    fill: text-color,
    lang: "pt",
    region: "br",
  )

  set par(
    justify: true,
    leading: 0.62em,
    spacing: 0.85em,
  )

  set heading(numbering: "1.1")
  show heading: set text(font: ("Segoe UI", "Arial"), fill: dark-green, weight: "bold")
  show strong: set text(font: ("Segoe UI", "Arial"), weight: "bold", fill: rgb("#0d3521"))

  show heading.where(level: 1): it => {
    v(0.15em)
    block(
      width: 100%,
      stroke: (bottom: 2pt + primary-green),
      inset: (bottom: 4.5pt),
      below: 0.7em,
      [
        #if it.numbering != none {
          text(
            size: 9.2pt,
            weight: "bold",
            fill: primary-green,
            tracking: 1pt,
          )[SEÇÃO #counter(heading).display() #h(6pt)]
        }
        #text(size: 14.5pt, weight: "bold", fill: dark-green)[#it.body]
      ],
    )
  }

  show heading.where(level: 2): it => {
    v(0.4em)
    block(below: 0.45em, [
      #text(size: 11.4pt, fill: primary-green)[
        #if it.numbering != none [#counter(heading).display() #h(4pt)]
        #it.body
      ]
    ])
  }

  show heading.where(level: 3): it => {
    v(0.3em)
    block(below: 0.4em, [
      #text(size: 10.2pt, fill: dark-green)[#it.body]
    ])
  }

  show raw.where(block: true): it => {
    block(
      fill: code-bg,
      stroke: (left: 3.5pt + primary-green, rest: 0.5pt + luma(210)),
      inset: (x: 10pt, y: 7pt),
      radius: (right: 4pt),
      width: 100%,
      breakable: false,
      above: 0pt,
      below: 0pt,
      text(font: "IBM Plex Mono", size: 8.1pt, fill: rgb("#11261b"), it),
    )
  }

  show raw.where(block: false): it => {
    box(
      fill: rgb("#e5f2eb"),
      inset: (x: 3.5pt, y: 0pt),
      outset: (y: 2pt),
      radius: 2.5pt,
      text(font: "IBM Plex Mono", size: 8.5pt, weight: "medium", fill: rgb("#0b4d2c"), it),
    )
  }

  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: set text(size: 8.6pt, fill: luma(80), style: "italic")
  set table(
    stroke: (_, y) => (
      top: if y == 0 { 1.3pt + primary-green } else if y == 1 { 0.8pt + primary-green } else { 0.4pt + luma(215) },
      bottom: 1.2pt + primary-green,
      left: none,
      right: none,
    ),
    fill: (_, y) => if y == 0 { light-green } else if calc.odd(y) { white } else { rgb("#f8fbf9") },
    inset: (x: 6.5pt, y: 4.8pt),
  )
  show table.cell.where(y: 0): set text(weight: "bold", fill: dark-green, size: 8.6pt)

  // ================= CAPA LIGHT 16-BIT (IDENTIDADE GABARITO) =================
  page(
    margin: 0cm,
    header: none,
    footer: none,
    background: image("images/cover.png", width: 100%, height: 100%, fit: "cover"),
  )[
    #place(
      top + center,
      dy: 0.9cm,
      box(
        fill: gradient.linear(rgb("#145a38"), rgb("#218355")),
        stroke: 1.5pt + rgb("#95d5b2"),
        radius: 6pt,
        inset: (x: 16pt, y: 6pt),
        text(font: "IBM Plex Mono", size: 9.5pt, weight: "bold", fill: rgb("#ffd166"), tracking: 0.8pt)[
          CADERNO GABARITO DO PROFESSOR  •  VERSÕES PROGRESSIVAS DE CÓDIGO
        ],
      ),
    )

    #place(
      bottom + center,
      dy: -1.05cm,
      block(
        width: 84%,
        fill: rgb(255, 255, 255, 96%),
        stroke: 1.8pt + rgb("#218355"),
        radius: 8pt,
        inset: (x: 18pt, y: 10pt),
        align(center)[
          #text(
            font: ("Segoe UI", "Arial"),
            size: 11.5pt,
            weight: "bold",
            fill: dark-green,
          )[PORTFÓLIO DOCENTE • CIÊNCIAS DA NATUREZA]
          #v(2pt)
          #text(
            font: ("Segoe UI", "Arial"),
            size: 9.3pt,
            weight: "bold",
            fill: rgb("#b35a1f"),
          )[Gabarito Técnico da Oficina e Desafios Completos do Jogo]
          #v(1pt)
          #text(
            font: ("Segoe UI", "Arial"),
            size: 8.8pt,
            fill: rgb("#1b4332"),
          )[Soluções Comentadas em Python (Versão 1.0 / Mobile)]
        ],
      ),
    )
  ]

  body
}

// Cartão unificado: cabeçalho + resumo + bloco de código (nunca quebra entre páginas!)
#let versao-bloco(codigo-tag: "V1.2", tipo: "CANÔNICA", cor: primary-green, titulo: "", resumo: "", code-body) = {
  block(
    width: 100%,
    breakable: false,
    above: 0.65em,
    below: 0.7em,
    [
      #block(
        width: 100%,
        fill: cor.lighten(92%),
        stroke: (left: 3.5pt + cor, top: 0.6pt + cor.lighten(50%), right: 0.6pt + cor.lighten(50%)),
        radius: (top-right: 4pt),
        inset: (x: 10pt, y: 5.5pt),
        below: 0pt,
        [
          #grid(
            columns: (auto, auto, 1fr),
            column-gutter: 7pt,
            align: (left + horizon, left + horizon, left + horizon),
            box(
              fill: cor,
              inset: (x: 6pt, y: 2pt),
              radius: 3pt,
              text(font: "IBM Plex Mono", size: 7.5pt, weight: "bold", fill: white)[#codigo-tag],
            ),
            box(
              fill: white,
              stroke: 0.9pt + cor,
              inset: (x: 6pt, y: 1.6pt),
              radius: 3pt,
              text(font: "IBM Plex Mono", size: 7.1pt, weight: "bold", fill: cor)[#tipo],
            ),
            text(font: ("Segoe UI", "Arial"), size: 9.4pt, weight: "bold", fill: dark-green)[#titulo],
          )
          #if resumo != "" [
            #v(2.5pt)
            #text(size: 8.6pt, fill: text-color)[#resumo]
          ]
        ],
      )
      #code-body
    ],
  )
}

// Versão compacta de badge-steam para evitar quebra de palavras no título
#let badge-steam-gabarito(img-path, title: "", desc: "") = {
  block(
    width: 100%,
    fill: rgb("#1a2b23"),
    stroke: 1.2pt + rgb("#388e3c"),
    radius: 6pt,
    inset: (x: 9pt, y: 6pt),
    breakable: false,
    above: 0.45em,
    below: 0.45em,
    [
      #grid(
        columns: (38pt, 1fr),
        column-gutter: 9pt,
        align: (center + horizon, left + horizon),
        box(
          width: 36pt,
          height: 36pt,
          radius: 4pt,
          clip: true,
          stroke: 1pt + rgb("#81c784"),
          image(img-path, width: 36pt, height: 36pt, fit: "cover"),
        ),
        [
          #grid(
            columns: (1fr, auto),
            column-gutter: 6pt,
            align: (left + horizon, right + horizon),
            text(font: ("Segoe UI", "Arial"), size: 9.5pt, weight: "bold", fill: rgb("#e8f5e9"))[#title],
            box(
              fill: rgb("#2e7d32"),
              inset: (x: 5pt, y: 1.8pt),
              radius: 3pt,
              text(font: "IBM Plex Mono", size: 6.4pt, weight: "bold", fill: white)[ACHIEVEMENT],
            ),
          )
          #v(1.5pt)
          #text(size: 8.1pt, fill: rgb("#c8e6c9"))[#desc]
        ],
      )
    ],
  )
}

// Quadro compacto de Gabarito Conceitual Direto ao Ponto
#let gabarito-conceitual(titulo: "Gabarito Conceitual Direto (O que a Dupla Deve Dominar)", itens) = {
  block(
    width: 100%,
    breakable: false,
    above: 0.55em,
    below: 0.65em,
    fill: rgb("#f3faf5"),
    stroke: (left: 3.5pt + primary-green, rest: 0.6pt + primary-green.lighten(55%)),
    radius: (top-right: 5pt, bottom-right: 5pt),
    inset: (x: 9pt, y: 6pt),
    [
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: dark-green)[#titulo]
      #v(3pt)
      #set par(justify: false, leading: 0.42em, spacing: 0.35em)
      #set text(size: 8.4pt, fill: text-color)
      #table(
        columns: (0.9fr, 1.9fr),
        inset: (x: 5pt, y: 3.5pt),
        stroke: 0.45pt + primary-green.lighten(70%),
        fill: (x, y) => if x == 0 { rgb("#e5f4ea") } else { white },
        align: (left + top, left + top),
        ..itens.map(p => (strong(text(fill: dark-green, p.at(0))), p.at(1))).flatten()
      )
    ],
  )
}

#let tag-erro = rgb("#b91c1c")
#let tag-inicial = rgb("#1d6f8a")
#let tag-canonica = rgb("#166944")
#let tag-otimizada = rgb("#b35a1f")
#let tag-avancada = rgb("#6a3fb5")

#show: apply-gabarito-theme

// =====================================================================
//  SEÇÃO 1: GUIA DIRETO, GABARITO CONCEITUAL GERAL E MAPA DE VERSÕES
// =====================================================================

= Guia Direto do Gabarito e Respostas Conceituais do Portfólio

Este gabarito reúne as *respostas conceituais diretas* previstas na Proposta Pedagógica do Portfólio e no Caderno do Aluno, acompanhadas das *versões progressivas de código* na sintaxe atual de _The Farmer Was Replaced_ (`v1.0` / *Mobile*).

- *`INICIAL` / `ARMADILHA`:* código inicial ou erro clássico de sala, para diagnóstico imediato sem dar spoiler.
- *`CANÔNICA`:* solução limpa que resolve o desafio usando apenas os comandos daquela fase.
- *`OTIMIZADA` / `AVANÇADA`:* versão robusta com gestão de estoque (`num_items()`), listas/dicionários ou paralelismo.

#nota(title: "Sintaxe Oficial v1.0 / Mobile (2026)")[
  Usa exclusivamente comandos atuais: `Grounds.Grassland` (não existe mais `Turf`), desconto automático em `plant()` (sem `trade()`), recarga automática de `Items.Water` e labirintos via `Items.Weird_Substance`.
]

#gabarito-conceitual(
  titulo: "Gabarito Conceitual Geral (Proposta Pedagógica do Portfólio & BNCC)",
  (
    (
      [Ações (`()`) vs. Sensores],
      [Ações modificam a fazenda (`harvest()`, `move(North)`, `till()`). Sensores leem sem alterar (`can_harvest()` retorna `True`/`False`; `get_pos_x()`, `get_water()` e `measure()` retornam números).],
    ),
    (
      [Catálogos com ponto (`.`)],
      [Pastas de constantes para evitar conflito de nomes: `Entities.` (plantas), `Grounds.` (`Grassland`/`Soil`), `Items.` (estoque/água) e `Hats.` (chapéus).],
    ),
    (
      [Blocos (`:` e `Tab`)],
      [Estruturas de controle (`while`, `for`, `if`, `else`, `def`) terminam em `:` e agrupam as linhas abaixo pelo recuo (`Tab`).],
    ),
    (
      [Mapa Toroidal `(x, y)`],
      [`(0, 0)` fica no canto inferior esquerdo; `x` cresce para Leste e `y` para Norte. Cruzar qualquer borda teleporta para `0` sem erro.],
    ),
    (
      [Cadeia Ecológica],
      [`Grass` (gratuita) $arrow$ `Hay`; `Bush`/`Tree` $arrow$ `Wood`; `Hay + Wood` $arrow$ `Carrot`; `Carrot` $arrow$ `Pumpkin` e `Sunflower` (`Power` = 2× velocidade).],
    ),
    (
      [Validação e BNCC],
      [Critério dos Checkpoints: dupla explica oralmente a lógica e como depurou o erro (BNCC Computação `EF06CO01–07`, `EF07CO01–06`, `EF08CO05`, `EF09CO03–04` e Ciências `EF07CI06`).],
    ),
  ),
)

#figure(
  caption: [Mapa completo das 6 fases da oficina e dos 5 desafios avançados com versões de código.],
  table(
    columns: (1.1fr, 1.2fr, 1.2fr, 1.65fr),
    align: (center + horizon, left + horizon, left + horizon, left + horizon),
    [Fase / Módulo], [Problema no Jogo], [Cultura / Item], [Versões Progressivas],
    [*Fase 01* Oficina],
    [Colheita Perpétua no 1×1],
    [`Entities.Grass` (`Hay`)],
    [*V1.0* Manual → *V1.1* Loop cego → *V1.2* `while True` + `can_harvest()`],

    [*Fase 02* Oficina],
    [Tira 1×3, Arbusto e Grid 3×3],
    [`Entities.Bush` (`Wood`)],
    [*V2A.1–2* Tira 1×3 → *V2B.1* Erro coluna → *V2B.2–3* `for` + `if/else`],

    [*Fase 03* Oficina],
    [Arado Reversível e Insumos],
    [`Entities.Carrot`],
    [*V3.1* Bug `till()` → *V3.2* `clear()` → *V3.3–4* Sensor + estoque],

    [*Fase 04* Oficina],
    [Vizinhança, Xadrez e Rega],
    [`Entities.Tree` + `Water`],
    [*V4.1* Xadrez puro → *V4.2* `def` + `< 0.5` → *V4.3* Autossustento],

    [*Fase 05* Oficina],
    [Mega-Abóbora $N times N$ e Mortas],
    [`Entities.Pumpkin`],
    [*V5.1* Colheita precoce → *V5.2* 3 etapas → *V5.3* Fila → *V5.4* Autônomo],

    [*Fase 06* Oficina],
    [Girassóis, `go_to()` e Listas],
    [`Entities.Sunflower` (`Power`)],
    [*V6.1* `go_to()` + listas (`list`) → *V6.2* Baldes `15..7` em `dict`],

    [*Pós-07* Avançado],
    [Policultura Dirigida],
    [`get_companion()`],
    [*V7.1* Mapeamento dinâmico com dicionário de pedidos],

    [*Pós-08* Avançado],
    [Ordenação 2D de Cactos ($n^2$)],
    [`Entities.Cactus`],
    [*V8.1* Bubble Sort 2D (sem troca na borda) → *V8.2* Cocktail Sort],

    [*Pós-09* Avançado],
    [Labirinto e Reúso até 300×],
    [`Entities.Treasure` (`Gold`)],
    [*V9.1* Regra da Mão Direita → *V9.2* DFS imune a ciclos],

    [*Pós-10* Avançado],
    [Cobrinha / Dinossauro],
    [`Hats.Dinosaur_Hat` (`Bone`)],
    [*V10.1* Ciclo Hamiltoniano em grid par],

    [*Pós-11* Avançado],
    [Paralelismo em Megafazenda],
    [`spawn_drone()`],
    [*V11.1* Colunas paralelas → *V11.2* Mega-Abóbora com `wait_for()`],
  ),
)

#pagebreak()

// =====================================================================
//  SEÇÃO 2: FASE 1 — GRAMA (GRASS), CICLO INFINITO E SENSOR IF
// =====================================================================

= Fase 1: A Grama (`Grass`), o Ciclo Infinito e o Sensor `if`

#conquista-header(
  numero: "01",
  titulo: "Colheita Perpétua no Bloco Inicial (1×1)",
  subtitulo: "Gabarito progressivo: da execução manual única ao laço while True: com proteção if can_harvest():.",
  planta: "Entities.Grass",
  recompensa: "harvest()  •  while True:  •  if can_harvest():",
  dificuldade: 1,
)

*Regra do Jogo:* No bloco `(0, 0)`, `Entities.Grass` brota sozinha e grátis em `Grounds.Grassland`. Meta: automatizar a colheita aguardando a maturação.

#gabarito-conceitual(
  titulo: "Gabarito Conceitual Direto — Fase 1 (Checkpoint 01)",
  (
    ([`while True:`], [Cria um laço infinito; `True` exige `T` maiúsculo e termina com `:`.]),
    ([`if can_harvest():`], [Sensor booleano: só executa `harvest()` se a planta estiver madura (`True`).]),
    ([Indentação (`Tab`)], [`if` leva 1 `Tab` (dentro do `while`); `harvest()` leva 2 `Tabs` (dentro do `if`).]),
  ),
)

#versao-bloco(
  codigo-tag: "V1.0",
  tipo: "INICIAL",
  cor: tag-inicial,
  titulo: "Estágio 0 — Execução Manual (0 a 5 Fenos)",
  resumo: "Antes de comprar 'Loops' na árvore de tecnologias, o único comando existente é harvest(). O jogador precisa apertar Play manualmente 5 vezes para acumular os 5 Fenos iniciais.",
)[
  ```python
  # Versão 1.0 - Executada antes do primeiro desbloqueio (Loops)
  harvest()
  ```
]

#versao-bloco(
  codigo-tag: "V1.1",
  tipo: "ARMADILHA",
  cor: tag-erro,
  titulo: "Laço Infinito Cego (Sem Verificar Maturação)",
  resumo: "Logo após desbloquear 'while', é comum escrever apenas harvest() dentro do laço. Funciona nos primeiros segundos, mas o drone gasta ciclos cortando ou tentando colher antes de a grama crescer.",
)[
  ```python
  # Versão 1.1 - Antes de desbloquear 'Speed' (if / can_harvest)
  while True:
      harvest()
  ```
]

#versao-bloco(
  codigo-tag: "V1.2",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Solução Alvo da Conquista 01 (Com Sensor can_harvest())",
  resumo: "Após comprar 'Speed' (que libera 'if' e 'can_harvest()'), o drone passa a consultar o sensor óptico antes de acionar a colheita. Exige dois níveis corretos de indentação (Tab).",
)[
  ```python
  # Versão 1.2 - Solução canônica da Fase 1 (Bloco 1x1)
  change_hat(Hats.Straw_Hat)  # Opcional: aquece com chapéu de palha

  while True:
      if can_harvest():
          harvest()
  ```
]

#cuidado(title: "Erros Mais Frequentes dos Estudantes na Conquista 01")[
  1. *Esquecer o `Tab` duplo:* escrever `harvest()` alinhado com `if` em vez de recuado dentro dele gera `IndentationError` (desbloqueando o selo *Detetive de Bugs / Error* se for o primeiro erro).
  2. *Esquecer `:` ou escrever `while true:` com `t` minúsculo:* Python diferencia maiúsculas de minúsculas; `True` exige `T` maiúsculo e parênteses em `can_harvest()`.
]

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  badge-steam-gabarito(
    "images/steam_badges/infinite_loop.jpg",
    title: "Infinite Loop",
    desc: "Primeiro laço contínuo com while True:.",
  ),
  badge-steam-gabarito(
    "images/steam_badges/hay_farmer.jpg",
    title: "Hay Farmer",
    desc: "Marco de 1.000 unidades de Feno colhidas.",
  ),
)

#pagebreak()

// =====================================================================
//  SEÇÃO 3: FASE 2 — TIRA 1×3, ARBUSTO (BUSH) E GRID 3×3 COM FOR
// =====================================================================

= Fase 2: Da Tira $1 times 3$ e do Arbusto (`Bush`) ao Grid $3 times 3$ com `for`

#conquista-header(
  numero: "02",
  titulo: "Movimento Circular (1×3), Arbusto (Bush) e Varredura 3×3",
  subtitulo: "Gabarito das duas etapas: navegação vertical na tira 1×3 e policultura Feno + Madeira no grid 3×3.",
  planta: "Grass + Entities.Bush",
  recompensa: "move(North)  •  plant(Entities.Bush)  •  for i in range():  •  get_world_size()  •  if / else",
  dificuldade: 2,
)

*Regra do Jogo:* Na tira $1 times 3$, `move(North)` dá a volta pelo topo; no grid $3 times 3$, `for` + `if/else` mantém Feno e Madeira simultaneamente.

#gabarito-conceitual(
  titulo: "Gabarito Conceitual Direto — Fase 2 (Checkpoint 02)",
  (
    ([Tira circular 1×3], [Após `y = 2`, `move(North)` retorna sem erro para `(0, 0)` (mundo toroidal).]),
    ([Catálogo `Entities.`], [Arbustos não rebrotam sozinhos: exigem `plant(Entities.Bush)` após colher.]),
    (
      [`for i in range(N):`],
      [Repete $N$ vezes; `get_world_size()` adapta o laço automaticamente para 3×3, 4×4, 6×6...],
    ),
    ([Escopo `move(East)`], [Fica *fora* do `for` (1 `Tab`); se ficar *dentro* (2 `Tabs`), o drone anda na diagonal.]),
    ([Zoneamento `if / else`], [Usar `get_pos_x() == 0` separa Grama (`Hay`) de Arbustos (`Wood`) sem zerar o Feno.]),
  ),
)

== Etapa 2A — A Tira Vertical $1 times 3$ (Antes do Laço `for`)

#versao-bloco(
  codigo-tag: "V2A.1",
  tipo: "INICIAL",
  cor: tag-inicial,
  titulo: "Varredura da Tira 1×3 Apenas para Feno (Antes de Plant/Bush)",
  resumo: "Mantém o drone subindo continuamente pelas posições (0,0), (0,1), (0,2) e dando a volta automática para (0,0) até acumular 50 Fenos.",
)[
  ```python
  # Versão 2A.1 - Tira 1x3 colhendo apenas Grama nativa
  while True:
      if can_harvest():
          harvest()
      move(North)
  ```
]

#versao-bloco(
  codigo-tag: "V2A.2",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Plantio Contínuo de Entities.Bush na Tira 1×3 (Meta: 20 Madeiras)",
  resumo: "Colocar plant(Entities.Bush) logo após harvest() dentro do if evita tentar replantar sobre um arbusto ainda crescendo. Na primeira passada a grama madura é colhida e substituída pelo arbusto.",
)[
  ```python
  # Versão 2A.2 - Tira 1x3 plantando Entities.Bush para juntar 20 Madeiras
  while True:
      if can_harvest():
          harvest()
          plant(Entities.Bush)
      move(North)
  ```
]

#nota(title: "E se o aluno colocar plant(Entities.Bush) fora do if can_harvest():?")[
  Se `plant(Entities.Bush)` ficar no mesmo nível de `move(North)`, o código *também funciona* sem destruir o arbusto que está crescendo, e tem a vantagem de plantar imediatamente caso a casa esteja vazia ou com grama ainda brotando. Ambas as formas devem ser aceitas pelo monitor.
]

== Etapa 2B — O Grid $3 times 3$ com `for` e Zoneamento com `if / else`

*Problema Proposto pelo Jogo:* Na segunda expansão (20 Madeiras), a fazenda vira $3 times 3$ e libera `for i in range(...)` e `get_world_size()`. Ao comprar `Operators` e `Senses`, o desafio passa a ser varrer todas as colunas e separar uma zona de Grama (para não zerar o Feno) de uma zona de Arbustos.

#versao-bloco(
  codigo-tag: "V2B.1",
  tipo: "ARMADILHA",
  cor: tag-erro,
  titulo: "Erro de Escopo: move(East) Dentro do for (Movimento em Diagonal)",
  resumo: "Um dos erros mais comuns ao aprender laços aninhados: colocar move(East) com o mesmo recuo de move(North). O drone anda em diagonal e deixa dois terços do tabuleiro sem varredura ordenada.",
)[
  ```python
  # Versão 2B.1 - ERRO CLÁSSICO: move(East) indentado dentro do for!
  while True:
      for i in range(get_world_size()):
          if can_harvest():
              harvest()
          move(North)
          move(East)  # ERRADO: anda na diagonal em vez de terminar a coluna!
  ```
]

#versao-bloco(
  codigo-tag: "V2B.2",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Varredura por Colunas no 3×3 (Coluna 0 = Grass | Colunas 1–2 = Bush)",
  resumo: "Usa if get_pos_x() == 0: e else: como apresentado no Caderno do Aluno. Como um bloco if em Python não pode ficar vazio, realizamos a colheita nos dois ramos (ou testamos != 0).",
)[
  ```python
  # Versão 2B.2 - Solução canônica da Conquista 02 (Grid 3x3 com if / else)
  while True:
      for i in range(get_world_size()):
          if get_pos_x() == 0:
              if can_harvest():
                  harvest()
          else:
              if can_harvest():
                  harvest()
              plant(Entities.Bush)
          move(North)
      move(East)
  ```
]

#versao-bloco(
  codigo-tag: "V2B.3",
  tipo: "OTIMIZADA",
  cor: tag-otimizada,
  titulo: "Forma Enxuta e Escalável para Qualquer Tamanho de Fazenda",
  resumo: "Evita duplicar if can_harvest(): harvest() ao fazer a colheita antes da decisão de plantio e divide a fazenda proporcionalmente usando get_world_size() // 2.",
)[
  ```python
  # Versão 2B.3 - Forma enxuta e proporcional (funciona em 3x3, 4x4, 6x6...)
  while True:
      for i in range(get_world_size()):
          if can_harvest():
              harvest()
          if get_pos_x() >= get_world_size() // 2:
              plant(Entities.Bush)
          move(North)
      move(East)
  ```
]

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  badge-steam-gabarito(
    "images/steam_badges/plant_bush.jpg",
    title: "Bushes",
    desc: "Plante seu primeiro arbusto para gerar madeira.",
  ),
  badge-steam-gabarito(
    "images/steam_badges/expand.jpg",
    title: "It Grew",
    desc: "Expanda o terreno além do bloco inicial 1×1.",
  ),
)

#pagebreak()

// =====================================================================
//  SEÇÃO 4: FASE 3 — CENOURA (CARROT), CLEAR() E O SEGREDO DO ARADO
// =====================================================================

= Fase 3: A Cenoura (`Carrot`), a Função `clear()` e o Segredo do Arado

#conquista-header(
  numero: "03",
  titulo: "O Segredo do Arado (till) e a Cadeia de Insumos da Cenoura",
  subtitulo: "Gabarito das estratégias de preparo de solo (clear() prévio vs. sensor get_ground_type()) e gestão de recursos.",
  planta: "Entities.Carrot",
  recompensa: "till()  •  clear()  •  plant(Entities.Carrot)  •  get_ground_type()  •  Grounds.Soil",
  dificuldade: 3,
)

*Regra do Jogo:* `Entities.Carrot` exige `Grounds.Soil` (`till()`) e consome `Items.Hay` + `Items.Wood` a cada plantio. Meta: não reverter o arado nem zerar insumos.

#gabarito-conceitual(
  titulo: "Gabarito Conceitual Direto — Fase 3 (Checkpoint 03)",
  (
    (
      [Efeito interruptor `till()`],
      [`till()` alterna `Grassland <-> Soil`. Chamar `till()` toda volta desfaz o canteiro na 2ª passagem.],
    ),
    (
      [Solução com `clear()`],
      [Reseta o mapa para grama e leva o drone a `(0, 0)`; permite arar em um `for` único *antes* do `while True:`.],
    ),
    ([Sensor idempotente], [`if get_ground_type() != Grounds.Soil: till()` só ara quando o chão ainda é grama.]),
    (
      [Cadeia de insumos],
      [Plantar cenoura gasta Feno e Madeira automaticamente; reserve colunas de Grama/Arbusto ou use `num_items()`.],
    ),
  ),
)

#versao-bloco(
  codigo-tag: "V3.1",
  tipo: "ARMADILHA",
  cor: tag-erro,
  titulo: "O Bug do Interruptor till() Dentro do Ciclo Infinito",
  resumo: "Na primeira volta do while True:, a terra vira Soil e a cenoura nasce. Na segunda volta, till() é chamado de novo, revertendo a terra para Grassland e impedindo o replantio da cenoura.",
)[
  ```python
  # Versão 3.1 - ERRO CLÁSSICO: till() chamado sem checar o solo!
  while True:
      for i in range(get_world_size()):
          if can_harvest():
              harvest()
          if get_pos_x() >= 2:
              till()                  # Volta 1 -> Soil; volta 2 -> Grassland!
              plant(Entities.Carrot)  # Falha silenciosamente nas voltas pares
          move(North)
      move(East)
  ```
]

#versao-bloco(
  codigo-tag: "V3.2",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Estratégia 1 — Reset com clear() e Preparo Único Antes do while True:",
  resumo: "Solução elegante que usa dois laços for aninhados na inicialização para arar apenas as colunas 2 e 3 uma única vez. Dentro do while True:, o drone nunca mais chama till().",
)[
  ```python
  # Versão 3.2 - Estratégia 1: clear() + etapa única de preparo do solo
  clear()

  for x in range(get_world_size()):
      for y in range(get_world_size()):
          if get_pos_x() >= 2:
              till()
          move(North)
      move(East)

  while True:
      for i in range(get_world_size()):
          if can_harvest():
              harvest()
          if get_pos_x() == 1:
              plant(Entities.Bush)
          elif get_pos_x() >= 2:
              plant(Entities.Carrot)
          move(North)
      move(East)
  ```
]

#versao-bloco(
  codigo-tag: "V3.3",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Estratégia 2 — Sensor de Solo Dinâmico (get_ground_type())",
  resumo: "Mais resiliente a testes manuais anteriores: verifica o estado físico do bloco antes de arar ou desarar, mantendo a Coluna 0 em Grama, a Coluna 1 em Arbusto e as Colunas 2–3 em Cenoura.",
)[
  ```python
  # Versão 3.3 - Estratégia 2: inspeção dinâmica com get_ground_type()
  clear()

  while True:
      for i in range(get_world_size()):
          if can_harvest():
              harvest()

          if get_pos_x() == 0:
              if get_ground_type() != Grounds.Grassland:
                  till()
          elif get_pos_x() == 1:
              plant(Entities.Bush)
          else:
              if get_ground_type() != Grounds.Soil:
                  till()
              plant(Entities.Carrot)

          move(North)
      move(East)
  ```
]

#versao-bloco(
  codigo-tag: "V3.4",
  tipo: "OTIMIZADA",
  cor: tag-otimizada,
  titulo: "Balanceamento Dinâmico por Estoque com num_items()",
  resumo: "Em vez de fixar colunas estáticas, o drone consulta o armazém: se Feno estiver abaixo da meta, deixa Grama; se Madeira faltar, planta Arbusto; quando há insumos de sobra, converte todo o grid em Cenoura!",
)[
  ```python
  # Versão 3.4 - Economia adaptativa baseada no estoque real (num_items)
  clear()

  while True:
      for i in range(get_world_size()):
          if can_harvest():
              harvest()

          if num_items(Items.Hay) < 100:
              if get_ground_type() != Grounds.Grassland:
                  till()
          elif num_items(Items.Wood) < 100:
              plant(Entities.Bush)
          else:
              if get_ground_type() != Grounds.Soil:
                  till()
              plant(Entities.Carrot)

          move(North)
      move(East)
  ```
]

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  badge-steam-gabarito(
    "images/steam_badges/plant_carrots.jpg",
    title: "Carrots",
    desc: "Plante sua primeira cenoura sobre solo arado.",
  ),
  badge-steam-gabarito(
    "images/steam_badges/carrot_farmer.jpg",
    title: "Carrot Farmer",
    desc: "Alcance 1.000 cenouras em cadeia sustentável.",
  ),
)

#pagebreak()

// =====================================================================
//  SEÇÃO 5: FASE 4 — ÁRVORE (TREE), XADREZ (% 2), ÁGUA E FUNÇÕES (DEF)
// =====================================================================

= Fase 4: A Árvore (`Tree`), o Xadrez (`% 2`), a Irrigação (`Water`) e `def`

#conquista-header(
  numero: "04",
  titulo: "Silvicultura em Xadrez (% 2), Irrigação Inteligente e Funções (def)",
  subtitulo: "Gabarito da paridade matemática, limiar decimal de água e criação de rotinas reutilizáveis com def.",
  planta: "Entities.Tree + Carrot + Water",
  recompensa: "Entities.Tree  •  % 2  •  get_water() < 0.5  •  use_item(Items.Water)  •  def funcao():",
  dificuldade: 4,
)

*Regra do Jogo:* Cada árvore vizinha (N, S, L, O) dobra o tempo de crescimento ($2^k$). Meta: padrão xadrez + rega condicional + função `def`.

#gabarito-conceitual(
  titulo: "Gabarito Conceitual Direto — Fase 4 (Checkpoint 04)",
  (
    (
      [Vizinhança & Paridade `% 2`],
      [`(x + y) % 2 == 0` (ou `x % 2 == y % 2`) identifica casas de mesma cor no xadrez: árvores nunca encostam nas vizinhas.],
    ),
    (
      [Umidade decimal `get_water()`],
      [Retorna `0.0` (seco) a `1.0` (5× mais rápido). Testar `get_water() < 0.5` antes de `use_item(Items.Water)` evita secar tanques.],
    ),
    (
      [Decomposição com `def`],
      [`def cuidar_do_bloco():` agrupa aragem, paridade e rega em um comando reutilizável, deixando o loop legível.],
    ),
  ),
)

#versao-bloco(
  codigo-tag: "V4.1",
  tipo: "INICIAL",
  cor: tag-inicial,
  titulo: "Xadrez Simples (Árvore + Grama) Antes da Rega",
  resumo: "Útil se o aluno comprou Trees antes de Watering ou antes de ter estoque robusto de Feno/Cenoura. Note que (x + y) % 2 == 0 e (x % 2 == y % 2) são matematicamente equivalentes.",
)[
  ```python
  # Versão 4.1 - Padrão xadrez básico com Grama nativa nas casas ímpares
  clear()

  while True:
      for i in range(get_world_size()):
          if can_harvest():
              harvest()
          if (get_pos_x() + get_pos_y()) % 2 == 0:
              plant(Entities.Tree)
          move(North)
      move(East)
  ```
]

#dica(title: "Nota Pedagógica: Por que x % 2 == y % 2 Também Funciona?")[
  Alguns alunos descobrem sozinhos a equivalência lógica `get_pos_x() % 2 == get_pos_y() % 2`. Se ambos forem pares (0 == 0) ou ambos ímpares (1 == 1), a soma `x + y` é par; se tiverem paridades diferentes, a soma é ímpar. Ambas as formulações geram exatamente o mesmo xadrez e merecem elogio na validação.
]

#versao-bloco(
  codigo-tag: "V4.2",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Solução Alvo da Conquista 04 — Xadrez Tree/Carrot + Irrigação + def",
  resumo: "Implementa exatamente o esquema do Caderno do Aluno: todo o tabuleiro é mantido em Grounds.Soil, uma função cuidar_do_bloco() encapsula colheita, aragem, paridade % 2 e rega condicional com get_water() < 0.5.",
)[
  ```python
  # Versão 4.2 - Solução canônica da Fase 4 com função própria (def)
  def cuidar_do_bloco():
      if can_harvest():
          harvest()
      if get_ground_type() != Grounds.Soil:
          till()
      if (get_pos_x() + get_pos_y()) % 2 == 0:
          plant(Entities.Tree)
      else:
          plant(Entities.Carrot)
      if get_water() < 0.5:
          use_item(Items.Water)

  clear()
  while True:
      for i in range(get_world_size()):
          cuidar_do_bloco()
          move(North)
      move(East)
  ```
]

#versao-bloco(
  codigo-tag: "V4.3",
  tipo: "OTIMIZADA",
  cor: tag-otimizada,
  titulo: "Xadrez Autossustentável em 3 Culturas + Rega Prioritária nas Árvores",
  resumo: "Garante que o estoque de Feno nunca acabe (reservando parte das casas ímpares para Grama quando necessário) e prioriza a água para as Árvores (< 0.75) que possuem ciclo de crescimento mais longo.",
)[
  ```python
  # Versão 4.3 - Tri-cultura autossustentável (Tree + Carrot + Grass)
  def preparar_solo(solo_alvo):
      if get_ground_type() != solo_alvo:
          till()

  def regar_se_preciso(limite):
      if get_water() < limite and num_items(Items.Water) > 0:
          use_item(Items.Water)

  def cuidar_do_bloco_avancado():
      if can_harvest():
          harvest()
      x = get_pos_x()
      y = get_pos_y()
      if (x + y) % 2 == 0:
          plant(Entities.Tree)
          regar_se_preciso(0.75)
      elif x == 0 or num_items(Items.Hay) < 200:
          preparar_solo(Grounds.Grassland)
      else:
          preparar_solo(Grounds.Soil)
          plant(Entities.Carrot)
          regar_se_preciso(0.5)

  clear()
  while True:
      for i in range(get_world_size()):
          cuidar_do_bloco_avancado()
          move(North)
      move(East)
  ```
]

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  badge-steam-gabarito(
    "images/steam_badges/plant_tree.jpg",
    title: "Trees",
    desc: "Cultive árvores sem penalidade de vizinhança.",
  ),
  badge-steam-gabarito(
    "images/steam_badges/wood_farmer.jpg",
    title: "Wood Farmer",
    desc: "Atinja 1.000 unidades de Madeira em xadrez.",
  ),
)

#pagebreak()

// =====================================================================
//  SEÇÃO 6: FASE 5 — ABÓBORA (PUMPKIN), FUSÃO N×N E DEAD_PUMPKIN
// =====================================================================

= Fase 5: A Abóbora (`Pumpkin`), a Fusão $N times N$ e a Abóbora Morta

#conquista-header(
  numero: "05",
  titulo: "O Desafio da Grande Abóbora (N×N) e a Abóbora Morta",
  subtitulo: "Gabarito das soluções de decomposição em 3 etapas, fila de replantio sem espera ociosa e ciclo autônomo.",
  planta: "Entities.Pumpkin",
  recompensa: "Entities.Pumpkin  •  Entities.Dead_Pumpkin  •  while not can_harvest():  •  Fusão N×N",
  dificuldade: 5,
)

*Regra do Jogo:* Todo o grid $N times N$ vivo e maduro funde-se em Mega-Abóbora ($n^3$ até $5 times 5$; $6n^2$ para $n >= 6$). Porém, 20% viram `Entities.Dead_Pumpkin`.

#gabarito-conceitual(
  titulo: "Gabarito Conceitual Direto — Fase 5 (Checkpoint 05)",
  (
    (
      [Fusão superlinear $N times N$],
      [Colher cedo rende 1 por casa; esperar todas fundirem rende $n^3$ (ex.: 125 no 5×5) ou $6n^2$ (216 no 6×6) em um único `harvest()`.],
    ),
    (
      [Abóbora Morta (`Dead_Pumpkin`)],
      [20% morrem ao crescer, retornam `can_harvest() == False` e travam a fusão. Replantar por cima substitui sem precisar `till()`.],
    ),
    (
      [Decomposição em 3 etapas],
      [(1) Semear todo o grid; (2) reparar falhas com `while not can_harvest(): plant(...)`; (3) colher uma vez após a fusão.],
    ),
  ),
)

#versao-bloco(
  codigo-tag: "V5.1",
  tipo: "ARMADILHA",
  cor: tag-erro,
  titulo: "Colheita Imediata por Célula (Impede a Fusão N×N)",
  resumo: "Ao manter o padrão das fases anteriores (harvest() na primeira passada), cada abóbora é colhida sozinha (rendendo 1 unidade em vez de n³ ou 6n²) e jamais forma a Mega-Abóbora.",
)[
  ```python
  # Versão 5.1 - ERRO ESTRATÉGICO: colhe individualmente e nunca funde!
  while True:
      for i in range(get_world_size()):
          if can_harvest():
              harvest()          # Quebra o quadrado antes de fundir!
          if get_ground_type() != Grounds.Soil:
              till()
          plant(Entities.Pumpkin)
          move(North)
      move(East)
  ```
]

#versao-bloco(
  codigo-tag: "V5.2",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Solução em 3 Etapas / 2 Passadas com while not can_harvest():",
  resumo: "Algoritmo de decomposição proposto no Caderno do Aluno: (1) semeia o grid todo; (2) percorre o grid reparando cada Dead_Pumpkin com while not can_harvest():; (3) executa um único harvest() após a fusão.",
)[
  ```python
  # Versão 5.2 - Solução canônica da Conquista 05 (3 etapas)
  def plantar_grid_abobora():
      n = get_world_size()
      for x in range(n):
          for y in range(n):
              if get_ground_type() != Grounds.Soil:
                  till()
              plant(Entities.Pumpkin)
              if get_water() < 0.5:
                  use_item(Items.Water)
              move(North)
          move(East)

  def reparar_e_aguardar_fusao():
      n = get_world_size()
      for x in range(n):
          for y in range(n):
              while not can_harvest():
                  plant(Entities.Pumpkin)
                  if get_water() < 0.5:
                      use_item(Items.Water)
              move(North)
          move(East)

  clear()

  while True:
      plantar_grid_abobora()
      reparar_e_aguardar_fusao()
      harvest()  # Colhe a Mega-Abóbora inteira de uma só vez!
  ```
]

#cuidado(title: "Guarda de Segurança: E se as Cenouras Acabarem Durante o while not?")[
  Se o estoque de `Items.Carrot` chegar a zero enquanto o drone estiver preso dentro de `while not can_harvest():`, o comando `plant(Entities.Pumpkin)` falhará silenciosamente e o drone ficará em loop infinito. Antes de rodar a Versão 5.2 em grids grandes ($5 times 5$ ou $6 times 6$), garanta um estoque reserva de cenouras — ou adote a *Versão 5.4* abaixo.
]

#versao-bloco(
  codigo-tag: "V5.3",
  tipo: "OTIMIZADA",
  cor: tag-otimizada,
  titulo: "Fila de Coordenadas Pendentes (Zero Tempo Ocioso Esperando Crescer)",
  resumo: "Em grids 6×6 ou maiores, parar em cada célula esperando crescer desperdiça segundos preciosos. Esta versão registra apenas as coordenadas (x, y) onde not can_harvest() e revisita só os pontos faltantes até zerar a lista.",
)[
  ```python
  # Versão 5.3 - Otimizada com lista de pendentes (requer Lists)
  def ir_para(tx, ty):
      n = get_world_size()
      dx = (tx - get_pos_x()) % n
      dy = (ty - get_pos_y()) % n
      if dx <= n // 2:
          for _ in range(dx): move(East)
      else:
          for _ in range(n - dx): move(West)
      if dy <= n // 2:
          for _ in range(dy): move(North)
      else:
          for _ in range(n - dy): move(South)

  clear()

  while True:
      n = get_world_size()
      pendentes = []

      # Etapa 1: semeia o grid inteiro e marca todas as posições
      for x in range(n):
          for y in range(n):
              if get_ground_type() != Grounds.Soil:
                  till()
              plant(Entities.Pumpkin)
              if get_water() < 0.5:
                  use_item(Items.Water)
              pendentes.append((get_pos_x(), get_pos_y()))
              move(North)
          move(East)

      # Etapa 2: revisita apenas as casas ainda não maduras ou mortas
      while len(pendentes) > 0:
          proximas = []
          for pos in pendentes:
              ir_para(pos[0], pos[1])
              if not can_harvest():
                  plant(Entities.Pumpkin)
                  if get_water() < 0.5:
                      use_item(Items.Water)
                  proximas.append(pos)
          pendentes = proximas

      # Etapa 3: todas as N x N casas vivas -> Mega-Abóbora fundida!
      harvest()
  ```
]

#versao-bloco(
  codigo-tag: "V5.4",
  tipo: "AVANÇADA",
  cor: tag-avancada,
  titulo: "Fábrica Autônoma Completa (Policultura de Reposição + Mega-Abóbora)",
  resumo: "Fecha o ciclo ecológico completo da oficina: se faltarem Cenouras no estoque, executa rodadas de Xadrez (Grama/Árvore/Cenoura) até reabastecer o armazém; com estoque garantido, funde e colhe a Mega-Abóbora.",
)[
  ```python
  # Versão 5.4 - Orquestrador completo da fazenda (autossustentável)
  def ciclo_insumos():
      n = get_world_size()
      for x in range(n):
          for y in range(n):
              if can_harvest(): harvest()
              if (get_pos_x() + get_pos_y()) % 2 == 0:
                  plant(Entities.Tree)
                  if get_water() < 0.75: use_item(Items.Water)
              elif num_items(Items.Hay) < 300:
                  if get_ground_type() != Grounds.Grassland: till()
              else:
                  if get_ground_type() != Grounds.Soil: till()
                  plant(Entities.Carrot)
                  if get_water() < 0.5: use_item(Items.Water)
              move(North)
          move(East)

  def ciclo_mega_abobora():
      n = get_world_size()
      pendentes = []
      for x in range(n):
          for y in range(n):
              if can_harvest(): harvest()
              if get_ground_type() != Grounds.Soil: till()
              plant(Entities.Pumpkin)
              pendentes.append((get_pos_x(), get_pos_y()))
              move(North)
          move(East)
      while len(pendentes) > 0:
          if num_items(Items.Carrot) < 10:
              return  # Aborta com segurança se faltar cenoura
          proximas = []
          for pos in pendentes:
              while get_pos_x() != pos[0]: move(East)
              while get_pos_y() != pos[1]: move(North)
              if not can_harvest():
                  plant(Entities.Pumpkin)
                  if get_water() < 0.5: use_item(Items.Water)
                  proximas.append(pos)
          pendentes = proximas
      harvest()

  clear()
  while True:
      custo_estimado = get_world_size() * get_world_size() * 3
      if num_items(Items.Carrot) < custo_estimado:
          ciclo_insumos()
      else:
          ciclo_mega_abobora()
  ```
]

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  badge-steam-gabarito(
    "images/steam_badges/plant_pumpkin.jpg",
    title: "Pumpkins",
    desc: "Semeie abóboras e trate as Dead_Pumpkin.",
  ),
  badge-steam-gabarito(
    "images/steam_badges/pumpkin_farmer.jpg",
    title: "Pumpkin Farmer",
    desc: "Colha 1.000 abóboras com a fusão N×N.",
  ),
)

#pagebreak()

// =====================================================================
//  SEÇÃO 7: FASE 6 DA OFICINA — GIRASSOL, GO_TO(), LISTAS E ENERGIA
// =====================================================================

= Fase 6: O Girassol (`Sunflower`), `go_to()`, Listas e Energia (`Power`)

#conquista-header(
  numero: "06",
  titulo: "Energia Máxima dos Girassóis (go_to(), Listas e Pétalas)",
  subtitulo: "Gabarito da etapa de culminância da oficina: função parametrizada go_to(x, y), listas (list) e colheita decrescente.",
  planta: "Entities.Sunflower",
  recompensa: "def go_to(x, y):  •  list []  •  measure()  •  Items.Power (8×)",
  dificuldade: 6,
)

*Regra do Jogo:* Exige `Grounds.Soil` e consome `Items.Carrot`. Cada girassol nasce com `7` a `15` pétalas (`measure()`). Colher sempre o de *maior número de pétalas* enquanto houver *pelo menos 10 flores no campo* gera bônus de *8× Energia (`Items.Power`)* (dobra a velocidade do drone); colher um menor antes perde o bônus.

#gabarito-conceitual(
  titulo: "Gabarito Conceitual Direto — Fase 6 / Conquista 07 da Proposta",
  (
    (
      [Sensor `measure()`],
      [Retorna o número de pétalas (`7` a `15`) do girassol sob o drone para decidir a ordem de colheita.],
    ),
    (
      [Função `def go_to(x, y):`],
      [Recebe coordenadas-alvo por parâmetro e guia o drone com `get_pos_x()`/`get_pos_y()` sem colher flores menores no caminho.],
    ),
    (
      [Variáveis em listas (`list`)],
      [Usa `flores = []` e `.append()` para guardar `[petalas, x, y]` de todo o grid e evitar varreduras repetitivas.],
    ),
    (
      [Regra do bônus $8 times$ (`Power`)],
      [Colher em ordem estritamente decrescente (15 → 7) e *parar ao restar 9 flores* (`len >= 10` ou replantar).],
    ),
  ),
)

#versao-bloco(
  codigo-tag: "V6.0",
  tipo: "ARMADILHA",
  cor: tag-erro,
  titulo: "Colheita Cega na Ordem do Grid (Perde o Bônus 8× de Energia)",
  resumo: "Erro mais comum no Girassol: passar colhendo assim que can_harvest() vira True pega flores de 7 ou 8 pétalas antes das de 15, perdendo o bônus 8× de Power.",
)[
  ```python
  # Versão 6.0 - ERRO ESTRATÉGICO: ignora measure() e colhe fora de ordem!
  while True:
      for x in range(get_world_size()):
          for y in range(get_world_size()):
              if can_harvest():
                  harvest()  # Se houver flor com mais pétalas, perde o bônus 8x!
              if get_ground_type() != Grounds.Soil: till()
              plant(Entities.Sunflower)
              move(North)
          move(East)
  ```
]

#versao-bloco(
  codigo-tag: "V6.1",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Solução Alvo da Proposta: def go_to(x, y) + Listas e Seleção Decrescente",
  resumo: "Implementa exatamente os conceitos da Fase 6 na Proposta do Portfólio: navegação parametrizada go_to(x, y), registro das flores em lista e colheita da maior para a menor mantendo >= 10 flores no campo.",
)[
  ```python
  # Versão 6.1 - Solução canônica da Fase 6 (grid >= 4x4, usa Lists e def)
  def go_to(x, y):
      while get_pos_x() != x:
          move(East)
      while get_pos_y() != y:
          move(North)

  clear()
  while True:
      n = get_world_size()
      flores = []  # Lista de registros [petalas, x, y]

      # 1. Semeia/completa o grid, mede pétalas e guarda na lista
      for x in range(n):
          for y in range(n):
              if get_ground_type() != Grounds.Soil:
                  till()
              if get_entity_type() != Entities.Sunflower:
                  plant(Entities.Sunflower)
              if get_water() < 0.5:
                  use_item(Items.Water)
              p = measure()
              if p != None:
                  flores.append([p, get_pos_x(), get_pos_y()])
              move(North)
          move(East)

      # 2. Colhe sempre a flor com mais pétalas enquanto houver >= 10 vivas
      while len(flores) >= 10:
          idx_maior = 0
          for i in range(1, len(flores)):
              if flores[i][0] > flores[idx_maior][0]:
                  idx_maior = i
          alvo = flores.pop(idx_maior)
          go_to(alvo[1], alvo[2])
          while not can_harvest():
              if get_water() < 0.5:
                  use_item(Items.Water)
          harvest()
  ```
]

#versao-bloco(
  codigo-tag: "V6.2",
  tipo: "OTIMIZADA",
  cor: tag-otimizada,
  titulo: "Agrupamento por Baldes de Pétalas (15 down to 7) com Dicionário + Rota Curta",
  resumo: "Substitui a busca linear na lista por baldes diretos (15 até 7) e escolhe o menor deslocamento toroidal (Norte/Sul, Leste/Oeste) em go_to_curto().",
)[
  ```python
  # Versão 6.2 - Otimizada por baldes de pétalas (Dictionaries & Lists)
  def go_to_curto(x, y):
      n = get_world_size()
      dx = (x - get_pos_x()) % n
      dy = (y - get_pos_y()) % n
      if dx <= n // 2:
          for _ in range(dx): move(East)
      else:
          for _ in range(n - dx): move(West)
      if dy <= n // 2:
          for _ in range(dy): move(North)
      else:
          for _ in range(n - dy): move(South)

  clear()
  while True:
      n = get_world_size()
      baldes = {}
      for k in range(7, 16):
          baldes[k] = []

      for x in range(n):
          for y in range(n):
              if get_ground_type() != Grounds.Soil: till()
              if get_entity_type() != Entities.Sunflower:
                  plant(Entities.Sunflower)
              if get_water() < 0.5: use_item(Items.Water)
              p = measure()
              if p != None:
                  baldes[p].append((get_pos_x(), get_pos_y()))
              move(North)
          move(East)

      restantes = n * n
      for petalas in range(15, 6, -1):
          for pos in baldes[petalas]:
              if restantes < 10:
                  break
              go_to_curto(pos[0], pos[1])
              while not can_harvest():
                  if get_water() < 0.5: use_item(Items.Water)
              harvest()
              restantes -= 1
  ```
]

#pagebreak()

// =====================================================================
//  SEÇÃO 8: MÓDULO AVANÇADO — DESAFIOS PÓS-OFICINA (PROBLEMAS 07 A 11)
// =====================================================================

= Módulo Avançado: Desafios Pós-Oficina (Problemas 07 a 11)

Respostas conceituais e códigos de referência para os cinco problemas avançados desbloqueados após as seis culturas da oficina escolar.

#gabarito-conceitual(
  titulo: "Gabarito Conceitual Direto — Módulo Avançado (Problemas 07 a 11)",
  (
    (
      [P07 • Policultura],
      [`get_companion()` devolve `(entidade, (cx, cy))`; dicionário `pedidos[(cx, cy)]` registra e atende sem conflito.],
    ),
    (
      [P08 • Cactos (`swap`)],
      [Ordenação 2D crescente para Norte e Leste gera reação em cadeia $n^2$. Proibido dar `swap` cruzando a borda `n - 1`.],
    ),
    (
      [P09 • Labirintos (`Gold`)],
      [Labirinto novo é árvore (Regra da Mão Direita funciona). Reusar com `Weird_Substance` cria ciclos e exige DFS + `visitados`.],
    ),
    (
      [P10 • Dinossauro (`Bone`)],
      [Sem teleporte de borda; cauda bloqueia caminho. Ciclo Hamiltoniano garante preenchimento completo em grid par (`n % 2 == 0`).],
    ),
    (
      [P11 • Megafazenda],
      [`spawn_drone(fn)` recebe a função *sem parênteses*; `wait_for(handle)` sincroniza trabalhadores antes de colher Mega-Abóbora.],
    ),
  ),
)

== Problema 07: Policultura Dirigida (`get_companion()`)

#esquema-tabuleiro(
  titulo: "Regra da Policultura: Atender ao Pedido da Planta Companheira",
  objetivo: "Ler (entidade, (cx, cy)) com get_companion() e multiplicar o rendimento da colheita",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 16pt,
    align: (center + horizon, left + horizon),
    image("images/game_assets/polyculture.png", width: 40pt, height: 40pt, fit: "contain"),
    text(size: 8.9pt)[
      Após desbloquear *Polyculture*, toda planta consultada com `get_companion()` retorna uma tupla `(entidade_desejada, (cx, cy))`. Se na coordenada `(cx, cy)` estiver crescendo exatamente a `entidade_desejada` no instante em que a planta atual for colhida, o rendimento da colheita multiplica-se expressivamente.
    ],
  )
]

#versao-bloco(
  codigo-tag: "V7.1",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Rastreamento Dinâmico com Dicionário de Pedidos {(x, y): Entidade}",
  resumo: "Ao passar por cada casa, o drone verifica se ela foi solicitada como companheira de alguma vizinha; caso sim, planta a espécie pedida; caso contrário, planta uma cultura base e registra o novo pedido retornado por get_companion().",
)[
  ```python
  # Versão 7.1 - Policultura dirigida por dicionário de companheiros
  clear()
  pedidos = {}  # Mapeia coordenada (x, y) -> Entidade solicitada

  while True:
      n = get_world_size()
      for x in range(n):
          for y in range(n):
              if can_harvest():
                  harvest()

              pos = (get_pos_x(), get_pos_y())
              if pos in pedidos:
                  alvo = pedidos.pop(pos)
              else:
                  alvo = Entities.Carrot

              if alvo == Entities.Grass:
                  if get_ground_type() != Grounds.Grassland:
                      till()
              else:
                  if alvo == Entities.Carrot:
                      if get_ground_type() != Grounds.Soil:
                          till()
                  plant(alvo)

              comp = get_companion()
              if comp != None:
                  ent_comp = comp[0]
                  coord_comp = comp[1]
                  if coord_comp not in pedidos:
                      pedidos[coord_comp] = ent_comp

              move(North)
          move(East)
  ```
]

== Problema 08: Cactos (`Entities.Cactus`) e Ordenação 2D (`measure()` e `swap()`)

#esquema-tabuleiro(
  titulo: "Regra do Cacto: Ordenação Não-Decrescente para Norte e Leste Gera Colheita em Cadeia n²",
  objetivo: "Ordenar tamanhos (0 a 9) do menor em (0,0) ao maior em (N-1, N-1) sem trocar na borda",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 16pt,
    align: (center + horizon, left + horizon),
    image("images/game_assets/cactus.png", width: 40pt, height: 40pt, fit: "contain"),
    text(size: 8.9pt)[
      Cactos nascem com altura entre *0 e 9*. Um cacto fica *ordenado* (verde) quando seus vizinhos ao Norte e ao Leste são maiores ou iguais a ele, e ao Sul e Oeste são menores ou iguais. Quando *todo o grid $N times N$ está ordenado*, um único `harvest()` dispara uma reação em cadeia que rende *$n^2$ cactos*.
    ],
  )
]

#versao-bloco(
  codigo-tag: "V8.1",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "2D Bubble Sort Seguro (Linhas para Leste + Colunas para Norte)",
  resumo: "Atenção à armadilha clássica: como o tabuleiro é circular, NUNCA chame swap(East) na última coluna (x == n - 1) nem swap(North) na última linha (y == n - 1), pois trocaria a borda maior com a menor!",
)[
  ```python
  # Versão 8.1 - Ordenação 2D de Cactos (Bubble Sort seguro sem borda)
  def ordenar_linha(y_alvo):
      n = get_world_size()
      while get_pos_x() != 0: move(East)
      while get_pos_y() != y_alvo: move(North)

      trocou = True
      while trocou:
          trocou = False
          for x in range(n - 1):  # Vai até n - 2 para não cruzar a borda!
              if measure() > measure(East):
                  swap(East)
                  trocou = True
              move(East)
          move(East)  # 1 passo extra para cruzar a borda até x = 0

  def ordenar_coluna(x_alvo):
      n = get_world_size()
      while get_pos_x() != x_alvo: move(East)
      while get_pos_y() != 0: move(North)

      trocou = True
      while trocou:
          trocou = False
          for y in range(n - 1):  # Vai até n - 2 para não cruzar a borda!
              if measure() > measure(North):
                  swap(North)
                  trocou = True
              move(North)
          move(North)  # 1 passo extra para voltar ao y = 0

  clear()
  while True:
      n = get_world_size()
      for x in range(n):
          for y in range(n):
              if get_ground_type() != Grounds.Soil:
                  till()
              plant(Entities.Cactus)
              move(North)
          move(East)

      for y in range(n):
          ordenar_linha(y)
      for x in range(n):
          ordenar_coluna(x)

      while not can_harvest():
          pass_wait = 0
      harvest()
  ```
]

#versao-bloco(
  codigo-tag: "V8.2",
  tipo: "OTIMIZADA",
  cor: tag-otimizada,
  titulo: "Cocktail Shaker Sort Bidirecional (Ida e Volta sem Caminhada Vazia)",
  resumo: "Reduz quase pela metade o tempo de deslocamento do drone: em vez de atravessar a linha inteira para voltar ao início, o drone vai empurrando os maiores para frente e volta puxando os menores para trás.",
)[
  ```python
  # Versão 8.2 - Cocktail Sort 1D bidirecional para linhas e colunas
  def cocktail_eixo(frente, tras, n):
      inicio = 0
      fim = n - 1
      while inicio < fim:
          trocou = False
          for _ in range(fim - inicio):
              if measure() > measure(frente):
                  swap(frente)
                  trocou = True
              move(frente)
          fim -= 1
          if not trocou:
              break
          move(tras)
          trocou = False
          for _ in range(fim - inicio):
              if measure() < measure(tras):
                  swap(tras)
                  trocou = True
              move(tras)
          inicio += 1
          if not trocou:
              break
          move(frente)

  def ordenar_cactus_cocktail():
      n = get_world_size()
      for y in range(n):
          while get_pos_x() != 0: move(East)
          while get_pos_y() != y: move(North)
          cocktail_eixo(East, West, n)
      for x in range(n):
          while get_pos_x() != x: move(East)
          while get_pos_y() != 0: move(North)
          cocktail_eixo(North, South, n)
  ```
]

== Problema 09: Labirintos (`Entities.Treasure`) e Substância Estranha (`Items.Weird_Substance`)

#esquema-tabuleiro(
  titulo: "Regra do Labirinto: Gerar com Weird_Substance, Navegar com can_move() e Reusar até 300×",
  objetivo: "Encontrar Entities.Treasure sem atravessar paredes e reaproveitar o mesmo labirinto",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 16pt,
    align: (center + horizon, left + horizon),
    image("images/game_assets/mazes.png", width: 40pt, height: 40pt, fit: "contain"),
    text(size: 8.9pt)[
      Plantar `Entities.Bush` e aplicar `use_item(Items.Weird_Substance, custo)` — onde `custo = tamanho * 2**(num_unlocked(Unlocks.Mazes) - 1)` — transforma a fazenda em um labirinto com um baú (`Entities.Treasure`). Colher o tesouro rende Ouro (`Items.Gold`). Se você aplicar `Weird_Substance` *sobre o tesouro* em vez de colhê-lo, ele se teletransporta, o prêmio acumula e *algumas paredes caem* (criando ciclos no grafo, até 300 reúsos).
    ],
  )
]

#versao-bloco(
  codigo-tag: "V9.1",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Regra da Mão Direita (Wall Follower — Labirinto Simples sem Reúso)",
  resumo: "Todo labirinto recém-criado é uma árvore sem ciclos. Seguir sempre pela parede da direita (Direita → Frente → Esquerda → Trás usando can_move()) garante encontrar o tesouro em 100% dos casos!",
)[
  ```python
  # Versão 9.1 - Regra da Mão Direita (1 tesouro por labirinto)
  dirs = [North, East, South, West]

  clear()
  while True:
      plant(Entities.Bush)
      custo = get_world_size() * 2 ** (num_unlocked(Unlocks.Mazes) - 1)
      use_item(Items.Weird_Substance, custo)

      facing = 0  # Começa olhando para North (índice 0)
      while get_entity_type() != Entities.Treasure:
          direita = (facing + 1) % 4
          if can_move(dirs[direita]):
              facing = direita
              move(dirs[facing])
          elif can_move(dirs[facing]):
              move(dirs[facing])
          else:
              facing = (facing - 1) % 4  # Gira 90 graus à esquerda

      harvest()  # Coleta o Ouro e limpa o labirinto
  ```
]

#versao-bloco(
  codigo-tag: "V9.2",
  tipo: "AVANÇADA",
  cor: tag-avancada,
  titulo: "Reutilização Contínua (Até 300×) com Busca em Profundidade Imune a Ciclos",
  resumo: "Quando reusamos o labirinto aplicando Weird_Substance no próprio tesouro, paredes desaparecem criando loops onde a Regra da Mão Direita pode girar em círculo eterno! Esta versão usa DFS com conjunto de visitados e backtracking.",
)[
  ```python
  # Versão 9.2 - Solucionador DFS imune a ciclos (reúso até 300x)
  oposto = {North: South, South: North, East: West, West: East}
  passo = {North: (0, 1), East: (1, 0), South: (0, -1), West: (-1, 0)}

  def buscar_tesouro(visitados):
      if get_entity_type() == Entities.Treasure:
          return True
      pos = (get_pos_x(), get_pos_y())
      visitados.add(pos)

      for d in [North, East, South, West]:
          if can_move(d):
              nx = pos[0] + passo[d][0]
              ny = pos[1] + passo[d][1]
              if (nx, ny) not in visitados:
                  move(d)
                  if buscar_tesouro(visitados):
                      return True
                  move(oposto[d])  # Backtracking em beco sem saída
      return False

  clear()
  while True:
      plant(Entities.Bush)
      custo = get_world_size() * 2 ** (num_unlocked(Unlocks.Mazes) - 1)
      use_item(Items.Weird_Substance, custo)

      for rodada in range(300):
          buscar_tesouro(set())
          if rodada < 299:
              use_item(Items.Weird_Substance, custo)
          else:
              harvest()  # No 300o encontro colhe o ouro máximo!
  ```
]

== Problema 10: O Dinossauro (`Hats.Dinosaur_Hat`) e Ossos (`Items.Bone`)

#esquema-tabuleiro(
  titulo: "Regra do Dinossauro: Jogo da Cobrinha sem Borda Circular",
  objetivo: "Preencher o tabuleiro sem colidir na cauda para multiplicar Ossos (comprimento²)",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 16pt,
    align: (center + horizon, left + horizon),
    image("images/game_assets/dinosaurs.png", width: 40pt, height: 40pt, fit: "contain"),
    text(size: 8.9pt)[
      Ao equipar `change_hat(Hats.Dinosaur_Hat)`, o drone vira a cabeça de um dinossauro e perde o teletransporte de borda. Cada maçã (cuja coordenada é lida por `measure()`) aumenta a cauda em 1 unidade. Ao trocar de chapéu ou não haver movimento válido, você ganha `(comprimento)²` em *Ossos (`Items.Bone`)*.
    ],
  )
]

#versao-bloco(
  codigo-tag: "V10.1",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Ciclo Hamiltoniano em Zigue-Zague (Garante 100% do Grid em Tamanho Par)",
  resumo: "Em tabuleiros de lado N par (4×4, 6×6, 8×8...), existe um circuito fechado que passa por TODAS as N² casas exatamente uma vez sem nunca cruzar a cauda. O dinossauro coleta todas as maçãs até preencher 100% da fazenda (conquista Long Dinosaur).",
)[
  ```python
  # Versão 10.1 - Ciclo Hamiltoniano infalível para tabuleiro N par
  def ciclo_hamiltoniano(n):
      # Sobe pela coluna 0, faz zigue-zague pelas colunas 1..n-1
      # e retorna pela base y = 0 até (0, 0). Requer n % 2 == 0.
      for _ in range(n - 1):
          if not move(North): return False
      for col in range(1, n):
          if not move(East): return False
          if col % 2 == 1:
              for _ in range(n - 2):
                  if not move(South): return False
          else:
              for _ in range(n - 2):
                  if not move(North): return False
      if not move(South): return False
      for _ in range(n - 1):
          if not move(West): return False
      return True

  clear()
  while True:
      change_hat(Hats.Dinosaur_Hat)
      n = get_world_size()
      if n % 2 == 0:
          while ciclo_hamiltoniano(n):
              pass_loop = 0
      change_hat(Hats.Straw_Hat)  # Converte a cauda completa em Ossos!
  ```
]

== Problema 11: Megafazenda Paralela (`spawn_drone()`, `max_drones()`, `wait_for()`)

#esquema-tabuleiro(
  titulo: "Regra da Megafazenda: Programação Concorrente com Até 32 Drones Simultâneos",
  objetivo: "Dividir linhas/colunas entre drones trabalhadores e sincronizar com wait_for()",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 16pt,
    align: (center + horizon, left + horizon),
    image("images/game_assets/megafarm.png", width: 40pt, height: 40pt, fit: "contain"),
    text(size: 8.9pt)[
      `spawn_drone(funcao)` cria um drone auxiliar na posição atual que executa `funcao` em paralelo (passe o *nome da função sem parênteses*!). O drone principal continua avançando para distribuir trabalho aos demais drones até o limite `max_drones()`, usando `wait_for(handle)` quando precisar sincronizar.
    ],
  )
]

#versao-bloco(
  codigo-tag: "V11.1",
  tipo: "CANÔNICA",
  cor: tag-canonica,
  titulo: "Frota Paralela por Coluna — Policultura em Xadrez Contínua",
  resumo: "Lança um drone autônomo dedicado em cada coluna da fazenda (até max_drones()). Cada drone executa um ciclo infinito local na sua própria coluna, multiplicando o rendimento pelo número de drones.",
)[
  ```python
  # Versão 11.1 - Um drone permanente para cada coluna (Xadrez paralelo)
  def coluna_xadrez():
      while True:
          for _ in range(get_world_size()):
              if can_harvest():
                  harvest()
              if get_ground_type() != Grounds.Soil:
                  till()
              if (get_pos_x() + get_pos_y()) % 2 == 0:
                  plant(Entities.Tree)
              else:
                  plant(Entities.Carrot)
              if get_water() < 0.5:
                  use_item(Items.Water)
              move(North)

  clear()
  for i in range(get_world_size() - 1):
      spawn_drone(coluna_xadrez)  # Sem parênteses: passa a função!
      move(East)

  coluna_xadrez()  # Drone principal assume a última coluna
  ```
]

#versao-bloco(
  codigo-tag: "V11.2",
  tipo: "AVANÇADA",
  cor: tag-avancada,
  titulo: "Mega-Abóbora 32×32 Sincronizada com Frota de Drones (wait_for())",
  resumo: "Cada coluna recebe um drone que planta e substitui suas Dead_Pumpkin em paralelo; o drone coordenador aguarda todas as colunas finalizarem com wait_for(d) para colher a Mega-Abóbora 32×32 inteira de uma só vez!",
)[
  ```python
  # Versão 11.2 - Mega-Abóbora paralela sincronizada (Giant Pumpkin)
  def coluna_abobora():
      n = get_world_size()
      pendentes = []
      for _ in range(n):
          if get_ground_type() != Grounds.Soil:
              till()
          plant(Entities.Pumpkin)
          pendentes.append(get_pos_y())
          move(North)

      while len(pendentes) > 0:
          proximas = []
          for ty in pendentes:
              while get_pos_y() != ty:
                  move(North)
              if not can_harvest():
                  plant(Entities.Pumpkin)
                  if get_water() < 0.5:
                      use_item(Items.Water)
                  proximas.append(ty)
          pendentes = proximas

  clear()
  while True:
      n = get_world_size()
      handles = []
      for _ in range(n - 1):
          d = spawn_drone(coluna_abobora)
          if d != None:
              handles.append(d)
          move(East)

      coluna_abobora()       # Drone principal cuida da última coluna
      for d in handles:
          wait_for(d)        # Aguarda 100% das colunas ficarem prontas

      harvest()              # Colhe a Mega-Abóbora N x N completa!
      move(East)             # Retorna ao x = 0 para a próxima rodada
  ```
]

#pagebreak()

// =====================================================================
//  SEÇÃO 9: GUIA RÁPIDO DE DEPURAÇÃO PARA PROFESSORES E MONITORES
// =====================================================================

= Guia Rápido de Depuração em Sala (Erros Comuns vs. Mediação)

Diagnóstico imediato dos erros mais frequentes em sala e a pergunta orientadora recomendada antes de revelar a versão canônica.

#figure(
  caption: [Diagnóstico rápido de erros comuns de estudantes e perguntas de mediação pedagógica.],
  table(
    columns: (1.25fr, 1.35fr, 1.4fr),
    align: (left + top, left + top, left + top),
    [Sintoma / Erro no Jogo], [Causa Técnica Real no Código], [Pergunta Mediadora do Monitor],
    [`IndentationError` ou código não repete],
    [Falta de `Tab` após `while:`, `for:`, `if:` ou `def:`, ou linha solta fora do bloco.],
    ["Mostre com o dedo na tela: quais linhas estão recuadas dentro do `while` e qual ficou do lado de fora?"],

    [Erro de sintaxe em `if get_pos_x() = 0:`],
    [Uso de atribuição `=` em vez de comparação `==` (ou falta de `:` no fim).],
    ["Um sinal de `=` guarda um valor; qual sinal usamos para *perguntar* se duas coisas são iguais?"],

    [`NameError: Bush is not defined`],
    [Escreveu `plant(Bush)` em vez de abrir o catálogo `Entities.Bush`.],
    ["De qual das 4 gavetas (`Entities.`, `Items.`, `Grounds.`, `Hats.`) tiramos o arbusto?"],

    [Drone anda na diagonal e pula casas],
    [`move(East)` ficou *dentro* do laço `for` em vez de ficar um nível à esquerda, *fora* dele.],
    ["O drone vai para Leste em *cada passo* da coluna ou só depois de terminar os N passos ao Norte?"],

    [Terra arada vira grama na 2ª volta],
    [`till()` está no `while True:` sem checar `get_ground_type() != Grounds.Soil`.],
    ["O que `till()` faz quando o chão *já é* terra arada? Como evitar chamá-lo duas vezes?"],

    [Árvores demoram demais para crescer],
    [Duas `Entities.Tree` ficaram coladas na vertical ou horizontal; faltou `% 2`.],
    ["Quantas árvores vizinhas existem ao Norte/Leste? Como `x + y` muda de uma casa para a vizinha?"],

    [Abóbora nunca vira Mega-Abóbora],
    [Chamou `harvest()` dentro do plantio ou não substituiu as `Dead_Pumpkin`.],
    ["Se colhermos a primeira abóbora pronta, o quadrado $N times N$ fecha completo ao mesmo tempo?"],

    [Girassol gera pouca Energia (`Power`)],
    [Colheu flor menor antes da maior ou baixou de 10 flores no campo.],
    ["Quantas flores precisam existir e qual `measure()` deve sair primeiro com `go_to()`?"],

    [Drone falha em `spawn_drone(f())`],
    [Passou `f()` com parênteses executando no principal em vez do nome `f`.],
    ["Queremos rodar `f()` agora ou entregar o *nome da receita* `f` ao novo drone?"],
  ),
)

#importante(title: "Verificação de Integridade do Portfólio Docente")[
  Este documento fecha a tríade documental do projeto: (1) *Proposta Pedagógica ABNT* (`proposta_pedagogica_portfolio.pdf`), fundamentação teórica e alinhamento BNCC/Computação; (2) *Caderno de Conquistas do Aluno* (`guia_conquistas_aluno_v2.pdf`) + *Cartela de Adesivos* (`folha_adesivos_conquistas.pdf`), mediação sem spoilers; e (3) *Caderno Gabarito do Professor* (`gabarito_codigos_professor.pdf`), catálogo completo das versões progressivas de código para cada problema do jogo.
]
