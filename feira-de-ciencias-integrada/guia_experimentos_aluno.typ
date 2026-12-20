// =====================================================================
//  GUIA DE ROTEIROS EXPERIMENTAIS DO ALUNO (FOLHA A FOLHA)
//  Projeto: Feira de Ciências Integrada (6º ao 9º Ano)
//  Autor: Prof. Nícolas Chenquel Nogueira (Ciências da Natureza)
//  Estrutura: 1 capa/índice + 24 fichas individuais (1 experimento por página)
// =====================================================================

#let serif-font = ("Times New Roman", "Liberation Serif")
#let sans-font = ("Liberation Sans", "DejaVu Sans")
#let mono-font = ("IBM Plex Mono", "Courier New", "Liberation Mono")

// Paleta sobria para boa leitura em tela e impressao (colorida ou P&B)
#let cor-primaria = rgb("#1f5a4c")     // Verde-petroleo institucional
#let cor-clara = rgb("#eef5f3")        // Fundo suave das caixas
#let cor-borda = rgb("#9cb8b0")        // Borda discreta
#let cor-alerta-bg = rgb("#fdf6ea")    // Fundo suave para seguranca
#let cor-alerta-bd = rgb("#c07a24")    // Borda lateral seguranca
#let cor-texto-sec = rgb("#4a5552")    // Cinza-esverdeado para metadados

#set document(
  title: "Guia de Roteiros Experimentais do Aluno — Feira de Ciências Integrada (6º ao 9º Ano)",
  author: ("Nícolas Chenquel Nogueira",),
)

#set page(
  paper: "a4",
  margin: (top: 1.35cm, left: 1.4cm, bottom: 1.35cm, right: 1.4cm),
  header: none,
  footer: context {
    let pg = here().page()
    if pg > 1 {
      set text(font: sans-font, size: 7.5pt, fill: cor-texto-sec)
      line(length: 100%, stroke: 0.4pt + cor-borda)
      v(2pt)
      grid(
        columns: (1fr, auto),
        align(left)[Feira de Ciências Integrada (6º ao 9º Ano) • Prof. Nícolas Chenquel Nogueira • Material do Estudante],
        align(right)[Folha #pg de #counter(page).final().first()],
      )
    }
  },
)

#set text(
  font: sans-font,
  size: 9pt,
  lang: "pt",
  region: "br",
  fill: rgb("#1c2422"),
)

#set par(
  justify: true,
  leading: 0.46em,
  spacing: 0.42em,
)

// Helper: quadradinho de checklist
#let chk = box(
  width: 6.5pt,
  height: 6.5pt,
  stroke: 0.7pt + cor-primaria,
  radius: 1pt,
  baseline: 0.8pt,
)

// Helper: linhas pautadas para resposta escrita
#let linhas(n, espaco: 13pt) = {
  for _ in range(n) {
    v(espaco)
    line(length: 100%, stroke: (paint: luma(185), thickness: 0.45pt, dash: "solid"))
  }
}

// Helper: titulo de secao da ficha
#let secao(titulo) = {
  v(4pt)
  block(below: 3pt, sticky: true)[
    #text(font: sans-font, size: 8.6pt, weight: "bold", fill: cor-primaria, tracking: 0.35pt)[#upper(titulo)]
    #v(-2pt)
    #line(length: 100%, stroke: 0.65pt + cor-borda)
  ]
}

// =====================================================================
//  FUNCAO PRINCIPAL: 1 EXPERIMENTO = 1 FOLHA A4
// =====================================================================
#let ficha-aluno(
  codigo,
  titulo,
  ano,
  nivel,
  eixo,
  interdisc,
  pergunta,
  materiais,
  seguranca,
  passos,
  tabela-registro,
  perguntas,
  dica-poster,
) = {
  pagebreak()

  // Faixa superior de identificacao
  block(
    width: 100%,
    fill: cor-primaria,
    inset: (x: 11pt, y: 7.5pt),
    radius: (top: 3pt),
    below: 0pt,
  )[
    #grid(
      columns: (auto, 1fr, auto),
      column-gutter: 10pt,
      align: (left + horizon, left + horizon, right + horizon),
      block(
        fill: white,
        inset: (x: 7pt, y: 3.5pt),
        radius: 2pt,
      )[
        #text(size: 10pt, weight: "bold", fill: cor-primaria)[#codigo]
      ],
      [
        #text(size: 11.8pt, weight: "bold", fill: white)[#titulo]\
        #v(1pt)
        #text(size: 7.8pt, fill: rgb("#d9ebe6"))[*Eixo:* #eixo #h(6pt)•#h(6pt) *Pontes:* #interdisc]
      ],
      align(right)[
        #text(size: 8pt, weight: "bold", fill: white)[#ano]\
        #v(1pt)
        #text(size: 7.3pt, fill: rgb("#d9ebe6"))[Nível: #nivel]
      ],
    )
  ]

  // Barra de preenchimento do grupo
  block(
    width: 100%,
    fill: cor-clara,
    stroke: (bottom: 0.6pt + cor-borda, left: 0.6pt + cor-borda, right: 0.6pt + cor-borda),
    inset: (x: 9pt, y: 4.5pt),
    below: 5pt,
  )[
    #set text(size: 7.8pt, fill: cor-texto-sec)
    #grid(
      columns: (1.2fr, 2.5fr, 0.9fr),
      column-gutter: 8pt,
      [*Turma / Grupo:* #box(width: 1fr, line(length: 100%, stroke: 0.4pt + luma(140)))],
      [*Integrantes:* #box(width: 1fr, line(length: 100%, stroke: 0.4pt + luma(140)))],
      [*Data:* #box(width: 1fr, line(length: 100%, stroke: 0.4pt + luma(140)))],
    )
  ]

  // Pergunta norteadora + espaco para hipotese
  block(
    width: 100%,
    stroke: (left: 2.5pt + cor-primaria, rest: 0.5pt + cor-borda),
    fill: white,
    inset: (x: 8.5pt, y: 5.5pt),
    below: 5pt,
  )[
    #text(size: 8pt, weight: "bold", fill: cor-primaria)[PERGUNTA NORTEADORA DA INVESTIGAÇÃO]\
    #v(1.5pt)
    #text(size: 9.4pt, weight: "bold")[#pergunta]
    #v(4pt)
    #text(size: 7.9pt, style: "italic", fill: cor-texto-sec)[*Nossa hipótese antes de testar:* o que o grupo acredita que vai acontecer e por quê?]
    #linhas(2, espaco: 11.5pt)
  ]

  // Duas colunas: Materiais (esq) e Seguranca (dir)
  grid(
    columns: (1.35fr, 1fr),
    column-gutter: 10pt,
    [
      #secao("Materiais (marque ao conferir)")
      #set text(size: 8.3pt)
      #set par(leading: 0.38em, spacing: 0.28em)
      #for item in materiais [
        #chk #h(4pt) #item \
      ]
    ],
    [
      #v(4pt)
      #block(
        width: 100%,
        fill: cor-alerta-bg,
        stroke: (left: 2.5pt + cor-alerta-bd, rest: 0.45pt + rgb("#e3c79b")),
        inset: (x: 8pt, y: 5.5pt),
      )[
        #text(size: 8pt, weight: "bold", fill: rgb("#8a5411"))[SEGURANÇA E CUIDADOS]\
        #v(2pt)
        #set text(size: 8pt)
        #set par(leading: 0.42em, spacing: 0.3em)
        #seguranca
      ]
    ],
  )

  // Passo a passo
  secao("Passo a passo do experimento")
  block(width: 100%)[
    #set text(size: 8.5pt)
    #set par(leading: 0.43em, spacing: 0.32em)
    #set enum(indent: 4pt, body-indent: 6pt, spacing: 4pt)
    #for (i, p) in passos.enumerate() [
      #grid(
        columns: (14pt, 1fr),
        column-gutter: 5pt,
        align(top + center)[
          #box(
            fill: cor-clara,
            stroke: 0.5pt + cor-borda,
            radius: 2pt,
            width: 13pt,
            height: 13pt,
          )[#align(center + horizon)[#text(size: 7.4pt, weight: "bold", fill: cor-primaria)[#(i + 1)]]]
        ],
        [#p],
      )
      #v(1.2pt)
    ]
  ]

  // Registro de observacoes / dados
  secao("Registro de dados e observações")
  block(width: 100%)[
    #set text(size: 8.1pt)
    #tabela-registro
  ]

  // Perguntas para investigar e explicar
  secao("Perguntas para pensar, investigar e explicar aos visitantes")
  block(width: 100%)[
    #set text(size: 8.3pt)
    #set par(leading: 0.4em, spacing: 0.3em)
    #for (i, q) in perguntas.enumerate() [
      #text(weight: "bold", fill: cor-primaria)[#(i + 1).] #q
      #linhas(1, espaco: 10.5pt)
      #v(1.5pt)
    ]
  ]

  // Caixa final: Conceito-chave / Dica para o poster
  v(1fr)
  block(
    width: 100%,
    fill: cor-clara,
    stroke: (left: 2.5pt + cor-primaria, rest: 0.4pt + cor-borda),
    inset: (x: 8.5pt, y: 5pt),
  )[
    #set text(size: 7.9pt)
    #set par(leading: 0.4em, spacing: 0.25em)
    #text(weight: "bold", fill: cor-primaria)[CONCEITO-CHAVE / DICA PARA O PÔSTER:] #dica-poster
  ]
}

// Helper rapido para tabela em branco de registro
#let tbl-reg(cols, headers, rows: 3, row-h: 15pt) = {
  let cells = ()
  for h in headers {
    cells.push(align(center + horizon)[*#h*])
  }
  for _ in range(rows) {
    for _ in headers {
      cells.push(box(height: row-h)[])
    }
  }
  table(
    columns: cols,
    inset: 4pt,
    stroke: 0.45pt + cor-borda,
    fill: (_, y) => if y == 0 { cor-clara } else { white },
    ..cells,
  )
}

// =====================================================================
//  CAPA E INDICE GERAL (FOLHA 1)
// =====================================================================

#block(
  width: 100%,
  fill: cor-primaria,
  inset: (x: 18pt, y: 18pt),
  radius: 3pt,
)[
  #text(size: 9pt, weight: "bold", fill: rgb("#cce3dd"), tracking: 1pt)[FEIRA DE CIÊNCIAS INTEGRADA • 6º AO 9º ANO]\
  #v(6pt)
  #text(size: 20pt, weight: "bold", fill: white)[Caderno de Roteiros\ Experimentais do Aluno]\
  #v(6pt)
  #text(size: 10pt, fill: rgb("#e6f2ef"))[24 fichas individuais folha a folha — com passo a passo, espaço para hipóteses, registro de dados, segurança e perguntas investigativas.]
]

#v(10pt)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 12pt,
  block(
    fill: cor-clara,
    stroke: 0.5pt + cor-borda,
    inset: 9pt,
    radius: 2pt,
  )[
    #text(size: 8.5pt, weight: "bold", fill: cor-primaria)[COMO USAR ESTE CADERNO]\
    #v(3pt)
    #set text(size: 8.4pt)
    #set par(leading: 0.44em)
    Cada experimento ocupa exatamente *uma folha A4 independente*. Basta imprimir a ficha do seu grupo para acompanhar a montagem, registrar medições e preparar a explicação oral.
    - Escreva a *hipótese* antes de iniciar os testes.
    - Confira os *materiais* e leia as regras de *segurança*.
    - Repita o teste quando houver medidas numéricas (média).
    - Use as *perguntas finais* para montar o roteiro da feira.
  ],
  block(
    fill: white,
    stroke: 0.5pt + cor-borda,
    inset: 9pt,
    radius: 2pt,
  )[
    #text(size: 8.5pt, weight: "bold", fill: cor-primaria)[DADOS DO PROJETO]\
    #v(3pt)
    #set text(size: 8.4pt)
    #set par(leading: 0.48em)
    *Docente:* Prof. Nícolas Chenquel Nogueira \
    *Área:* Ciências da Natureza \
    *Público:* Ensino Fundamental II (6º ao 9º ano) \
    *Eixos:* Química, Física, Biologia e Engenharia/Terra \
    *Integração:* Matemática, Língua Portuguesa, Arte, Geografia e História \
    *Total de fichas:* 24 experimentos (folhas 2 a 25)
  ],
)

#v(10pt)
#secao("Índice rápido dos 24 roteiros (para impressão por grupo)")

#set text(size: 8pt)
#table(
  columns: (0.55fr, 2.35fr, 0.7fr, 0.8fr, 0.5fr),
  inset: (x: 5pt, y: 3.6pt),
  align: (center, left, center, left, center),
  stroke: 0.4pt + cor-borda,
  fill: (_, y) => if y == 0 { cor-clara } else if calc.rem(y, 2) == 0 { rgb("#f8fbfa") } else { white },
  [*Cód.*], [*Experimento / Construção*], [*Ano*], [*Eixo*], [*Folha*],
  [EXP 01], [Indicador ácido-base natural (repolho roxo)], [6º–7º], [Química], [2],
  [EXP 02], [Densidade em camadas (torre de líquidos)], [6º–7º], [Química], [3],
  [EXP 03], [Pasta de dente de elefante (versão segura)], [6º–8º], [Química], [4],
  [EXP 04], [Condutividade elétrica de soluções iônicas], [8º–9º], [Química], [5],
  [EXP 05], [Ganho de massa na oxidação da palha de aço], [8º–9º], [Química], [6],
  [EXP 06], [Foguete de bicarbonato de sódio e vinagre], [7º–9º], [Química/Fís.], [7],
  [EXP 07], [Pilha de limão ou batata (eletroquímica)], [8º–9º], [Química], [8],
  [EXP 08], [Teor de etanol na gasolina (água e sal)], [9º], [Química], [9],
  [EXP 09], [Óptica com laser (reflexão, refração e fibra)], [8º–9º], [Física], [10],
  [EXP 10], [Carrinho movido a ratoeira ou gravidade], [7º–9º], [Física], [11],
  [EXP 11], [Eletroímã com prego ou motor homopolar], [8º–9º], [Física], [12],
  [EXP 12], [Tensão superficial e barquinho a detergente], [6º–7º], [Física/Quím.], [13],
  [EXP 13], [Pêndulo simples e cálculo da gravidade ($g$)], [9º], [Física], [14],
  [EXP 14], [Pressão atmosférica (lata ou ovo na garrafa)], [7º–8º], [Física], [15],
  [EXP 15], [Câmara escura de orifício (óptica geométrica)], [7º–8º], [Física], [16],
  [EXP 16], [Modelo tridimensional de célula (animal e vegetal)], [6º], [Biologia], [17],
  [EXP 17], [Efeito da luz e do pH na germinação de sementes], [6º–7º], [Biologia], [18],
  [EXP 18], [Cromatografia em papel (tintas e folhas)], [6º–8º], [Biologia/Quím.], [19],
  [EXP 19], [Respiração celular com leveduras e balões], [7º–8º], [Biologia], [20],
  [EXP 20], [Fotossíntese com discos de folha de espinafre], [7º–9º], [Biologia], [21],
  [EXP 21], [Extração de DNA de morango], [8º–9º], [Biologia/Quím.], [22],
  [EXP 22], [Filtro de água caseiro (saneamento)], [6º–7º], [Eng./Terra], [23],
  [EXP 23], [Ponte de macarrão ou palitos de picolé], [7º–9º], [Eng./Física], [24],
  [EXP 24], [Estação meteorológica (termômetro, barômetro e anemômetro)], [6º–8º], [Eng./Terra], [25],
)

#v(1fr)
#block(
  width: 100%,
  stroke: (top: 0.5pt + cor-borda),
  inset: (top: 6pt),
)[
  #set text(size: 7.8pt, fill: cor-texto-sec)
  #align(center)[*Lembrete importante:* antes de qualquer experimento com calor, álcool, gasolina, laser, bateria ou ferramentas de corte, solicite a autorização e o acompanhamento do professor responsável.]
]

// =====================================================================
//  FOLHA 2 — EXP 01
// =====================================================================
#ficha-aluno(
  "EXP 01",
  "Indicador Ácido-Base Natural (Repolho Roxo)",
  "6º–7º ano",
  "Básico",
  "Química",
  "Arte (cores) • Matemática (escala de pH)",
  [Como descobrir se substâncias do dia a dia são ácidas, neutras ou básicas usando apenas um vegetal?],
  (
    [Folhas de repolho roxo (cerca de 1/4 de cabeça)],
    [Água morna/quente e um recipiente com coador],
    [7 copos transparentes numerados e 1 colher],
    [Vinagre, suco de limão e refrigerante claro],
    [Água filtrada, leite e bicarbonato de sódio],
    [Sabão em pó dissolvido em água (pouca quantidade)],
  ),
  [Não beba nenhuma das misturas preparadas. Evite produtos corrosivos ou água sanitária pura; se o professor autorizar produto de limpeza diluído, utilize luvas e óculos de proteção.],
  (
    [Corte ou rasgue as folhas de repolho roxo em pedaços pequenos e coloque em um recipiente com água quente (com ajuda de um adulto). Aguarde 10 minutos até a água ficar bem roxa.],
    [Coe o líquido e deixe esfriar. Esse líquido roxo é o seu *indicador natural de pH*.],
    [Coloque a mesma quantidade (cerca de 30 mL) do indicador em cada copo transparente.],
    [Deixe o copo 1 apenas com o indicador (ele será o *controle*, neutro).],
    [Nos outros copos, adicione uma pequena quantidade de cada substância testada (limão, vinagre, refrigerante, leite, bicarbonato e sabão) e misture suavemente.],
    [Organize os copos lado a lado, do tom mais avermelhado/rosa (ácido) até o azul/esverdeado (básico).],
  ),
  tbl-reg((0.6fr, 1.4fr, 1.1fr, 1.1fr), ("Copo", "Substância testada", "Cor obtida", "Classificação (ác./neu./bás.)"), rows: 7, row-h: 14pt),
  (
    [Por que precisamos deixar um copo apenas com o indicador roxo (copo controle)?],
    [Qual foi a substância mais ácida e a mais básica encontradas pelo seu grupo? Como você sabe?],
    [O que aconteceria se você misturasse o copo com vinagre e o copo com bicarbonato? Teste depois de anotar sua previsão!],
    [Se um visitante trouxer uma "bebida misteriosa", como o seu grupo explicaria o que a cor indica?],
  ),
  [O repolho roxo possui pigmentos chamados *antocianinas*, que mudam de cor conforme a acidez (quantidade de íons H⁺) do meio: vermelho/rosa em meio ácido, roxo em meio neutro e azul/verde em meio básico.],
)

// =====================================================================
//  FOLHA 3 — EXP 02
// =====================================================================
#ficha-aluno(
  "EXP 02",
  "Densidade em Camadas (Torre de Líquidos)",
  "6º–7º ano",
  "Básico",
  "Química",
  "Matemática (razão d = m/V e gráficos)",
  [Por que alguns líquidos formam camadas separadas em uma ordem fixa quando colocados no mesmo recipiente?],
  (
    [1 garrafa PET lisa transparente ou proveta alta],
    [Mel, detergente líquido e água com corante],
    [Óleo de cozinha e álcool líquido colorido],
    [Pequenos objetos: parafuso, uva, tampa e rolha],
    [Balança simples e copo medidor (se disponível)],
  ),
  [Não despeje o óleo usado na pia ao final da feira: recolha em uma garrafa fechada para descarte sustentável. Mantenha o álcool longe de fontes de calor.],
  (
    [Se houver balança, meça o volume de 50 mL de cada líquido, pese-o (descontando a massa do copo) e calcule a densidade: $d = m / V$.],
    [Com base nas medidas (ou em sua previsão), ordene os líquidos do mais denso para o menos denso.],
    [Despeje lentamente o líquido mais denso no fundo da garrafa (geralmente o mel), sem sujar as paredes.],
    [Adicione os próximos líquidos bem devagar, inclinando a garrafa ou usando uma colher para escorrer pela parede.],
    [Aguarde alguns minutos até todas as faixas ficarem nítidas e tire uma foto ou desenhe a torre.],
    [Solte cuidadosamente os pequenos objetos, um por vez, observando onde cada um para.],
  ),
  tbl-reg((1.4fr, 0.8fr, 0.8fr, 1.0fr, 1.2fr), ("Líquido", "Massa (g)", "Volume (mL)", "Densidade (g/mL)", "Objeto que parou ali"), rows: 5, row-h: 16pt),
  (
    [Se colocássemos os mesmos líquidos em ordem inversa (álcool primeiro), a torre ficaria diferente depois de alguns minutos? Por quê?],
    [Por que a água com corante e o óleo não se misturam mesmo se você agitar levemente o frasco?],
    [A uva afundou na água, mas parou em outra camada? O que isso diz sobre a densidade dela?],
    [Um navio de aço gigante flutua no mar, mas um parafuso afunda na água. Qual é a diferença?],
  ),
  [A *densidade* relaciona massa e volume ($d = m/V$): líquidos mais densos ficam embaixo e os menos densos sobem. Já a separação entre água e óleo ocorre por *imiscibilidade* (diferença de polaridade).],
)

// =====================================================================
//  FOLHA 4 — EXP 03
// =====================================================================
#ficha-aluno(
  "EXP 03",
  "Pasta de Dente de Elefante (Versão Segura)",
  "6º–8º ano",
  "Básico",
  "Química",
  "Biologia (enzimas) • Matemática (tempo e altura)",
  [Como a temperatura da água ou a quantidade de fermento muda a velocidade da reação?],
  (
    [1 garrafa PET pequena (ou duas para comparação)],
    [Água oxigenada 10 ou 20 volumes (comercial)],
    [Detergente líquido e corante alimentício],
    [Fermento biológico seco (em sachê)],
    [Água fria, água morna, bandeja e cronômetro],
    [Régua ou fita métrica e óculos de proteção],
  ),
  [Use *apenas* água oxigenada de 10 ou 20 volumes (nunca 30 ou 40 volumes). Coloque a garrafa dentro de uma bandeja plástica para conter a espuma. Não toque no rosto com as mãos sujas e não ingira a mistura.],
  (
    [Coloque a garrafa dentro da bandeja e adicione cerca de 50 mL de água oxigenada, 1 colher de detergente e algumas gotas de corante. Misture levemente.],
    [Em um copo separado, dissolva 1 colher de chá de fermento biológico seco em 3 colheres de sopa de água *fria* e aguarde 2 minutos.],
    [Despeje a mistura de fermento na garrafa e acione o cronômetro imediatamente. Meça o tempo até a espuma atingir o topo e a altura máxima alcançada.],
    [Limpe a garrafa (ou use uma segunda idêntica) e repita exatamente os mesmos passos, agora ativando o fermento com água *morna* (não fervente!).],
    [Encoste a mão cuidadosamente no lado de fora da garrafa durante a reação para notar se ela aqueceu.],
  ),
  tbl-reg((1.4fr, 1.0fr, 1.1fr, 1.0fr, 1.1fr), ("Condição testada", "Temp. água", "Tempo p/ transbordar", "Altura / volume", "A garrafa aqueceu?"), rows: 3, row-h: 17pt),
  (
    [Qual gás formou as milhares de bolhas dentro da espuma? Como podemos comprovar que foi o fermento que acelerou o processo?],
    [O que mudaria se fizéssemos o experimento sem detergente?],
    [A temperatura mais alta deixou a reação mais rápida ou mais lenta? Por que isso acontece?],
    [Por que a água oxigenada borbulha quando é colocada sobre um pequeno machucado?],
  ),
  [O fermento contém a enzima *catalase*, que acelera a decomposição da água oxigenada ($"2 H"_2"O"_2 -> "2 H"_2"O" + "O"_2$). O detergente aprisiona o gás oxigênio em forma de espuma; a reação libera calor (*exotérmica*).],
)

// =====================================================================
//  FOLHA 5 — EXP 04
// =====================================================================
#ficha-aluno(
  "EXP 04",
  "Condutividade Elétrica de Soluções Iônicas",
  "8º–9º ano",
  "Intermediário",
  "Química",
  "Física (circuitos) • Biologia (sais e hidratação)",
  [Todas as substâncias dissolvidas em água conseguem fechar um circuito elétrico e acender uma lâmpada?],
  (
    [Bateria de 9 V ou suporte com pilhas (baixa tensão)],
    [LED (com resistor se necessário) ou mini lâmpada],
    [Fios com garras jacaré e 2 eletrodos (grafite ou prego)],
    [Copos com: água destilada, água da torneira],
    [Sal de cozinha, açúcar, vinagre e suco de limão],
    [Copo com água limpa para enxaguar os eletrodos],
  ),
  [Utilize *somente* pilhas ou baterias de baixa tensão (máximo 9 V). Nunca conecte o circuito à tomada elétrica. Enxágue e seque os eletrodos entre cada teste para não misturar as soluções.],
  (
    [Monte o circuito em série ligando a bateria ao LED/lâmpada, deixando dois fios soltos conectados aos eletrodos (circuito aberto).],
    [Encoste os dois eletrodos diretamente um no outro por 1 segundo para confirmar que o LED acende.],
    [Separe os eletrodos e mergulhe-os (sem encostá-los!) no primeiro copo: água destilada. Observe a intensidade do brilho.],
    [Enxágue os eletrodos na água limpa e repita o teste para: água da torneira, água com açúcar, água com sal, vinagre e suco de limão.],
    [Extra investigativo: teste adicionar 1, 2 e 3 colheres de sal na mesma água e observe se o brilho muda.],
  ),
  tbl-reg((1.6fr, 1.0fr, 1.2fr, 1.3fr), ("Solução testada", "Acendeu?", "Intensidade do brilho", "Possui íons livres?"), rows: 6, row-h: 14.5pt),
  (
    [Por que a água com açúcar não acende (ou quase não acende) o LED, enquanto a água com sal acende fortemente?],
    [Qual é a diferença entre os resultados da água destilada e da água da torneira?],
    [Por que é importante enxaguar os eletrodos antes de testar a próxima solução?],
    [Que relação existe entre este experimento e a reposição de sais minerais quando suamos muito?],
  ),
  [A corrente elétrica em líquidos depende de *íons livres* (cargas elétricas móveis). Soluções *iônicas* (como NaCl em água) e ácidos conduzem eletricidade; soluções *moleculares* (como açúcar) não se dissociam em íons.],
)

// =====================================================================
//  FOLHA 6 — EXP 05
// =====================================================================
#ficha-aluno(
  "EXP 05",
  "Ganho de Massa na Oxidação da Palha de Aço",
  "8º–9º ano",
  "Intermediário",
  "Química",
  "Matemática (variação %) • História (Lavoisier)",
  [Quando a palha de aço "queima" com a bateria, ela perde massa como o papel ou ganha massa?],
  (
    [Palha de aço seca fina (ex.: Bombril)],
    [Balança digital de precisão (0,1 g ou 0,01 g)],
    [Bateria de 9 V (nova ou carregada)],
    [Bandeja metálica ou prato refratário de vidro],
    [Óculos de proteção e pinça (opcional)],
  ),
  [*Obrigatório o acompanhamento direto do professor.* Mantenha longe de papel, plástico, álcool ou cabelo. Use bandeja resistente ao calor e aguarde o resfriamento total antes de tocar na palha de aço.],
  (
    [Afofe levemente um tufo de palha de aço para permitir boa circulação de ar entre os fios.],
    [Coloque o recipiente vazio sobre a balança e zere (função *tara*). Em seguida, coloque a palha de aço seca e anote a *massa inicial* ($m_i$).],
    [Sob supervisão docente, encoste simultaneamente os dois polos da bateria de 9 V na palha de aço por poucos segundos até iniciar as fagulhas de oxidação.],
    [Afaste a bateria e observe a incandescência percorrer os fios. Não sopre durante o processo para não perder pedaços.],
    [Espere a amostra esfriar completamente e pese novamente no mesmo recipiente (com a tara zerada), anotando a *massa final* ($m_f$).],
    [Calcule a diferença ($Delta m = m_f - m_i$) e a variação percentual.],
  ),
  tbl-reg((0.7fr, 1.0fr, 1.0fr, 1.0fr, 1.1fr), ("Teste", "Massa inicial (g)", "Massa final (g)", "Diferença (g)", "Variação (%)"), rows: 3, row-h: 17pt),
  (
    [A massa aumentou, diminuiu ou ficou igual? O resultado confirmou a hipótese inicial do grupo?],
    [De onde veio a "massa extra" que apareceu na balança depois da oxidação?],
    [Isso contraria a lei de conservação da massa de Lavoisier ("na natureza nada se cria, nada se perde")? Explique!],
    [Por que a madeira parece ficar mais leve ao queimar na fogueira, diferente da palha de aço?],
  ),
  [A combustão da palha de aço é uma *oxidação do ferro*: $"4 Fe" + "3 O"_2 -> "2 Fe"_2"O"_3$. Os átomos de oxigênio do ar se ligam ao metal formando um sólido (óxido de ferro), o que aumenta a massa medida na balança.],
)

// =====================================================================
//  FOLHA 7 — EXP 06
// =====================================================================
#ficha-aluno(
  "EXP 06",
  "Foguete de Bicarbonato de Sódio e Vinagre",
  "7º–9º ano",
  "Intermediário",
  "Química e Física",
  "Matemática (gráfico dose × altura) • Física (Newton)",
  [Qual proporção entre vinagre e bicarbonato de sódio produz o lançamento mais alto ou mais distante?],
  (
    [Garrafa PET pequena (ou pote de filme plástico)],
    [Rolha de cortiça bem ajustada ao gargalo],
    [Vinagre de álcool e bicarbonato de sódio],
    [Guardanapo de papel fino e barbante/fita],
    [Base de lançamento estável e trena],
  ),
  [*Realize exclusivamente em área externa aberta (pátio).* Mantenha o foguete apontado para cima e longe de pessoas e janelas. Após armar o foguete na base, afaste-se imediatamente pelo menos 3 metros.],
  (
    [Construa uma base simples que mantenha a garrafa estável com o gargalo voltado para baixo (sem travar a saída da rolha).],
    [Coloque uma medida fixa de vinagre na garrafa (ex.: 100 mL).],
    [Em um pequeno quadrado de guardanapo, coloque uma dose medida de bicarbonato (ex.: 1 colher de chá) e enrole formando um "saquinho" que retarde a mistura.],
    [Insira o saquinho pelo gargalo (evitando molhar agora), tampe firmemente com a rolha e vire a garrafa na base de lançamento. *Afaste-se rapidamente!*],
    [Observe o tempo até o disparo e estime a altura máxima (ou distância horizontal, se usar rampa segura).],
    [Repita mais duas vezes aumentando a dose de bicarbonato (mantendo o volume de vinagre fixo) para comparar os resultados.],
  ),
  tbl-reg((0.7fr, 1.0fr, 1.1fr, 1.0fr, 1.2fr), ("Teste", "Vinagre (mL)", "Bicarbonato (colheres)", "Tempo p/ lançar", "Altura/distância estimada"), rows: 3, row-h: 17pt),
  (
    [Por que o foguete não decola no exato segundo em que colocamos a rolha?],
    [Que força empurra o foguete para cima no momento em que a rolha se solta?],
    [Aumentar infinitamente o bicarbonato sem mudar o vinagre continuaria aumentando a altura? Por quê?],
    [Que semelhanças existem entre esse foguete e um foguete espacial real (e quais as diferenças)?],
  ),
  [A reação ácido-base libera gás carbônico ($"CO"_2$), elevando a pressão interna. Quando a rolha e o líquido são empurrados para baixo, o foguete é impulsionado para cima — exemplo da *3ª Lei de Newton (ação e reação)*.],
)

// =====================================================================
//  FOLHA 8 — EXP 07
// =====================================================================
#ficha-aluno(
  "EXP 07",
  "Pilha de Limão ou Batata (Eletroquímica)",
  "8º–9º ano",
  "Intermediário",
  "Química",
  "Física (voltagem/série) • Matemática (soma de tensões)",
  [Quantas frutas ligadas em série são necessárias para acender um LED ou fazer um relógio digital funcionar?],
  (
    [4 a 6 limões frescos ou batatas cruas],
    [Pregos/parafusos galvanizados (zinco — polo −)],
    [Moedas de cobre ou fios grossos de cobre (polo +)],
    [Fios com garras jacaré (4 a 6 cabos)],
    [1 LED vermelho de baixo consumo (ou relógio digital)],
    [Multímetro (se a escola dispuser)],
  ),
  [Não ingira os limões ou batatas depois de espetá-los com pregos e moedas metálicas. Lave bem as mãos ao terminar a montagem.],
  (
    [Role levemente os limões sobre a mesa (sem romper a casca) para liberar mais suco internamente.],
    [Espete um prego galvanizado (zinco) e uma moeda/fio de cobre em cada fruta, mantendo-os *separados* (cerca de 3 cm de distância).],
    [Se houver multímetro na escala de tensão contínua (DC V), meça a voltagem gerada por *apenas 1 limão*.],
    [Ligue as frutas em *série*: conecte o prego (zinco) da fruta 1 ao cobre da fruta 2, e assim por diante.],
    [Teste o LED (respeitando a perna maior no cobre e a menor no zinco) com 2, 3 e 4 frutas em série. Observe quando ele acende.],
  ),
  tbl-reg((1.1fr, 1.1fr, 1.1fr, 1.3fr), ("Nº de frutas em série", "Tensão medida (V)", "LED acendeu?", "Observação do brilho"), rows: 4, row-h: 15.5pt),
  (
    [Por que precisamos usar dois metais *diferentes* (zinco e cobre) em vez de dois pregos iguais?],
    [O que aconteceu com a tensão elétrica ao ligarmos mais frutas em série?],
    [E se ligássemos as frutas em *paralelo*, a tensão somaria da mesma forma? O que mudaria?],
    [Qual é o papel do suco ácido do limão dentro dessa pilha?],
  ),
  [Na pilha, ocorre uma reação de *oxirredução espontânea*: um metal tende a perder elétrons (zinco) e outro a recebê-los (cobre). O suco ácido atua como *eletrólito*, permitindo o fechamento do circuito e convertendo energia química em elétrica.],
)

// =====================================================================
//  FOLHA 9 — EXP 08
// =====================================================================
#ficha-aluno(
  "EXP 08",
  "Determinação do Teor de Etanol na Gasolina",
  "9º ano",
  "Avançado",
  "Química",
  "Matemática (porcentagem) • Geografia (combustíveis)",
  [Como verificar em laboratório escolar qual porcentagem de etanol está misturada na gasolina comum?],
  (
    [Proveta graduada de 100 mL com tampa (ou tubo graduado)],
    [50 mL de gasolina comum],
    [50 mL de solução aquosa de sal de cozinha (NaCl)],
    [Conta-gotas ou funil pequeno],
    [Óculos de proteção, luvas e frasco para descarte],
  ),
  [*Atenção máxima:* a gasolina é inflamável e tóxica se inalada ou ingerida. Manipulação feita *exclusivamente pelo professor* em local bem ventilado, longe de faíscas ou calor. *Nunca* descarte na pia — guarde o resíduo em frasco fechado.],
  (
    [Prepare uma solução de água com sal (cerca de 1 colher de chá de NaCl em 100 mL de água) e filtre se ficar turva.],
    [Com cuidado, coloque exatamente *50 mL de gasolina* na proveta e leia a marcação na altura dos olhos (menisco).],
    [Adicione *50 mL da solução de água com sal*, completando 100 mL no total.],
    [Tampe a proveta e inverta suavemente cerca de 10 vezes (não agite com força para não criar emulsão).],
    [Deixe em repouso por 5 minutos até que duas fases fiquem bem nítidas.],
    [Leia o novo volume da fase inferior (água + sal + etanol). Calcule: $V_"etanol" = V_"final aquoso" - 50$ e depois $\% = (V_"etanol" / 50) times 100$.],
  ),
  tbl-reg((1.4fr, 1.0fr, 1.0fr, 1.1fr), ("Medida registrada", "Valor (mL)", "Cálculo do teor", "Resultado (%)"), rows: 3, row-h: 17pt),
  (
    [Por que o etanol sai da gasolina e vai justamente para a camada de água com sal?],
    [Qual é o papel do sal de cozinha dissolvido na água? O experimento funcionaria com água pura?],
    [Por que devemos ler o volume da proveta na altura dos olhos (e não olhando de cima)?],
    [O percentual encontrado está dentro do limite legal brasileiro para gasolina comum? Como o consumidor é afetado se houver excesso de etanol?],
  ),
  [A gasolina é majoritariamente *apolar*, enquanto a água e o etanol são *polares* (fazem ligações de hidrogênio). O etanol migra para a fase aquosa salina (efeito #emph[salting-out]), separando-se da gasolina.],
)

// =====================================================================
//  FOLHA 10 — EXP 09
// =====================================================================
#ficha-aluno(
  "EXP 09",
  "Óptica com Laser (Reflexão, Refração e Fibra Óptica)",
  "8º–9º ano",
  "Intermediário",
  "Física",
  "Matemática (ângulos) • Arte (luz e simetria)",
  [Como um feixe de luz se comporta ao bater em um espelho, atravessar água ou seguir um jato líquido?],
  (
    [Ponteira laser de baixa potência (Classe 2, < 1 mW)],
    [Espelho plano pequeno com suporte vertical],
    [Transferidor de papel ou folha com ângulos marcados],
    [Recipiente transparente com água + 3 gotas de leite],
    [Garrafa PET com furo lateral pequeno + bacia coletora],
  ),
  [*Nunca* aponte o laser para os olhos de ninguém. Mantenha o feixe sempre abaixo da linha da cintura, direcionado a anteparos foscos e longe de superfícies metálicas que possam refletir aleatoriamente.],
  (
    [*Estação A (Reflexão):* posicione o espelho na linha central do transferidor. Incida o laser em 30°, 45° e 60° em relação à linha normal e anote o ângulo refletido.],
    [*Estação B (Refração):* encha o recipiente transparente com água e pingue poucas gotas de leite (para tornar o feixe visível). Aponte o laser inclinado do ar para a água e observe o desvio.],
    [*Estação C (Fibra óptica líquida):* encha a garrafa PET tampando o furo com o dedo. Alinhe o laser no lado oposto exatamente na direção do furo.],
    [Destampe o furo deixando a água cair na bacia em arco. Observe a luz "acompanhando" a curva do jato d'água!],
  ),
  tbl-reg((1.2fr, 1.1fr, 1.1fr, 1.5fr), ("Ângulo de incidência", "Ângulo refletido", "Desvio na água?", "Observação no jato d'água"), rows: 3, row-h: 17pt),
  (
    [O ângulo de reflexão foi igual ou diferente do ângulo de incidência? Como reduzir erros de leitura?],
    [Por que pingamos algumas gotas de leite na água para enxergar melhor o caminho do laser?],
    [Se a luz viaja em linha reta, como ela conseguiu fazer curva dentro do jato d'água?],
    [Onde usamos esse mesmo princípio de "guiar a luz" na internet e na medicina moderna?],
  ),
  [Na reflexão em espelho plano, o ângulo de incidência iguala o de reflexão ($theta_i = theta_r$). Na refração, a luz muda de velocidade e direção ao trocar de meio. No jato d'água ocorre *reflexão interna total*, base da *fibra óptica*.],
)

// =====================================================================
//  FOLHA 11 — EXP 10
// =====================================================================
#ficha-aluno(
  "EXP 10",
  "Carrinho Movido a Ratoeira ou Gravidade (Competição)",
  "7º–9º ano",
  "Intermediário",
  "Física",
  "Matemática (média e gráficos) • Arte (design do chassi)",
  [Quais ajustes de construção fazem um carrinho simples percorrer a maior distância possível?],
  (
    [Ratoeira simples *ou* pequena massa com haste/polia],
    [Palitos de picolé (chassi leve e rígido)],
    [Espetos de madeira (eixos) e canudos (mancais)],
    [4 tampinhas de garrafa ou CDs antigos (rodas)],
    [Barbante, fita adesiva, cola quente e trena],
  ),
  [Ao armar a alavanca da ratoeira, cuidado com os dedos e peça ajuda se a mola estiver muito forte. Realize os testes em corredor ou pátio livre, mantendo distância do ponto de partida.],
  (
    [Monte um chassi retangular ou triangular leve usando palitos de picolé. Cole pequenos pedaços de canudo na parte de baixo para servirem de suporte aos eixos (reduzindo o atrito).],
    [Fixe as rodas nos espetos de madeira garantindo que girem retas, sem raspar no chassi.],
    [Prenda a ratoeira sobre o chassi (ou a haste com o contrapeso gravitacional). Amarre o barbante na ponta da alavanca e prenda a outra extremidade no eixo motor traseiro.],
    [Arme o mecanismo enrolando o barbante firmemente no eixo. Posicione atrás da linha de largada e solte sem empurrar!],
    [Meça a distância percorrida com a trena em 3 lançamentos e calcule a média. Teste um ajuste (ex.: rodas maiores ou menos peso) e compare.],
  ),
  tbl-reg((1.0fr, 0.9fr, 0.9fr, 0.9fr, 1.0fr), ("Versão / ajuste", "Teste 1 (m)", "Teste 2 (m)", "Teste 3 (m)", "Média (m)"), rows: 3, row-h: 17pt),
  (
    [Onde está armazenada a energia *antes* do carrinho ser solto? Em que tipo de energia ela se transforma?],
    [Por que o carrinho para depois de alguns metros? Quais forças agem contra o movimento?],
    [Um carrinho mais pesado sempre anda mais longe? O que você observou nos testes?],
    [Qual detalhe de construção mais aumentou o desempenho do seu carrinho?],
  ),
  [A energia potencial (*elástica* na mola da ratoeira ou *gravitacional* no peso erguido) transforma-se em energia cinética ao desenrolar o fio no eixo. Reduzir o atrito nos mancais e alinhar as rodas aumenta o alcance.],
)

// =====================================================================
//  FOLHA 12 — EXP 11
// =====================================================================
#ficha-aluno(
  "EXP 11",
  "Eletroímã com Prego ou Motor Homopolar Simples",
  "8º–9º ano",
  "Intermediário",
  "Física",
  "Matemática (gráfico nº de voltas × clipes)",
  [O número de voltas de fio ao redor de um prego altera diretamente a força de um eletroímã?],
  (
    [1 pilha AA ou D (ou suporte com 2 pilhas AA)],
    [Fio de cobre esmaltado (cerca de 2 metros)],
    [1 prego grande de ferro e clipes metálicos pequenos],
    [Pedaço de lixa fina e fita isolante],
    [(Opcional) Ímã de neodímio para motor homopolar],
  ),
  [Desconecte o fio da pilha após alguns segundos de uso: o fio e a pilha podem aquecer rapidamente. Use fita ou pano para segurar as pontas se sentir calor.],
  (
    [Use a lixa fina para raspar o verniz isolante apenas nas duas pontas do fio de cobre (cerca de 2 cm em cada extremidade).],
    [Enrole *20 voltas* bem juntas do fio ao redor do prego, deixando as pontas livres para ligar aos polos da pilha.],
    [Conecte as pontas à pilha (com ajuda de fita ou segurando brevemente) e aproxime a ponta do prego dos clipes. Conte quantos clipes ele levanta de uma vez.],
    [Desconecte, adicione mais voltas até completar *40 voltas* e repita a contagem. Depois faça o mesmo com *60 voltas*.],
    [Desligue a pilha e aproxime o prego dos clipes novamente. Eles ainda grudam?],
  ),
  tbl-reg((1.1fr, 1.0fr, 1.0fr, 1.0fr, 1.0fr), ("Nº de voltas", "Teste 1", "Teste 2", "Teste 3", "Média de clipes"), rows: 3, row-h: 17pt),
  (
    [Quando você desligou a pilha, os clipes caíram imediatamente ou alguns continuaram presos? Por quê?],
    [Se dobrarmos o número de voltas (de 20 para 40), o número de clipes levantados também dobra?],
    [O que aconteceria se trocássemos o prego de ferro por um lápis de madeira?],
    [Em quais aparelhos ou indústrias usamos eletroímãs na vida real (campainha, guindaste, trem)?],
  ),
  [Toda corrente elétrica circulando em um fio gera um *campo magnético* ao seu redor. Ao enrolar o fio em um núcleo de ferro (solenoide), somam-se os campos das espiras, criando um ímã temporário controlável por eletricidade.],
)

// =====================================================================
//  FOLHA 13 — EXP 12
// =====================================================================
#ficha-aluno(
  "EXP 12",
  "Tensão Superficial e Barquinho a Detergente",
  "6º–7º ano",
  "Básico",
  "Física e Química",
  "Arte (design naval) • Matemática (distância)",
  [Como uma única gota de detergente consegue empurrar um barco de papel sem nenhum motor?],
  (
    [Folha de cartolina firme ou EVA fino],
    [Tesoura e régua],
    [Bacia ou bandeja rasa com água limpa],
    [Detergente líquido e conta-gotas (ou palito)],
    [Amostras extras: óleo de cozinha e álcool líquido],
  ),
  [Troque completamente a água da bacia entre os testes! Mesmo uma gotinha de detergente espalhada na superfície impede que o efeito se repita corretamente.],
  (
    [Desenhe e recorte um pequeno barco (cerca de 5 cm) em forma de ponta na frente e com um pequeno recorte em "V" (ou canal estreito) na parte traseira.],
    [Encha a bacia com água limpa e espere a superfície ficar totalmente parada.],
    [Coloque o barquinho com cuidado em uma extremidade da bacia.],
    [Pingue *uma única gota* de detergente dentro do recorte traseiro e observe imediatamente o movimento e a distância percorrida.],
    [Descarte a água, enxágue a bacia, coloque água limpa e repita o teste pingando *óleo* e depois *álcool* no mesmo ponto para comparar.],
  ),
  tbl-reg((1.4fr, 1.1fr, 1.1fr, 1.4fr), ("Líquido pingado", "O barco se moveu?", "Distância (cm)", "Velocidade / observação"), rows: 4, row-h: 15.5pt),
  (
    [O barco se mexeu na segunda tentativa sem trocar a água da bacia? Por quê?],
    [Qual líquido produziu o maior deslocamento: detergente, óleo ou álcool?],
    [O detergente "empurrou" o barco como um vento ou quebrou uma propriedade da água?],
    [Por que alguns insetos leves conseguem caminhar sobre a superfície de lagos sem afundar?],
  ),
  [As moléculas de água atraem-se fortemente na superfície, formando uma "película" elástica (*tensão superficial*). O detergente é um *surfactante*: quebra essa tensão atrás do barco, e a tensão maior à frente puxa o barco adiante.],
)

// =====================================================================
//  FOLHA 14 — EXP 13
// =====================================================================
#ficha-aluno(
  "EXP 13",
  "Pêndulo Simples e Cálculo da Aceleração Gravitacional (g)",
  "9º ano",
  "Avançado",
  "Física",
  "Matemática (fórmula algébrica, média e erro %)",
  [É possível medir a gravidade da Terra ($g approx 9,81 "m/s"^2$) usando apenas barbante, uma massa e um cronômetro?],
  (
    [Suporte firme (tripé, barra ou gancho fixo)],
    [Barbante fino que não estique],
    [2 massas diferentes (ex.: porca pequena e grande)],
    [Régua ou trena (precisão em cm)],
    [Cronômetro (ou aplicativo de celular)],
  ),
  [Prenda bem o suporte e o nó do barbante para evitar que a massa metálica escape ou bata em alguém durante a oscilação.],
  (
    [Monte o pêndulo medindo o comprimento $L$ do ponto de fixação até o *centro* da massa (teste primeiro com $L = 0,40 "m"$).],
    [Afaste a massa com ângulo pequeno (menor que 15°), solte sem empurrar e cronometre *10 oscilações completas* (ida e volta = 1 oscilação).],
    [Divida o tempo total por 10 para obter o período médio $T = t / 10$ (isso reduz muito o erro de reação humana!).],
    [Calcule a aceleração da gravidade usando a fórmula: $g = (4 pi^2 L) / T^2$ (use $pi approx 3,14$).],
    [Repita para $L = 0,60 "m"$ e $L = 0,80 "m"$. Depois, mantenha $L$ fixo e troque apenas a massa para comparar.],
  ),
  tbl-reg((0.9fr, 0.9fr, 0.9fr, 0.9fr, 1.0fr, 0.8fr), ("Massa", "$L$ (m)", "$t$ de 10 osc. (s)", "$T = t/10$ (s)", "$g$ calc. (m/s²)", "Erro (%)"), rows: 4, row-h: 15.5pt),
  (
    [O período $T$ mudou significativamente quando você trocou a massa leve pela massa pesada (com o mesmo $L$)?],
    [Por que cronometrar 10 oscilações é melhor do que cronometrar apenas 1?],
    [Quais fontes de erro (atrito no ar, medida da régua, ângulo) podem afastar seu valor de $9,81 "m/s"^2$?],
    [Se levássemos esse mesmo pêndulo para a Lua (gravidade menor), ele oscilaria mais rápido ou mais devagar?],
  ),
  [Para pequenas amplitudes, o período de um pêndulo simples é $T = 2 pi sqrt(L / g)$ — ele depende do comprimento $L$ e da gravidade local $g$, *não* da massa. Isolando $g$, obtemos $g = 4 pi^2 L / T^2$.],
)

// =====================================================================
//  FOLHA 15 — EXP 14
// =====================================================================
#ficha-aluno(
  "EXP 14",
  "Pressão Atmosférica (Lata Esmagada ou Garrafa PET)",
  "7º–8º ano",
  "Intermediário",
  "Física",
  "Geografia (sistemas de alta e baixa pressão)",
  [O ar invisível ao nosso redor exerce força suficiente para amassar uma garrafa ou uma lata de alumínio?],
  (
    [Versão segura: garrafa PET vazia com tampa],
    [Água bem morna e bacia com água fria/gelo],
    [Versão docente: lata de alumínio vazia + pinça],
    [Fonte de calor branda (apenas uso do professor)],
    [Toalha ou pano para enxugar a bancada],
  ),
  [*Atenção:* se o grupo optar pela lata aquecida, somente o professor pode manusear a fonte de calor e a pinça metálica. Na versão com garrafa PET, evite água fervente para não deformar o plástico nem causar queimaduras.],
  (
    [*Versão PET (alunos):* coloque cerca de 30 mL de água morna dentro da garrafa PET vazia, tampe e agite levemente por 10 segundos para aquecer o ar interno.],
    [Retire a tampa por 1 segundo e tampe novamente bem firme.],
    [Mergulhe a garrafa fechada na bacia com água fria/gelo (ou despeje água fria sobre ela) e observe o que acontece com as paredes.],
    [*Versão Lata (demonstração docente):* aquecer 15 mL de água na lata até sair vapor contínuo e virá-la rapidamente de boca para baixo na água gelada.],
  ),
  tbl-reg((1.4fr, 1.3fr, 1.3fr, 1.2fr), ("Etapa observada", "Temperatura interna", "Pressão interna (alta/baixa)", "Formato da garrafa/lata"), rows: 3, row-h: 17pt),
  (
    [Quem empurrou as paredes da garrafa/lata para dentro: o frio ou o ar que está do lado de fora?],
    [Por que precisamos fechar a garrafa antes de resfriá-la? O que aconteceria se ela ficasse aberta?],
    [Por que o vapor d'água ajuda tanto esse efeito a acontecer rapidamente na lata?],
    [Como a pressão atmosférica influencia os ventos e a previsão do tempo na Geografia?],
  ),
  [Ao esfriar rapidamente o ar quente e/ou condensar o vapor d'água, a *pressão interna* cai drasticamente. Como a *pressão atmosférica externa* continua alta, ela empurra e amassa as paredes do recipiente.],
)

// =====================================================================
//  FOLHA 16 — EXP 15
// =====================================================================
#ficha-aluno(
  "EXP 15",
  "Câmara Escura de Orifício (Óptica Geométrica)",
  "7º–8º ano",
  "Básico",
  "Física",
  "Matemática (semelhança de triângulos) • Arte (pinhole)",
  [Por que a imagem projetada dentro de uma caixa com apenas um furinho aparece de cabeça para baixo?],
  (
    [Caixa de sapato ou tubo de papelão vedado],
    [Papel vegetal (para o anteparo/tela)],
    [Quadrado de papel-alumínio e um alfinete],
    [Fita isolante escura e tesoura],
    [Lanterna de celular ou vela de LED (fonte segura)],
  ),
  [Prefira usar tela de celular, lanterna ou vela de LED como objeto luminoso em vez de vela com chama aberta. Cuidado ao usar alfinete e tesoura.],
  (
    [Vede bem todas as frestas internas da caixa com fita escura para impedir a entrada de luz indesejada (pode forrar com papel preto).],
    [Recorte uma abertura grande em uma face da caixa e cole o papel vegetal bem esticado (essa será a tela onde a imagem aparecerá).],
    [Na face oposta, faça um furo de 2 cm e cubra com papel-alumínio. Faça um *único furinho* minúsculo no centro com o alfinete.],
    [Em local com pouca luz, aponte o furinho para a fonte luminosa (ex.: seta ou letra iluminada na tela do celular) e olhe pelo papel vegetal.],
    [Afaste e aproxime a caixa do objeto em 3 distâncias diferentes, medindo o tamanho da imagem formada.],
  ),
  tbl-reg((1.2fr, 1.1fr, 1.1fr, 1.3fr), ("Distância objeto–furo", "Tamanho da imagem", "Orientação", "Nitidez (alta/baixa)"), rows: 3, row-h: 17pt),
  (
    [Por que a imagem fica invertida tanto de cima para baixo quanto da esquerda para a direita?],
    [O que acontece com o tamanho da imagem quando você afasta o objeto luminoso da caixa?],
    [O que aconteceria com a nitidez e o brilho se você aumentasse muito o tamanho do furinho?],
    [Que relação existe entre essa caixa e o funcionamento do olho humano (pupila e retina)?],
  ),
  [A luz se propaga em *linha reta* em meios homogêneos. Os raios do topo do objeto passam pelo orifício e atingem a parte de baixo do anteparo (e vice-versa), formando uma *imagem real e invertida* — princípio da fotografia *pinhole*.],
)

// =====================================================================
//  FOLHA 17 — EXP 16
// =====================================================================
#ficha-aluno(
  "EXP 16",
  "Modelo Tridimensional de Célula (Animal e Vegetal)",
  "6º ano",
  "Básico",
  "Biologia",
  "Arte (escultura e legenda) • Sustentabilidade",
  [Quais estruturas estão presentes tanto em células animais quanto vegetais, e quais são exclusivas da célula vegetal?],
  (
    [Base reciclável (caixa rasa, papelão ou bandeja)],
    [Materiais reutilizáveis: tampinhas, EVA, lã, espuma],
    [Massa de modelar caseira ou argila leve],
    [Palitos ou alfinetes para plaquinhas numeradas],
    [Cola, tesoura, tinta ou canetinhas],
  ),
  [Prefira materiais *não perecíveis* (evite gelatina ou alimentos frescos que podem derreter ou estragar durante a feira). Cuidado ao usar tesoura e cola quente.],
  (
    [Escolha se o grupo fará *dois modelos lado a lado* (animal e vegetal) — recomendado para comparação — ou uma maquete grande bem detalhada.],
    [Modele o formato externo (arredondado na animal; mais rígido/retangular na vegetal devido à parede celular).],
    [Construa e posicione as organelas principais: núcleo, mitocôndrias, retículo endoplasmático, complexo golgiense e ribossomos.],
    [Na célula vegetal, destaque com cores próprias as estruturas exclusivas: *parede celular*, *vacúolo central grande* e *cloroplastos*.],
    [Numere cada estrutura na maquete e crie uma legenda clara — ou um desafio de "ligar a organela à sua função" para os visitantes!],
  ),
  tbl-reg((1.4fr, 1.0fr, 1.0fr, 1.8fr), ("Organela / estrutura", "Animal?", "Vegetal?", "Função principal resumida"), rows: 7, row-h: 13.5pt),
  (
    [Por que as plantas precisam de parede celular e cloroplastos, mas os animais não?],
    [Se uma célula fosse comparada a uma pequena cidade, qual organela seria a "usina de energia" e qual seria a "prefeitura"?],
    [Por que usamos um modelo 3D se a célula real é microscópica? Quais são as limitações do seu modelo?],
    [Que material reciclado do seu modelo melhor representou a textura ou forma de cada organela?],
  ),
  [Todas as células eucariontes compartilham membrana plasmática, citoplasma e núcleo. As *células vegetais* possuem também parede celular (sustentação), grande vacúolo (armazenamento) e cloroplastos (fotossíntese).],
)

// =====================================================================
//  FOLHA 18 — EXP 17
// =====================================================================
#ficha-aluno(
  "EXP 17",
  "Efeito da Luz e do pH na Germinação de Sementes",
  "6º–7º ano",
  "Básico",
  "Biologia",
  "Matemática (tabela e gráfico) • Língua Portuguesa (diário)",
  [Sementes de feijão ou lentilha germinam melhor na luz ou no escuro, e com água neutra ou ácida?],
  (
    [4 copos transparentes identificados (A, B, C e D)],
    [Algodão e 20 sementes de feijão ou lentilha],
    [Água filtrada e vinagre (para simular chuva ácida)],
    [Caixa de papelão fechada (ambiente escuro)],
    [Régua e conta-gotas/colher para rega padrão],
  ),
  [*Inicie 10 a 14 dias antes da feira.* Não encharque o algodão (para evitar mofo excessivo); mantenha apenas úmido e lave as mãos após o manuseio.],
  (
    [Coloque a mesma quantidade de algodão no fundo dos 4 copos e distribua *5 sementes* em cada um.],
    [*Copo A (Controle):* luz ambiente + água filtrada. *Copo B:* dentro da caixa escura + água filtrada.],
    [*Copo C:* luz ambiente + água levemente ácida (ex.: 1 colher de vinagre em 100 mL de água). *Copo D (extra):* luz + água salgada fraca.],
    [Regue todos com a mesma quantidade de líquido a cada dois dias.],
    [Todos os dias (no mesmo horário), conte quantas sementes germinaram e meça a altura média das plantinhas com régua.],
    [Monte um gráfico de linhas para levar à feira junto com os próprios copos.],
  ),
  tbl-reg((0.6fr, 1.1fr, 1.1fr, 1.1fr, 1.1fr), ("Dia", "Copo A (luz)", "Copo B (escuro)", "Copo C (ácido)", "Copo D (sal)"), rows: 5, row-h: 14.5pt),
  (
    [A semente precisa de luz para *começar* a germinar ou só depois que as primeiras folhas aparecem?],
    [Qual diferença de cor e altura vocês observaram entre as plantas que cresceram na luz e no escuro?],
    [O que aconteceu com as sementes regadas com água ácida ou salgada? Como isso se liga à poluição do solo e da água?],
    [Por que colocamos 5 sementes em cada copo em vez de apenas 1?],
  ),
  [A germinação depende inicialmente de água, oxigênio e temperatura adequados. No escuro, ocorre *estiolamento* (caule longo e pálido em busca de luz); meios ácidos ou muito salinos prejudicam a absorção de água e o metabolismo celular.],
)

// =====================================================================
//  FOLHA 19 — EXP 18
// =====================================================================
#ficha-aluno(
  "EXP 18",
  "Cromatografia em Papel (Tintas e Pigmentos Foliares)",
  "6º–8º ano",
  "Básico",
  "Biologia e Química",
  "Arte (decomposição de cores e pigmentos naturais)",
  [Uma tinta preta de canetinha ou uma folha verde é feita de uma única cor ou de uma mistura de pigmentos?],
  (
    [Tiras de papel-filtro de café (cerca de 3 × 10 cm)],
    [Canetinhas hidrográficas (preta, verde, roxa, marrom)],
    [Folhas verdes e folhas avermelhadas maceradas],
    [Copos baixos, lápis (suporte) e fita adesiva],
    [Água filtrada (para tintas) e álcool etílico (para folhas)],
  ),
  [Mantenha o frasco de álcool tampado após colocar uma pequena quantidade no copo e longe de qualquer fonte de calor.],
  (
    [A cerca de 2 cm da base de cada tira de papel, faça uma marca forte com a canetinha (ou uma gota concentrada do sumo da folha macerada com álcool).],
    [Prenda a outra ponta da tira em um lápis apoiado sobre a boca do copo.],
    [Adicione cerca de 1 cm de solvente no copo (*água* para canetinhas; *álcool* para folhas). A mancha de tinta *não pode* ficar mergulhada no líquido!],
    [Observe o líquido subir por capilaridade arrastando os diferentes pigmentos.],
    [Quando o líquido chegar perto do topo, retire a tira, deixe secar e compare os padrões de cor obtidos.],
  ),
  tbl-reg((1.4fr, 0.9fr, 1.8fr, 0.9fr), ("Amostra testada", "Solvente", "Cores reveladas (de baixo p/ cima)", "Nº de cores"), rows: 4, row-h: 16pt),
  (
    [Qual cor subiu mais rápido no papel e qual ficou mais perto da base? Por quê?],
    [Uma canetinha preta de uma marca diferente revelou exatamente as mesmas cores?],
    [Quais pigmentos além do verde (clorofila) apareceram no teste com folhas naturais?],
    [Por que o experimento falharia se a mancha ficasse diretamente submersa no líquido?],
  ),
  [A *cromatografia* separa misturas conforme a afinidade entre o papel (*fase estacionária*) e o solvente (*fase móvel*). Nas folhas, revela *clorofilas* (verdes) e *carotenoides/xantofilas* (amarelos e alaranjados).],
)

// =====================================================================
//  FOLHA 20 — EXP 19
// =====================================================================
#ficha-aluno(
  "EXP 19",
  "Respiração Celular / Fermentação com Leveduras",
  "7º–8º ano",
  "Intermediário",
  "Biologia",
  "Matemática (circunferência × tempo e gráfico)",
  [Qual tipo de alimento faz as leveduras (fermento biológico) produzirem mais gás em menos tempo?],
  (
    [4 garrafas PET pequenas iguais],
    [Água morna (mesma temperatura em todas)],
    [Fermento biológico seco (4 doses iguais)],
    [Açúcar comum, adoçante e farinha (ou sal)],
    [4 balões de festa, barbante e régua],
  ),
  [Verifique se nenhum integrante ou visitante tem alergia ao látex dos balões ou ao fermento. Não use água fervente, pois ela mata as leveduras.],
  (
    [Identifique as 4 garrafas: *A* (controle — sem alimento), *B* (açúcar), *C* (adoçante) e *D* (farinha ou sal).],
    [Adicione a mesma quantidade de água morna (ex.: 100 mL) e 1 colher de chá de fermento em cada garrafa.],
    [Acrescente 1 colher de sopa do substrato correspondente em B, C e D (nada em A) e misture suavemente.],
    [Encaixe um balão vazio (estique antes!) na boca de cada garrafa e acione o cronômetro.],
    [A cada 5 minutos (durante 25 min), envolva o balão com o barbante e meça o comprimento na régua para acompanhar o volume de gás produzido.],
  ),
  tbl-reg((0.7fr, 1.0fr, 1.0fr, 1.0fr, 1.0fr), ("Tempo", "A: controle (cm)", "B: açúcar (cm)", "C: adoçante (cm)", "D: farinha/sal (cm)"), rows: 5, row-h: 14.5pt),
  (
    [Qual balão cresceu mais? Por que o adoçante teve um resultado diferente do açúcar comum?],
    [Por que a garrafa *A* (sem açúcar) serve como controle indispensável?],
    [O que aconteceria se usássemos água muito fria ou água fervente em vez de água morna?],
    [Como esse mesmo processo biológico faz a massa de pão crescer na padaria?],
  ),
  [As leveduras são fungos unicelulares que fazem *fermentação alcoólica*: quebram açúcares simples para obter energia e liberam gás carbônico ($"CO"_2$), que infla o balão e faz o pão crescer.],
)

// =====================================================================
//  FOLHA 21 — EXP 20
// =====================================================================
#ficha-aluno(
  "EXP 20",
  "Fotossíntese com Discos de Folha de Espinafre",
  "7º–9º ano",
  "Intermediário",
  "Biologia",
  "Química (CO₂ via bicarbonato) • Matemática (taxa/min)",
  [Como podemos "enxergar" a fotossíntese acontecendo ao vivo por meio da liberação de gás oxigênio?],
  (
    [Folhas frescas de espinafre (ou folha verde escura)],
    [Furador de papel comum],
    [Seringa de 10 mL (sem agulha!)],
    [Água, bicarbonato de sódio e 1 gota de detergente],
    [2 copos transparentes, luminária de mesa e cronômetro],
  ),
  [Cuidado com o aquecimento da luminária após vários minutos ligada (prefira lâmpada LED forte, que esquenta menos). Não deixe ninguém olhar diretamente para a lâmpada.],
  (
    [Use o furador de papel para cortar de *10 a 20 rodelas* uniformes da folha (evite as nervuras grossas).],
    [Prepare a solução de trabalho: 200 mL de água + 1/2 colher de chá de bicarbonato + *1 única gota* de detergente (quebra a tensão da folha).],
    [Coloque os discos dentro da seringa sem agulha, aspire um pouco da solução, retire o ar e tampe a ponta com o dedo. Puxe o êmbolo levemente para criar vácuo e liberar o ar interno das folhas — repita até *todos os discos afundarem*.],
    [Divida os discos afundados em 2 copos com solução de bicarbonato: *Copo 1* sob a luz da luminária e *Copo 2* coberto no escuro (controle).],
    [Acione o cronômetro e conte quantos discos voltam a *flutuar* a cada minuto em cada copo.],
  ),
  tbl-reg((0.7fr, 1.3fr, 1.3fr, 1.5fr), ("Minuto", "Copo 1 — com luz (discos)", "Copo 2 — escuro (discos)", "Bolhas visíveis?"), rows: 6, row-h: 13.5pt),
  (
    [Por que foi necessário retirar o ar interno dos discos com a seringa antes de ligar a luminária?],
    [Qual é o papel do bicarbonato de sódio dissolvido na água?],
    [Por que os discos começaram a subir justamente no copo iluminado e não no escuro?],
    [Se desligarmos a luz depois que todos subirem, o que pode acontecer com os discos após algum tempo?],
  ),
  [Sob luz e com $"CO"_2$ disponível (do bicarbonato), os cloroplastos realizam *fotossíntese* e liberam microbolhas de oxigênio ($"O"_2$) dentro do tecido da folha. Isso reduz a densidade aparente dos discos e os faz flutuar.],
)

// =====================================================================
//  FOLHA 22 — EXP 21
// =====================================================================
#ficha-aluno(
  "EXP 21",
  "Extração de DNA de Morango",
  "8º–9º ano",
  "Intermediário",
  "Biologia e Química",
  "História (estrutura do DNA) • Química (lise celular)",
  [É possível tornar visível a olho nu o material genético guardado dentro das células de uma fruta?],
  (
    [2 a 3 morangos maduros (ou meia banana madura)],
    [Saco plástico com fecho resistente],
    [Água, sal de cozinha e detergente líquido claro],
    [Filtro de café (ou peneira fina) e copo estreito],
    [Álcool etílico *bem gelado* e palito de madeira],
  ),
  [Não beba nem prove a mistura. Mantenha o álcool gelado dentro de uma pequena caixa térmica até o momento de uso e afastado de qualquer fonte de calor.],
  (
    [Retire as folhinhas dos morangos, coloque-os no saco plástico e amasse suavemente por 2 minutos até virar um purê uniforme.],
    [Prepare a *solução de lise* em um copo: 50 mL de água + 1 colher de chá de detergente + 1/2 colher de chá de sal.],
    [Adicione a solução de lise ao purê no saco, retire o excesso de ar, feche e misture devagar por 2 minutos (evite fazer espuma demais).],
    [Filtre a mistura com o filtro de café para dentro de um copo estreito transparente.],
    [Incline o copo e despeje lentamente o *álcool bem gelado* pela parede, formando uma camada separada por cima do líquido vermelho.],
    [Aguarde 2 minutos e observe os filamentos esbranquiçados que surgem na divisa das camadas. Pesque delicadamente com um palito!],
  ),
  tbl-reg((1.4fr, 1.3fr, 1.9fr), ("Etapa realizada", "O que foi observado?", "Por que essa etapa é necessária?"), rows: 4, row-h: 16pt),
  (
    [Qual é a função de cada ingrediente: *amassar a fruta*, *detergente*, *sal* e *álcool gelado*?],
    [Por que o morango é uma fruta especialmente boa para esse experimento (dica: número de cromossomos)?],
    [Aquilo que pescamos com o palito é uma única molécula de DNA ou milhões de fitas agrupadas?],
    [O DNA extraído de uma célula vegetal é diferente em formato químico do DNA humano?],
  ),
  [O *detergente* dissolve as membranas lipídicas (celular e nuclear); o *sal* ajuda as fitas de DNA a se aproximarem e se agruparem; e o *álcool gelado* precipita o DNA, que não se dissolve bem nele, tornando-o visível.],
)

// =====================================================================
//  FOLHA 23 — EXP 22
// =====================================================================
#ficha-aluno(
  "EXP 22",
  "Filtro de Água Caseiro (Saneamento e Meio Ambiente)",
  "6º–7º ano",
  "Básico",
  "Ciências da Terra e Engenharia",
  "Geografia (água potável e saneamento) • Biologia",
  [Camadas de algodão, areia, cascalho e carvão ativado bastam para tornar a água barrenta própria para beber?],
  (
    [Garrafa PET de 2 L cortada ao meio (funil)],
    [Algodão e carvão ativado granulado (de aquário)],
    [Areia fina lavada e areia grossa],
    [Cascalho ou pedrinhas pequenas lavadas],
    [Água barrenta (água + terra) e 2 copos transparentes],
  ),
  [*Atenção:* mesmo que a água saia cristalina no final, *ninguém deve bebê-la!* A filtração física não elimina vírus nem bactérias invisíveis a olho nu.],
  (
    [Inverta a metade superior da garrafa PET (sem a tampa, apoiada na metade inferior que servirá de coletor).],
    [Monte as camadas bem compactas, *de baixo para cima* (do gargalo para a boca larga): algodão → areia fina → carvão ativado → areia grossa → cascalho.],
    [Passe um pouco de água limpa primeiro apenas para lavar o excesso de pó do carvão e da areia.],
    [Despeje a água barrenta lentamente no topo e observe o líquido que goteja na base.],
    [Compare o copo de água *antes* e o copo *depois* da filtração (cor, turbidez, cheiro e presença de partículas).],
  ),
  tbl-reg((1.4fr, 1.0fr, 1.0fr, 1.4fr), ("Aspecto analisado", "Antes de filtrar", "Depois de filtrar", "Melhorou? Como?"), rows: 4, row-h: 15.5pt),
  (
    [Por que colocamos as pedras maiores em cima e a areia fina e o algodão embaixo (e não o contrário)?],
    [Qual é o papel específico do carvão ativado dentro do filtro?],
    [Por que a água filtrada ainda *não* é potável? Que etapa falta (como numa estação de tratamento — ETA)?],
    [Quais doenças podem ser evitadas quando uma comunidade tem acesso à água tratada e saneamento?],
  ),
  [O filtro caseiro simula a *filtração física* e a *adsorção* (retenção de cheiros e corantes pelo carvão ativado) de uma Estação de Tratamento de Água. Para potabilidade, ainda são obrigatórias etapas de *desinfecção* (cloração ou fervura).],
)

// =====================================================================
//  FOLHA 24 — EXP 23
// =====================================================================
#ficha-aluno(
  "EXP 23",
  "Ponte de Macarrão ou Palitos de Picolé (Engenharia)",
  "7º–9º ano",
  "Intermediário",
  "Engenharia e Física",
  "Matemática (triângulos e eficiência estrutural)",
  [Por que pontes reais usam estruturas em forma de triângulos (treliças) em vez de apenas quadrados?],
  (
    [Palitos de picolé *ou* macarrão espaguete grosso],
    [Cola branca ou cola quente e barbante],
    [Balança de cozinha (para pesar a ponte)],
    [2 mesas afastadas (ex.: vão livre de 40 cm)],
    [Balde leve e pesos medidos (garrafas com água)],
  ),
  [Use óculos de proteção e mantenha os pés afastados de baixo do balde durante o teste de ruptura. Tenha cuidado com a cola quente na montagem.],
  (
    [Defina as regras iguais para todos os grupos: *vão livre fixo* (ex.: 40 cm) e *limite de material* (ex.: até 100 palitos).],
    [Desenhe o projeto no papel primeiro, escolhendo o formato das laterais (retângulos ou treliças triangulares).],
    [Construa as duas laterais, a pista e as travas superiores, deixando secar completamente antes do dia da feira.],
    [Pese a ponte pronta em gramas (ou kg) e anote o valor.],
    [Na feira, apoie a ponte entre as duas mesas, pendure o balde vazio no centro e adicione pesos gradualmente até a deformação ou ruptura. Calcule a *eficiência* = carga máxima / massa da ponte.],
  ),
  tbl-reg((1.2fr, 0.9fr, 1.0fr, 1.0fr, 1.1fr), ("Tipo de estrutura", "Massa da ponte", "Carga máx. (g)", "Eficiência (C/M)", "Onde cedeu primeiro?"), rows: 3, row-h: 17pt),
  (
    [Em qual ponto da ponte ocorreu a primeira rachadura ou entortamento? Por que justamente ali?],
    [O que acontece se você apertar diagonalmente um quadrado feito de 4 palitos comparado a um triângulo de 3 palitos?],
    [A ponte mais pesada foi necessariamente a mais eficiente (maior razão carga/massa)?],
    [Como os engenheiros escolhem onde economizar material sem perder segurança?],
  ),
  [O *triângulo* é a única forma poligonal indeformável sem dobrar os lados: ele distribui forças de *tração* (puxar) e *compressão* (empurrar) por toda a treliça, garantindo alta resistência com pouco peso.],
)

// =====================================================================
//  FOLHA 25 — EXP 24
// =====================================================================
#ficha-aluno(
  "EXP 24",
  "Estação Meteorológica de Baixo Custo",
  "6º–8º ano",
  "Intermediário",
  "Ciências da Terra e Física",
  "Geografia (clima e tempo) • Matemática (séries e gráficos)",
  [Como construir instrumentos simples para medir temperatura, variação de pressão e vento na escola?],
  (
    [*Termômetro:* garrafa pequena, água, álcool, corante, canudo transparente e massinha],
    [*Barômetro:* pote de vidro, balão cortado, elástico, palito de dente e cartolina],
    [*Anemômetro:* 4 copinhos descartáveis, 2 varetas/canudos, lápis com borracha e alfinete],
    [Relógio/cronômetro para contar rotações por minuto],
  ),
  [Manuseie o álcool do termômetro sob supervisão docente. Não deixe o termômetro exposto ao sol forte por muito tempo para evitar transbordamento do líquido pelo canudo.],
  (
    [*Termômetro de álcool:* misture partes iguais de água e álcool colorido na garrafa (até a metade). Coloque o canudo sem encostar no fundo e vede a boca completamente com massinha. Marque o nível em água fria, ambiente e morna.],
    [*Barômetro:* estique o pedaço de balão bem firme sobre a boca do pote vazio e prenda com elástico. Cole o palito sobre o balão apontando para uma escala de papel (sobe/desce).],
    [*Anemômetro:* cruze as duas varetas em "X", prenda um copinho na ponta de cada braço (todos virados na mesma direção circular) e fixe o centro na borracha do lápis com o alfinete. Conte rotações por minuto (RPM).],
    [Registre os valores dos 3 instrumentos *por 5 a 7 dias* antes da feira e monte um gráfico para comparar com a previsão oficial do tempo.],
  ),
  tbl-reg((0.8fr, 1.0fr, 1.1fr, 1.0fr, 1.2fr), ("Dia / hora", "Termômetro (nível)", "Barômetro (sobe/desce)", "Vento (RPM)", "Tempo (sol/chuva/nubl.)"), rows: 5, row-h: 14.5pt),
  (
    [Por que o líquido colorido sobe no canudo do termômetro quando colocamos a garrafa perto da mão ou em água morna?],
    [Se o ar lá fora ficar mais pesado (alta pressão), o balão do barômetro afunda ou estufa? Para que lado aponta o palito?],
    [Em qual dia/horário o anemômetro girou mais rápido? O vento estava associado a mudança de tempo?],
    [Qual é a diferença entre *tempo atmosférico* (medido hoje) e *clima* (média de muitos anos)?],
  ),
  [O termômetro usa a *dilatação térmica* do álcool; o barômetro responde à diferença entre a pressão interna e a *pressão atmosférica* externa; e o anemômetro mede a *velocidade relativa do vento* em rotações por minuto.],
)
