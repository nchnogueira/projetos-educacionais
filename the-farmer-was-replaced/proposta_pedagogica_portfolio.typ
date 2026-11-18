// =====================================================================
//  PROPOSTA PEDAGÓGICA E FUNDAMENTAÇÃO ACADÊMICA (PADRÃO ABNT)
//  Finalidade: Portfólio Docente — Desenho Instrucional e Prática Pedagógica Autoral
//  Autor: Prof. Nícolas Chenquel Nogueira (Ciências da Natureza e Pensamento Computacional)
//  Normas: ABNT NBR 6022, NBR 14724, NBR 10520, NBR 6023 e NBR 6024
// =====================================================================

#set document(
  title: "Educação para a Liberdade e Pensamento Computacional no Ensino Fundamental: Proposta de Oficina Colaborativa de Programação com o Jogo The Farmer Was Replaced",
  author: ("Nícolas Chenquel Nogueira",),
)

#set page(
  paper: "a4",
  margin: (top: 3cm, left: 3cm, bottom: 2.2cm, right: 2cm),
  header: context {
    let pg = here().page()
    if pg > 1 {
      set text(font: "Times New Roman", size: 9.5pt)
      grid(
        columns: (1fr, auto),
        align(left)[#emph[Portfólio Docente • Projeto Pedagógico Interdisciplinar e Computação]],
        align(right)[#pg],
      )
      v(-4pt)
      line(length: 100%, stroke: 0.4pt + luma(140))
    }
  },
  footer: context {
    let pg = here().page()
    if pg > 1 {
      set text(font: "Times New Roman", size: 8.5pt, fill: luma(80))
      line(length: 100%, stroke: 0.4pt + luma(140))
      v(-2pt)
      grid(
        columns: (1fr, auto),
        align(left)[Prof. Nícolas Chenquel Nogueira • Ciências da Natureza e Educação Tecnológica],
        align(right)[#emph[Oficina Pedagógica • The Farmer Was Replaced]],
      )
    }
  },
)

#set text(
  font: "Times New Roman",
  size: 12pt,
  lang: "pt",
  region: "br",
)

#set par(
  justify: true,
  leading: 0.88em,
  spacing: 1.02em,
  first-line-indent: (amount: 1.25cm, all: true),
)

// Numeração progressiva de seções (ABNT NBR 6024)
#set heading(numbering: "1.1")
#show heading: set text(hyphenate: false)

#show heading.where(level: 1): it => {
  v(1.1em)
  block(
    below: 0.85em,
    sticky: true,
    text(font: "Times New Roman", size: 12pt, weight: "bold")[
      #if it.numbering != none [#counter(heading).display() #h(6pt)]
      #upper(it.body)
    ],
  )
}

#show heading.where(level: 2): it => {
  v(0.85em)
  block(
    below: 0.65em,
    sticky: true,
    text(font: "Times New Roman", size: 12pt, weight: "bold")[
      #if it.numbering != none [#counter(heading).display() #h(6pt)]
      #it.body
    ],
  )
}

#show heading.where(level: 3): it => {
  v(0.7em)
  block(
    below: 0.5em,
    sticky: true,
    text(font: "Times New Roman", size: 12pt, weight: "bold", style: "italic")[
      #if it.numbering != none [#counter(heading).display() #h(6pt)]
      #it.body
    ],
  )
}

#show raw.where(block: false): set text(font: ("IBM Plex Mono", "Courier New"), size: 0.88em)
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: image): set figure.caption(position: top)
#show figure.caption: set text(font: "Times New Roman", size: 10pt)

// Função para Citação Direta Longa (> 3 linhas) conforme ABNT NBR 10520
#let citacao-longa(body) = {
  block(breakable: false, width: 100%, above: 0.45em, below: 0.45em)[
    #pad(left: 4cm)[
      #set text(font: "Times New Roman", size: 10pt)
      #set par(justify: true, leading: 0.55em, spacing: 0.65em, first-line-indent: 0cm)
      #body
    ]
  ]
}

// =====================================================================
//  CABEÇALHO INSTITUCIONAL E TÍTULO DO PROJETO (NBR 6022)
// =====================================================================

#block(width: 100%, below: 1.3em)[
  #set par(first-line-indent: 0cm, leading: 0.6em)
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    align: (left + bottom, right + bottom),
    [
      #text(font: "Times New Roman", size: 10pt, weight: "bold", tracking: 0.8pt)[PORTFÓLIO DOCENTE • PROPOSTA PEDAGÓGICA]\
      #v(2pt)
      #text(font: "Times New Roman", size: 9pt, style: "italic", fill: luma(90))[Ensino Fundamental (Anos Finais) • Ciências da Natureza e Pensamento Computacional]
    ],
    [
      #text(font: "Times New Roman", size: 9pt, weight: "bold", fill: luma(80))[PROJETO AUTORAL]
    ],
  )
  #v(5pt)
  #line(length: 100%, stroke: 0.8pt + black)
]

#align(center)[
  #set par(first-line-indent: 0cm, leading: 0.7em)
  #text(size: 13.5pt, weight: "bold")[
    EDUCAÇÃO PARA A LIBERDADE E PENSAMENTO COMPUTACIONAL NO ENSINO FUNDAMENTAL: PROPOSTA DE OFICINA COLABORATIVA DE PROGRAMAÇÃO COM O JOGO _THE FARMER WAS REPLACED_
  ]
  #v(0.8em)
  #text(size: 11pt, weight: "bold")[Prof. Nícolas Chenquel Nogueira]\
  #text(size: 10pt, style: "italic")[Docente de Ciências da Natureza e Pesquisador em Educação Tecnológica]
]

#v(0.8em)

// Resumo em espaço simples conforme ABNT NBR 6028
#block(
  width: 100%,
  stroke: (top: 0.5pt + luma(120), bottom: 0.5pt + luma(120)),
  inset: (y: 10pt),
  below: 1.2em,
)[
  #set text(size: 10pt)
  #set par(justify: true, leading: 0.55em, spacing: 0.6em, first-line-indent: 0cm)
  *RESUMO:* Este documento apresenta o desenho metodológico, a fundamentação teórica e a viabilidade operacional de uma oficina colaborativa de introdução à programação textual para o Ensino Fundamental (Anos Finais), concebida para períodos pós-avaliação, semanas temáticas ou módulos eletivos. A proposta utiliza a versão móvel (Android e iOS) do jogo _The Farmer Was Replaced_, na qual botões manuais são substituídos por um drone agrícola programado em sintaxe didática de Python. Ancorada na convergência entre a pedagogia crítica de Paulo Freire e o construcionismo de Seymour Papert, discutidos por Paulo Blikstein, José Armando Valente, Maria Candida Moraes, André Raabe e Jeannette Wing, a oficina desloca o estudante da condição de consumidor passivo de aplicativos para a de autor de algoritmos por meio do ciclo de descrição, execução, reflexão e depuração. Organizada em quatro tempos de aula sob dinâmica de programação em pares (_Pair Programming_), a sequência didática conduz as duplas por cinco culturas interdependentes no *Caderno de Conquistas do Aluno* (Grama, Arbusto, Cenoura, Árvore e Abóbora), articulando lógica de programação e restrições agronômicas, além de prever o Girassol e desafios avançados no *Gabarito Docente* como extensão para equipes mais rápidas. Demonstra-se o alinhamento às Competências Gerais 2 e 5 e à habilidade `EF07CI06` da BNCC, bem como ao eixo Pensamento Computacional da Resolução CNE/CEB nº 1/2022 (`EF06CO01–04`, `EF06CO07`, `EF07CO01`, `EF07CO03–06`, `EF08CO05`, `EF09CO03–04`). Por fim, detalha-se a exequibilidade logística baseada em estratégia responsável de BYOD (_Bring Your Own Device_), cidadania digital e orçamento enxuto para insígnias adesivas e confraternização final.

  #v(4pt)
  *Palavras-chave:* Pensamento Computacional. Construcionismo. Programação em Pares. Base Nacional Comum Curricular. Ciências da Natureza.
]

// =====================================================================
//  SEÇÃO 1: INTRODUÇÃO E JUSTIFICATIVA PEDAGÓGICA
// =====================================================================

= Introdução e Justificativa Pedagógica

Os períodos posteriores às avaliações bimestrais e as semanas temáticas costumam abrir lacunas de ociosidade no calendário do Ensino Fundamental. Esta proposta ocupa essa janela com uma oficina colaborativa de introdução à programação textual baseada na versão para dispositivos móveis (Android e iOS) do jogo _The Farmer Was Replaced_.

A escolha do ambiente responde a uma contradição cotidiana nas escolas. Embora os adolescentes convivam com telefones celulares por horas diárias, seu contato limita-se quase sempre ao consumo passivo de interfaces fechadas. Como observa Blikstein (2016, p. 841), o uso escolar convencional das tecnologias reproduz um currículo oculto que forma consumidores de software, que se adaptam às máquinas e as aceitam como caixas-pretas. Em sentido oposto, uma perspectiva papertiana-freireana trata o computador como matéria-prima de construção e expressão pessoal.

_The Farmer Was Replaced_ inverte essa lógica logo na tela inicial. Não há controles direcionais para caminhar ou colher: o único operador da fazenda é um drone autônomo controlado exclusivamente por código escrito em uma variante didática de Python. Na versão móvel (Figura 1), o editor de texto e o campo agrícola dividem a mesma tela vertical, apoiados por um teclado virtual próprio para símbolos de programação e por uma árvore de desbloqueios que acompanha o progresso do aluno.

#figure(
  kind: image,
  supplement: [Figura],
  caption: [Interface móvel de _The Farmer Was Replaced_ (Android/iOS): (a) código Python e drone na fazenda; (b) teclado dedicado à sintaxe; (c) árvore de tecnologias e culturas.],
  block(width: 100%, above: 0.4em, below: 0.3em)[
    #set par(first-line-indent: 0cm, leading: 0.45em)
    #set text(font: "Times New Roman", size: 9pt)
    #grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 8pt,
      align: center + top,
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/mobile_cultive_colha.png",
          height: 5.5cm,
        ))
        #v(2pt)
        *(a)* Código e fazenda
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/mobile_teclado_programar.png",
          height: 5.5cm,
        ))
        #v(2pt)
        *(b)* Teclado de programação
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/mobile_arvore_tecnologias.png",
          height: 5.5cm,
        ))
        #v(2pt)
        *(c)* Árvore de tecnologias
      ],
    )
    #v(3pt)
    #align(left)[
      #text(size: 9pt)[Fonte: Capturas oficiais da versão móvel na Google Play Store (THE FARMER WAS REPLACED, 2026).]
    ]
  ],
)

Ao transformar o celular do próprio estudante em laboratório de algoritmos, a oficina retoma a tradição da informática educativa brasileira voltada a experiências concretas na escola (MORAES, 1997, p. 20–21) e coloca a máquina na posição de objeto a ser ensinado pelo aluno (VALENTE, 1999, p. 2). O objetivo geral da intervenção é oferecer aos estudantes dos Anos Finais, em quatro tempos de aula e sem exigir laboratório de informática, uma iniciação prática e cooperativa ao pensamento computacional, articulando programação textual e relações ecológicas e produtivas das Ciências da Natureza.

// =====================================================================
//  SEÇÃO 2: FUNDAMENTAÇÃO TEÓRICA
// =====================================================================

= Fundamentação Teórica

A oficina apoia-se em três eixos teóricos complementares que articulam autonomia crítica, construção de artefatos digitais e raciocínio computacional.

== Pedagogia Crítica, Construcionismo e Esforço Intelectual

Em oposição a práticas instrucionais de "efeitos domesticadores" (GERHARDT, 2000, p. 155 _apud_ BLIKSTEIN, 2016, p. 840), a proposta aproxima a pedagogia emancipatória de Paulo Freire do construcionismo de Seymour Papert. Na leitura de Blikstein (2016, p. 840, 842), a linguagem verbal e o projeto de dispositivos tecnológicos operam em conjunto para ler e transformar o mundo, permitindo que a tecnologia atue como ferramenta expressiva ligada aos interesses do aluno. Essa concepção retoma o "modelo construcionista contextualizado" consolidado no Brasil desde os anos 1980 (MORAES, 1997, p. 20–21) e dialoga com o propósito de formar cidadãos aptos a produzir tecnologia e "pensar além 'do que é', pensar em 'o que poderia ser'" (RAABE; COUTO; BLIKSTEIN, 2020, p. 10).

Quando escreve um programa para automatizar o cultivo no jogo, o estudante concretiza o princípio central descrito por Papert (1993, p. 142 _apud_ BLIKSTEIN, 2016, p. 840):

#citacao-longa[
  A construção que tem lugar "na cabeça" muitas vezes acontece mais felizmente quando é apoiada por uma construção pública, "no mundo" — um castelo de areia ou um bolo, uma casa de Lego [...], um programa de computador, um poema ou uma teoria sobre o universo. Parte do que eu quero dizer com "no mundo" é que o produto pode ser mostrado, discutido, examinado, testado e admirado. (PAPERT, 1993, p. 142, tradução minha _apud_ BLIKSTEIN, 2016, p. 840).
]

Essa construção pública evita reduzir uma atividade pós-prova a passatempo vazio. Conforme resgata Blikstein (2016, p. 846, 853), Paulo Freire defendia que estudar exige esforço, mas pode ser agradável, criticando tanto o entretenimento sem exigência cognitiva quanto o "conhecimento inerte" desconectado da ação real. No jogo, coordenadas cartesianas, restos de divisão e cadeias de insumos deixam de ser fórmulas abstratas e passam a resolver problemas imediatos do tabuleiro.

== Espiral de Aprendizagem e Ciclo de Depuração

Para Valente (1999, p. 2; 2016, p. 866–867), o uso escolar dos computadores empobreceu quando a programação deu lugar exclusivo a pacotes de escritório, reduzindo máquinas versáteis a instrumentos de edição de texto e acesso à informação. Diante do dilema formulado por Rushkoff (2011 _apud_ VALENTE, 2016, p. 867), "que programemos ou sejamos programados", devolver a escrita de código ao estudante restaura o papel do computador como "uma máquina para ser ensinada" (VALENTE, 1999, p. 2).

O drone agrícola de _The Farmer Was Replaced_ cumpre função análoga à da tartaruga da linguagem Logo: ajuda o aluno a "pensar com" a máquina e "pensar sobre" o próprio pensar (PAPERT, 1980 _apud_ VALENTE, 2016, p. 869). Esse processo ocorre em uma *espiral de aprendizagem* movida pelo ciclo `descrição–execução–reflexão–depuração` (VALENTE, 2016, p. 871–872). Ao escrever um comando, observar o drone executá-lo e constatar que o resultado diverge da intenção, como ocorre quando o comando `till()` desfaz a terra já arada dentro de um laço contínuo, o aluno extrai informação do próprio erro, ajusta a hipótese e refina o algoritmo. Esse percurso cultiva persistência, tolerância à ambiguidade e confiança diante de problemas abertos (ISTE/CSTA, 2011, p. 7 _apud_ VALENTE, 2016, p. 870).

== Abstração e Decomposição no Pensamento Computacional

Sob a perspectiva da Ciência da Computação, Wing (2006, p. 33) define o pensamento computacional como uma capacidade analítica universal comparável à leitura, à escrita e à aritmética, centrada na *abstração* e na *decomposição* de problemas complexos para torná-los tratáveis. A autora ressalta que pensar computacionalmente significa "conceitualizar, não programar" rotinas mecânicas, preservando a imaginação humana como motor da resolução de problemas (WING, 2006, p. 35).

Na oficina, esse princípio aparece sempre que as duplas precisam organizar o plantio de árvores sem vizinhança direta ou separar o plantio e a colheita de abóboras em matrizes $N times N$: antes de digitar sintaxe, os estudantes escolhem uma representação matemática e dividem a tarefa em subproblemas controláveis.

// =====================================================================
//  SEÇÃO 3: ALINHAMENTO NORMATIVO À BNCC E AO COMPLEMENTO DE COMPUTAÇÃO
// =====================================================================

= Alinhamento Normativo: BNCC e Complemento de Computação

A oficina atende diretamente às diretrizes da Base Nacional Comum Curricular (BRASIL, 2018) e ao Complemento de Computação instituído pelo Parecer CNE/CEB nº 2/2022 e pela Resolução CNE/CEB nº 1/2022 (BRASIL, 2022a, 2022b).

No plano das *Competências Gerais da Educação Básica*, mobiliza a *Competência Geral 2* (curiosidade intelectual, investigação, formulação de hipóteses e criação de soluções tecnológicas) e a *Competência Geral 5* (compreender, utilizar e criar tecnologias digitais de forma crítica, reflexiva e ética, exercendo protagonismo e autoria) (BRASIL, 2018, p. 9, 14). Na área de *Ciências da Natureza*, responde ao compromisso com o letramento científico e às Competências Específicas 3 e 6, que preveem o uso e o desenvolvimento de simulações e ferramentas digitais para investigar fenômenos e resolver problemas (BRASIL, 2018, p. 321, 323–324). Além disso, a própria narrativa do jogo concretiza a habilidade `EF07CI06` (7º ano), voltada a discutir e avaliar transformações econômicas, culturais e sociais decorrentes da automação e da informatização (BRASIL, 2018, p. 346).

A Tabela 1 relaciona a progressão da oficina às habilidades do eixo Pensamento Computacional da Resolução CNE/CEB nº 1/2022 para os Anos Finais.

#figure(
  caption: [Articulação entre as etapas da oficina e as habilidades da BNCC Computação (Resolução CNE/CEB nº 1/2022) e Ciências da Natureza.],
  [
    #set text(font: "Times New Roman", size: 9.5pt)
    #set par(justify: false, leading: 0.48em, spacing: 0.55em, first-line-indent: 0cm)
    #show raw.where(block: false): set text(font: ("IBM Plex Mono", "Courier New"), size: 8.2pt)
    #table(
      columns: (1.05fr, 1.35fr, 2.6fr),
      inset: 5.5pt,
      align: (left + top, left + top, left + top),
      stroke: 0.5pt + luma(120),
      fill: (_, y) => if y == 0 { luma(235) } else { white },
      [*Fase da Oficina*], [*Habilidades (BNCC / Computação)*], [*Aplicação Prática no Jogo*],
      [*Fase 1: Grama*\ (`Entities.Grass`)],
      [`EF06CO01`, `EF06CO04`],
      [Reconhecimento de entradas e saídas de comandos (`harvest()`, `move()`) e avaliação do retorno lógico booleano (`True`/`False`) de `can_harvest()` em laço contínuo.],
      [*Fase 2: Arbusto*\ (`Entities.Bush`)],
      [`EF06CO02`, `EF06CO03`],
      [Manipulação de conjuntos tipados (`Entities.`, `Grounds.`, `Items.`) e parametrização de varreduras genéricas em matrizes com `for i in range(get_world_size()):` e `if/else`.],
      [*Fase 3: Cenoura*\ (`Entities.Carrot`)],
      [`EF06CO07`, `EF07CO04`, `EF07CI06`],
      [Decomposição da cadeia de insumos (`Hay` + `Wood` $arrow$ `Carrot`) e depuração ativa do efeito interruptor de `till()` com `clear()` ou `get_ground_type()`.],
      [*Fase 4: Árvore*\ (`Entities.Tree`)],
      [`EF07CO01`, `EF07CO03`, `EF07CO05`],
      [Representação matemática do padrão xadrez via paridade `(x + y) % 2 == 0`, controle contínuo de irrigação (`get_water() < 0.5`) e modularização com funções `def`.],
      [*Fase 5: Abóbora*\ (`Entities.Pumpkin`)],
      [`EF07CO04`, `EF09CO03`, `EF09CO04`],
      [Generalização do plantio para matrizes $N times N$ e tratamento de 20% de falhas (`Dead_Pumpkin`) por meio de duas passadas e laço local `while not can_harvest():`.],
      [*Transversal e Extensão (Fase 6)*],
      [`EF07CO06`, `EF08CO05`],
      [Cooperação em *Pair Programming* em todas as fases e, na extensão opcional com Girassol (`Sunflower`), uso de `go_to(x, y)` e listas (`list`) para colheita ordenada por pétalas.],
    )
  ],
)

// =====================================================================
//  SEÇÃO 4: O AMBIENTE SIMULADO E AS MECÂNICAS DO JOGO
// =====================================================================

= O Ambiente Simulado: Funcionamento e Mecânicas do Jogo

Esta seção apresenta os elementos essenciais de _The Farmer Was Replaced_ para que docentes e coordenadores sem contato prévio com programação acompanhem a lógica pedagógica da oficina.

== Interface, Navegação Toroidal e Vocabulário Básico

Em jogos de fazenda convencionais, o jogador movimenta um personagem com botões para capinar, semear e colher. Em _The Farmer Was Replaced_, o trabalhador humano foi substituído por um único *drone agrícola autônomo* que só obedece a instruções escritas em uma sintaxe simplificada de Python (Figura 2a).

O editor oferece preenchimento automático de comandos e um manual embutido de consulta rápida. Ao tocar em *Play*, o drone executa o script de cima para baixo e o editor destaca em tempo real a linha ativa naquele instante, tornando visível a relação entre código e movimento no campo. Os itens colhidos financiam desbloqueios na *Árvore de Tecnologias* (Figura 2b), que amplia o terreno (de $1 times 1$ para $1 times 3$, $3 times 3$, $4 times 4$ e além), acelera o drone e libera simultaneamente novas plantas e novas estruturas de programação (`while`, `if`, `for`, sensores, operadores e `def`).

#figure(
  kind: image,
  supplement: [Figura],
  caption: [Dinâmica geral do jogo: (a) editor de texto com sugestões de sintaxe ao lado do campo $3 times 3$; (b) Árvore de Tecnologias que libera recursos e comandos.],
  block(width: 100%, above: 0.4em, below: 0.3em)[
    #set par(first-line-indent: 0cm, leading: 0.45em)
    #set text(font: "Times New Roman", size: 9pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      align: center + top,
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_primeiro_programa.jpg",
          width: 100%,
        ))
        #v(2pt)
        *(a)* Editor Python e fazenda $3 times 3$
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_arvore_tecnologias.jpg",
          width: 100%,
        ))
        #v(2pt)
        *(b)* Árvore de Tecnologias (_Unlocks_)
      ],
    )
    #v(3pt)
    #align(left)[
      #text(size: 9pt)[Fonte: Capturas oficiais de _The Farmer Was Replaced_ (2026).]
    ]
  ],
)

Espacialmente, a fazenda funciona como uma grade bidimensional de coordenadas inteiras $(x, y)$, iniciando em `(0, 0)` no canto inferior esquerdo, com `x` crescendo para o Leste (`East`) e `y` para o Norte (`North`). Para reduzir frustrações iniciais, *o mapa é circular (toroidal)*: ao atravessar a borda superior ou direita, o drone reaparece na borda oposta sem gerar erros de colisão. A Tabela 2 sintetiza as quatro famílias de instruções usadas na oficina.

#figure(
  caption: [Síntese do vocabulário de programação empregado na oficina.],
  [
    #set text(font: "Times New Roman", size: 9.5pt)
    #set par(justify: false, leading: 0.48em, spacing: 0.55em, first-line-indent: 0cm)
    #show raw.where(block: false): set text(font: ("IBM Plex Mono", "Courier New"), size: 8.2pt)
    #table(
      columns: (1.15fr, 1.75fr, 2.1fr),
      inset: 5.5pt,
      align: (left + top, left + top, left + top),
      stroke: 0.5pt + luma(120),
      fill: (_, y) => if y == 0 { luma(235) } else { white },
      [*Família*], [*Principais Comandos / Estruturas*], [*Função na Fazenda Simulada*],
      [*Ações Físicas*],
      [`harvest()`, `plant()`, `move()`, `till()`, `use_item(Items.Water)`, `clear()`],
      [Colhem, semeiam, deslocam o drone, aram/desaram o solo, irrigam ou reiniciam a fazenda para grama em `(0, 0)`.],
      [*Sensores do Drone*],
      [`can_harvest()`, `get_pos_x()`, `get_pos_y()`, `get_world_size()`, `get_ground_type()`, `get_water()`],
      [Leem sem alterar: informam maturação (`True`/`False`), posição atual, largura do grid, tipo de chão e umidade (`0.0` a `1.0`).],
      [*Catálogos (`.`)*],
      [`Entities.`, `Grounds.`, `Items.`, `Hats.`],
      [Organizam constantes por tipo: espécies (`Grass`, `Tree`), solos (`Grassland`, `Soil`), insumos (`Hay`, `Wood`, `Carrot`, `Water`) e chapéus.],
      [*Controle e Funções*],
      [`while True:`, `while not ...:`, `for i in range():`, `if / elif / else:`, `def`],
      [Criam ciclos contínuos, varreduras contadas por tamanho do mapa, decisões lógicas e rotinas reutilizáveis indentadas com `Tab`.],
    )
  ],
)

== Cadeia Ecológica e Restrições Agronômicas das Culturas

As culturas do jogo não variam apenas na aparência: cada planta impõe regras de solo, insumos e vizinhança que forçam o avanço lógico do código. A produção forma uma cadeia interdependente na qual o Feno (`Hay`) e a Madeira (`Wood`) custeiam sementes de Cenoura (`Carrot`), que por sua vez custeiam Abóboras (`Pumpkin`) e Girassóis (`Sunflower`). A Figura 3 ilustra duas restrições visuais marcantes do jogo: o preparo de solo com verificação para evitar que `till()` desfaça o arado e o atraso severo de crescimento quando árvores ficam adjacentes (solucionado pelo padrão xadrez), além da fusão em Mega-Abóbora diante de plantas mortas (`Dead_Pumpkin`).

#figure(
  kind: image,
  supplement: [Figura],
  caption: [Restrições agronômicas e desafios espaciais no tabuleiro: (a) cultivo de Cenouras sobre solo arado; (b) penalidade em Árvores vizinhas; (c) falhas por `Dead_Pumpkin`; (d) Mega-Abóbora $6 times 6$ fundida ao lado do xadrez.],
  block(width: 100%, above: 0.4em, below: 0.3em)[
    #set par(first-line-indent: 0cm, leading: 0.45em)
    #set text(font: "Times New Roman", size: 9pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      row-gutter: 8pt,
      align: center + top,
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_cenouras_solo_arado.jpg",
          width: 100%,
        ))
        #v(2pt)
        *(a)* Solo arado (`Grounds.Soil`) para Cenouras
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_arvores_vizinhanca.jpg",
          width: 100%,
        ))
        #v(2pt)
        *(b)* Árvores vizinhas com atraso de crescimento
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_abobora_morta_xadrez.jpg",
          width: 100%,
        ))
        #v(2pt)
        *(c)* Abóboras mortas bloqueando a fusão
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_mega_abobora_fundida.jpg",
          width: 100%,
        ))
        #v(2pt)
        *(d)* Mega-Abóbora $6 times 6$ fundida e xadrez
      ],
    )
    #v(3pt)
    #align(left)[
      #text(size: 9pt)[Fonte: Capturas oficiais de _The Farmer Was Replaced_ (2026).]
    ]
  ],
)

// =====================================================================
//  SEÇÃO 5: DESENHO METODOLÓGICO DA INTERVENÇÃO
// =====================================================================

= Desenho Metodológico da Intervenção

== Maratona Colaborativa por Conquistas e Programação em Pares

A oficina adota o formato de maratona colaborativa guiada por conquistas, rejeitando competições ou rankings entre alunos. Essa escolha respalda-se nos relatos de Blikstein (2016, p. 852, 854): ambientes tecnológicos iniciam os participantes com "ferramentas sem 'dono'", nas quais professores também atuam como aprendizes, e o estímulo a disputas desnecessárias ou controle rígido rompe o compromisso com a aprendizagem.

Os estudantes trabalham em duplas no modelo de programação em pares (_Pair Programming_), alternando os papéis a cada conquista concluída:
- *Piloto:* opera o celular, digita os comandos no editor e executa os testes;
- *Navegador:* acompanha o *Caderno de Conquistas do Aluno*, observa o comportamento do drone no tabuleiro e formula hipóteses de correção com o colega.

== Sequência Didática das Cinco Fases e Extensão

Para assegurar o ciclo de reflexão e depuração, o *Caderno de Conquistas e Desafios do Aluno* apresenta os desbloqueios necessários na Árvore de Tecnologias, os comandos disponíveis e o desenho-alvo de cada tabuleiro, *sem entregar código pronto*. A Tabela 3 resume a progressão das cinco fases centrais do caderno e a extensão opcional prevista no *Gabarito Docente*.

#figure(
  caption: [Progressão pedagógica das cinco fases da oficina e extensão opcional (Gabarito Docente).],
  [
    #set text(font: "Times New Roman", size: 9pt)
    #set par(justify: false, leading: 0.48em, spacing: 0.55em, first-line-indent: 0cm)
    #show raw.where(block: false): set text(font: ("IBM Plex Mono", "Courier New"), size: 7.8pt)
    #table(
      columns: (1.05fr, 0.95fr, 1.35fr, 1.65fr),
      inset: 5pt,
      align: (left + top, left + top, left + top, left + top),
      stroke: 0.5pt + luma(120),
      fill: (_, y) => if y == 0 { luma(235) } else { white },
      [*Fase / Cultura*], [*Insumo e Solo*], [*Obstáculo no Jogo*], [*Solução Computacional Construída*],
      [*1. Grama*\ (`Grass`)],
      [Gratuita;\ `Grassland`],
      [Colher manualmente no $1 times 1$ é repetitivo e colher antes da hora falha.],
      [Laço infinito `while True:` combinado ao sensor `if can_harvest():` com dois níveis de recuo (`Tab`).],
      [*2. Arbusto*\ (`Bush`)],
      [Gratuito;\ `Grassland`/`Soil`],
      [Não nasce sozinho; plantar em todo o $3 times 3$ zera o Feno.],
      [Etapa $1 times 3$ com `move(North)` e `plant(Entities.Bush)`; depois varredura $3 times 3$ com `for i in range(get_world_size()):` e zoneamento `if get_pos_x() == 0:`.],
      [*3. Cenoura*\ (`Carrot`)],
      [`Hay` + `Wood`;\ `Grounds.Soil`],
      [Exige solo arado e estoque contínuo; `till()` repetido desfaz o arado.],
      [Uso de `clear()` antes do `while True:` ou verificação `if get_ground_type() != Grounds.Soil: till()`, dividindo o grid $4 times 4$ entre as 3 culturas.],
      [*4. Árvore*\ (`Tree`)],
      [Gratuita (usa `Water`); `Soil`/`Grassland`],
      [Árvores adjacentes dobram o tempo de crescimento por vizinha; maturação lenta.],
      [Padrão xadrez por paridade `(get_pos_x() + get_pos_y()) % 2 == 0` intercalando `Tree` e `Carrot`, rega condicional `if get_water() < 0.5:` e organização em `def`.],
      [*5. Abóbora*\ (`Pumpkin`)],
      [`Carrot`;\ `Grounds.Soil`],
      [Fusão $N times N$ rende $n^3$ ou $6n^2$, mas 20% viram `Dead_Pumpkin` e travam a fusão.],
      [Separação em etapas: semear todo o grid, executar `while not can_harvest(): plant(Entities.Pumpkin)` até curar todas as falhas e só então colher com um `harvest()`.],
      [*Extensão (Fase 6)*\ `Sunflower`],
      [`Carrot`;\ `Grounds.Soil`],
      [Bônus $8 times$ de energia (`Power`) exige $>= 10$ flores colhidas da maior para a menor pétala.],
      [Opcional no Gabarito Docente para duplas rápidas: função `go_to(x, y)`, leitura com `measure()` e armazenamento em listas (`list`).],
    )
  ],
)

Para apoio à mediação docente em sala, o projeto conta ainda com o *Caderno Gabarito do Professor e Monitores*, que reúne versões progressivas de código (armadilhas comuns, soluções canônicas e versões otimizadas), além de cinco desafios avançados pós-oficina (como policultura dirigida, ordenação de cactos e labirintos).

// =====================================================================
//  SEÇÃO 6: AVALIAÇÃO FORMATIVA E GAMIFICAÇÃO TÁTIL
// =====================================================================

= Avaliação Formativa e Gamificação Tátil

A avaliação segue a matriz tridimensional de Brennan e Resnick (2012 _apud_ VALENTE, 2016, p. 875; RAABE; COUTO; BLIKSTEIN, 2020, p. 5–6), observando de modo integrado: (1) *conceitos computacionais* (laços, condicionais, operadores modulares e funções); (2) *práticas computacionais* (construção incremental, depuração de erros e reuso); e (3) *perspectivas computacionais* (expressão, autoria e cooperação em pares).

Em consonância com Valente (2016, p. 890–892), a verificação não se baseia em provas de múltipla escolha, mas no grau de consciência que os estudantes demonstram sobre os conceitos aplicados. Ao concluir cada fase no *Caderno de Conquistas*, a dupla apresenta rapidamente ao professor ou monitor o programa em execução no celular e explica oralmente como contornou os erros encontrados (por exemplo, por que o solo desarava ou por que as árvores precisaram do padrão xadrez).

Validada a explicação, os estudantes recebem um *selo adesivo circular* correspondente à conquista para colar no espaço reservado de seu caderno. A *Folha de Adesivos Colecionáveis* (diagramada em A4 com 12 insígnias ilustradas com elementos do próprio jogo, valorizando inclusive o diagnóstico de erros de execução como "Detetive de Bugs") materializa o avanço da dupla de forma afetiva e tangível, sem recorrer a notas punitivas ou pódios competitivos.

// =====================================================================
//  SEÇÃO 7: VIABILIDADE LOGÍSTICA, ÉTICA DIGITAL E ORÇAMENTO
// =====================================================================

= Logística Operacional, Ética Digital e Viabilidade Orçamentária

== Organização do Tempo e Estratégia BYOD

A oficina foi dimensionada para *quatro tempos de aula* (cerca de 3h20min a 4h), podendo ocorrer em sala de aula comum com acesso a tomadas ou extensões para eventual recarga dos aparelhos. O trabalho em duplas reduz pela metade o número de celulares necessários simultaneamente e dispensa a reserva de laboratório de informática ao adotar a estratégia BYOD (_Bring Your Own Device_), com dispositivos Android ou iOS dos próprios alunos.

== Licenciamento Ético e Cidadania Digital

O aplicativo _The Farmer Was Replaced_ é distribuído nas lojas oficiais Google Play Store (aproximadamente R\$ 25,00) e App Store (aproximadamente R\$ 30,00). Como a licença fica vinculada à conta pessoal do usuário, a aquisição cabe aos estudantes interessados ou seus responsáveis, garantindo que o aluno mantenha o jogo após a oficina para continuar explorando os desafios avançados.

O projeto estabelece como regra inegociável o uso exclusivamente de versões oficiais e licenciadas, recusando pacotes modificados ou pirataria em dispositivos Android. Esse limite integra a formação para a cidadania digital prevista na Competência Geral 5 da BNCC, abrindo diálogo concreto com os adolescentes sobre direitos autorais de desenvolvedores independentes e riscos de segurança em instalações não autenticadas.

== Materiais Impressos e Previsão Orçamentária

Os materiais físicos foram desenhados para manter baixo custo operacional e alta facilidade de reprodução na própria escola:

- *Caderno de Conquistas e Desafios do Aluno:* arquivo diagramado em *13 páginas A4* (aproximadamente *7 folhas A4* por exemplar em impressão frente e verso), reproduzido pela reprografia regular da unidade escolar sem despesa extraordinária de aquisição;
- *Folha de Adesivos Colecionáveis:* cada folha A4 comporta 12 selos circulares. Prevê-se a compra de *1 pacote com 50 folhas de papel fotográfico adesivo A4*, estimado em cerca de *R\$ 25,00* no varejo;
- *Culminância de Encerramento (opcional):* para celebrar o percurso das equipes ao término do quarto tempo de aula, estima-se um aporte modular de *R\$ 12,00 a R\$ 15,00 por aluno inscrito*, destinado a uma mesa simples de lanche coletivo (salgados assados ou pães de queijo, sucos, água e frutas higienizadas). O cálculo _per capita_ ajusta a despesa diretamente ao número real de participantes.

// =====================================================================
//  SEÇÃO 8: CONSIDERAÇÕES FINAIS
// =====================================================================

= Considerações Finais

A presente proposta demonstra que é viável converter janelas ociosas do calendário escolar em um ambiente rigoroso e acolhedor de iniciação à programação textual, sem exigir laboratórios dedicados ou investimentos elevados em infraestrutura. Ao articular a mecânica de um drone programável em Python às cadeias ecológicas de _The Farmer Was Replaced_, a oficina integra Ciências da Natureza, Matemática e Pensamento Computacional em problemas concretos nos quais errar e depurar fazem parte explícita da aprendizagem.

Por meio da programação em pares, do *Caderno de Conquistas* sem código pronto e do sistema de insígnias colecionáveis, o projeto substitui a competição excludente pela cooperação intelectual e pelo respeito à autoria dos estudantes. Todo o conjunto de materiais — proposta pedagógica, guia discente, gabarito progressivo e folha de adesivos — permanece autocontido e pronto para reaplicação em novos ciclos letivos.

// =====================================================================
//  REFERÊNCIAS (ABNT NBR 6023:2018)
// =====================================================================

#v(1.2em)
#block(below: 0.9em, sticky: true)[
  #text(font: "Times New Roman", size: 12pt, weight: "bold")[REFERÊNCIAS]
]

#block[
  #set par(justify: false, leading: 0.58em, spacing: 0.85em, first-line-indent: 0cm)
  #set text(font: "Times New Roman", size: 11pt)

  BLIKSTEIN, Paulo. Viagens em Troia com Freire: a tecnologia como um agente de emancipação. *Educação e Pesquisa*, São Paulo, v. 42, n. 3, p. 837-856, jul./set. 2016. DOI: `10.1590/S1517-970220164203003`.

  BRASIL. Ministério da Educação. *Base Nacional Comum Curricular*: Educação é a Base. Brasília, DF: MEC, 2018.

  BRASIL. Ministério da Educação. Conselho Nacional de Educação. Câmara de Educação Básica. *Parecer CNE/CEB nº 2, de 17 de fevereiro de 2022*. Normas sobre Computação na Educação Básica – Complemento à Base Nacional Comum Curricular (BNCC). Brasília, DF: MEC/CNE, 2022a.

  BRASIL. Ministério da Educação. Conselho Nacional de Educação. Câmara de Educação Básica. *Resolução CNE/CEB nº 1, de 4 de outubro de 2022*. Institui as Diretrizes Operacionais para a implementação das Normas sobre Computação na Educação Básica – Complemento à Base Nacional Comum Curricular (BNCC). *Diário Oficial da União*: seção 1, Brasília, DF, n. 190, p. 35, 5 out. 2022b.

  MORAES, Maria Candida. Informática educativa no Brasil: uma história vivida, algumas lições aprendidas. *Revista Brasileira de Informática na Educação*, Porto Alegre, v. 1, n. 1, p. 19-44, set. 1997.

  RAABE, André; COUTO, Natália Ellery Ribeiro; BLIKSTEIN, Paulo. Diferentes abordagens para a computação na educação básica. *In*: RAABE, André; ZORZO, Avelino F.; BLIKSTEIN, Paulo (org.). *Computação na educação básica*: fundamentos e experiências. Porto Alegre: Penso, 2020. cap. 1, p. 3-15.

  THE FARMER WAS REPLACED. Desenvolvimento: Metaroot / Ateo. [S. l.]: Metaroot, 2026. Jogo eletrônico para dispositivos móveis (Android e iOS). Disponível em: https://play.google.com/store/apps/details?id=com.TheFarmerWasReplaced.TheFarmerWasReplaced. Acesso em: 7 nov. 2026.

  VALENTE, José Armando. Informática na educação no Brasil: análise e contextualização histórica. *In*: VALENTE, José Armando (org.). *O computador na sociedade do conhecimento*. Campinas: UNICAMP/NIED, 1999. cap. 1, p. 1-27.

  VALENTE, José Armando. Integração do pensamento computacional no currículo da educação básica: diferentes estratégias usadas e questões de formação de professores e avaliação do aluno. *Revista e-Curriculum*, São Paulo, v. 14, n. 3, p. 864-897, jul./set. 2016. DOI: `10.23925/1809-3876.2016v14i3p0864`.

  WING, Jeannette Marie. Computational thinking. *Communications of the ACM*, New York, v. 49, n. 3, p. 33-35, mar. 2006. DOI: `10.1145/1118178.1118215`.
]
