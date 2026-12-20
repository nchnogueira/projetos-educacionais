// =====================================================================
//  PROPOSTA PEDAGÓGICA E FUNDAMENTAÇÃO ACADÊMICA (PADRÃO ABNT)
//  Finalidade: Portfólio Docente — Desenho Instrucional e Prática Pedagógica Autoral
//  Autor: Prof. Nícolas Chenquel Nogueira (Ciências da Natureza)
//  Normas: ABNT NBR 6022, NBR 14724, NBR 10520, NBR 6023 e NBR 6024
// =====================================================================

#set document(
  title: "Feira de Ciências Integrada no Ensino Fundamental: Proposta Pedagógica Interdisciplinar com Catálogo de 24 Experimentos (6º ao 9º Ano)",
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
        align(left)[#emph[Portfólio Docente • Projeto Pedagógico Interdisciplinar: Feira de Ciências Integrada]],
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
        align(left)[Prof. Nícolas Chenquel Nogueira • Ciências da Natureza (6º ao 9º Ano)],
        align(right)[#emph[Proposta Pedagógica • Feira de Ciências Integrada]],
      )
    }
  },
)

#set text(
  font: "Times New Roman",
  size: 11.5pt,
  lang: "pt",
  region: "br",
)

#set par(
  justify: true,
  leading: 0.8em,
  spacing: 0.92em,
  first-line-indent: (amount: 1.25cm, all: true),
)

// Numeração progressiva de seções (ABNT NBR 6024)
#set heading(numbering: "1.1")

#show heading.where(level: 1): it => {
  v(1.0em)
  block(
    below: 0.75em,
    sticky: true,
    text(font: "Times New Roman", size: 12pt, weight: "bold")[
      #if it.numbering != none [#counter(heading).display() #h(6pt)]
      #upper(it.body)
    ],
  )
}

#show heading.where(level: 2): it => {
  v(0.8em)
  block(
    below: 0.55em,
    sticky: true,
    text(font: "Times New Roman", size: 11.5pt, weight: "bold")[
      #if it.numbering != none [#counter(heading).display() #h(6pt)]
      #it.body
    ],
  )
}

#show heading.where(level: 3): it => {
  v(0.6em)
  block(
    below: 0.4em,
    sticky: true,
    text(font: "Times New Roman", size: 11pt, weight: "bold", style: "italic")[
      #if it.numbering != none [#counter(heading).display() #h(6pt)]
      #it.body
    ],
  )
}

#show raw.where(block: false): set text(font: ("IBM Plex Mono", "Courier New"), size: 0.86em)
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.caption: set text(font: "Times New Roman", size: 9.5pt)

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

// Função para ficha-rascunho compacta de experimento
#let ficha-exp(
  codigo,
  titulo,
  ano,
  nivel,
  area,
  interdisc,
  objetivo,
  materiais,
  procedimento,
  conceito,
  seguranca: none,
) = {
  block(
    breakable: false,
    width: 100%,
    stroke: (left: 2.2pt + luma(70), rest: 0.45pt + luma(165)),
    fill: luma(252),
    inset: (x: 8pt, y: 6.5pt),
    above: 0.45em,
    below: 0.55em,
  )[
    #set text(size: 9.3pt)
    #set par(justify: true, leading: 0.52em, spacing: 0.35em, first-line-indent: 0cm)
    #grid(
      columns: (1fr, auto),
      column-gutter: 8pt,
      [*#codigo — #titulo*],
      [#text(size: 8.4pt, fill: luma(55))[*#ano* | Nível: #nivel]],
    )
    #v(2pt)
    #line(length: 100%, stroke: 0.35pt + luma(180))
    #v(2pt)
    *Área principal:* #area #h(8pt) | #h(8pt) *Pontes interdisciplinares:* #interdisc \
    *Pergunta investigativa / objetivo:* #objetivo \
    *Materiais básicos:* #materiais \
    *Rascunho do procedimento e variáveis:* #procedimento \
    *Conceito central:* #conceito
    #if seguranca != none [
      \ *Segurança:* #text(fill: luma(40))[#seguranca]
    ]
  ]
}

// =====================================================================
//  CABEÇALHO INSTITUCIONAL E TÍTULO DO PROJETO (NBR 6022)
// =====================================================================

#block(width: 100%, below: 1.2em)[
  #set par(first-line-indent: 0cm, leading: 0.6em)
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    align: (left + bottom, right + bottom),
    [
      #text(font: "Times New Roman", size: 10pt, weight: "bold", tracking: 0.8pt)[PORTFÓLIO DOCENTE • PROPOSTA PEDAGÓGICA]\
      #v(2pt)
      #text(font: "Times New Roman", size: 9pt, style: "italic", fill: luma(90))[Ensino Fundamental (6º ao 9º Ano) • Ciências da Natureza e Interdisciplinaridade]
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
  #text(size: 13pt, weight: "bold")[
    FEIRA DE CIÊNCIAS INTEGRADA NO ENSINO FUNDAMENTAL: PROPOSTA PEDAGÓGICA INTERDISCIPLINAR COM CATÁLOGO DE 24 EXPERIMENTOS (6º AO 9º ANO)
  ]
  #v(0.7em)
  #text(size: 11pt, weight: "bold")[Prof. Nícolas Chenquel Nogueira]\
  #text(size: 10pt, style: "italic")[Docente de Ciências da Natureza • Ensino Fundamental (Anos Finais)]
]

#v(0.6em)

// Resumo em espaço simples conforme ABNT NBR 6028
#block(
  width: 100%,
  stroke: (top: 0.5pt + luma(120), bottom: 0.5pt + luma(120)),
  inset: (y: 9pt),
  below: 1.0em,
)[
  #set text(size: 9.8pt)
  #set par(justify: true, leading: 0.54em, spacing: 0.55em, first-line-indent: 0cm)
  *RESUMO:* O presente documento apresenta a proposta pedagógica, a fundamentação teórico-normativa e o desenho operacional de uma Feira de Ciências Integrada voltada ao Ensino Fundamental — Anos Finais (6º ao 9º ano). Em vez de restringir o evento à reprodução mecânica de demonstrações visuais isoladas, o projeto organiza os estudantes de cada turma em pequenos grupos investigativos que articulam conteúdos curriculares de Ciências da Natureza (Química, Física, Biologia e Ciências da Terra) em diálogo explícito com Matemática, Língua Portuguesa, Arte, Geografia e História. A proposta estrutura um ciclo de execução em cinco semanas (planejamento, prototipagem, coleta de dados, comunicação científica e culminância), define funções internas colaborativas para assegurar a participação equitativa de todos os integrantes e incorpora protocolos básicos de segurança escolar e descarte responsável. Como núcleo prático, o documento disponibiliza um catálogo inicial com 24 fichas-rascunho de experimentos e construções de baixo custo, escalonados por nível de complexidade do 6º ao 9º ano — abrangendo desde investigações introdutórias, como modelo tridimensional de célula, indicador de repolho roxo, densidade em camadas e filtro de água caseiro, até propostas de maior rigor analítico, como condutividade elétrica de soluções iônicas, determinação do teor de etanol na gasolina, ganho de massa na oxidação da palha de aço, fotossíntese com discos de espinafre, pêndulo simples para cálculo da aceleração gravitacional, estação meteorológica artesanal (termômetro de álcool, barômetro e anemômetro) e competição de carrinhos movidos a ratoeira. Fundamentada em Paulo Freire, John Dewey, José Moran e Attico Chassot e alinhada à Base Nacional Comum Curricular (BNCC), a iniciativa promove protagonismo discente, letramento científico e integração curricular com elevada viabilidade logística.

  #v(4pt)
  *Palavras-chave:* Feira de Ciências. Ensino por Investigação. Interdisciplinaridade. Ensino Fundamental. Base Nacional Comum Curricular.
]

// =====================================================================
//  SEÇÃO 1: INTRODUÇÃO E JUSTIFICATIVA PEDAGÓGICA
// =====================================================================

= Introdução e Justificativa Pedagógica

As feiras de ciências figuram entre as práticas mais potentes de mobilização escolar nos Anos Finais do Ensino Fundamental. Quando bem planejadas, rompem a rotina exclusivamente expositiva da sala de aula, aproximam estudantes e famílias da produção de conhecimento e transformam conceitos abstratos de Química, Física, Biologia e Geociências em experiências tangíveis. Todavia, é recorrente que essas iniciativas acabem reduzidas a um "show de efeitos visuais", no qual os grupos apenas reproduzem receitas encontradas na internet sem formular hipóteses, controlar variáveis, registrar dados ou compreender os fenômenos envolvidos.

Outro desafio frequente reside na fragmentação disciplinar e na assimetria de participação dentro dos grupos. Sem orientação estruturada, alguns estudantes assumem toda a montagem e a fala pública, enquanto outros limitam-se a tarefas periféricas. Além disso, o componente curricular de Ciências da Natureza raramente é articulado de modo intencional com as demais áreas do currículo — perdendo-se a oportunidade de mobilizar a Matemática no tratamento de medidas e gráficos, a Língua Portuguesa na escrita de roteiros e divulgação científica, a Arte na concepção visual de estandes e modelos, a Geografia na leitura ambiental e climática e a História na contextualização das descobertas científicas.

Diante desse cenário, esta proposta concebe uma *Feira de Ciências Integrada* para turmas do *6º ao 9º ano*, organizada em torno de dois pilares centrais: (a) a *progressão de complexidade*, oferecendo experimentos e protótipos compatíveis com o amadurecimento cognitivo e curricular de cada ano escolar; e (b) o *foco investigativo*, garantindo que cada bancada responda a uma pergunta norteadora por meio de observação, comparação, medição e análise crítica.

Ao disponibilizar um cardápio inicial com 24 experimentos de baixo custo e fácil replicação escolar, o documento funciona como ponto de partida flexível tanto para o docente de Ciências quanto para a coordenação pedagógica e professores parceiros. Cada ficha-rascunho sintetiza o núcleo experimental necessário para que os grupos apropriem-se da proposta, aprofundem a pesquisa e personalizem seus próprios testes antes da culminância.

// =====================================================================
//  SEÇÃO 2: FUNDAMENTAÇÃO TEÓRICA
// =====================================================================

= Fundamentação Teórica

A arquitetura pedagógica da Feira de Ciências Integrada apoia-se em três referências complementares: o protagonismo discente em metodologias ativas, a alfabetização científica como prática de inclusão e a organização interdisciplinar do conhecimento escolar.

== Protagonismo Discente e Aprendizagem Ativa

Na tradição freireana, ensinar não equivale a transferir conteúdos prontos para ouvintes passivos, mas a criar condições para a produção crítica do saber. Para Freire (2002, p. 13), os educandos devem atuar como "reais sujeitos da construção e da reconstrução do saber ensinado, ao lado do educador, igualmente sujeito do processo". Em uma feira de ciências, essa perspectiva exige que o estudante participe da escolha da pergunta investigativa, teste alternativas quando o protótipo falha e explique os resultados com as próprias palavras aos visitantes.

Essa concepção dialoga diretamente com a pedagogia da experiência de John Dewey (1979, p. 48–51), que compreende a escola como espaço de ação coletiva organizada. Ao analisar o valor formativo das atividades compartilhadas, o autor destaca:

#citacao-longa[
  Temos, portanto, que concluir que nas chamadas escolas novas, a fonte primária de controle social está na própria natureza do trabalho organizado como um cometimento social, em que todos os indivíduos têm oportunidade de contribuir e pelo qual todos se sentem responsáveis. (DEWEY, 1979, p. 51).
]

Quando a feira é conduzida como um empreendimento coletivo da turma — com papéis claros, prazos pactuados e responsabilidade mútua pela segurança e pela clareza das explicações —, o engajamento emerge da própria tarefa. Tal dinâmica concretiza os princípios das metodologias ativas sistematizados por Moran (2018), segundo os quais a aprendizagem ganha profundidade mediante o "envolvimento direto, participativo e reflexivo em todas as etapas do processo, experimentando, desenhando, criando, com orientação do professor".

== Alfabetização Científica e Ensino por Investigação

O sentido formativo da experimentação escolar vincula-se à noção de alfabetização científica defendida por Chassot (2003, p. 91–93). Para o autor, a ciência constitui "uma linguagem para facilitar nossa leitura do mundo natural" (p. 93), funcionando como instrumento de *inclusão social* que capacita os cidadãos a compreender transformações do cotidiano e intervir em busca de "melhores condições de vida" (CHASSOT, 2003, p. 91–92).

Nos experimentos propostos neste projeto, a bancada não se encerra na observação curiosa: os estudantes são incentivados a comparar soluções ácidas e básicas presentes em casa, avaliar o teor de etanol em combustíveis, investigar o papel das leveduras e da fotossíntese, medir a eficiência estrutural de pontes, construir instrumentos meteorológicos e estimar a aceleração da gravidade por meio de um pêndulo. Assim, a ciência deixa de ser memorização de fórmulas distantes e converte-se em ferramenta concreta de análise da realidade.

== Interdisciplinaridade e Progressão no Segundo Segmento

Trabalhar simultaneamente com turmas do 6º ao 9º ano exige atenção à *progressão curricular*. Nos anos iniciais do segundo segmento (6º e 7º anos), ganham destaque a observação qualitativa, a construção de modelos concretos (como a célula tridimensional), a classificação de fenômenos e a compreensão de relações cotidianas de saúde, ambiente e energia. Nos anos finais (8º e 9º anos), tornam-se viáveis investigações mais quantitativas e abstratas, envolvendo estequiometria intuitiva (ganho de massa na oxidação), soluções e íons, eletroquímica, óptica geométrica, cinética, equações do pêndulo e método científico com controle rigoroso de variáveis.

Em todos os anos, a interdisciplinaridade amplia o alcance formativo sem descaracterizar o foco científico da feira: cada experimento serve como eixo gerador de leituras, cálculos, representações gráficas, construções artísticas e contextualizações socioambientais.

// =====================================================================
//  SEÇÃO 3: ALINHAMENTO NORMATIVO À BNCC
// =====================================================================

= Alinhamento Normativo à Base Nacional Comum Curricular (BNCC)

A proposta converge diretamente com as diretrizes da Base Nacional Comum Curricular (BRASIL, 2018), especialmente no compromisso da área de Ciências da Natureza com o *letramento científico* (p. 321), compreendido como a capacidade de interpretar o mundo natural e tecnológico, planejar e executar investigações e comunicar conclusões com base em evidências.

No plano das *Competências Gerais da Educação Básica* (BRASIL, 2018, p. 9–10), a Feira de Ciências Integrada mobiliza de forma direta:
- *Competência Geral 1 (Conhecimento):* contextualização histórica e cotidiana dos conceitos científicos estudados em sala;
- *Competência Geral 2 (Pensamento científico, crítico e criativo):* formulação de hipóteses, realização de testes empíricos, análise de erros e proposição de soluções de engenharia;
- *Competência Geral 4 (Comunicação):* uso articulado das linguagens verbal, escrita, visual e matemática em pôsteres, tabelas, gráficos e apresentações orais;
- *Competência Geral 7 (Argumentação):* defesa de conclusões com base em medições coletadas pelo próprio grupo;
- *Competência Geral 9 (Empatia e cooperação) e Competência Geral 10 (Responsabilidade e cidadania):* trabalho colaborativo em equipe, respeito às normas de segurança e reflexão socioambiental.

A Tabela 1 sintetiza o alinhamento curricular dos quatro blocos temáticos do catálogo de experimentos com os anos escolares e áreas do conhecimento.

#figure(
  kind: table,
  caption: [Articulação entre os blocos da Feira de Ciências Integrada, anos escolares e áreas da BNCC.],
  table(
    columns: (1.25fr, 0.8fr, 1.35fr, 2.0fr),
    inset: 5.5pt,
    align: (left, center, left, left),
    stroke: 0.5pt + luma(120),
    fill: (_, y) => if y == 0 { luma(235) } else { white },
    [*Bloco Temático*], [*Anos Foco*], [*Unidades Temáticas (CI)*], [*Áreas Parceiras e Conexões*],
    [6.1 Química e Transformações da Matéria],
    [6º ao 9º],
    [Matéria e energia: misturas, separação, densidade, reações químicas, ácidos/bases e íons.],
    [*Matemática:* proporções, porcentagens e massas.\ *Geografia:* combustíveis e matriz energética.\ *História:* leis ponderais e evolução da química.],
    [6.2 Física: Mecânica, Óptica, Pressão e Eletromagnetismo],
    [7º ao 9º],
    [Matéria e energia: força, movimento, energia mecânica, luz, pressão atmosférica e eletricidade.],
    [*Matemática:* funções, médias, ângulos, triângulos semelhantes e fórmula do pêndulo.\ *Arte:* luz, sombra e fotografia pinhole.],
    [6.3 Biologia e Ciências da Vida],
    [6º ao 9º],
    [Vida e evolução: célula, fotossíntese, respiração celular, germinação, pigmentos e DNA.],
    [*Arte:* modelagem tridimensional da célula.\ *Língua Portuguesa:* relatórios de observação diária.\ *Geografia:* biomas e produção de alimentos.],
    [6.4 Engenharia, Saneamento e Ciências da Terra],
    [6º ao 8º],
    [Terra e universo / Vida e evolução: clima, atmosfera, saneamento básico e estruturas.],
    [*Geografia:* elementos climáticos e recursos hídricos.\ *Matemática:* gráficos de temperatura/vento e razão carga/massa.\ *Arte:* design estrutural.],
  )
)

// =====================================================================
//  SEÇÃO 4: ARQUITETURA PEDAGÓGICA E ORGANIZAÇÃO DOS GRUPOS
// =====================================================================

= Arquitetura Pedagógica e Organização dos Grupos

Para que o evento seja exequível em uma escola regular sem sobrecarregar o calendário letivo, a Feira de Ciências Integrada organiza-se por *turma*. Cada turma é dividida em grupos de *4 a 6 estudantes*, de modo que uma sala de 24 a 36 alunos comporte entre 5 e 6 bancadas temáticas simultâneas — permitindo variedade de experimentos sem dispersão da mediação docente.

== Papéis Internos nos Grupos Discentes

A fim de evitar a concentração de tarefas em um único integrante, cada grupo adota papéis rotativos ou complementares, formalizados no início do ciclo de preparação (Tabela 2). Caso o grupo possua 4 estudantes, uma pessoa pode acumular funções leves (como Segurança e Apoio Visual).

#figure(
  kind: table,
  caption: [Distribuição de papéis sugerida para cada grupo de 4 a 6 estudantes.],
  table(
    columns: (1.25fr, 2.35fr, 1.3fr),
    inset: 5.5pt,
    align: (left, left, left),
    stroke: 0.5pt + luma(120),
    fill: (_, y) => if y == 0 { luma(235) } else { white },
    [*Papel no Grupo*], [*Responsabilidades Principais*], [*Foco Formativo*],
    [Coordenação e Cronograma],
    [Acompanha prazos, organiza a lista de materiais com a família/escola e garante a divisão justa das tarefas.],
    [Autonomia, organização e liderança colaborativa.],
    [Execução Experimental],
    [Lidera a montagem do aparato, realiza os testes-piloto e conduz a demonstração ao público no dia da feira.],
    [Domínio técnico e raciocínio prático.],
    [Registro e Dados],
    [Anota observações, medições, médias e fotos do processo; produz tabelas ou gráficos para o pôster.],
    [Rigor metodológico e numeramento.],
    [Comunicação e Pôster],
    [Redige o cartaz explicativo, revisa a linguagem acessível e organiza o roteiro de fala para os visitantes.],
    [Oralidade, síntese e divulgação científica.],
    [Segurança e Sustentabilidade],
    [Confere EPIs básicos (óculos/luvas quando aplicável), controla organização da bancada e realiza o descarte correto.],
    [Ética científica e cuidado coletivo.],
  )
)

== Cronograma de Implementação em Cinco Semanas

Recomenda-se um ciclo compacto de *cinco semanas* (equivalente a uma a duas aulas semanais dedicadas, somadas ao apoio das disciplinas parceiras):

+ *Semana 1 — Lançamento, Formação dos Grupos e Escolha dos Temas:* apresentação do catálogo de experimentos compatível com o ano escolar; formação dos grupos (4 a 6 alunos); definição dos papéis internos e da pergunta investigativa de cada bancada.
+ *Semana 2 — Pesquisa Teórica e Projeto de Bancada:* levantamento do conceito científico central, lista de materiais de baixo custo, validação docente da segurança do experimento e esboço do cartaz ou modelo (em diálogo com Língua Portuguesa e Arte).
+ *Semana 3 — Prototipagem e Testes-Piloto:* montagem inicial em sala ou contraturno; identificação de falhas e ajustes (etapa essencial para carrinhos, pontes, pêndulos, circuitos e estação meteorológica); início dos experimentos de acompanhamento contínuo (germinação e estação meteorológica).
+ *Semana 4 — Coleta de Dados, Gráficos e Ensaio Oral:* repetição controlada das medições (mínimo de 3 repetições quando houver grandezas numéricas), elaboração de tabelas/gráficos (Matemática) e ensaio breve de apresentação (3 a 5 minutos por bancada).
+ *Semana 5 — Culminância (Dia da Feira) e Devolutiva:* organização do pátio/salão em circuito expositivo; execução paralela do *Desafio de Distância dos Carrinhos* (EXP 10) e do *Teste de Carga das Pontes* (EXP 23) em horários programados; desmontagem limpa e roda de escuta avaliativa.

== Dinâmica Híbrida: Bancadas Expositivas e Desafios Competitivos

A feira combina dois formatos complementares:
- *Estandes expositivos e interativos:* a maioria das bancadas permite que visitantes testem hipóteses rápidas (por exemplo, prever a cor de uma substância no indicador de repolho roxo, observar uma imagem invertida na câmara escura ou testar materiais condutores e isolantes no circuito elétrico).
- *Desafios cronometrados/medidos (opcional):* para ampliar o dinamismo do evento, reserva-se um bloco de 30 a 40 minutos em área livre para o *Desafio dos Carrinhos* (medição da distância percorrida com trena e registro em placar da turma) e, quando houver grupos engajados, para o *Ensaio de Carga das Pontes de Palitos/Macarrão* (cálculo da razão carga máxima / massa da ponte).

// =====================================================================
//  SEÇÃO 5: MATRIZ GERAL DO CATÁLOGO E PROTOCOLOS DE SEGURANÇA
// =====================================================================

= Matriz Geral do Catálogo e Segurança Experimental

A Tabela 3 apresenta a visão panorâmica dos *24 experimentos* reunidos neste documento, distribuídos por bloco temático, ano escolar recomendado e nível de complexidade (*Básico*, *Intermediário* ou *Avançado* para o Ensino Fundamental II). Todos os anos podem adaptar a profundidade da análise conforme o perfil de cada turma.

#figure(
  kind: table,
  caption: [Visão geral dos 24 experimentos propostos para a Feira de Ciências Integrada (6º ao 9º ano).],
  table(
    columns: (0.65fr, 2.35fr, 0.7fr, 0.9fr, 1.0fr),
    inset: 4.2pt,
    align: (center, left, center, center, left),
    stroke: 0.45pt + luma(130),
    fill: (_, y) => if y == 0 { luma(235) } else { white },
    [*Código*], [*Experimento / Construção*], [*Ano*], [*Nível*], [*Eixo*],
    [EXP 01], [Indicador ácido-base natural (repolho roxo)], [6º–7º], [Básico], [Química],
    [EXP 02], [Densidade em camadas (torre de líquidos)], [6º–7º], [Básico], [Química],
    [EXP 03], [Pasta de dente de elefante (versão segura)], [6º–8º], [Básico], [Química],
    [EXP 04], [Condutividade elétrica de soluções iônicas], [8º–9º], [Interm.], [Química],
    [EXP 05], [Ganho de massa na oxidação da palha de aço], [8º–9º], [Interm.], [Química],
    [EXP 06], [Foguete de bicarbonato de sódio e vinagre], [7º–9º], [Interm.], [Química/Fís.],
    [EXP 07], [Pilha de limão ou batata (eletroquímica)], [8º–9º], [Interm.], [Química],
    [EXP 08], [Teor de etanol na gasolina (água e sal)], [9º], [Avançado], [Química],
    [EXP 09], [Óptica com laser (reflexão, refração e fibra)], [8º–9º], [Interm.], [Física],
    [EXP 10], [Carrinho movido a ratoeira / gravidade], [7º–9º], [Interm.], [Física],
    [EXP 11], [Eletroímã com prego ou motor homopolar], [8º–9º], [Interm.], [Física],
    [EXP 12], [Tensão superficial e barquinho a detergente], [6º–7º], [Básico], [Física],
    [EXP 13], [Pêndulo simples e cálculo da gravidade ($g$)], [9º], [Avançado], [Física],
    [EXP 14], [Pressão atmosférica (lata ou ovo na garrafa)], [7º–8º], [Interm.], [Física],
    [EXP 15], [Câmara escura de orifício (óptica geométrica)], [7º–8º], [Básico], [Física],
    [EXP 16], [Modelo tridimensional de célula (animal/vegetal)], [6º], [Básico], [Biologia],
    [EXP 17], [Germinação de feijões/lentilhas (luz e pH)], [6º–7º], [Básico], [Biologia],
    [EXP 18], [Cromatografia em papel (tintas e folhas)], [6º–8º], [Básico], [Biologia],
    [EXP 19], [Respiração celular com leveduras e balões], [7º–8º], [Interm.], [Biologia],
    [EXP 20], [Fotossíntese com discos de espinafre], [7º–9º], [Interm.], [Biologia],
    [EXP 21], [Extração de DNA de morango], [8º–9º], [Interm.], [Biologia],
    [EXP 22], [Filtro de água caseiro (saneamento)], [6º–7º], [Básico], [Eng./Terra],
    [EXP 23], [Ponte de macarrão ou palitos de picolé], [7º–9º], [Interm.], [Eng./Terra],
    [EXP 24], [Estação meteorológica (termômetro, barômetro, anemômetro)], [6º–8º], [Interm.], [Eng./Terra],
  )
)

== Protocolos Básicos de Segurança e Descarte Responsável

Por envolver estudantes do Ensino Fundamental, a segurança escolar é critério inegociável. Adotam-se cinco diretrizes obrigatórias:
+ *Supervisão docente direta:* os experimentos *EXP 05* (oxidação/faíscas em palha de aço), *EXP 08* (gasolina — inflamável e volátil), *EXP 09* (laser), *EXP 14* (água quente/pressão) e *EXP 24* (termômetro com álcool) só podem ser manipulados na presença de professor ou adulto responsável.
+ *Áreas ventiladas e protegidas:* o *EXP 06* (foguete de bicarbonato e vinagre) deve ocorrer exclusivamente em pátio aberto, com distância mínima de segurança para o público. O *EXP 08* exige ambiente ventilado, pequena quantidade de amostra em proveta tampada e ausência absoluta de chamas ou fontes de ignição.
+ *Segurança ocular:* no *EXP 09*, utilizar apenas ponteira laser de baixa potência (Classe 2, \< 1 mW), mantendo o feixe abaixo da linha dos olhos e vedando reflexões diretas para o público. Em experimentos com soluções químicas (*EXP 01, 03, 05, 08*), recomenda-se o uso de óculos de proteção.
+ *Substâncias seguras:* no *EXP 03* (pasta de dente de elefante), utilizar exclusivamente peróxido de hidrogênio 10–20 volumes com fermento biológico (nunca 30–40 volumes ou iodeto de potássio concentrado sem capela/EPI completo).
+ *Descarte consciente:* soluções ácidas/básicas suaves (*EXP 01*) e água com fermento (*EXP 19*) podem ser neutralizadas e descartadas em pia com água corrente. Resíduos de *óleo* (*EXP 02*) e *gasolina* (*EXP 08*) *não* devem ser despejados no ralo, devendo ser recolhidos em recipientes fechados para descarte adequado em ponto de coleta ou retorno ao uso/laboratório.

// =====================================================================
//  SEÇÃO 6: FICHAS-RASCUNHO DOS 24 EXPERIMENTOS PROPOSTOS
// =====================================================================

= Fichas-Rascunho dos 24 Experimentos Propostos

A seguir, apresentam-se os rascunhos técnicos mínimos de cada experimento, estruturados para orientar a escolha das turmas e servir de base para os cadernos de campo dos grupos.

== Química e Transformações da Matéria (EXP 01 a EXP 08)

#ficha-exp(
  "EXP 01",
  "Indicador Ácido-Base Natural (Repolho Roxo)",
  "6º–7º ano",
  "Básico",
  "Química",
  "Arte (teoria das cores) e Matemática (escala numérica de pH).",
  "Como identificar se substâncias do cotidiano são ácidas, neutras ou básicas sem usar fitas comerciais?",
  "Folhas de repolho roxo, água quente, coador, copos transparentes, vinagre, limão, água, bicarbonato de sódio, sabão em pó dissolvido, leite e refrigerante.",
  "Preparar o extrato roxo (ferver ou triturar folhas com água). Distribuir porções iguais em copos transparentes, pingar uma substância teste em cada copo e ordenar as cores obtidas em uma escala visual do mais ácido ao mais básico. Convidar o público a prever a cor antes do teste.",
  "Pigmentos naturais (antocianinas) mudam de estrutura molecular e de cor conforme a concentração de íons H⁺ no meio.",
  seguranca: "Evitar água sanitária pura ou produtos corrosivos fortes; se usar produto de limpeza, optar por solução bem diluída e luvas."
)

#ficha-exp(
  "EXP 02",
  "Densidade em Camadas (Torre de Líquidos)",
  "6º–7º ano",
  "Básico",
  "Química",
  "Matemática (cálculo de razão d = m/V e gráficos de barras).",
  "Por que alguns líquidos não se misturam e formam camadas em uma ordem fixa?",
  "Proveta ou garrafa PET lisa transparente, mel, detergente, água com corante, óleo de cozinha, álcool colorido e pequenos objetos (parafuso, uva, tampa plástica, rolha).",
  "Despejar lentamente cada líquido pela parede do recipiente, do mais denso ao menos denso. Se houver balança e copo medidor, pesar 50 mL de cada líquido para calcular a densidade experimental. Soltar os objetos sólidos um a um e registrar em qual interface cada um estaciona.",
  "Densidade (massa por unidade de volume) e imiscibilidade entre substâncias polares e apolares.",
  seguranca: "Não descartar o óleo na pia após a feira; recolher em garrafa fechada para reciclagem."
)

#ficha-exp(
  "EXP 03",
  "Pasta de Dente de Elefante (Versão Segura)",
  "6º–8º ano",
  "Básico",
  "Química",
  "Biologia (ação de enzimas/catalase) e Matemática (cronometragem e altura).",
  "Como a temperatura ou a quantidade de catalisador altera a velocidade de uma reação química?",
  "Garrafa PET pequena, água oxigenada 10 ou 20 volumes, detergente líquido, corante alimentício, fermento biológico seco, água morna e bandeja de contenção.",
  "Dissolver o fermento em água morna (ativação). Na garrafa, misturar água oxigenada, detergente e corante. Adicionar a solução de fermento e cronometrar o tempo de subida da espuma e sua altura máxima. Repetir variando a temperatura da água (fria vs. morna) para comparar a velocidade.",
  "Decomposição acelerada do peróxido de hidrogênio (H₂O₂) catalisada pela enzima catalase, liberando gás oxigênio (O₂) retido pelo detergente.",
  seguranca: "Usar apenas H₂O₂ 10–20 volumes e bandeja plástica para conter a espuma; usar óculos de proteção."
)

#ficha-exp(
  "EXP 04",
  "Condutividade Elétrica de Soluções Iônicas",
  "8º–9º ano",
  "Intermediário",
  "Química",
  "Física (circuitos elétricos) e Biologia (íons e hidratação humana).",
  "Todas as misturas com água conduzem corrente elétrica da mesma maneira?",
  "Circuito simples com fonte/bateria de 9 V, LED ou lâmpada de baixa tensão, fios com garras jacaré, dois eletrodos (hastes de grafite ou pregos), béqueres, água destilada, água da torneira, sal de cozinha, açúcar, vinagre e limão.",
  "Montar um circuito aberto deixando os dois eletrodos livres para imersão. Testar cada solução separadamente e registrar o brilho da lâmpada/LED (nenhum, fraco, médio ou forte). Enxaguar os eletrodos com água limpa entre um teste e outro para evitar contaminação cruzada.",
  "Soluções iônicas (como NaCl em água) possuem íons livres capazes de transportar carga elétrica; soluções moleculares (como açúcar) não conduzem eletricidade de forma significativa.",
  seguranca: "Usar apenas pilhas ou baterias de baixa tensão (até 9 V); nunca ligar diretamente à tomada."
)

#ficha-exp(
  "EXP 05",
  "Ganho de Massa na Oxidação da Palha de Aço",
  "8º–9º ano",
  "Intermediário",
  "Química",
  "Matemática (diferença percentual de massa) e História (Lavoisier e leis ponderais).",
  "Quando a palha de aço 'queima', ela perde massa como a madeira ou ganha massa?",
  "Palha de aço seca (Bombril), balança digital de precisão (0,1 g ou 0,01 g), bateria de 9 V, bandeja metálica ou refratário de vidro.",
  "Soltar levemente os fios da palha de aço para aumentar o contato com o ar. Pesar a amostra sobre o recipiente e anotar a massa inicial. Encostar os dois polos da bateria por poucos segundos para iniciar a ignição controlada. Após resfriamento completo, pesar novamente e comparar as massas antes e depois.",
  "Oxidação do ferro (4 Fe + 3 O₂ → 2 Fe₂O₃): o oxigênio do ar incorpora-se ao metal sólido, explicando o aumento de massa aparente observado na balança.",
  seguranca: "Execução obrigatória sob supervisão docente, longe de papel ou plástico; usar bandeja resistente ao calor e óculos de proteção."
)

#ficha-exp(
  "EXP 06",
  "Foguete de Bicarbonato de Sódio e Vinagre",
  "7º–9º ano",
  "Intermediário",
  "Química e Física",
  "Matemática (gráfico quantidade de reagente vs. alcance/altura) e Física (3ª Lei de Newton).",
  "Qual proporção entre bicarbonato de sódio e vinagre gera o maior lançamento?",
  "Garrafa PET pequena (ou pote de filme plástico), rolha de cortiça bem ajustada, vinagre, bicarbonato de sódio, papel fino (guardanapo), fita crepe e base/suporte de lançamento.",
  "Enrolar o bicarbonato em um pequeno envelope de papel. Colocar o vinagre na garrafa, inserir o pacote sem molhar ainda, fechar firmemente com a rolha, inverter sobre a base e afastar-se rapidamente. Medir a altura estimada ou distância do voo em três testes variando a massa de bicarbonato.",
  "Reação ácido-base com liberação de gás carbônico (CO₂), gerando aumento de pressão interna; na expulsão da rolha e do gás, atua o princípio da ação e reação.",
  seguranca: "Realizar exclusivamente em área externa aberta, apontando para cima/longe do público, com perímetro isolado."
)

#ficha-exp(
  "EXP 07",
  "Pilha de Limão ou Batata (Eletroquímica)",
  "8º–9º ano",
  "Intermediário",
  "Química",
  "Física (tensão, corrente e associação em série/paralelo) e Matemática (tabelas de tensão).",
  "Quantas células de fruta em série são necessárias para acender um LED ou alimentar um relógio?",
  "4 a 6 limões ou batatas, parafusos/pregos galvanizados (zinco), moedas ou chapas de cobre, fios com garras jacaré, LED de baixo consumo (vermelho) ou relógio digital simples e multímetro (se disponível).",
  "Inserir um eletrodo de zinco e um de cobre em cada fruta sem que se encostem internamente. Ligar as frutas em série (zinco de uma ao cobre da próxima). Testar com 1, 2, 3 e 4 frutas em série, medindo a voltagem no multímetro ou observando o acendimento do LED.",
  "Conversão de energia química em elétrica por reação de oxirredução espontânea entre dois metais distintos imersos em um meio eletrolítico ácido/aquoso.",
  seguranca: "Não ingerir as frutas após o contato com metais e pregos oxidados."
)

#ficha-exp(
  "EXP 08",
  "Determinação do Teor de Etanol na Gasolina",
  "9º ano",
  "Avançado",
  "Química",
  "Matemática (porcentagem e regra de três) e Geografia (matriz de combustíveis no Brasil).",
  "Como verificar experimentalmente se o percentual de etanol na gasolina está dentro da faixa legal?",
  "Proveta graduada de 100 mL com tampa (ou tubo de vidro graduado), 50 mL de gasolina comum, 50 mL de solução aquosa de sal de cozinha (NaCl), conta-gotas e óculos de proteção.",
  "Colocar 50 mL de gasolina na proveta e registrar o volume inicial. Adicionar 50 mL de água salgada, tampar e inverter suavemente 10 vezes (evitando agitação excessiva). Deixar em repouso até a separação nítida das duas fases. Ler o aumento do volume da fase aquosa e calcular: % etanol = (volume transferido / 50) × 100.",
  "Polaridade molecular e interação por ligações de hidrogênio: o etanol é solúvel tanto na gasolina quanto na água, mas migra preferencialmente para a fase aquosa salina (efeito *salting-out*).",
  seguranca: "Substância inflamável e volátil: manipulação restrita ao docente em área bem ventilada, longe de faíscas ou calor; armazenar resíduo para descarte adequado."
)

== Física: Mecânica, Óptica, Pressão e Eletromagnetismo (EXP 09 a EXP 15)

#ficha-exp(
  "EXP 09",
  "Óptica com Laser (Reflexão, Refração e Fibra Óptica)",
  "8º–9º ano",
  "Intermediário",
  "Física",
  "Matemática (ângulos de incidência e reflexão) e Arte (iluminação e simetria).",
  "Como um feixe de luz muda de direção ao atingir espelhos ou atravessar água e jatos líquidos?",
  "Ponteira laser de baixa potência (Classe 2, \< 1 mW), espelho plano, transferidor, recipiente transparente com água e algumas gotas de leite (ou caixa com fumaça leve/pó de giz), garrafa PET com furo lateral.",
  "Estação A: incidir o laser em um espelho sobre transferidor e confirmar que o ângulo de incidência iguala o de reflexão. Estação B: direcionar o feixe para a água com gotas de leite e observar o desvio (refração). Estação C: apontar o laser através de uma garrafa cheia d'água alinhado ao furo lateral para demonstrar a reflexão interna total guiando a luz no jato d'água.",
  "Propagação retilínea da luz, leis da reflexão e refração (Snell-Descartes) e princípio físico utilizado na fibra óptica de telecomunicações.",
  seguranca: "Proibir qualquer direcionamento do feixe aos olhos; manter o trajeto do laser abaixo da altura da cintura e voltado para anteparo fosco."
)

#ficha-exp(
  "EXP 10",
  "Carrinho Movido a Ratoeira ou Gravidade (Competição)",
  "7º–9º ano",
  "Intermediário",
  "Física",
  "Matemática (média de distância e gráficos de desempenho) e Arte (design do chassi).",
  "Quais características de construção (tamanho da roda, atrito e alavanca) fazem o carrinho percorrer a maior distância?",
  "Ratoeira simples (ou pequeno peso preso a fio em polia/haste para versão gravitacional), palitos de picolé, espetos de madeira (eixos), tampinhas ou CDs (rodas), canudos (mancais), cola quente e barbante.",
  "Construir o chassi leve alinhando os eixos nos canudos para reduzir o atrito. Prender uma extremidade do barbante ao eixo motor (enrolando ao puxar a alavanca da ratoeira ou ao erguer o contrapeso) e a outra à fonte de energia. Testar na pista marcada com trena no pátio durante o desafio da feira e registrar a distância média em três lançamentos.",
  "Transformação de energia potencial (elástica na mola ou gravitacional no peso) em energia cinética de rotação e translação; influência do atrito e da vantagem mecânica.",
  seguranca: "Ao armar a ratoeira, orientar cuidado com os dedos e manter supervisão na preparação do lançamento."
)

#ficha-exp(
  "EXP 11",
  "Eletroímã com Prego ou Motor Homopolar Simples",
  "8º–9º ano",
  "Intermediário",
  "Física",
  "Matemática (regressão linear simples: nº de voltas vs. clipes levantados).",
  "O número de espiras de fio ao redor de um prego altera diretamente a força do eletroímã?",
  "Pilha AA/D (ou suporte de pilhas), fio de cobre esmaltado, prego grande de ferro, clipes metálicos pequenos, lixa fina (para descascar pontas do fio) e fita isolante.",
  "Enrolar o fio de cobre bem compacto no prego, deixando duas pontas lixadas para ligar aos polos da pilha. Testar com 20, 40 e 60 voltas, registrando em tabela quantos clipes o eletroímã consegue sustentar em cada configuração. Opcionalmente, montar ao lado um motor homopolar com pilha, ímã de neodímio e fio moldado em coração/espiral.",
  "Eletromagnetismo: corrente elétrica em um solenoide gera campo magnético proporcional ao número de espiras e à corrente; em presença de campo externo, surge força magnética (Lorentz).",
  seguranca: "Desconectar o fio após alguns segundos de uso para evitar aquecimento da pilha e do cobre."
)

#ficha-exp(
  "EXP 12",
  "Tensão Superficial e Barquinho Movido a Detergente",
  "6º–7º ano",
  "Básico",
  "Física e Química",
  "Arte (corte e design naval) e Matemática (comparação de distâncias).",
  "Como uma única gota de detergente consegue impulsionar um pequeno barco sem motor?",
  "Cartolina ou folha de EVA fina, tesoura, bacia rasa com água limpa, detergente líquido, conta-gotas, óleo de cozinha e álcool líquido.",
  "Recortar o barco em formato de seta com um pequeno recorte em 'V' na popa. Posicionar na borda da bacia com água parada e pingar uma gota de detergente no entalhe traseiro. Repetir trocando a água e testando óleo e álcool para comparar o deslocamento.",
  "As moléculas de água formam uma rede coesa (tensão superficial). O detergente atua como surfactante, quebrando rapidamente a tensão atrás do barco; a tensão maior à frente puxa o barco adiante.",
  seguranca: "Trocar a água da bacia entre os testes, pois qualquer traço de detergente impede o efeito nas tentativas seguintes."
)

#ficha-exp(
  "EXP 13",
  "Pêndulo Simples e Cálculo da Aceleração Gravitacional (g)",
  "9º ano",
  "Avançado",
  "Física",
  "Matemática (isolamento algébrico, raiz quadrada, média e erro percentual).",
  "É possível medir a aceleração da gravidade local usando apenas barbante, uma massa e um cronômetro?",
  "Suporte estável (tripé ou barra fixa), barbante inextensível, pequenas massas (porcas ou pesos de metal), régua/trena e cronômetro (ou celular).",
  "Montar pêndulos com três comprimentos distintos (ex.: 0,40 m; 0,60 m; 0,80 m). Puxar a massa com ângulo pequeno (< 15°), soltar e cronometrar 10 oscilações completas; dividir por 10 para obter o período médio $T$ (reduzindo erro humano). Calcular a gravidade por $g = (4 pi^2 L) / T^2$ e comparar com o valor de referência ($9,81 "m/s"^2$), discutindo fontes de erro. Testar também duas massas diferentes no mesmo comprimento para comprovar a independência da massa.",
  "Conservação de energia mecânica e movimento harmônico simples: para pequenas amplitudes, o período depende apenas do comprimento $L$ e da gravidade local $g$.",
  seguranca: "Fixar bem o suporte para evitar queda da massa durante a oscilação."
)

#ficha-exp(
  "EXP 14",
  "Pressão Atmosférica (Lata Esmagada ou Ovo na Garrafa)",
  "7º–8º ano",
  "Intermediário",
  "Física",
  "Geografia (sistemas de alta e baixa pressão na atmosfera).",
  "O ar ao nosso redor exerce força suficiente para amassar uma lata de alumínio?",
  "Lata de alumínio vazia, pequena quantidade de água, fonte de aquecimento branda (supervisionada), pinça metálica e bacia com água fria (ou versão com garrafa PET e água morna/gelada).",
  "Na versão segura com garrafa PET: colocar um pouco de água bem morna, agitar, tampar e resfriar com água gelada/gelo até observar a contração imediata. Na versão demonstrativa com lata (exclusivamente docente): aquecer 15 mL de água na lata até sair vapor e invertê-la bruscamente na água fria.",
  "Condensação rápida do vapor d'água reduz a pressão interna do recipiente; a pressão atmosférica externa torna-se muito superior e comprime as paredes.",
  seguranca: "Se envolver aquecimento de água ou chama, a operação é exclusiva do professor com pinça e luva térmica."
)

#ficha-exp(
  "EXP 15",
  "Câmara Escura de Orifício (Óptica Geométrica)",
  "7º–8º ano",
  "Básico",
  "Física",
  "Matemática (semelhança de triângulos) e Arte (princípio da fotografia pinhole).",
  "Por que a imagem projetada dentro de uma caixa com um pequeno furo aparece de cabeça para baixo?",
  "Caixa de sapato ou tubo de papelão vedado contra luz, papel vegetal (anteparo), papel-alumínio com furo feito por alfinete, fita isolante escura e fonte luminosa segura (lanterna de celular ou vela LED).",
  "Vedar totalmente a caixa; abrir uma face para o papel vegetal e outra para o furo pequeno no papel-alumínio. Apontar para o objeto iluminado e observar a imagem invertida. Medir o tamanho da imagem ao variar a distância entre o objeto e o orifício e registrar os dados.",
  "Propagação retilínea da luz: os raios provenientes do topo e da base do objeto cruzam-se no orifício, invertendo a projeção no anteparo.",
  seguranca: "Preferir lanterna ou tela luminosa em vez de vela com chama aberta."
)

== Biologia e Ciências da Vida (EXP 16 a EXP 21)

#ficha-exp(
  "EXP 16",
  "Modelo Tridimensional de Célula (Animal e Vegetal)",
  "6º ano",
  "Básico",
  "Biologia",
  "Arte (escultura, textura, legenda visual e reutilização de materiais).",
  "Quais estruturas diferenciam uma célula animal de uma célula vegetal?",
  "Materiais recicláveis/reutilizáveis (tampas, embalagens, papelão, massa de modelar caseira, EVA, lã, espuma) ou isopor reaproveitado, além de alfinetes e etiquetas para identificação.",
  "Construir um par de modelos comparativos (animal e vegetal) em escala proporcional, destacando membrana plasmática, citoplasma, núcleo, mitocôndrias, retículo e complexo golgiense — e, na vegetal, parede celular, vacúolo central e cloroplastos. Organizar legendas numeradas e um desafio rápido de 'ligar organela à função' para os visitantes.",
  "Organização celular básica e especialização das organelas; contraste estrutural entre células animais e vegetais.",
  seguranca: "Optar por materiais não perecíveis (evitar gelatina em eventos longos sem refrigeração)."
)

#ficha-exp(
  "EXP 17",
  "Efeito da Luz e do pH na Germinação de Sementes",
  "6º–7º ano",
  "Básico",
  "Biologia",
  "Matemática (tabela diária e gráfico de crescimento) e Língua Portuguesa (diário de bordo).",
  "Sementes germinam melhor na presença ou ausência de luz e sob água neutra ou ácida?",
  "Copos transparentes, algodão, sementes de feijão ou lentilha, água filtrada, água com gotas de vinagre, caixa de papelão (ambiente escuro) e régua.",
  "Iniciar o experimento 10 a 14 dias antes da feira. Montar quatro grupos com 5 sementes cada: (1) luz + água neutra; (2) escuro + água neutra; (3) luz + água acidificada; (4) controle extra com água salgada (opcional). Medir diariamente a altura do caule e a taxa de germinação (%) para exibir os vasos e os gráficos evolutivos na bancada.",
  "Fisiologia vegetal: influência de fatores abióticos (luz, água, pH e salinidade) na quebra de dormência e no desenvolvimento inicial da plântula.",
  seguranca: "Sem riscos relevantes; manter controle de umidade para evitar bolor excessivo."
)

#ficha-exp(
  "EXP 18",
  "Cromatografia em Papel (Tintas e Pigmentos Foliares)",
  "6º–8º ano",
  "Básico",
  "Biologia e Química",
  "Arte (decomposição de cores e pigmentos naturais).",
  "Uma canetinha preta ou uma folha verde possui apenas uma única cor em sua composição?",
  "Tiras de filtro de café de papel, canetinhas hidrográficas (preta, verde, marrom, roxa), folhas verdes/avermelhadas maceradas, copos baixos, lápis (suporte), água e álcool etílico.",
  "Traçar uma linha com a canetinha (ou aplicar o extrato concentrado da folha macerada com álcool) a cerca de 2 cm da base da tira de papel. Pendurar a tira para que apenas a ponta toque o solvente (água para canetinhas; álcool para folhas), sem mergulhar a mancha. Comparar os pigmentos separados ao longo do papel.",
  "Separação de misturas por diferença de solubilidade e afinidade entre fase estacionária (papel) e fase móvel (solvente), revelando clorofilas e carotenoides nas folhas.",
  seguranca: "Manter o frasco de álcool tampado após o uso e afastado de fontes de calor."
)

#ficha-exp(
  "EXP 19",
  "Respiração Celular / Fermentação com Leveduras",
  "7º–8º ano",
  "Intermediário",
  "Biologia",
  "Matemática (cálculo de circunferência dos balões ao longo do tempo).",
  "Qual substrato faz o fermento biológico produzir mais gás em menos tempo?",
  "4 garrafas PET pequenas, água morna, fermento biológico seco, açúcar comum, adoçante, farinha de trigo (ou sal), 4 balões de festa, barbante e régua.",
  "Preparar quatro garrafas com mesma quantidade de água morna e fermento: (A) controle sem substrato; (B) com açúcar; (C) com adoçante; (D) com sal ou farinha. Acoplar um balão vazio em cada boca e medir a circunferência a cada 5 minutos com barbante e régua, montando uma curva comparativa de crescimento.",
  "Leveduras são fungos unicelulares que metabolizam carboidratos simples (fermentação alcoólica), liberando gás carbônico (CO₂) que infla o balão.",
  seguranca: "Conferir se nenhum aluno tem alergia ao látex dos balões ou ao fermento biológico."
)

#ficha-exp(
  "EXP 20",
  "Fotossíntese com Discos de Folha de Espinafre",
  "7º–9º ano",
  "Intermediário",
  "Biologia",
  "Química (fonte de CO₂ pelo bicarbonato) e Matemática (taxa de flutuação por minuto).",
  "Como podemos observar a fotossíntese acontecendo ao vivo por meio da liberação de oxigênio?",
  "Folhas frescas de espinafre (ou outra folha verde escura), furador de papel, seringa de 10 mL sem agulha, água, bicarbonato de sódio, 1 gota de detergente, copos transparentes e luminária de mesa (fonte de luz).",
  "Cortar de 10 a 20 rodelas uniformes da folha usando o furador (evitando nervuras grossas). Retirar o ar interno dos discos com a seringa (pressionando e criando leve vácuo com solução de água + bicarbonato + gota de detergente) até que eles afundem. Transferir os discos para um copo com solução de bicarbonato sob a luz da luminária e outro copo mantido no escuro (controle). Cronometrar quantos discos voltam a flutuar a cada minuto.",
  "Com luz e CO₂ dissolvido (proveniente do bicarbonato), os cloroplastos realizam fotossíntese e liberam microbolhas de gás oxigênio (O₂) nos espaços internos da folha, reduzindo sua densidade aparente e fazendo-a flutuar.",
  seguranca: "Cuidado com o aquecimento prolongado da luminária e evitar lâmpadas incandescentes desprotegidas perto da mão dos alunos."
)

#ficha-exp(
  "EXP 21",
  "Extração de DNA de Morango",
  "8º–9º ano",
  "Intermediário",
  "Biologia e Química",
  "História (descoberta da estrutura do DNA) e Química (ação de detergente e álcool).",
  "É possível tornar visível a olho nu o material genético contido nas células de uma fruta?",
  "Morangos maduros (ou banana), saco plástico com fecho, água, sal de cozinha, detergente líquido transparente, filtro de café ou peneira fina, copo estreito e álcool etílico bem gelado.",
  "Amassar os morangos dentro do saco para romper as paredes celulares. Preparar solução de lise (água, uma pitada de sal e um pouco de detergente) e misturar suavemente ao purê (sem fazer muita espuma). Filtrar o líquido para um copo estreito e derramar lentamente álcool bem gelado pela parede do copo, formando duas fases. Observar o filamento esbranquiçado que se condensa na interface.",
  "O detergente rompe membranas lipídicas (celular e nuclear); o sal neutraliza cargas negativas do DNA, facilitando sua agregação; e o álcool gelado precipita o DNA, que é insolúvel nesse meio.",
  seguranca: "Não ingerir a solução; manter o álcool gelado em caixa térmica e sob atenção docente."
)

== Engenharia, Saneamento e Ciências da Terra (EXP 22 a EXP 24)

#ficha-exp(
  "EXP 22",
  "Filtro de Água Caseiro (Saneamento e Meio Ambiente)",
  "6º–7º ano",
  "Básico",
  "Ciências da Terra e Engenharia",
  "Geografia (acesso à água potável e saneamento no Brasil) e Biologia (doenças hídricas).",
  "Camadas de areia, cascalho e carvão ativado são suficientes para tornar a água barrenta potável?",
  "Garrafa PET cortada (funil invertido), algodão, carvão ativado granulado, areia fina lavada, areia grossa, cascalho/pedrinhas e amostra de água barrenta.",
  "Montar as camadas dentro da garrafa invertida (de baixo para cima: algodão, areia fina, carvão ativado, areia grossa e cascalho). Despejar a água turva no topo e comparar em dois copos transparentes a turbidez, cor e presença de partículas antes e depois da filtração. Explicar por que a filtração física melhora a aparência, mas exige fervura ou cloração para eliminar micro-organismos.",
  "Separação mecânica de misturas heterogêneas (filtração e adsorção de impurezas pelo carvão) e etapas simplificadas de uma Estação de Tratamento de Água (ETA).",
  seguranca: "Ressaltar expressamente ao público que a água filtrada no modelo não deve ser bebida."
)

#ficha-exp(
  "EXP 23",
  "Ponte de Macarrão ou Palitos de Picolé (Desafio Estrutural)",
  "7º–9º ano",
  "Intermediário",
  "Engenharia e Física",
  "Matemática (geometria de triângulos, rigidez e razão carga máxima/massa).",
  "Por que pontes usam estruturas em forma de triângulos (treliças) em vez de quadrados?",
  "Palitos de picolé (ou espaguete grosso), cola branca/cola quente, barbante, balança, suporte entre duas mesas, balde leve e pesos padronizados (garrafas com água ou sacos de areia medidos).",
  "Cada equipe projeta e constrói uma ponte respeitando um vão livre fixo (ex.: 40 cm) e um limite de material/massa. Pesar a ponte antes do teste. Durante a feira, suspender o balde no centro da ponte e acrescentar pesos gradualmente até a deformação ou ruptura. Calcular a *eficiência estrutural* (carga suportada / massa da ponte) e comparar geometrias de treliça.",
  "Distribuição de forças de tração e compressão em sólidos; estabilidade geométrica indeformável do triângulo em projetos de engenharia civil.",
  seguranca: "Manter área de segurança sob o balde e usar óculos de proteção no momento próximo à ruptura."
)

#ficha-exp(
  "EXP 24",
  "Estação Meteorológica de Baixo Custo (Termômetro, Barômetro e Anemômetro)",
  "6º–8º ano",
  "Intermediário",
  "Ciências da Terra e Física",
  "Geografia (elementos do clima e leitura de tempo) e Matemática (gráficos de séries temporais).",
  "Como construir e calibrar instrumentos caseiros para monitorar temperatura, pressão e vento na escola?",
  "Garrafa pequena, água, álcool etílico, corante, canudo transparente e massinha (termômetro); pote de vidro, balão cortado, elástico e palito (barômetro); 4 copinhos descartáveis, canudos/varetas, lápis com borracha e alfinete (anemômetro).",
  "Termômetro de álcool: preencher parcialmente a garrafa com mistura água-álcool colorida, vedar com massinha mantendo um canudo mergulhado e marcar a altura do líquido em diferentes temperaturas (água fria, ambiente e morna). Barômetro: esticar o balão sobre o pote vedado e colar um palito indicador que sobe/desce conforme variações de pressão atmosférica. Anemômetro: montar cruz giratória de copinhos sobre o eixo e contar rotações por minuto (RPM). Coletar dados durante uma semana antes da feira e expor os gráficos.",
  "Dilatação térmica de líquidos, variação da pressão atmosférica local e medida cinética da velocidade relativa do vento.",
  seguranca: "Manusear o álcool do termômetro com supervisão docente e evitar exposição solar direta excessiva que cause transbordamento."
)

// =====================================================================
//  SEÇÃO 7: INTERDISCIPLINARIDADE NA PRÁTICA
// =====================================================================

= Interdisciplinaridade na Prática: Pontes com Outras Disciplinas

Para que a feira funcione efetivamente como um projeto *integrado* — e não apenas como evento isolado do professor de Ciências —, recomenda-se envolver docentes de outras áreas por meio de pequenas entregas curriculares que já integram o planejamento regular das turmas (Tabela 4).

#figure(
  kind: table,
  caption: [Sugestões de articulação interdisciplinar para enriquecer a Feira de Ciências Integrada.],
  table(
    columns: (1.25fr, 2.35fr, 1.3fr),
    inset: 5.5pt,
    align: (left, left, left),
    stroke: 0.5pt + luma(120),
    fill: (_, y) => if y == 0 { luma(235) } else { white },
    [*Disciplina Parceira*], [*Entregas e Atividades Sugeridas*], [*Experimentos de Destaque*],
    [*Matemática*],
    [Tabulação de dados repetidos, cálculo de médias, porcentagens, razão carga/massa, conversão de unidades, ângulos e construção de gráficos de colunas ou linhas para os cartazes.],
    [EXP 02, 05, 08, 10, 11, 13, 17, 19, 20, 23 e 24.],
    [*Língua Portuguesa*],
    [Escrita do resumo do pôster, elaboração de títulos claros, revisão ortográfica, diário de bordo de experimentos contínuos e treino de oralidade para explicar ciência em linguagem acessível.],
    [Todos os experimentos (especialmente EXP 17 e 24).],
    [*Arte*],
    [Hierarquia visual e paleta de cores dos cartazes, escultura e legenda dos modelos de célula, acabamento criativo do chassi dos carrinhos e experimentação visual com luz e sombras.],
    [EXP 01, 09, 10, 12, 15, 16 e 18.],
    [*Geografia*],
    [Discussão sobre saneamento básico e qualidade da água, leitura de variáveis climáticas e previsão do tempo, matriz energética (etanol vs. gasolina) e fatores ambientais da germinação.],
    [EXP 08, 14, 17, 22 e 24.],
    [*História*],
    [Contextualização breve de marcos científicos nos pôsteres (ex.: Lavoisier e a conservação da massa, Galileu e o pêndulo, descoberta da célula e da estrutura do DNA, evolução da fotografia).],
    [EXP 05, 13, 15, 16 e 21.],
  )
)

// =====================================================================
//  SEÇÃO 8: AVALIAÇÃO FORMATIVA E RUBRICA
// =====================================================================

= Avaliação Formativa e Rubrica de Acompanhamento

Como se trata de um projeto de protagonismo discente no Ensino Fundamental, a avaliação deve valorizar o *processo de investigação* — e não apenas o sucesso visual no dia do evento. Um protótipo que sofreu ajustes ou apresentou variação experimental gera ótima aprendizagem quando o grupo sabe diagnosticar o motivo.

A Tabela 5 propõe uma rubrica simples de quatro critérios (com pontuação ilustrativa de 0 a 10, facilmente adaptável às médias bimestrais de cada escola).

#figure(
  kind: table,
  caption: [Rubrica formativa sugerida para acompanhamento e avaliação dos grupos.],
  table(
    columns: (1.25fr, 1.3fr, 1.35fr, 1.25fr),
    inset: 5pt,
    align: (left, left, left, left),
    stroke: 0.45pt + luma(130),
    fill: (_, y) => if y == 0 { luma(235) } else { white },
    [*Critério (Peso)*], [*Em Construção*], [*Satisfatório*], [*Destaque*],
    [*Rigor Científico* (3,0 pts)],
    [Apenas descreve o efeito visual, sem relacionar ao conceito estudado.],
    [Explica o conceito central corretamente e aponta a pergunta investigativa.],
    [Articula hipótese, variáveis, dados medidos e possíveis fontes de erro.],
    [*Execução e Segurança* (2,5 pts)],
    [Aparato incompleto ou uso inadequado das normas de segurança.],
    [Experimento funcional, bancada organizada e normas básicas seguidas.],
    [Excelente acabamento, testes-piloto documentados e postura exemplar.],
    [*Comunicação e Pôster* (2,5 pts)],
    [Leitura mecânica do cartaz ou informações confusas ao visitante.],
    [Pôster legível e explicação clara durante a visitação.],
    [Linguagem acessível, diálogo com o público e bom uso de gráficos/modelos.],
    [*Cooperação e Prazo* (2,0 pts)],
    [Participação desigual ou atrasos nas etapas semanais.],
    [Papéis divididos de forma aceitável e entrega dentro do prazo.],
    [Engajamento equilibrado de todos os membros e apoio mútuo na montagem.],
  )
)

// =====================================================================
//  SEÇÃO 9: VIABILIDADE LOGÍSTICA E CONSIDERAÇÕES FINAIS
// =====================================================================

= Viabilidade Logística e Considerações Finais

== Materiais de Apoio e Infraestrutura Mínima

O catálogo foi deliberadamente projetado com base em *materiais recicláveis, itens domésticos de baixo custo e acervo escolar básico* (mesas, cadeiras, cartolinas, réguas, tesouras, balanças simples, multímetro escolar se houver e tomadas de apoio apenas para luminária). Recomenda-se organizar um *mapa de bancadas* separando:
- *Área úmida/externa:* foguete de bicarbonato e vinagre (EXP 06), pasta de dente de elefante (EXP 03), filtro de água (EXP 22) e pista de testes dos carrinhos (EXP 10).
- *Área com pouca luz ou controlada:* óptica com laser (EXP 09), câmara escura (EXP 15) e fotossíntese com luminária (EXP 20).
- *Área central de circulação livre:* modelos de célula (EXP 16), germinação (EXP 17), estação meteorológica (EXP 24), indicador de repolho roxo (EXP 01), extração de DNA (EXP 21) e teste das pontes (EXP 23).

== Considerações Finais

A Feira de Ciências Integrada oferece um caminho estruturado para transformar a tradição expositiva das escolas em um espaço genuíno de investigação, colaboração e encontro entre disciplinas. Ao contemplar 24 experimentos escalonados do 6º ao 9º ano — combinando química cotidiana, física experimental, biologia observacional, engenharia de baixo custo e monitoramento meteorológico —, a proposta assegura diversidade temática, acessibilidade material e flexibilidade para adaptação à realidade de cada turma.

Mais do que premiar protótipos perfeitos, o êxito do projeto reside em despertar a curiosidade científica dos estudantes, fazê-los vivenciar a importância da medida, da segurança e do trabalho em equipe e evidenciar que a ciência se constrói em diálogo vivo com a matemática, a linguagem, a arte, o espaço geográfico e a história humana.

// =====================================================================
//  REFERÊNCIAS (ABNT NBR 6023:2018)
// =====================================================================

#v(1.0em)
#block(below: 0.7em, sticky: true)[
  #text(font: "Times New Roman", size: 11.5pt, weight: "bold")[REFERÊNCIAS]
]

#block[
  #set par(justify: false, leading: 0.56em, spacing: 0.75em, first-line-indent: 0cm)
  #set text(font: "Times New Roman", size: 10.5pt)

  BRASIL. Ministério da Educação. *Base Nacional Comum Curricular*: Educação é a Base. Brasília, DF: MEC, 2018.

  CHASSOT, Attico. Alfabetização científica: uma possibilidade para a inclusão social. *Revista Brasileira de Educação*, Rio de Janeiro, n. 22, p. 89-100, abr. 2003. DOI: `10.1590/S1413-24782003000100009`.

  DEWEY, John. *Experiência e educação*. Tradução de Anísio Teixeira. 3. ed. São Paulo: Companhia Editora Nacional, 1979.

  FREIRE, Paulo. *Pedagogia da autonomia*: saberes necessários à prática educativa. 25. ed. São Paulo: Paz e Terra, 2002.

  MORAN, José. Metodologias ativas para uma aprendizagem mais profunda. *In*: BACICH, Lilian; MORAN, José (org.). *Metodologias ativas para uma educação inovadora*: uma abordagem teórico-prática. Porto Alegre: Penso, 2018. Parte I.
]
