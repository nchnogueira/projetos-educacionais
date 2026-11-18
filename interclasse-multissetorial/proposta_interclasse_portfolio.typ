// =====================================================================
//  PROPOSTA PEDAGÓGICA E FUNDAMENTAÇÃO ACADÊMICA (PADRÃO ABNT)
//  Finalidade: Portfólio Docente — Desenho Instrucional e Prática Pedagógica Autoral
//  Autor: Prof. Nícolas Chenquel Nogueira (Ciências da Natureza)
//  Normas: ABNT NBR 6022, NBR 14724, NBR 10520, NBR 6023 e NBR 6024
// =====================================================================

#set document(
  title: "Interclasse Multissetorial no Ensino Fundamental: Proposta Pedagógica de Protagonismo Discente e Interdisciplinaridade sob o Modelo Titular–Reserva",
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
        align(left)[#emph[Portfólio Docente • Projeto Pedagógico Interdisciplinar: Interclasse Multissetorial]],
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
        align(left)[Prof. Nícolas Chenquel Nogueira • Ciências da Natureza e Educação Integral],
        align(right)[#emph[Projeto Piloto • Interclasse Multissetorial]],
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
      #text(font: "Times New Roman", size: 9pt, style: "italic", fill: luma(90))[Ensino Fundamental (Anos Finais) • Ciências da Natureza e Cultura Corporal]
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
    INTERCLASSE MULTISSETORIAL NO ENSINO FUNDAMENTAL: PROPOSTA PEDAGÓGICA DE PROTAGONISMO DISCENTE E INTERDISCIPLINARIDADE SOB O MODELO TITULAR–RESERVA
  ]
  #v(0.8em)
  #text(size: 11pt, weight: "bold")[Prof. Nícolas Chenquel Nogueira]\
  #text(size: 10pt, style: "italic")[Docente de Ciências da Natureza • Ensino Fundamental]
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
  *RESUMO:* O presente documento sistematiza o desenho metodológico, a fundamentação teórica e a viabilidade operacional de uma proposta pedagógica autoral para a reorganização dos jogos interclasses no Ensino Fundamental (Anos Finais), abrangendo as modalidades de handebol, futsal e queimado em um contexto escolar de quatro turmas. A iniciativa nasce da observação empírica de que o modelo tradicional de torneio escolar concentra o protagonismo exclusivamente nos estudantes com maior afinidade esportiva, gerando absenteísmo ou ociosidade entre alunos com perfis comunicativos, analíticos, artísticos ou organizacionais. Inspirado na arquitetura multiprofissional dos grandes eventos olímpicos e no modelo pedagógico *Sport Education*, o projeto propõe um piloto enxuto estruturado em quatro frentes de trabalho discente: (1) Organização e Fluxo, responsável pelo microfone central, chamada das equipes e gestão de materiais; (2) Mesários e Dados, encarregada da cronometragem, placar, súmula e estatísticas; (3) Imprensa e Mídia, voltada à narração, comentários, entrevistas pré e pós-jogo e registro fotográfico e audiovisual; e (4) Saúde e Hidratação, articulada diretamente à área de Ciências da Natureza no cuidado ao bem-estar físico e na mediação da estação "Ciência no Esporte", somada a uma oficina transversal de cartazes de torcida na disciplina de Arte. Para compatibilizar o porte reduzido de quatro turmas com a dupla participação de estudantes-atletas, institui-se a escala cruzada *Titular–Reserva* (nove a dez postos ativos sustentados por dezoito a vinte estudantes, com crachás transferíveis). Fundamentado em Paulo Freire, John Dewey, José Moran, Paulo Blikstein, Elenor Kunz, Mauro Betti, Camila Amato e colaboradores, e Attico Chassot, o projeto alinha-se às Competências Gerais 2, 4, 8, 9 e 10 e a habilidades verificadas da Base Nacional Comum Curricular (BNCC) em Educação Física, Ciências da Natureza, Língua Portuguesa, Matemática e Arte, demonstrando alta exequibilidade logística.

  #v(4pt)
  *Palavras-chave:* Interclasse Escolar. Protagonismo Discente. Interdisciplinaridade. Ciências da Natureza. Base Nacional Comum Curricular.
]

// =====================================================================
//  SEÇÃO 1: INTRODUÇÃO E JUSTIFICATIVA PEDAGÓGICA
// =====================================================================

= Introdução e Justificativa Pedagógica

Os jogos interclasses constituem uma das tradições mais mobilizadoras do calendário escolar brasileiro. Em modalidades coletivas populares no Ensino Fundamental — como o futsal, o handebol e o queimado —, a quadra transforma-se em espaço privilegiado de convivência, cooperação, gestão de conflitos e entusiasmo comunitário. Contudo, a observação atenta da dinâmica cotidiana desses eventos revela uma limitação estrutural recorrente: quando o interclasse é concebido exclusivamente sob a lógica da competição em quadra, uma parcela expressiva dos estudantes permanece à margem da experiência formativa.

Alunos que não se identificam com esportes coletivos, que apresentam menor desenvoltura motora ou que experimentam timidez diante da exposição física tendem a faltar nos dias do torneio ou a permanecer em posição passiva nas arquibancadas. Sob a ótica da Educação Integral, essa exclusão silenciosa representa um desperdício pedagógico. Um evento esportivo real — a exemplo de uma edição dos Jogos Olímpicos — não se sustenta apenas pelos atletas em disputa; ele depende de uma rede complexa e interdependente de frentes de trabalho que envolvem logística, cronometragem, estatística, comunicação jornalística, saúde, hidratação e gestão de fluxos.

Diante desse diagnóstico, o presente projeto propõe ressignificar o interclasse escolar por meio de um *modelo piloto multissetorial*, concebido especificamente para a realidade de escolas com quatro turmas participantes. Em vez de substituir a prática esportiva, a proposta amplia o conceito de participação: o estudante que não deseja competir em quadra encontra espaço legítimo de autoria nos bastidores, na mesa de dados, na cobertura midiática ou no apoio à saúde; simultaneamente, o estudante-atleta também pode assumir papéis organizacionais nas partidas em que sua turma não está jogando, por meio de um sistema econômico de revezamento entre titulares e reservas.

Justifica-se, portanto, a construção de uma intervenção interdisciplinar que converte o interclasse em um laboratório vivo de cidadania, comunicação, raciocínio quantitativo e letramento científico aplicado ao cotidiano corporal dos adolescentes.

// =====================================================================
//  SEÇÃO 2: FUNDAMENTAÇÃO TEÓRICA
// =====================================================================

= Fundamentação Teórica

A estruturação pedagógica do Interclasse Multissetorial apoia-se em três eixos teóricos complementares que deslocam o estudante da condição de espectador passivo para a de sujeito ativo do processo educativo.

== Protagonismo Discente, Controle Social e Aprendizagem Ativa

Na perspectiva freireana, uma prática educativa comprometida com a emancipação exige que os educandos deixem a condição de meros objetos receptores e atuem como "reais sujeitos da construção e da reconstrução do saber ensinado, ao lado do educador, igualmente sujeito do processo" (FREIRE, 2002, p. 13). O autor enfatiza que o respeito à autonomia e à dignidade de cada estudante constitui "um imperativo ético e não um favor que podemos ou não conceder uns aos outros" (FREIRE, 2002, p. 25). Ao transpor essa ética para o ambiente escolar contemporâneo, Blikstein (2016, p. 854) adverte que discursos genéricos de emancipação não bastam: a pedagogia freireana só sobrevive quando permeia as escolhas cotidianas sobre "quem tem voz, quem decide", substituindo o papel puramente disciplinador do docente pela construção de espaços produtivos e democráticos — inclusive em frentes como planejamento de entrevistas, elaboração de roteiros e expressão pública.

Essa visão converge diretamente com a análise da experiência escolar desenvolvida por John Dewey (1979, p. 48–51). Ao examinar o funcionamento dos jogos coletivos como paradigma de organização comunitária, o filósofo observa que mesmo no jogo competitivo há partilha de uma experiência em comum (DEWEY, 1979, p. 48), na qual a ordem não emana do arbítrio pessoal do adulto, mas das próprias regras e responsabilidades da atividade em curso (p. 49):

#citacao-longa[
  Temos, portanto, que concluir que nas chamadas escolas novas, a fonte primária de controle social está na própria natureza do trabalho organizado como um cometimento social, em que todos os indivíduos têm oportunidade de contribuir e pelo qual todos se sentem responsáveis. (DEWEY, 1979, p. 51).
]

No interclasse tradicional, o professor centraliza o apito, o cronômetro, a tabela e o microfone, reduzindo a margem de contribuição dos não atletas. Quando a escola reorganiza o torneio como um "cometimento social" partilhado, materializa também o princípio das metodologias ativas formulado por Moran (2018), que privilegiam o papel protagonista do aluno mediante seu "envolvimento direto, participativo e reflexivo em todas as etapas do processo, experimentando, desenhando, criando, com orientação do professor".

== O Esporte Escolar como Fenômeno Sociocultural e Multiplicidade de Papéis

Na Educação Física brasileira, a crítica à redução tecnicista do esporte escolar possui sólida tradição teórica. Kunz (1999, p. 38) questiona a visão restrita que limita a área à melhoria da aptidão física, ao ensino mecânico de gestos esportivos ou à mera descontração lúdica, defendendo que a escola deve esclarecer as dimensões culturais do movimento humano para "transcender ao sentido imanente destas atividades culturais" e contribuir efetivamente para a formação da cidadania e para um projeto político-pedagógico emancipatório.

Em diálogo direto com a presença das comunicações na cultura juvenil, Betti (2010, p. 138–139) aponta que a difusão midiática tornou a cultura corporal de movimento publicamente partilhada entre "praticantes" e "não-praticantes" (p. 138). Para o autor, cabe à escola propiciar a apropriação crítica desse universo, tratando os produtos e processos das mídias como "objetos e meios de educação, visando preparar os alunos para estabelecerem com elas uma relação crítica e criativa" (BETTI, 2010, p. 139). Ao criar uma frente de *Imprensa e Mídia* operada pelos próprios estudantes, o interclasse converte o espetáculo esportivo em exercício concreto de leitura crítica e autoria comunicativa.

Essa arquitetura encontra respaldo empírico na literatura internacional e nacional sobre o modelo *Sport Education* (Educação Esportiva), originalmente proposto por Daryl Siedentop. Conforme analisam Amato et al. (2022, p. 2), o esporte constitui um fenômeno sociocultural com múltiplos personagens, permitindo explorar aprendizagens que "transcendem o papel do(a) jogador(a)" por meio de funções como árbitro, treinador e torcedor. Em pesquisa-ação conduzida no Brasil com esportes de invasão, os autores demonstram que a diversificação de papéis "oportuniza também aos(às) alunos(as) menos habilidosos(as) uma possibilidade de intervir no jogo, mesmo que não seja como jogador(a)" (AMATO et al., 2022, p. 12), ampliando a motivação, o senso de responsabilidade e a inclusão escolar.

== Alfabetização Científica e Interdisciplinaridade no Cotidiano Escolar

A liderança do docente de Ciências da Natureza como articulador do piloto apoia-se na concepção de alfabetização científica defendida por Chassot (2003, p. 91–93). O autor compreende a ciência como "uma linguagem para facilitar nossa leitura do mundo natural" (p. 93), ressaltando que dominar essa linguagem constitui via indispensável de *inclusão social* (p. 93) e capacita os estudantes a orientar transformações cotidianas em direção a "melhores condições de vida" (CHASSOT, 2003, p. 91–92).

Durante um torneio de handebol, futsal e queimado, o organismo dos participantes sofre alterações fisiológicas imediatas — elevação da frequência cardíaca, aumento da taxa metabólica, sudorese e perda hídrica. A criação da frente de *Saúde e Hidratação* transforma esses fenômenos em investigação acessível fora do laboratório tradicional: os alunos organizam a reposição hídrica dos colegas e conduzem aferições simples de pulso em repouso e após o esforço físico, articulando conceitos biológicos e térmicos à prática consciente de autocuidado.

De modo complementar, o projeto convoca explicitamente outras áreas do conhecimento. Em *Língua Portuguesa (Linguagens)*, os estudantes exercitam a oralidade, a pauta e condução de entrevistas pré e pós-jogo, a narração descritiva em tempo real e a criação de *slogans*. Em *Matemática*, a frente de *Mesários e Dados* e a tabulação posterior das aferições fisiológicas mobilizam variáveis de jogo, cálculo de saldo, porcentagens, médias aritméticas e leitura de tabelas e gráficos. Em *Arte*, o evento propicia a prática da fotografia esportiva, o design de crachás funcionais e a produção visual de cartazes de torcida.

// =====================================================================
//  SEÇÃO 3: ALINHAMENTO NORMATIVO À BASE NACIONAL COMUM CURRICULAR (BNCC)
// =====================================================================

= Alinhamento Normativo à Base Nacional Comum Curricular (BNCC)

A proposta articula-se organicamente às diretrizes da Base Nacional Comum Curricular (BRASIL, 2018), assumindo a concepção da Educação Física segundo a qual as práticas corporais são "textos culturais passíveis de leitura e produção" e o esporte escolar é "passível de recriação por quem se envolve com ele" (BRASIL, 2018, p. 214–215), em convergência com o compromisso das Ciências da Natureza com o letramento científico (p. 321) e com o "autocuidado com seu corpo e o respeito com o do outro, na perspectiva do cuidado integral à saúde física" (BRASIL, 2018, p. 343).

No plano das *Competências Gerais da Educação Básica* (BRASIL, 2018, p. 9–10), o projeto mobiliza prioritariamente:
- *Competência Geral 2 (Pensamento científico, crítico e criativo):* exercitada na coleta e leitura de estatísticas de jogo, na investigação da frequência cardíaca pós-esforço e na resolução ágil de imprevistos logísticos;
- *Competência Geral 4 (Comunicação):* desenvolvida nas linguagens verbal, visual e sonora por meio da locução de fluxo, narração esportiva, entrevistas e cartazes visuais;
- *Competência Geral 8 (Autoconhecimento e autocuidado):* trabalhada diretamente na gestão da hidratação, no aquecimento e no apoio preventivo ao bem-estar físico;
- *Competência Geral 9 (Empatia e cooperação) e Competência Geral 10 (Responsabilidade e cidadania):* consolidadas pela escala solidária entre titulares e reservas de turmas distintas e pela atuação ética e inclusiva.

A Tabela 1 sintetiza a convergência interdisciplinar entre as frentes do piloto e as habilidades auditadas na BNCC.

#figure(
  kind: table,
  caption: [Articulação entre as frentes do Interclasse Multissetorial e as áreas/habilidades da BNCC (Anos Finais).],
  table(
    columns: (1.2fr, 1.3fr, 2.3fr),
    inset: 6pt,
    align: (left, left, left),
    stroke: 0.5pt + luma(120),
    fill: (_, y) => if y == 0 { luma(235) } else { white },
    [*Frente do Piloto*], [*Área / Componente*], [*Articulação Curricular e Habilidades (BNCC)*],
    [Organização e Fluxo],
    [Educação Física / Vida Escolar],
    [Vivência de papéis organizacionais e gestão coletiva de eventos esportivos (`EF67EF03`, `EF89EF01`); prática respeitosa às regras de convivência (`EF67EF04`).],
    [Mesários e Dados],
    [Matemática / Educação Física],
    [Leitura de variáveis e frequências em tabelas/gráficos (`EF06MA31`), cálculo de médias estatísticas e relatórios (`EF07MA35`, `EF07MA36`) e domínio das regras esportivas (`EF67EF04`).],
    [Imprensa e Mídia],
    [Língua Portuguesa / Arte],
    [Produção de entrevistas, comentários e notícias para áudio/vídeo (`EF69LP06`, `EF69LP10`, `EF69LP39`); integração audiovisual, fotografia e criação colaborativa (`EF69AR03`, `EF69AR05`).],
    [Saúde e Hidratação],
    [Ciências da Natureza],
    [Compreensão da organização sistêmica do corpo humano (`EF06CI06`), interação neuromuscular na movimentação (`EF06CI09`) e equilíbrio térmico no esforço físico (`EF07CI02`).],
    [Ação Transversal (Torcida)],
    [Arte / Língua Portuguesa],
    [Criação colaborativa de cartazes e estandartes de torcida explorando cor, escala, forma e espaço (`EF69AR04`, `EF69AR06`) associados a *slogans* positivos.],
  )
)

// =====================================================================
//  SEÇÃO 4: ARQUITETURA DO PILOTO E SISTEMA TITULAR–RESERVA
// =====================================================================

= Arquitetura do Piloto: As Quatro Frentes e o Sistema Titular–Reserva

Para evitar o sobredimensionamento administrativo em um contexto escolar enxuto de *quatro turmas*, o piloto foi deliberadamente desenhado com foco operacional máximo. Frentes adicionais mais complexas (como comitês externos de pontuação ou brigadas ambientais extensas) foram suprimidas nesta etapa inicial, concentrando os esforços em quatro núcleos essenciais para que os jogos de handebol, futsal e queimado ocorram com fluidez, segurança e engajamento.

== Dimensionamento da Equipe e Regra do Cruzamento de Turmas

Um desafio recorrente em escolas menores é que muitos alunos interessados em colaborar na organização também integram as equipes esportivas de suas respectivas turmas. Para não obrigar o estudante a escolher entre jogar e atuar nos bastidores, adota-se o modelo *Titular–Reserva*: cada posto de trabalho conta com um titular e um reserva, mantendo *9 a 10 alunos em atuação simultânea* durante cada partida, sustentados por uma equipe total de *18 a 20 estudantes*.

A condição operacional indispensável desse sistema é o *cruzamento de turmas*: o titular e o seu respectivo reserva devem pertencer a turmas diferentes (por exemplo, se o Titular da súmula pertence à Turma A, seu Reserva deve pertencer à Turma C ou D). Desse modo, sempre que a Turma A estiver em quadra, o Reserva encontra-se disponível para assumir a função sem desfalcar a mesa ou o posto de trabalho.

#figure(
  kind: table,
  caption: [Distribuição enxuta de postos e estimativa de estudantes no modelo Titular–Reserva (4 turmas).],
  table(
    columns: (1.35fr, 1.85fr, 0.9fr, 0.9fr),
    inset: 6pt,
    align: (left, left, center, center),
    stroke: 0.5pt + luma(120),
    fill: (_, y) => if y == 0 { luma(235) } else { white },
    [*Frente de Trabalho*], [*Funções Específicas*], [*Em Atuação (por jogo)*], [*Total (Titular + Reserva)*],
    [*1. Organização e Fluxo*],
    [Locutor de fluxo/chamada (1T + 1R); Apoio de coletes e bolas (1T + 1R).],
    [2 alunos],
    [4 alunos],
    [*2. Mesários e Dados*],
    [Cronômetro e placar (1T + 1R); Súmula e estatísticas básicas (1T + 1R).],
    [2 alunos],
    [4 alunos],
    [*3. Imprensa e Mídia*],
    [Narrador (1T + 1R); Comentarista (1T + 1R); Jornalista de quadra (1T + 1R); Foto e cinegrafista (1T + 1R).],
    [3 a 4 alunos],
    [6 a 8 alunos],
    [*4. Saúde e Hidratação*],
    [Posto de hidratação (1T + 1R); Apoio de bem-estar e "Ciência no Esporte" (1T + 1R).],
    [2 alunos],
    [4 alunos],
    [*Total Geral*],
    [Cobertura integral de quadra, dados, mídia e saúde.],
    [*9 a 10*],
    [*18 a 20*],
  )
)

== Atribuições Detalhadas de Cada Frente

=== Frente 1: Organização e Fluxo
Responsável pela cadência temporal do evento fora das quatro linhas. O *Locutor de Fluxo* opera com o cronograma impresso de todas as partidas e utiliza o microfone central nos intervalos para convocar as próximas equipes com antecedência de cinco a dez minutos, evitando atrasos na tabela. O *Apoio de Materiais* assegura que os times entrem em quadra já uniformizados com coletes e recolhe bolas e equipamentos ao final de cada jogo, preparando imediatamente a quadra para a modalidade seguinte.

=== Frente 2: Mesários e Dados
Atua de forma fixa na mesa de controle da quadra. O responsável por *Cronômetro e Placar* controla o tempo regulamentar (com sinalização de encerramento em alinhamento com o professor-árbitro) e mantém o placar visível ao público. O responsável por *Súmula e Estatísticas* registra a escalação, o escore oficial, as faltas e os destaques individuais (artilharia e defesas), alimentando tanto o chaveamento do torneio quanto a equipe de Imprensa.

=== Frente 3: Imprensa e Mídia
Confere visibilidade e memória afetiva ao interclasse. O *Narrador* e o *Comentarista* conduzem a transmissão ao vivo das partidas (com prioridade para jogos decisivos ou blocos alternados), enquanto o *Jornalista* e o *Cinegrafista/Fotógrafo* atuam em dupla na lateral da quadra: realizam entrevistas breves (cerca de 30 segundos) no pré-jogo (expectativa das equipes) e no pós-jogo (balanço da partida), além de registrar os melhores lances e os bastidores das demais frentes. Caso haja menor número de inscritos nessa frente, a dupla de narração e comentário pode revezar-se como reserva mútua, reduzindo a equipe total de oito para seis estudantes.

=== Frente 4: Saúde e Hidratação (Frente de Ciências)
Conecta o cuidado corporal à investigação científica escolar. O responsável pelo *Posto de Hidratação* organiza os galões ou bebedouros disponíveis, controla o fluxo nos intervalos e orienta os atletas quanto à reposição hídrica antes e após os jogos. O responsável por *Bem-Estar e "Ciência no Esporte"* mantém o acesso organizado à bolsa térmica com gelo e ao kit básico de curativos — acionando imediatamente um docente ou a coordenação em qualquer intercorrência — e conduz uma atividade prática breve: medir a frequência cardíaca de atletas voluntários em repouso e logo após a partida, registrando os valores em um cartaz comparativo exposto no pátio.

== Protocolo do Crachá Transferível e Uso do Microfone

Para eliminar a necessidade de confecção de dezenas de credenciais nominais e facilitar a visualização por parte dos professores, adota-se o *crachá como bastão de revezamento*. São produzidos apenas *10 crachás funcionais* (identificados pelo cargo, como *Mesário – Placar*, *Repórter*, *Fluxo* ou *Saúde*). O estudante que porta o crachá está oficialmente em serviço; cinco minutos antes de entrar em quadra como atleta, ele entrega o crachá físico ao seu Reserva, formalizando a troca de turno.

Quanto ao uso compartilhado do áudio, estabelece-se uma regra objetiva: durante a bola rolando, a prioridade do microfone pertence à *Imprensa* (narração e comentários); assim que o árbitro encerra a partida, a palavra retorna imediatamente à *Organização e Fluxo* para a chamada dos próximos times, enquanto o jornalista grava sua entrevista na lateral da quadra.

// =====================================================================
//  SEÇÃO 5: DESENHO METODOLÓGICO E FLUXO OPERACIONAL
// =====================================================================

= Desenho Metodológico e Fluxo Operacional

A implementação do piloto organiza-se em três etapas sequenciais, pensadas para minimizar a carga administrativa dos professores envolvidos (em especial Ciências da Natureza e Educação Física):

+ *Etapa Pré-Evento (Sensibilização e Escala Cruzada):* Em uma intervenção breve nas quatro turmas (15 a 20 minutos), apresenta-se o conceito do Interclasse Multissetorial e abre-se a ficha de inscrição por frentes de interesse. Os docentes validam as duplas *Titular–Reserva* garantindo o cruzamento de turmas e realizam uma reunião rápida de 30 minutos no contraturno ou intervalo para alinhar o uso do cronômetro, o preenchimento da súmula, a etiqueta das entrevistas e os cuidados básicos do posto de hidratação.
+ *Etapa Durante o Evento (Execução em Ciclo Contínuo):* Nos jogos de handebol, futsal e queimado, os professores mantêm o foco na arbitragem, na segurança e na mediação pedagógica geral, enquanto as quatro frentes operam de maneira semi-autônoma. A transição entre partidas segue um roteiro fixo: apito final $->$ recolhimento de coletes (Fluxo) e registro de súmula (Mesários) $->$ entrevista rápida (Imprensa) e reposição de água/medição de pulso (Saúde) $->$ chamada das próximas turmas no microfone (Fluxo).
+ *Etapa Pós-Evento (Culminância e Devolutiva):* Após o encerramento das finais, o material produzido pela Imprensa (fotos, trechos de entrevistas e cartaz de frequência cardíaca da frente de Ciências) é reunido em um mural físico ou boletim digital da escola, valorizando publicamente não apenas as turmas campeãs em quadra, mas o trabalho das equipes que tornaram o evento possível. Em aula posterior de Matemática ou Ciências, os dados coletados em súmula e no posto de hidratação podem ainda ser convertidos em gráficos simples pelas turmas.

== Integração com a Disciplina de Arte: Oficina de Cartazes de Torcida

Para ampliar o alcance participativo aos estudantes que permanecerão nas arquibancadas — sem sobrecarregar a escala enxuta de 18 a 20 alunos das quatro frentes operacionais —, propõe-se uma articulação direta com a disciplina de *Arte* nas aulas que antecedem o interclasse. Cada uma das quatro turmas organiza uma oficina de produção de *cartazes e estandartes de torcida*, orientada pelo docente da área.

Nessa atividade, os estudantes trabalham conteúdos próprios da linguagem visual aplicados a um contexto real: escolha de paleta de cores representativa da turma, contraste cromático para leitura à distância, hierarquia tipográfica, criação de emblemas ou mascotes e diagramação equilibrada. Em diálogo com *Língua Portuguesa*, os alunos também elaboram *slogans* curtos e criativos voltados ao incentivo positivo, reforçando a cultura de respeito aos adversários e à arbitragem. No dia do torneio, os cartazes compõem a ambientação das arquibancadas, são registrados pela equipe de *Imprensa e Mídia* e integram o mural de culminância no pátio escolar.

// =====================================================================
//  SEÇÃO 6: AVALIAÇÃO FORMATIVA E VIABILIDADE LOGÍSTICA
// =====================================================================

= Avaliação Formativa e Viabilidade Logística

== Critérios de Avaliação Formativa

Por tratar-se de uma proposta piloto voltada ao protagonismo juvenil e à interdisciplinaridade, a avaliação assume caráter estritamente *formativo e processual*, sem caráter punitivo. Observam-se quatro indicadores qualitativos: (a) *assiduidade e pontualidade* na assunção dos postos e nas trocas entre Titular e Reserva; (b) *cooperação e respeito* na interação com atletas, arbitragem e colegas de outras turmas; (c) *clareza comunicativa e organização* nos registros de súmula, locução e entrevistas; e (d) *curiosidade investigativa* na coleta e interpretação dos dados fisiológicos simples conduzidos pela frente de Saúde e Ciências.

Ao término do evento, recomenda-se uma breve roda de escuta (10 a 15 minutos) com os 18 a 20 participantes para levantar dificuldades operacionais, ajustar o dimensionamento das frentes e avaliar a viabilidade de expansão do modelo em edições futuras.

== Recursos Materiais e Exequibilidade

A proposta destaca-se pela *baixa fricção logística e custo próximo de zero*, utilizando integralmente a infraestrutura já existente na unidade escolar:

- *Organização e Fluxo:* 1 microfone/caixa de som da escola, cronograma impresso dos jogos, coletes e bolas das modalidades.
- *Mesários e Dados:* 2 pranchetas, súmulas impressas, canetas, 1 cronômetro (ou aplicativo em aparelho institucional) e placar de mesa (ou quadro branco portátil).
- *Imprensa e Mídia:* 1 aparelho celular ou câmera institucional sob responsabilidade da equipe (com observância às normas escolares de uso de imagem).
- *Saúde e Hidratação:* garrafões ou acesso ao bebedouro próximo à quadra, bolsas térmicas com gelo, kit simples de curativos e 1 oxímetro portátil ou cronômetro para aferição de pulso na estação de Ciências.
- *Identificação:* 10 crachás funcionais reutilizáveis em papel cartão plastificado e cordão simples, reaproveitáveis em edições posteriores.
- *Oficina de Cartazes (Arte):* papel pardo ou cartolina, pincéis atômicos, tintas e lápis de cor já disponíveis no acervo escolar de Artes.

// =====================================================================
//  SEÇÃO 7: CONSIDERAÇÕES FINAIS
// =====================================================================

= Considerações Finais

A reorganização do interclasse escolar sob a lógica multissetorial demonstra que é possível transformar uma atividade tradicional do calendário letivo em uma experiência genuína de Educação Integral sem exigir grandes investimentos financeiros ou estruturas complexas. Ao reconhecer que um evento esportivo demanda inteligência logística, precisão numérica, expressão midiática e cuidado científico com a saúde, a escola amplia o conceito de pertencimento e oferece oportunidades concretas de protagonismo a estudantes que frequentemente permaneciam invisibilizados nas arquibancadas.

No contexto específico de quatro turmas, a adoção do modelo *Titular–Reserva* com cruzamento entre salas e uso de crachás transferíveis garante equilíbrio entre economia de pessoal e flexibilidade para os alunos-atletas. Para a área de Ciências da Natureza, o projeto consolida uma ponte fecunda entre teoria e vivência corporal, inserindo o letramento científico no coração de um dos momentos mais significativos da cultura juvenil escolar.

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

  AMATO, Camila; OLIVEIRA, Eduardo Rodrigues de; LEONARDI, Thiago José; GINCIENE, Guy. Aprendizagens emergentes dos diferentes papéis desempenhados pelos alunos no modelo *Sport Education*. *Movimento*, Porto Alegre, v. 28, e28015, 2022. DOI: `10.22456/1982-8918.114101`.

  BETTI, Mauro. Imagens em avalia-ação: uma pesquisa-ação sobre o uso de matérias televisivas em aulas de educação física. *Educar em Revista*, Curitiba, n. especial 2, p. 137-152, 2010. DOI: `10.1590/S0104-40602010000500008`.

  BLIKSTEIN, Paulo. Viagens em Troia com Freire: a tecnologia como um agente de emancipação. *Educação e Pesquisa*, São Paulo, v. 42, n. 3, p. 837-856, jul./set. 2016. DOI: `10.1590/S1517-970220164203003`.

  BRASIL. Ministério da Educação. *Base Nacional Comum Curricular*: Educação é a Base. Brasília, DF: MEC, 2018.

  CHASSOT, Attico. Alfabetização científica: uma possibilidade para a inclusão social. *Revista Brasileira de Educação*, Rio de Janeiro, n. 22, p. 89-100, abr. 2003. DOI: `10.1590/S1413-24782003000100009`.

  DEWEY, John. *Experiência e educação*. Tradução de Anísio Teixeira. 3. ed. São Paulo: Companhia Editora Nacional, 1979.

  FREIRE, Paulo. *Pedagogia da autonomia*: saberes necessários à prática educativa. 25. ed. São Paulo: Paz e Terra, 2002.

  KUNZ, Elenor. Esclarecimento e emancipação: pressupostos de uma teoria educacional crítica para a Educação Física. *Movimento*, Porto Alegre, v. 5, n. 10, p. 35-39, 1999. DOI: `10.22456/1982-8918.2456`.

  MORAN, José. Metodologias ativas para uma aprendizagem mais profunda. *In*: BACICH, Lilian; MORAN, José (org.). *Metodologias ativas para uma educação inovadora*: uma abordagem teórico-prática. Porto Alegre: Penso, 2018. Parte I.
]
