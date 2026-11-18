// =====================================================================
//  FOLHA DE ADESIVOS COLECIONÁVEIS — THE FARMER WAS REPLACED
//  Centro Educacional Rico Talento (CERT) — Oficina de Fim de Ano
//  Formato A4 para impressão em Papel Adesivo Fotográfico Dupla-Face / Vinil
// =====================================================================

#set document(title: "Folha de Adesivos - Conquistas de Programação", author: "Centro Educacional Rico Talento")

#set page(
  paper: "a4",
  flipped: false,
  margin: (top: 1.2cm, bottom: 1.2cm, left: 1.2cm, right: 1.2cm),
  header: none,
  footer: none,
  fill: white,
)

#set text(
  font: ("Segoe UI", "Arial"),
  size: 9pt,
  lang: "pt",
  fill: rgb("#1b4332"),
)

#let primary-green = rgb("#166944")
#let dark-green    = rgb("#0D422A")
#let light-green   = rgb("#E8F5EE")
#let accent-gold   = rgb("#D96B27")
#let border-cut    = rgb("#2d9364")

// Adesivo circular (diâmetro 5,7 cm): imagem de fundo + card translúcido inferior
#let adesivo(
  badge-img: "",
  crop-img: "",
  tag: "MARCO PEDAGÓGICO",
  tag-bg: primary-green,
  titulo: "",
  subtitulo: "",
  codigo-destaque: "",
  cor-borda: primary-green
) = {
  box(
    width: 5.7cm,
    height: 5.7cm,
    radius: 50%,
    fill: rgb("#fcfffd"),
    stroke: (thickness: 3pt, paint: cor-borda),
    clip: true,
    {
      // Imagem ocupando quase todo o adesivo (pequena margem antes do pontilhado)
      place(center + horizon,
        box(width: 5.7cm, height: 5.7cm, radius: 50%, fill: cor-borda.lighten(86%), clip: true,
          align(center + horizon,
            if crop-img != "" { image(crop-img, width: 3.9cm, height: 3.9cm, fit: "contain") }
            else { image(badge-img, width: 6.4cm, height: 6.4cm, fit: "cover") })))
      // Anel pontilhado
      place(center + horizon, circle(radius: 2.6cm, stroke: (thickness: 0.8pt, paint: cor-borda.lighten(25%), dash: "dashed"), fill: none))
      // Título no canto superior
      place(top + center, dy: 0.42cm,
        box(fill: tag-bg, radius: 3pt, inset: (x: 7pt, y: 2.2pt),
          text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: white)[#tag]))
      // Card translúcido descentralizado para baixo
      place(bottom + center, dy: -0.9cm,
        block(width: 3.7cm, fill: rgb(255, 255, 255, 82%), stroke: 1.6pt + cor-borda, radius: 9pt,
          inset: (x: 4pt, y: 3pt), align(center, {
            text(font: ("Segoe UI", "Arial"), size: 8.2pt, weight: "bold", fill: dark-green)[#titulo]
            linebreak()
            text(font: "IBM Plex Mono", size: 6.4pt, weight: "bold", fill: cor-borda)[#codigo-destaque]
          })))
    }
  )
}

// ================= CABEÇALHO DA FOLHA =================
#grid(
  columns: (auto, 1fr, auto),
  column-gutter: 12pt,
  align: horizon,
  image("images/logo_cert.png", height: 1.25cm),
  [
    #text(font: ("Segoe UI", "Arial"), size: 12pt, weight: "bold", fill: dark-green)[CARTELA DE ADESIVOS — CONQUISTAS OFICIAIS]
    #v(1pt)
    #text(size: 8.5pt, fill: rgb("#2d6a4f"))[Oficina de Fim de Ano • _The Farmer Was Replaced_ • Centro Educacional Rico Talento (CERT)]
  ],
  box(
    fill: light-green,
    stroke: 1pt + primary-green,
    radius: 4pt,
    inset: (x: 8pt, y: 4pt),
    align(center)[
      #text(size: 7.5pt, weight: "bold", fill: dark-green)[PAPEL FOTOGRÁFICO\ ADESIVO A4]
    ]
  )
)

#v(2pt)
#line(length: 100%, stroke: 1.2pt + primary-green)
#v(6pt)

// ================= GRADE DE 12 ADESIVOS (3 COLUNAS X 4 LINHAS) =================
#grid(
  columns: (1fr, 1fr, 1fr),
  rows: (auto, auto, auto, auto),
  column-gutter: 10pt,
  row-gutter: 11pt,
  align: center + horizon,

  // 1. Hello World
  adesivo(
    badge-img: "images/steam_badges/run_your_first_code.jpg",
    crop-img: "images/game_assets/PlayButton.png",
    tag: "BOAS-VINDAS",
    tag-bg: rgb("#1d6f8a"),
    titulo: "Primeiro Código!",
    subtitulo: "Dei o Play e botei o drone para trabalhar na fazenda",
    codigo-destaque: "harvest()",
    cor-borda: rgb("#1d6f8a")
  ),

  // 2. Loop While
  adesivo(
    badge-img: "images/steam_badges/infinite_loop.jpg",
    crop-img: "images/game_assets/grass.png",
    tag: "REPETIÇÃO",
    tag-bg: primary-green,
    titulo: "Dominei o while!",
    subtitulo: "Automação infinita sem repetição manual",
    codigo-destaque: "while True",
    cor-borda: primary-green
  ),

  // 3. Runtime Error / Debug
  adesivo(
    badge-img: "images/steam_badges/cause_a_runtime_error.jpg",
    crop-img: "",
    tag: "DEPURAÇÃO",
    tag-bg: rgb("#c77700"),
    titulo: "Detetive de Bugs!",
    subtitulo: "Encarei o Runtime Error e corrigi a lógica",
    codigo-destaque: "Runtime Error",
    cor-borda: rgb("#c77700")
  ),

  // 4. Decisão if/else
  adesivo(
    badge-img: "images/steam_badges/plant_bush.jpg",
    crop-img: "images/game_assets/wood.png",
    tag: "DECISÃO",
    tag-bg: rgb("#2b8a5c"),
    titulo: "Mestre do if!",
    subtitulo: "Decisões inteligentes com sensores can_harvest()",
    codigo-destaque: "can_harvest()",
    cor-borda: rgb("#2b8a5c")
  ),

  // 5. Solo e Cenouras
  adesivo(
    badge-img: "images/steam_badges/plant_carrots.jpg",
    crop-img: "images/game_assets/carrots.png",
    tag: "MANEJO DE SOLO",
    tag-bg: rgb("#b35a1f"),
    titulo: "Arador de Canteiros!",
    subtitulo: "Preparei a terra arada e cultivei cenouras em grid",
    codigo-destaque: "till()",
    cor-borda: rgb("#b35a1f")
  ),

  // 6. Árvores em Xadrez
  adesivo(
    badge-img: "images/steam_badges/plant_tree.jpg",
    crop-img: "images/game_assets/trees.png",
    tag: "ESTRATÉGIA",
    tag-bg: rgb("#155d36"),
    titulo: "Mestre do Xadrez!",
    subtitulo: "Árvores intercaladas para evitar sombras e atritos",
    codigo-destaque: "% 2 == 0",
    cor-borda: rgb("#155d36")
  ),

  // 7. Regra da Água
  adesivo(
    badge-img: "images/steam_badges/expand.jpg",
    crop-img: "images/game_assets/water.png",
    tag: "HIDRÁULICA",
    tag-bg: rgb("#0277bd"),
    titulo: "Agrônomo Hidráulico!",
    subtitulo: "Regra de irrigação eficiente com get_water()",
    codigo-destaque: "get_water()",
    cor-borda: rgb("#0277bd")
  ),

  // 8. Mega Abóbora e Funções
  adesivo(
    badge-img: "images/steam_badges/plant_pumpkin.jpg",
    crop-img: "images/game_assets/pumpkins.png",
    tag: "MODULARIZAÇÃO",
    tag-bg: rgb("#e65100"),
    titulo: "Mega Abóboras!",
    subtitulo: "Grade inteira viva fundida em abóbora gigante",
    codigo-destaque: "while not can_harvest()",
    cor-borda: rgb("#e65100")
  ),

  // 9. Navegação Livre e Laço For
  adesivo(
    badge-img: "images/steam_badges/hay_farmer.jpg",
    crop-img: "images/game_assets/speed.png",
    tag: "VARREDURA",
    tag-bg: rgb("#107c41"),
    titulo: "Explorador da Fazenda!",
    subtitulo: "Navegação livre e completa por todo o grid",
    codigo-destaque: "for i in range()",
    cor-borda: rgb("#107c41")
  ),

  // 10. Do a Flip
  adesivo(
    badge-img: "images/steam_badges/do_a_flip.jpg",
    crop-img: "",
    tag: "PILOTAGEM",
    tag-bg: rgb("#6a1b9a"),
    titulo: "Acrobata dos Céus!",
    subtitulo: "Drone veloz com manobras aéreas e agilidade",
    codigo-destaque: "do_a_flip()",
    cor-borda: rgb("#6a1b9a")
  ),

  // 11. Feels Good (Porquinho)
  adesivo(
    badge-img: "images/steam_badges/pet_the_piggy.jpg",
    crop-img: "images/game_assets/piggy.png",
    tag: "MASCOTE",
    tag-bg: rgb("#ad1457"),
    titulo: "Amigo do Porquinho!",
    subtitulo: "Um carinho no mascote oficial da fazenda",
    codigo-destaque: "pet_the_piggy()",
    cor-borda: rgb("#ad1457")
  ),

  // 12. Estilo e Personalização
  adesivo(
    badge-img: "images/steam_badges/equip_a_new_hat.jpg",
    crop-img: "images/game_assets/top_hat.png",
    tag: "CUSTOMIZAÇÃO",
    tag-bg: rgb("#37474f"),
    titulo: "Drone com Estilo!",
    subtitulo: "Equipei um chapéu novo e elegância nos campos",
    codigo-destaque: "Hats.Straw_Hat",
    cor-borda: rgb("#37474f")
  )
)

#v(8pt)
#align(center)[
  #text(size: 7.2pt, fill: luma(100), style: "italic")[
    Dica de impressão: Imprimir em tamanho real 100% (sem ajuste de escala). Recortar nas linhas demarcadas com tesoura ou estilete.
  ]
]
