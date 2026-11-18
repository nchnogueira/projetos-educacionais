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
  leading: 0.95em,
  spacing: 1.15em,
  first-line-indent: (amount: 1.25cm, all: true),
)

// Numeração progressiva de seções (ABNT NBR 6024)
#set heading(numbering: "1.1")

#show heading.where(level: 1): it => {
  v(1.2em)
  block(
    below: 0.9em,
    text(font: "Times New Roman", size: 12pt, weight: "bold")[
      #if it.numbering != none [#counter(heading).display() #h(6pt)]
      #upper(it.body)
    ],
  )
}

#show heading.where(level: 2): it => {
  v(0.9em)
  block(
    below: 0.7em,
    text(font: "Times New Roman", size: 12pt, weight: "bold")[
      #if it.numbering != none [#counter(heading).display() #h(6pt)]
      #it.body
    ],
  )
}

#show heading.where(level: 3): it => {
  v(0.75em)
  block(
    below: 0.55em,
    text(font: "Times New Roman", size: 12pt, weight: "bold", style: "italic")[
      #if it.numbering != none [#counter(heading).display() #h(6pt)]
      #it.body
    ],
  )
}

// Função para Citação Direta Longa (> 3 linhas) conforme ABNT NBR 10520
// Recuo de 4 cm da margem esquerda, fonte 10pt, espaçamento simples, sem aspas
#let citacao-longa(body) = {
  pad(left: 4cm, top: 0.4em, bottom: 0.4em)[
    #set text(font: "Times New Roman", size: 10pt)
    #set par(justify: true, leading: 0.55em, spacing: 0.65em, first-line-indent: 0cm)
    #body
  ]
}

// Formatação para código inline no texto acadêmico (proporcional ao tamanho da fonte local)
#show raw.where(block: false): set text(font: ("IBM Plex Mono", "Courier New"), size: 0.88em)

#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: image): set figure.caption(position: top)
#show figure.caption: set text(font: "Times New Roman", size: 10pt)

// =====================================================================
//  CABEÇALHO INSTITUCIONAL E TÍTULO DO ARTIGO/PROPOSTA (NBR 6022)
// =====================================================================

#block(width: 100%, below: 1.4em)[
  #set par(first-line-indent: 0cm, leading: 0.6em)
  #grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    [
      #text(font: "Times New Roman", size: 10pt, weight: "bold", tracking: 0.8pt)[PORTFÓLIO DOCENTE • PROPOSTA PEDAGÓGICA]\
      #v(2pt)
      #text(font: "Times New Roman", size: 9pt, style: "italic", fill: luma(90))[Ensino Fundamental • Interdisciplinaridade Ciências & Pensamento Computacional]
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
          *RESUMO:* O presente documento sistematiza o desenho metodológico, a fundamentação teórica e o alinhamento normativo de uma proposta autoral de oficina colaborativa de introdução à programação textual destinada a estudantes do Ensino Fundamental (Anos Finais), concebida para períodos subsequentes a ciclos avaliativos, semanas temáticas ou módulos eletivos interdisciplinares. A proposta aproveita o lançamento da versão para dispositivos móveis (Android e iOS) do jogo de simulação e automação rural _The Farmer Was Replaced_, ambiente no qual os comandos manuais são eliminados e o manejo da propriedade é operado por um drone agrícola autônomo programável em sintaxe didática de Python. Fundamentada na convergência entre a pedagogia crítica de Paulo Freire e o construcionismo de Seymour Papert, articulados por Paulo Blikstein, José Armando Valente, Maria Candida Moraes, André Raabe e Jeannette Wing, a iniciativa concebe a tecnologia como instrumento de emancipação e autoria cognitiva, superando o currículo oculto da passividade digital por meio do ciclo reflexivo de descrição, execução e depuração de algoritmos. A intervenção está estruturada em quatro tempos de aula sob a dinâmica de programação em pares (_Pair Programming_) e organiza-se em torno de seis culturas interdependentes que articulam o pensamento computacional a restrições agronômicas e ecológicas: Grama (ciclo contínuo while True: e varredura matricial com for i in range()), Arbusto (catálogos de constantes Entities., verificação de maturação com can_harvest() e zoneamento territorial via if/else), Cenoura (gestão da cadeia de insumos feno-madeira e controle do efeito interruptor do arado till() mediante a função clear() ou inspeção de solo com get_ground_type()), Árvore (decomposição procedural com funções próprias def, mitigação da penalidade de vizinhança direta via paridade de coordenadas com % 2 em padrão xadrez e irrigação condicional com get_water() e números decimais), Abóbora (desafio de fusão em Mega-Abóboras $N times N$ com rendimento superlinear e tratamento de degenerações probabilísticas de 20% em Dead_Pumpkin via laços aninhados while not can_harvest():) e Girassol (definição de função simples de navegação go_to(), uso de variáveis e listas para registrar posições e contagens de pétalas via measure(), e colheita ordenada em sequência decrescente — do girassol com maior número de pétalas para o próximo — para obter o bônus de energia Items.Power). Demonstra-se a estrita consonância da oficina com as Competências Gerais 2 e 5 da Base Nacional Comum Curricular (BNCC), com os objetivos de letramento científico da área de Ciências da Natureza (em particular a habilidade EF07CI06) e com o rol de habilidades do Complemento à BNCC de Computação (Resolução CNE/CEB nº 1/2022: EF06CO01, EF06CO02, EF06CO03, EF06CO04, EF06CO07, EF07CO01, EF07CO03, EF07CO04, EF07CO05, EF07CO06, EF08CO05, EF09CO03 e EF09CO04). Por fim, detalha-se a viabilidade logística do projeto, que prescinde de laboratórios dedicados de informática ao adotar uma estratégia responsável de BYOD (_Bring Your Own Device_), orienta-se pelo uso ético e legal de licenças de software e apresenta um modelo transparente de planejamento orçamentário para momentos de culminância formativa.

  #v(4pt)
  *Palavras-chave:* Pensamento Computacional. Educação Emancipatória. Construcionismo. Base Nacional Comum Curricular. Ciências da Natureza. Viabilidade Pedagógica.
]

// =====================================================================
//  SEÇÃO 1: INTRODUÇÃO E JUSTIFICATIVA PEDAGÓGICA
// =====================================================================

= Introdução e Justificativa Pedagógica

O encerramento dos ciclos avaliativos ou períodos dedicados a projetos interdisciplinares abrem, na rotina da Educação Básica, janelas formativas propícias para intervenções com intencionalidade pedagógica estruturada e inovadora. O presente projeto propõe ocupar esse espaço com uma oficina colaborativa de introdução à programação e ao pensamento algorítmico para os estudantes interessados. Para isso, aproveita-se o lançamento da versão compatível com sistemas móveis (Android e iOS) do jogo _The Farmer Was Replaced_.

A escolha desse ambiente digital responde a uma contradição central da escolarização contemporânea. Embora os estudantes do Ensino Fundamental convivam diariamente com telefones celulares e aplicativos, essa imersão restringe-se majoritariamente ao consumo passivo de interfaces fechadas. Como adverte Blikstein (2016, p. 841), o uso tradicional da tecnologia nas escolas carrega um currículo oculto que converte os estudantes em meros consumidores de software, aos quais uma perspectiva emancipatória contrapõe o computador como matéria-prima de construção:

#citacao-longa[
  [...] o uso tradicional da tecnologia nas escolas tem seu próprio currículo oculto: transformar os alunos em consumidores de software, não em produtores; aqueles que se adaptam às máquinas e não os que as reinventam; aqueles que aceitam os computadores como caixas-pretas que apenas especialistas podem entender, programar ou consertar. [...] Em contraste, uma perspectiva papertiana-freireana — que injeta no uso de tecnologias na educação uma agenda política subversiva — vê o computador não como uma máquina de ensino e informação, mas como matéria-prima de construção e expressão pessoal. (BLIKSTEIN, 2016, p. 841).
]

Em _The Farmer Was Replaced_, essa relação passiva com a tecnologia é invertida desde o primeiro segundo de interação. O jogo elimina os comandos manuais de movimentação e apresenta ao estudante uma fazenda cujo único operador é um drone autônomo controlado exclusivamente por código escrito em uma versão didática da linguagem Python. Conforme ilustrado na Figura 1, a versão _mobile_ do título integra na tela vertical do aparelho o editor de código e o campo agrícola tridimensional (Figura 1a), além de contar com um teclado virtual dedicado à sintaxe de programação com teclas rápidas de tabulação, parênteses, dois-pontos, operadores e chamadas de função (Figura 1b) e uma árvore visual de progressão tecnológica que desbloqueia novas culturas como cenouras, árvores e abóboras (Figura 1c), permitindo que a oficina ocorra nos próprios dispositivos móveis sem exigir infraestrutura complexa de laboratório.

#figure(
  kind: image,
  supplement: [Figura],
  caption: [Interface da versão móvel de _The Farmer Was Replaced_ (Android/iOS): (a) janela de código Python controlando o drone sobre a plantação; (b) teclado virtual dedicado à sintaxe de programação; (c) árvore de desbloqueio de culturas.],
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
          height: 6.4cm,
        ))
        #v(2pt)
        *(a)* Código e execução na fazenda
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/mobile_teclado_programar.png",
          height: 6.4cm,
        ))
        #v(2pt)
        *(b)* Teclado virtual de programação
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/mobile_arvore_tecnologias.png",
          height: 6.4cm,
        ))
        #v(2pt)
        *(c)* Árvore de tecnologias e culturas
      ],
    )
    #v(4pt)
    #align(left)[
      #text(
        size: 9.5pt,
      )[Fonte: Capturas de tela oficiais da versão móvel na Google Play Store (THE FARMER WAS REPLACED, 2026).]
    ]
  ],
)

Ao converter o próprio telefone celular do estudante em um ambiente de programação textual, a proposta retoma a vocação histórica da informática educativa brasileira — que, desde a década de 1980, recusou a simples automação da instrução tradicional em favor de uma experiência concreta vinculada à realidade escolar (MORAES, 1997, p. 20-21) —, posicionando o computador como "uma máquina para ser ensinada" pelo aluno (VALENTE, 1999, p. 2). Mais do que ensinar uma ferramenta técnica, a intervenção justifica-se por formar estudantes "aptos não apenas a lidar com a tecnologia como usuários, mas a conceber e produzir tecnologia" (RAABE; COUTO; BLIKSTEIN, 2020, p. 10), articulando a investigação científica das Ciências da Natureza ao raciocínio lógico-matemático em uma prática de *educação para a liberdade e autonomia intelectual*.

Em face desse horizonte formativo, o presente projeto tem como objetivo geral proporcionar aos estudantes do Ensino Fundamental uma imersão introdutória e dialógica no pensamento computacional por meio da programação textual em Python. Estruturada como uma intervenção colaborativa com duração aproximada de quatro tempos de aula, a proposta visa converter o fascínio intuitivo pelas interfaces móveis em capacidade concreta de abstração, decomposição e resolução de problemas, culminando na autoria de soluções algorítmicas originais aplicadas à simulação de ciclos agrícolas autônomos.

// =====================================================================
//  SEÇÃO 2: FUNDAMENTAÇÃO TEÓRICA
// =====================================================================

= Fundamentação Teórica: Educação para a Liberdade e Pensamento Computacional

== A Tecnologia como Agente de Emancipação: A Convergência entre Paulo Freire e Seymour Papert

Em contraposição ao ensino de mensagens prontas que produzem "efeitos domesticadores" (GERHARDT, 2000, p. 155 _apud_ BLIKSTEIN, 2016, p. 840), a presente proposta fundamenta-se na convergência teórica entre a pedagogia crítica de Paulo Freire e o construcionismo de Seymour Papert, assumindo a tecnologia nas escolas "não como uma maneira de aperfeiçoar a instrução tradicional, mas como um conjunto de ferramentas emancipadoras que coloca nas mãos das crianças os materiais de construção mais poderosos" (BLIKSTEIN, 2016, p. 840).

Essa interseção tem raízes históricas profundas na educação brasileira. Desde os seminários nacionais de 1981 e 1982, da criação do Núcleo de Informática Aplicada à Educação da Unicamp (NIED/UNICAMP) e do Projeto EDUCOM, a produção acadêmica nacional consolidou um "modelo construcionista contextualizado", calcado na "construção de conhecimento baseado na realização de algo concreto, de uma experiência concreta, vinculada à realidade da escola pública" (MORAES, 1997, p. 20-21). No início da década de 1990, essa vertente ganhou expressão emblemática quando o próprio Paulo Freire esteve à frente da Secretaria Municipal de Educação de São Paulo e implantou o projeto de informática educativa na rede pública, cujos princípios inspiraram oficinas construcionistas posteriores em escolas paulistanas (BLIKSTEIN, 2016, p. 842).

Ao analisar a aproximação epistemológica entre Freire e Papert, Blikstein (2016, p. 840) explicita que a linguagem verbal e o projeto de artefatos tecnológicos operam como veículos complementares de leitura e transformação do mundo:

#citacao-longa[
  Para estar ativamente engajado em ler e transformar o mundo, é preciso ter as ferramentas necessárias. [...] Um outro meio é permitir que as pessoas projetem dispositivos, invenções, ou soluções, utilizando o conhecimento proveniente da ciência e da tecnologia, e, em seguida, que usem a linguagem para melhorar esses dispositivos por meio da interação crítica com seus companheiros de projeto. Essa noção vygotskiana de aprendizagem por meio do compartilhamento e da comunicação foi articulada por outro expoente da educação progressista: Seymour Papert. (BLIKSTEIN, 2016, p. 840).
]

Na síntese contemporânea de Raabe, Couto e Blikstein (2020, p. 10-11), as propostas para a computação na Educação Básica articulam quatro abordagens históricas complementares — (1) _Construcionismo e Letramento Computacional_, (2) _Pensamento Computacional_, (3) _Demanda de Mercado_ e (4) _Equidade e Inclusão_ —, cujo horizonte emancipatório exige superar a condição de mero usuário para que os estudantes possam, "em termos freireanos, [...] pensar além 'do que é', pensar em 'o que poderia ser'" (RAABE; COUTO; BLIKSTEIN, 2020, p. 10). Ao redigir um algoritmo próprio em sintaxe textual para automatizar o cultivo em _The Farmer Was Replaced_, o estudante engaja-se naquilo que Papert (1993, p. 142 _apud_ BLIKSTEIN, 2016, p. 840) define como o núcleo do Construcionismo:

#citacao-longa[
  A construção que tem lugar "na cabeça" muitas vezes acontece mais felizmente quando é apoiada por uma construção pública, "no mundo" — um castelo de areia ou um bolo, uma casa de Lego [...], um programa de computador, um poema ou uma teoria sobre o universo. Parte do que eu quero dizer com "no mundo" é que o produto pode ser mostrado, discutido, examinado, testado e admirado. (PAPERT, 1993, p. 142, tradução minha _apud_ BLIKSTEIN, 2016, p. 840).
]

A escolha de um jogo de programação textual articulado a projetos curriculares e oficinas formativas rompe, portanto, com a falsa oposição entre rigor cognitivo e prazer no estudo. Resgatando a crítica de Paulo Freire às abordagens que reduzem o ensino a um entretenimento superficial sem exigência intelectual, Blikstein (2016, p. 846) lembra que, para Freire (1993, p. 89-90), "é importante que a criança perceba, desde o começo, que estudar é difícil e requer esforço, mas também agradável. Certas pedagogias novas exacerbam o divertido, a afetividade, em lugar da cognição". Em _The Farmer Was Replaced_, conteúdos formais como o plano cartesiano, a aritmética modular de números pares e ímpares e o balanço de insumos no solo deixam a condição escolar passiva para adquirir valor prático imediato:

#citacao-longa[
  O verdadeiro conhecimento emancipador deve fazer com que as pessoas se sintam agentes de ação e mudança no mundo. A mera internalização da chamada "linguagem do poder" (conteúdo escolar oficial) pode dar aos alunos vantagem num teste de múltipla escolha ou no mercado de trabalho, mas essa visão utilitária do conteúdo não está ligada necessariamente ao uso que se pode fazer do conteúdo no mundo real — é conhecimento inerte. (BLIKSTEIN, 2016, p. 853).
]

== Do Construcionismo à Espiral de Aprendizagem e ao Ciclo de Depuração

A urgência de reintroduzir a programação na Educação Básica inscreve-se também na trajetória analisada por Valente (1999, p. 2; 2016, p. 866-867). Enquanto o uso do computador apenas para transmitir informação mantém a prática pedagógica tradicional intacta, quando o estudante programa, "o computador passa a ser uma máquina para ser ensinada, propiciando condições para o aluno descrever a resolução de problemas, usando linguagens de programação, refletir sobre os resultados obtidos e depurar suas ideias" (VALENTE, 1999, p. 2). Embora a programação tenha sido central no início dos anos 1980 com a linguagem Logo, o advento dos computadores pessoais e do "software de escritório (editor de texto e de imagem, planilha eletrônica, sistemas de autoria)" levou ao esquecimento da programação na escola, restringindo o uso das tecnologias a "sofisticadas máquinas de escrever, de acessar a informação e de se comunicar" (VALENTE, 2016, p. 866). Superar essa limitação responde ao dilema contemporâneo de Rushkoff (2011 _apud_ VALENTE, 2016, p. 867) — "que programemos ou sejamos programados" — e permite "entender como criar com as tecnologias digitais, e não simplesmente utilizá-las como máquinas de escritório" (VALENTE, 2016, p. 867).

Em _The Farmer Was Replaced_, o drone agrícola opera como um herdeiro contemporâneo da tartaruga geométrica da linguagem Logo criada por Papert: ao escrever instruções em sintaxe Python para mover o drone no espaço bidimensional, o estudante utiliza o computador para "pensar com" a máquina e "pensar sobre" o próprio pensar (PAPERT, 1980 _apud_ VALENTE, 2016, p. 869), pois a programação proporciona à criança a capacidade "de articular o trabalho de sua própria mente e, particularmente, a interação entre ela e a realidade no decurso da aprendizagem e do pensamento" (PAPERT, 1971, p. 3 _apud_ VALENTE, 2016, p. 869).

O valor formativo dessa interação reside no ciclo de ações *descrição-execução-reflexão-depuração* (VALENTE, 1993; 1999; 2005 _apud_ VALENTE, 2016, p. 871-872), que alimenta a *espiral de aprendizagem*:

#citacao-longa[
  O desenvolvimento de um programa se inicia com uma ideia de como resolver o problema. Essa ideia é passada para o computador na forma de uma sequência de comandos do Logo, ou seja, essa ação implica na descrição da solução do problema [...]. O computador, por sua vez, promove a execução desses comandos, produzindo um resultado. O aluno, baseado no resultado obtido pode realizar a ação de reflexão sobre o que ele obteve e o que intencionava [...]: ou o aluno não modifica o programa porque as suas ideias iniciais sobre a resolução daquele problema correspondem aos resultados apresentados pelo computador e, portanto, o problema está resolvido; ou depura o programa quando o resultado é diferente da sua intenção original. [...] Mesmo errando e não atingindo um resultado de sucesso, o aprendiz está obtendo informações que são úteis na construção do seu conhecimento. [...] Assim, a ideia mais adequada para explicar o processo mental dessa aprendizagem é a de uma espiral, ou seja, uma espiral de aprendizagem (VALENTE, 2005). (VALENTE, 2016, p. 871-872).
]

Quando, por exemplo, na terceira fase da nossa oficina (Cenoura), o estudante insere o comando de arar o solo (`till()`) de forma indiscriminada dentro de um laço infinito `while True:` e observa o drone reverter a própria terra arada de volta à grama, instala-se exatamente a espiral descrita por Valente (2016, p. 871-872): o resultado visual imediato exige que a dupla reflita sobre o conceito de estado do terreno e depure seu código (introduzindo a função `clear()` e uma etapa prévia de preparo do solo antes do laço principal), cultivando disposições essenciais do pensamento computacional como "confiança em lidar com a complexidade, persistência em trabalhar com problemas difíceis, tolerância para a ambiguidade e capacidade de lidar com problemas abertos" (ISTE/CSTA, 2011, p. 7 _apud_ VALENTE, 2016, p. 870).

== Abstração, Decomposição e Criatividade Humana no Pensamento Computacional

Sob a ótica epistemológica da Ciência da Computação, Wing (2006, p. 33) estabelece que o pensamento computacional constitui uma competência analítica universal comparável à alfabetização e à aritmética, fundamentada nos processos de *abstração* e *decomposição*:

#citacao-longa[
  O pensamento computacional é uma habilidade fundamental para todos, não apenas para cientistas da computação. À leitura, à escrita e à aritmética, deveríamos adicionar o pensamento computacional à capacidade analítica de toda criança. [...] O pensamento computacional é usar abstração e decomposição ao atacar uma tarefa grande e complexa ou ao projetar um sistema grande e complexo. É a separação de responsabilidades. É escolher uma representação apropriada para um problema ou modelar os aspectos relevantes de um problema para torná-lo tratável. (WING, 2006, p. 33, tradução nossa).
]

Ao enfrentar um problema aberto em _The Farmer Was Replaced_, como organizar um pomar sem árvores adjacentes ou garantir a fusão de uma matriz $N times N$ de abóboras sujeitas a uma taxa de mortalidade de 20%, o estudante exercita exatamente o núcleo definido por Wing (2006, p. 33): usar abstração e decomposição ao atacar uma tarefa complexa, escolhendo uma representação matemática que torne o problema tratável. Longe de adestrar o estudante em uma rotina mecânica (_rote skill_), trata-se de "conceitualizar, não programar" (_conceptualizing, not programming_), reconhecendo que o pensamento computacional é uma forma humana e imaginativa de resolver problemas: "o pensamento computacional é uma maneira pela qual os humanos resolvem problemas; não é tentar fazer com que os humanos pensem como computadores. Computadores são entediantes e monótonos; humanos são inteligentes e imaginativos" (WING, 2006, p. 35, tradução nossa).

// =====================================================================
//  SEÇÃO 3: ALINHAMENTO NORMATIVO (BNCC E BNCC COMPUTAÇÃO)
// =====================================================================

= Alinhamento Normativo: BNCC e Complemento de Computação

== Articulação às Competências Gerais da Educação Básica (BNCC)

No plano normativo nacional, a realização da oficina encontra respaldo direto nas Competências Gerais da Educação Básica estabelecidas pela Base Nacional Comum Curricular (BRASIL, 2018). A Competência Geral 2 e a Competência Geral 5 determinam, em sua redação oficial na íntegra:

#citacao-longa[
  *2.* Exercitar a curiosidade intelectual e recorrer à abordagem própria das ciências, incluindo a investigação, a reflexão, a análise crítica, a imaginação e a criatividade, para investigar causas, elaborar e testar hipóteses, formular e resolver problemas e criar soluções (inclusive tecnológicas) com base nos conhecimentos das diferentes áreas. [...]
  *5.* Compreender, utilizar e criar tecnologias digitais de informação e comunicação de forma crítica, significativa, reflexiva e ética nas diversas práticas sociais (incluindo as escolares) para se comunicar, acessar e disseminar informações, produzir conhecimentos, resolver problemas e exercer protagonismo e autoria na vida pessoal e coletiva. (BRASIL, 2018, p. 9).
]

Ao programar algoritmos próprios em vez de apenas operar aplicativos prontos, materializa-se o compromisso da Educação Integral da BNCC (BRASIL, 2018, p. 14), que preconiza a formação de sujeitos com autonomia para tomar decisões, resolver problemas e "atuar com discernimento e responsabilidade nos contextos das culturas digitais", superando a condição de meros usuários passivos da tecnologia.

== Articulação com a Área de Ciências da Natureza nos Anos Finais

A proposição desta oficina a partir da docência em Ciências da Natureza decorre do próprio compromisso da área com o *letramento científico*, definido pela BNCC nos seguintes termos:

#citacao-longa[
  Portanto, ao longo do Ensino Fundamental, a área de Ciências da Natureza tem um compromisso com o desenvolvimento do *letramento científico*, que envolve a capacidade de compreender e interpretar o mundo (natural, social e tecnológico), mas também de transformá-lo com base nos aportes teóricos e processuais das ciências. (BRASIL, 2018, p. 321).
]

Nas orientações metodológicas para o processo investigativo em Ciências da Natureza, o documento normativo orienta expressamente a "desenvolver e utilizar ferramentas, inclusive digitais, para coleta, análise e representação de dados [...] simulações, aplicativos etc." e a "desenvolver soluções para problemas cotidianos usando diferentes ferramentas, inclusive digitais" (BRASIL, 2018, p. 323), atendendo às Competências Específicas 3 e 6 da área:

#citacao-longa[
  *3.* Analisar, compreender e explicar características, fenômenos e processos relativos ao mundo natural, social e tecnológico (incluindo o digital), como também as relações que se estabelecem entre eles, exercitando a curiosidade para fazer perguntas, buscar respostas e criar soluções (inclusive tecnológicas) com base nos conhecimentos das Ciências da Natureza. [...]
  *6.* Utilizar diferentes linguagens e tecnologias digitais de informação e comunicação para se comunicar, acessar e disseminar informações, produzir conhecimentos e resolver problemas das Ciências da Natureza de forma crítica, significativa, reflexiva e ética. (BRASIL, 2018, p. 324).
]

Nos Anos Finais do Ensino Fundamental, etapa em que se percebe uma "ampliação progressiva da capacidade de abstração e da autonomia de ação e de pensamento" (BRASIL, 2018, p. 343), os estudantes são encorajados a explorar interações complexas entre ciência e sociedade. A simulação ecológica e produtiva de _The Farmer Was Replaced_ permite modelar cadeias de dependência de recursos (feno e madeira como insumos para o plantio de cenouras; cenouras como insumo para abóboras; preparo prévio do solo e competição espacial entre árvores adjacentes). Adicionalmente, a própria narrativa e mecânica do jogo trabalha de forma vivencial a habilidade *EF07CI06* do 7º ano do Ensino Fundamental:

#citacao-longa[
  *(EF07CI06)* Discutir e avaliar mudanças econômicas, culturais e sociais, tanto na vida cotidiana quanto no mundo do trabalho, decorrentes do desenvolvimento de novos materiais e tecnologias (como automação e informatização). (BRASIL, 2018, p. 346).
]

#pagebreak()

== Mapeamento das Habilidades do Complemento à BNCC de Computação (Resolução CNE/CEB nº 1/2022)

Com a aprovação do Parecer CNE/CEB nº 2/2022 (BRASIL, 2022a) e a homologação da Resolução CNE/CEB nº 1, de 4 de outubro de 2022 (BRASIL, 2022b), o desenvolvimento do Pensamento Computacional tornou-se diretriz curricular obrigatória na Educação Básica brasileira. A progressão didática desenhada para esta oficina através das seis culturas agrícolas de _The Farmer Was Replaced_ (Grama, Arbusto, Cenoura, Árvore, Abóbora e Girassol) contempla de forma orgânica as habilidades oficiais do eixo Pensamento Computacional para os Anos Finais (6º ao 9º ano), reproduzidas na íntegra na Tabela 1.

#figure(
  caption: [Mapeamento entre as fases da oficina e a íntegra das habilidades da BNCC Computação para os Anos Finais (Resolução CNE/CEB nº 1/2022).],
  [
    #set text(font: "Times New Roman", size: 8.5pt)
    #set par(justify: false, leading: 0.48em, spacing: 0.5em, first-line-indent: 0cm)
    #show raw.where(block: false): set text(font: ("IBM Plex Mono", "Courier New"), size: 8pt)
    #table(
      columns: (0.9fr, 2.25fr, 1.85fr),
      stroke: (x, y) => (
        top: if y == 0 { 1.2pt + black } else if y == 1 { 0.8pt + black } else { 0.4pt + luma(180) },
        bottom: 1.2pt + black,
        left: none,
        right: none,
      ),
      inset: (x: 5pt, y: 3.5pt),
      align: (left + top, left + top, left + top),
      table.header(
        [*Código Oficial*],
        [*Texto na Íntegra na Resolução CNE/CEB nº 1/2022*],
        [*Aplicação Prática na Oficina (_The Farmer Was Replaced_)*],
      ),

      [*EF06CO01*\
*EF06CO04*],
      ["(EF06CO01) Reconhecer que entradas e saídas de algoritmos são elementos de tipos de dados." / "(EF06CO04) Compreender a definição de problema como uma relação entre entrada (insumos) e saída (resultado), identificando seus tipos (tipos de dados, por exemplo, número, string, etc.)."],
      [*Fase 1 (Grama):* Compreensão de entradas e saídas de comandos elementares (`harvest()`, `move()`) e avaliação do retorno booleano (`True`/`False`) da função de inspeção `can_harvest()`.],

      [*EF06CO02*\
*EF06CO03*],
      ["(EF06CO02) Formalizar o conceito de tipos de dados como conjuntos." / "(EF06CO03) Identificar que um algoritmo pode ser uma solução genérica para um conjunto de instâncias de um mesmo problema, e usar variáveis (no sentido de parâmetros) para descrever soluções genéricas."],
      [*Fase 2 (Arbusto):* Manipulação de conjuntos de constantes (`Entities.Bush`, `Grounds.Soil`, `Items.Wood`) e introdução de parâmetros em laços de repetição (`range(get_world_size())`).],

      [*EF06CO07*],
      ["(EF06CO07) Identificar problemas de diversas áreas do conhecimento e criar soluções usando a técnica de decomposição de problemas."],
      [*Fase 3 (Cenoura):* Decomposição da cadeia de dependência agronômica em etapas coordenadas: capina prévia com `clear()`, aragem com `till()` e semeadura condicionada a estoque de insumos.],

      [*EF07CO01*\
*EF07CO03*],
      ["(EF07CO01) Compreender que automatizar a solução de um problema envolve tanto a definição de dados (representações abstratas da realidade) quanto do processo (algoritmo)." / "(EF07CO03) Criar soluções para problemas envolvendo a definição de dados usando estruturas estáticas (registros e vetores) e algoritmos e sua implementação em uma linguagem de programação."],
      [*Fase 4 (Árvore):* Implementação em linguagem textual (Python) do padrão xadrez via paridade de coordenadas (`(x + y) % 2 == 0`) e controle de variáveis contínuas com `get_water()`.],

      [*EF07CO04*],
      ["(EF07CO04) Depurar a solução de um problema para detectar possíveis erros e garantir sua correção."],
      [*Fases 3 e 5:* Depuração ativa do efeito interruptor de `till()` e tratamento recursivo de abóboras mortas (`Dead_Pumpkin`) com laços condicionais `while not can_harvest():`.],

      [*EF07CO05*\
*EF07CO06*],
      ["(EF07CO05) Identificar subproblemas comuns em problemas maiores e a possibilidade do reuso de soluções." / "(EF07CO06) Colaborar e cooperar na proposta e execução de soluções algorítmicas utilizando decomposição e reuso no processo de solução."],
      [*Transversal (Fases 1 a 6):* Dinâmica colaborativa de Programação em Pares (_Pair Programming_) e modularização de rotinas agrícolas em funções próprias reaproveitáveis (`def`), incluindo a função parametrizada de deslocamento `go_to(x, y)`.],

      [*EF08CO05*],
      ["(EF08CO05) Identificar problemas de diversas áreas e criar soluções, de forma individual e colaborativa, usando algoritmos sobre listas e recursão."],
      [*Fases 5 e 6 (Abóbora e Girassol):* Criação colaborativa de soluções algorítmicas estruturadas, culminando no uso de variáveis do tipo lista (`list`) para registrar coordenadas e contagens de pétalas (`measure()`) e colher os girassóis em ordem decrescente (do maior número de pétalas para o próximo).],

      [*EF09CO03*\
*EF09CO04*],
      ["(EF09CO03) Identificar problemas similares e a possibilidade do reuso de soluções, usando a técnica de generalização." / "(EF09CO04) Construir soluções de problemas usando a técnica de generalização, permitindo o reuso de soluções de problemas em outros contextos, aperfeiçoando e articulando saberes escolares."],
      [*Fases 5 e 6 (Mega-Abóbora e Girassol):* Generalização do algoritmo de plantio para matrizes de dimensão arbitrária $N times N$ e abstração do deslocamento por coordenadas via função genérica `go_to(x, y)`.],
    )
  ],
)

// =====================================================================
//  SEÇÃO 4: O AMBIENTE SIMULADO E AS MECÂNICAS DO JOGO
// =====================================================================

= O Ambiente Simulado e as Mecânicas do Jogo _The Farmer Was Replaced_

Para que a leitura do desenho metodológico desta oficina seja plenamente compreensível a educadores e gestores que não tiveram contato prévio com o jogo ou com linguagens de programação, esta seção apresenta o funcionamento de _The Farmer Was Replaced_, seus objetivos, sua interface e as regras ecológicas e lógicas das seis culturas agrícolas selecionadas para a atividade.

== O Que é o Jogo, Qual é o Seu Objetivo e Como Opera a Interface

Nos jogos eletrônicos tradicionais de simulação rural, a pessoa que joga controla um personagem na tela por meio de botões direcionais ou toques diretos sobre o terreno: caminha até um canteiro, clica para capinar, seleciona um pacote de sementes e clica novamente para colher. _The Farmer Was Replaced_ parte de uma premissa oposta, expressa em seu próprio título ("O Fazendeiro Foi Substituído"): o trabalhador humano saiu de cena e todo o manejo do campo passou a ser executado por um único *drone agrícola autônomo*.

Não existem botões de movimentação manual na tela. A interação do estudante com a fazenda ocorre por meio de uma janela de edição de texto posicionada ao lado da plantação (Figura 2a). Nessa janela, o jogador redige uma lista de instruções em uma versão simplificada da linguagem de programação Python. Para apoiar quem nunca programou, o editor oferece um recurso de preenchimento automático que sugere os nomes dos comandos à medida que as primeiras letras são digitadas, além de um painel de consulta integrado que explica, em textos curtos, como cada instrução funciona.

Quando o estudante toca no botão verde de execução (*Play*) no topo da janela de código, o drone ganha vida e passa a obedecer às ordens escritas, linha após linha, de cima para baixo. Um recurso visual essencial para a didática da oficina é o acompanhamento em tempo real: enquanto o drone voa pela plantação, o editor ilumina com uma faixa clara exatamente a linha de código que está sendo lida naquele fração de segundo. Dessa forma, o aluno enxerga imediatamente a relação de causa e efeito entre o texto que escreveu e o comportamento físico do drone sobre o canteiro. Caso perceba algum erro ou queira testar uma ideia nova, basta tocar no botão de parada (*Stop*), ajustar o texto e acionar o *Play* novamente.

#figure(
  kind: image,
  supplement: [Figura],
  caption: [Funcionamento geral de _The Farmer Was Replaced_: (a) janela do primeiro programa com sugestões automáticas de código, campo agrícola $3 times 3$ e manual integrado; (b) Árvore de Tecnologias e Desbloqueios (_Unlocks_) que orienta a evolução do jogador.],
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
        #v(3pt)
        *(a)* Editor de código, sugestões de comandos e fazenda $3 times 3$
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_arvore_tecnologias.jpg",
          width: 100%,
        ))
        #v(3pt)
        *(b)* Árvore de Tecnologias e Desbloqueios (_Unlocks_)
      ],
    )
    #v(4pt)
    #align(left)[
      #text(size: 9.5pt)[Fonte: Capturas de tela oficiais de _The Farmer Was Replaced_ (2026).]
    ]
  ],
)

O objetivo central do jogo é automatizar a produção agrícola para progredir na *Árvore de Tecnologias e Desbloqueios* (Figura 2b). Sempre que o drone colhe uma planta madura, os itens gerados (como feno, madeira, cenouras e abóboras) são contabilizados no inventário visível no canto superior esquerdo da tela. O estudante utiliza esses produtos colhidos como moeda de pesquisa para destravar novos quadrados na árvore tecnológica. Cada desbloqueio conquistado produz dois efeitos combinados:
1. *Evolução da fazenda e do equipamento:* amplia a área do terreno (que começa com um único bloco isolado e cresce gradualmente para tabuleiros de $3 times 3$, $4 times 4$, $6 times 6$ ou maiores), aumenta a velocidade de voo e de trabalho do drone e libera sementes de novas espécies vegetais.
2. *Evolução da linguagem de programação:* no início da partida, o jogador dispõe apenas de comandos elementares. À medida que acumula recursos na árvore tecnológica, ele desbloqueia novas estruturas de pensamento computacional, como sensores de posição, operadores matemáticos, listas e criação de funções próprias. Assim, o próprio ritmo do jogo funciona como um currículo progressivo: cada nova planta liberada apresenta um obstáculo biológico ou espacial que só pode ser resolvido de forma eficiente utilizando o conceito de programação recém-desbloqueado.

== Geografia da Fazenda e Vocabulário Básico de Programação do Drone

Para compreender como os estudantes planejam o deslocamento do drone, convém observar como o espaço físico da fazenda é organizado. Conforme o terreno é expandido na árvore de melhorias, o campo assume o formato de um tabuleiro quadriculado bidimensional (uma matriz de colunas e linhas), muito semelhante a um tabuleiro de damas ou a uma planilha eletrônica.

Cada quadrado da plantação possui um endereço único formado por dois números inteiros $(x, y)$:
- A coordenada *$x$ (coluna horizontal)* indica a distância a partir da borda esquerda, começando na coluna `0` e aumentando de um em um à medida que o drone avança para o Leste (`East`, para a direita).
- A coordenada *$y$ (linha vertical)* indica a distância a partir da base inferior, começando na linha `0` e aumentando de um em um à medida que o drone sobe para o Norte (`North`, para cima).

Portanto, em uma fazenda de tamanho $4 times 4$, o canto inferior esquerdo é a casa `(0, 0)`, enquanto o canto superior direito é a casa `(3, 3)`. Uma característica geométrica importante do jogo, pensada para facilitar os primeiros passos na programação, é que *o mapa da fazenda é contínuo e circular* (como a superfície de um globo). Se o drone estiver na última casa do topo da coluna `0` e receber mais uma ordem para avançar ao Norte (`move(North)`), ele não bate em uma cerca nem interrompe o programa com erro: ele atravessa a borda superior e reaparece imediatamente na primeira casa da base (`y = 0`) daquela mesma coluna. O mesmo efeito ocorre na horizontal quando o drone atravessa a borda Leste e reaparece na borda Oeste.

Dentro desse espaço, todas as instruções que o estudante escreve para o drone dividem-se em quatro famílias intuitivas, sintetizadas na Tabela 2:

1. *Comandos de Ação (Verbos com parênteses `()`):* São ordens diretas que modificam o mundo físico ou movem o drone. Na gramática do Python, toda ação é seguida de abre e fecha parênteses. Quando escrevemos `harvest()`, ordenamos ao drone que colha a planta imediatamente abaixo dele. Quando uma ação precisa de uma informação complementar (chamada de *argumento*), essa informação é colocada dentro dos parênteses: para mover o drone, escrevemos `move(North)` ou `move(East)`; para semear uma cultura, indicamos qual planta desejamos dentro de `plant(...)`; para regar o canteiro e acelerar o crescimento, usamos `use_item(Items.Water)`.
2. *Sensores do Drone (Perguntas sobre o ambiente):* Além de agir, o drone possui sensores que inspecionam o terreno sem alterá-lo. A função `can_harvest()`, por exemplo, funciona como uma pergunta direta ao sensor óptico do drone: _"A planta embaixo de mim já está madura e pronta para ser colhida?"_. O sensor devolve apenas uma de duas respostas lógicas possíveis: `True` (Verdadeiro, pode colher) ou `False` (Falso, ainda está crescendo ou morreu). Outros sensores informam o endereço atual do drone no tabuleiro (`get_pos_x()` e `get_pos_y()`), o tamanho da largura da fazenda (`get_world_size()`), o tipo de solo daquele quadrado (`get_ground_type()`) ou o nível de umidade da terra (`get_water()`, que retorna um número decimal entre `0.0` para solo seco e `1.0` para solo encharcado).
3. *Catálogos de Constantes (Objetos com ponto `.`):* Um leitor iniciante pode estranhar por que, ao mandar plantar um arbusto, o código exige escrever `plant(Entities.Bush)` em vez de apenas `plant(Bush)`. Na linguagem do jogo, para evitar que dezenas de nomes de plantas, solos, itens de estoque e chapéus fiquem misturados, os elementos são guardados dentro de quatro "catálogos" (denominados tecnicamente *objetos* ou *enumerações*):
  - `Entities.` reúne tudo o que é vivo e pode ocupar um quadrado da fazenda (ex.: `Entities.Grass`, `Entities.Bush`, `Entities.Carrot`, `Entities.Tree`, `Entities.Pumpkin`, `Entities.Sunflower`).
  - `Grounds.` reúne os estados físicos do chão: pastagem natural de grama (`Grounds.Grassland`) ou terra arada (`Grounds.Soil`).
  - `Items.` reúne os produtos colhidos e os insumos guardados no armazém (ex.: `Items.Hay`, `Items.Wood`, `Items.Carrot`, `Items.Pumpkin`, `Items.Power`, `Items.Water`).
  - `Hats.` reúne os chapéus que podem ser colocados no drone por diversão estética (ex.: `Hats.Straw_Hat`).
  O sinal de ponto (`.`) funciona exatamente como abrir uma pasta ou gaveta etiquetada: escrever `Entities.Carrot` significa abrir o catálogo de entidades vivas e retirar de lá a referência da Cenoura.
#pagebreak()

4. *Estruturas de Controle (Repetição, Decisão e Criação de Funções):* Se o aluno escrevesse apenas uma lista de ações soltas, o drone executaria cada linha uma única vez e pararia em poucos segundos. Para criar automação real, o jogo utiliza estruturas de controle cuja primeira linha termina sempre com dois-pontos (`:`) e cujas ordens internas ficam recuadas para a direita (*indentadas* com a tecla `Tab`), indicando visualmente quais comandos pertencem àquele bloco:
  - _Ciclo contínuo (`while True:`):_ A palavra `while` significa "enquanto". A estrutura `while True:` ordena ao drone que repita todas as instruções recuadas dentro dela indefinidamente, voltando ao topo assim que termina a última linha.
  - _Repetição contada (`for i in range(n):`):_ Repete um conjunto de ações um número exato `n` de vezes. Combinada ao sensor de tamanho do mapa na forma `for i in range(get_world_size()):`, permite que o drone dê exatamente o número de passos necessários para percorrer uma coluna inteira, independentemente de a fazenda ter tamanho 3, 4 ou 10.
  - _Tomada de decisão (`if / elif / else:`):_ Permite que o drone execute ações diferentes conforme a resposta de um sensor. Por exemplo, `if can_harvest(): harvest()` garante que o drone só acione a lâmina de colheita se a planta estiver madura, e `if get_water() < 0.5: use_item(Items.Water)` ordena regar o solo apenas quando a umidade estiver abaixo da metade.
  - _Criação de novos comandos (`def nome_da_tarefa():`):_ À medida que o programa cresce, o estudante pode usar a palavra `def` (definir) para agrupar várias linhas de código sob um nome criado por ele mesmo (como `def cuidar_do_bloco():`), ensinando um vocabulário novo ao drone e mantendo o programa organizado.

#figure(
  caption: [Síntese do vocabulário básico de programação utilizado pelo drone em _The Farmer Was Replaced_ para leitura da proposta pedagógica.],
  [
    #set text(font: "Times New Roman", size: 9.5pt)
    #set par(justify: false, leading: 0.5em, spacing: 0.6em, first-line-indent: 0cm)
    #show raw.where(block: false): set text(size: 8.2pt)
    #table(
      columns: (0.95fr, 1.45fr, 2.6fr),
      stroke: (x, y) => (
        top: if y == 0 { 1.2pt + black } else if y == 1 or y == 7 or y == 13 { 0.7pt + luma(100) } else {
          0.35pt + luma(200)
        },
        bottom: 1.2pt + black,
        left: none,
        right: none,
      ),
      inset: (x: 5pt, y: 4.5pt),
      align: (left + top, left + top, left + top),
      table.header(
        [*Categoria*],
        [*Comando ou Estrutura*],
        [*O que realiza na prática dentro da fazenda simulada*],
      ),

      table.cell(rowspan: 6)[*Ações\ Físicas*],
      [`harvest()`],
      [Colhe a planta madura sob o drone e envia o produto ao estoque.],
      [`plant(Entities.X)`],
      [Planta a espécie `X` escolhida no catálogo `Entities` no quadrado atual.],
      [`move(North / East)`],
      [Desloca o drone um quadrado para o Norte (sobe linha) ou Leste (avança coluna).],
      [`till()`],
      [Alterna o estado do solo entre grama (`Grassland`) e terra arada (`Soil`).],
      [`use_item(Items.Water)`],
      [Rega o quadrado atual com água do estoque, acelerando o crescimento da planta.],
      [`clear()`],
      [Limpa toda a fazenda para o estado original de grama e leva o drone a `(0, 0)`.],

      table.cell(rowspan: 6)[*Sensores\ do Drone*],
      [`can_harvest()`],
      [Retorna `True` (Verdadeiro) se a planta está viva e madura, ou `False` caso contrário.],
      [`get_pos_x()`, `get_pos_y()`],
      [Informam o número da coluna (`x`) e da linha (`y`) onde o drone está parado.],
      [`get_world_size()`],
      [Informa quantos quadrados de largura e altura a fazenda possui no momento.],
      [`get_ground_type()`],
      [Informa se o chão sob o drone é grama (`Grounds.Grassland`) ou arado (`Grounds.Soil`).],
      [`get_water()`],
      [Informa o nível de umidade do solo sob o drone (decimal entre `0.0` seco e `1.0` máximo).],
      [`measure()`],
      [Mede uma propriedade da planta sob o drone, como o número de pétalas de um girassol (`7` a `15`).],

      table.cell(rowspan: 6)[*Estruturas\ de Controle\ e Dados*],
      [`while True:`],
      [Mantém o programa funcionando em ciclo contínuo sem parar.],
      [`while not can_harvest():`],
      [Permanece repetindo uma ação local enquanto a planta ainda não estiver pronta.],
      [`for i in range(n):`],
      [Repete um bloco de instruções exatamente `n` vezes seguidas.],
      [`if / elif / else:`],
      [Escolhe qual ação executar de acordo com uma condição lógica ou matemática.],
      [`def go_to(x, y):`],
      [Cria um comando personalizado (com ou sem parâmetros) reutilizável, como navegar até `(x, y)`.],
      [`lista = []` / `.append()`],
      [Armazena coleções ordenadas de valores (como coordenadas ou pétalas) em variáveis para consulta posterior.],
    )
  ],
)

== A Cadeia Ecológica e as Regras das Seis Culturas Selecionadas

A riqueza pedagógica de _The Farmer Was Replaced_ reside no fato de que as plantas não são meros desenhos diferentes na tela: cada espécie possui regras próprias de reprodução, exigência de solo, custo de insumos e convivência espacial. Além disso, as seis culturas escolhidas para a oficina formam uma *cadeia ecológica e econômica interdependente*, na qual o produto colhido nas plantas iniciais serve de matéria-prima obrigatória para semear as culturas mais avançadas. A seguir, detalha-se o funcionamento de cada uma delas na ordem em que serão apresentadas aos estudantes.

=== Grama (`Entities.Grass`) e a Produção de Feno (`Items.Hay`)
A Grama é a vegetação nativa que cobre a fazenda no início do jogo. Do ponto de vista das regras da simulação, ela possui três propriedades que acolhem o estudante iniciante: (a) nasce espontaneamente sobre o solo padrão de pastagem (`Grounds.Grassland`); (b) não exige o uso do comando `plant()`, pois volta a brotar sozinha logo após ser cortada; e (c) é totalmente gratuita, não consumindo nenhum item do estoque para crescer. Quando colhida com `harvest()`, cada touceira de grama fornece *Feno (`Items.Hay`)*. Seu papel no jogo é permitir que a dupla compreenda o funcionamento do ciclo contínuo (`while True:`) e aprenda a fazer o drone percorrer todas as linhas e colunas do tabuleiro sem o risco de paralisar a fazenda por falta de recursos.

=== Arbusto (`Entities.Bush`) e a Produção Inicial de Madeira (`Items.Wood`)
Logo após os primeiros avanços na árvore de melhorias, o jogo passa a exigir um segundo material para novas pesquisas: *Madeira (`Items.Wood`)*. A primeira planta capaz de fornecer madeira é o Arbusto (`Entities.Bush`). Assim como a grama, o arbusto cresce no terreno comum (`Grounds.Grassland`) e não custa nada para ser plantado. Todavia, ele introduz duas regras inéditas que impedem o uso do mesmo código da fase anterior:
- *Necessidade de replantio ativo:* o arbusto não brota espontaneamente. Quando o drone colhe um arbusto maduro, o quadrado volta a ficar vazio e, se o estudante não ordenar explicitamente o comando `plant(Entities.Bush)`, o terreno voltará a produzir apenas grama.
- *Tempo de maturação e divisão de zonas:* o arbusto leva mais segundos para crescer do que a grama. Se o drone passar por um arbusto ainda em crescimento e executar `harvest()` sem antes perguntar ao sensor se a planta está pronta (`if can_harvest():`), o arbusto imaturo é destruído sem gerar madeira. Além disso, se a dupla mandar plantar arbustos em todos os quadrados da fazenda, a produção de feno cairá a zero. Isso cria a necessidade natural de consultar a coordenada do drone (por exemplo, `if get_pos_x() < 2:`) para dividir o mapa em faixas dedicadas a cada cultura.

=== Cenoura (`Entities.Carrot`), a Cadeia de Insumos e o Efeito Interruptor do Arado (`till()`)
Ao desbloquear a Cenoura (`Entities.Carrot`), o estudante depara-se com as duas primeiras restrições agronômicas e econômicas severas do jogo:
1. *Custo econômico por semente (Cadeia de Insumos):* diferentemente da grama e do arbusto, plantar cenoura não é gratuito. Cada vez que o drone executa `plant(Entities.Carrot)`, o jogo desconta automaticamente unidades de *Feno (`Items.Hay`)* e de *Madeira (`Items.Wood`)* do estoque da fazenda. Se o estudante descuidar da produção anterior e deixar o feno ou a madeira chegarem a zero, o comando de plantar cenoura falha silenciosamente e o canteiro fica vazio.
2. *Exigência de Solo Arado (`Grounds.Soil`) e a mecânica do comando `till()`:* sementes de cenoura não germinam sobre a grama comum (`Grounds.Grassland`). O terreno precisa ser previamente arado pelo drone utilizando a função `till()` (Figura 3a).

#figure(
  kind: image,
  supplement: [Figura],
  caption: [Mecânicas de solo e vizinhança espacial no jogo: (a) cultivo de Cenouras (`Entities.Carrot`) sobre terreno integralmente arado (`Grounds.Soil`) com verificação prévia do solo; (b) cultivo de Árvores (`Entities.Tree`) demonstrando o atraso de crescimento quando plantadas em quadrados adjacentes.],
  block(width: 100%, above: 0.4em, below: 0.3em)[
    #set par(first-line-indent: 0cm, leading: 0.45em)
    #set text(font: "Times New Roman", size: 9pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      align: center + top,
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_cenouras_solo_arado.jpg",
          width: 100%,
        ))
        #v(3pt)
        *(a)* Plantio de Cenouras em solo arado (`Grounds.Soil`)
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_arvores_vizinhanca.jpg",
          width: 100%,
        ))
        #v(3pt)
        *(b)* Penalidade de crescimento em Árvores adjacentes
      ],
    )
    #v(4pt)
    #align(left)[
      #text(size: 9.5pt)[Fonte: Capturas de tela oficiais de _The Farmer Was Replaced_ (2026).]
    ]
  ],
)

Aqui surge uma das situações didáticas mais ricas do jogo: *a função `till()` funciona como um interruptor reversível*. Quando o drone está sobre um quadrado de grama (`Grounds.Grassland`) e executa `till()`, o chão transforma-se em terra arada (`Grounds.Soil`). Contudo, se na volta seguinte do ciclo infinito `while True:` o drone passar por aquele mesmo quadrado (que já está arado) e executar `till()` outra vez sem refletir, o comando *desfaz o arado* e reverte o chão de volta para grama comum, impedindo o plantio da cenoura.

Para superar essa armadilha lógica, o jogo oferece dois caminhos complementares que estimulam o planejamento:
- O uso da função `clear()` na primeira linha do programa (fora do `while True:`), que limpa toda a fazenda para o estado padronizado de grama inicial e posiciona o drone na casa `(0, 0)`, permitindo que o aluno programe uma etapa única de preparação da terra antes de iniciar o ciclo perpétuo de plantio e colheita; ou
- A consulta ao sensor de solo antes de acionar o arado (`if get_ground_type() == Grounds.Grassland: till()`), como ilustrado no código da Figura 3a, garantindo que o drone só are o quadrado quando ele ainda for grama.

=== Árvore (`Entities.Tree`), Competição Espacial, Padrão em Xadrez e Irrigação (`get_water()`)
Conforme a plantação de cenouras se expande, o consumo de madeira aumenta rapidamente e o modesto rendimento dos arbustos torna-se insuficiente. O jogador desbloqueia então a *Árvore (`Entities.Tree`)*, que produz cinco vezes mais madeira por colheita do que um arbusto e pode ser plantada tanto na grama quanto na terra arada sem custo de semente.

Entretanto, a árvore traz uma restrição ecológica e geométrica rigorosa: *a penalidade de vizinhança direta*. Sempre que uma árvore é plantada em um quadrado imediatamente adjacente a outra árvore na vertical (Norte ou Sul) ou na horizontal (Leste ou Oeste), o tempo de crescimento de ambas *dobra para cada árvore vizinha*. Na Figura 3b, observa-se o efeito prático desse erro: quando o jogador preenche o tabuleiro inteiro com árvores coladas umas às outras, a maioria permanece atrofiada por um longo período, derrubando a produtividade da fazenda.

Como dispor o maior número possível de árvores no tabuleiro sem que nenhuma tenha outra árvore colada ao Norte, Sul, Leste ou Oeste? A solução geométrica ótima consiste em alternar as plantas como as casas claras e escuras de um *tabuleiro de xadrez*, preenchendo as casas intermediárias com Cenouras ou Grama (como se vê na metade superior da Figura 4a). No plano matemático e computacional, isso leva o estudante a observar um padrão nas coordenadas $(x, y)$ do tabuleiro: se dividirmos o número da coluna (`get_pos_x()`) e o número da linha (`get_pos_y()`) por `2` utilizando o operador de resto da divisão (`% 2`), descobrimos se aquelas coordenadas são pares (resto `0`) ou ímpares (resto `1`). Sempre que a coluna e a linha têm a mesma paridade (ambas pares ou ambas ímpares, ou seja, quando a soma `x + y` é um número par), a casa pertence a uma cor do xadrez e recebe uma Árvore (`Entities.Tree`); quando uma é par e a outra é ímpar, a casa vizinha recebe uma Cenoura (`Entities.Carrot`).

Adicionalmente, como as árvores possuem um tempo base de maturação mais longo do que as culturas anteriores, esta quarta etapa introduz a mecânica de *irrigação do solo (`Items.Water` e `get_water()`)*. Na árvore de tecnologias, o estudante desbloqueia tanques de água que são reabastecidos automaticamente em pequenos intervalos de tempo. Quando o drone executa o comando `use_item(Items.Water)`, ele despeja água sobre o quadrado atual, elevando o nível de umidade daquela porção de terra. No jogo, a umidade varia em uma escala contínua de números decimais entre `0.0` (solo completamente seco) e `1.0` (solo totalmente encharcado, no qual as plantas crescem até cinco vezes mais rápido) e evapora gradualmente com o passar dos segundos. Como o estoque de tanques de água é limitado, regar todos os quadrados sem critério esgota rapidamente o reservatório. Para solucionar esse problema, o estudante programa o drone para ler o sensor de umidade `get_water()` e estabelecer um limiar de decisão com números decimais (por exemplo, `if get_water() < 0.5: use_item(Items.Water)`), garantindo que a irrigação só seja acionada quando a umidade do solo cair abaixo de 50%.

=== Abóbora (`Entities.Pumpkin`), Fusão de Matriz $N times N$ e a Abóbora Morta (`Dead_Pumpkin`)
A quinta cultura abordada na oficina é a *Abóbora (`Entities.Pumpkin`)*, que exige solo arado (`Grounds.Soil`) e consome *Cenouras (`Items.Carrot`)* do estoque a cada semente plantada, completando a cadeia ecológica iniciada na grama (Feno + Madeira $->$ Cenoura $->$ Abóbora). A abóbora distingue-se de todas as demais plantas do jogo por combinar duas mecânicas simultâneas que desafiam a lógica sequencial simples:

#figure(
  kind: image,
  supplement: [Figura],
  caption: [Policultura em xadrez e mecânica de fusão das Abóboras (`Entities.Pumpkin`): (a) no quadrante inferior esquerdo, abóboras mortas (`Dead_Pumpkin`, escuras e ocas) impedem a fusão completa do bloco; (b) após a substituição das plantas mortas pelo drone, todo o quadrante une-se em uma única Mega-Abóbora $6 times 6$.],
  block(width: 100%, above: 0.4em, below: 0.3em)[
    #set par(first-line-indent: 0cm, leading: 0.45em)
    #set text(font: "Times New Roman", size: 9pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      align: center + top,
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_abobora_morta_xadrez.jpg",
          width: 100%,
        ))
        #v(3pt)
        *(a)* Abóboras mortas bloqueando a fusão total do quadrante
      ],
      [
        #box(stroke: 0.6pt + luma(140), radius: 3pt, clip: true, image(
          "images/jogo_mega_abobora_fundida.jpg",
          width: 100%,
        ))
        #v(3pt)
        *(b)* Mega-Abóbora $6 times 6$ totalmente fundida ao lado do xadrez
      ],
    )
    #v(4pt)
    #align(left)[
      #text(size: 9.5pt)[Fonte: Capturas de tela oficiais de _The Farmer Was Replaced_ (2026).]
    ]
  ],
)

1. *A Fusão em Mega-Abóbora ($N times N$):* se o estudante colher cada abóbora isoladamente assim que ela amadurece, cada quadrado renderá apenas uma abóbora comum (um retorno baixo diante do alto custo em cenouras). Contudo, quando todas as abóboras plantadas dentro de uma área quadrada de tamanho $N times N$ (como $2 times 2$, $3 times 3$ ou $6 times 6$) ficam vivas e maduras *ao mesmo tempo*, elas se fundem automaticamente em uma única *Mega-Abóbora gigante* (Figura 4b). O prêmio por aguardar a fusão cresce de forma expressiva: para quadrados de lado $n$ até $5 times 5$, a Mega-Abóbora fundida rende $n^3$ abóboras de uma só vez (um quadrado $3 times 3$ ocupa 9 casas, mas fundido entrega $3^3 = 27$ abóboras; um $5 times 5$ entrega $5^3 = 125$ abóboras); para quadrados de $6 times 6$ ou maiores, o rendimento passa a ser $6n^2$ (um quadrado $6 times 6$ entrega $6 times 36 = 216$ abóboras com um único comando `harvest()`).
2. *A Degeneração em Abóbora Morta (`Entities.Dead_Pumpkin`):* se todas as sementes de abóbora crescessem sem falhas, bastaria plantar o quadrado inteiro, esperar alguns segundos e colher. Para tornar o problema desafiador, o jogo aplica uma taxa probabilística de mortalidade: *cerca de 20% das abóboras plantadas apodrecem ao final do crescimento*, convertendo-se em uma carcaça escura e oca chamada *Abóbora Morta (`Entities.Dead_Pumpkin`)*, claramente visível no quadrante inferior esquerdo da Figura 4a (logo acima da abóbora $2 times 2$).

Uma abóbora morta produz dois efeitos críticos: ela não pode ser colhida (o sensor `can_harvest()` retorna `False` sobre ela) e a sua presença abre um "furo" no quadrado $N times N$, impedindo que a Mega-Abóbora se forme. Por outro lado, o jogo permite que o drone plante uma semente nova de abóbora diretamente por cima de uma `Dead_Pumpkin`, substituindo a planta morta sem precisar arar a terra novamente.

Do ponto de vista do pensamento computacional, essa mecânica exige que os estudantes que alcançarem essa etapa abandonem o modelo de "passar colhendo tudo imediatamente" e dividam seu algoritmo em etapas distintas (*decomposição*): primeiro, plantar abóboras em toda a matriz; segundo, percorrer o tabuleiro verificando cada casa com um laço local (`while not can_harvest(): plant(Entities.Pumpkin)`), de modo que o drone replante e aguarde apenas as casas onde a abóbora morreu até que se tornem vivas e maduras; e terceiro, quando todas as casas do quadrado $N times N$ tiverem passado na inspeção e se fundido na Mega-Abóbora (Figura 4b), executar um único comando `harvest()` para recolher toda a safra.

=== Girassol (`Entities.Sunflower`), Função `go_to()`, Listas e Colheita Ordenada por Pétalas
A sexta e última cultura contemplada na oficina é o *Girassol (`Entities.Sunflower`)*, que também requer solo arado (`Grounds.Soil`), consome *Cenouras (`Items.Carrot`)* no plantio e produz *Energia (`Items.Power`)*, um recurso especial que dobra a velocidade de operação e deslocamento do drone enquanto houver carga disponível.

Diferentemente das culturas anteriores, o girassol desloca o desafio lógico da geometria fixa do tabuleiro para a *estruturação de dados e ordenação*:
1. *A Regra do Bônus de Energia ($8 times$) por Pétalas:* cada girassol nasce com uma quantidade aleatória entre *7 e 15 pétalas*, valor que pode ser consultado pelo sensor `measure()`. Sempre que houver *pelo menos 10 girassóis* plantados simultaneamente no campo e o drone colher o exemplar com o *maior número de pétalas* primeiro, a colheita rende um *bônus de $8 times$ de Energia (`Items.Power`)*. Em seguida, o algoritmo deve buscar o próximo girassol com maior quantidade de pétalas, e assim sucessivamente (em ordem decrescente, de 15 até 7); caso colha uma flor menor enquanto existir outra com mais pétalas no terreno, o bônus é perdido.
2. *A Necessidade de Navegação Direcionada (`def go_to(x, y):`):* nas fases anteriores, o drone percorria o campo de forma cega, coluna após coluna. Para ir diretamente até o girassol vencedor sem perder tempo nem colher flores menores no caminho, o estudante precisa definir uma função simples com parâmetros — como `go_to(x, y)` — que compare a posição atual (`get_pos_x()`, `get_pos_y()`) com o destino `(x, y)` e mova o drone até lá.
3. *Variáveis Estruturadas em Listas (`list`):* para evitar varreduras repetitivas e lembrar onde está cada flor após o plantio, o estudante é introduzido ao conceito de variáveis compostas na forma de *listas* (`[]`), registrando as coordenadas `(x, y)` e as contagens de pétalas lidas por `measure()` durante a semeadura para, em seguida, localizar o máximo atual, deslocar-se com `go_to()`, colher o maior girassol primeiro e repetir o processo para o próximo da sequência.

A Tabela 3 resume o encadeamento completo dessas seis culturas.

#figure(
  caption: [Quadro comparativo da cadeia produtiva, requisitos de solo e regras lógicas das seis culturas da oficina.],
  [
    #set text(font: "Times New Roman", size: 9pt)
    #set par(justify: false, leading: 0.5em, spacing: 0.6em, first-line-indent: 0cm)
    #show raw.where(block: false): set text(size: 7.5pt)
    #table(
      columns: (1.18fr, 0.96fr, 0.96fr, 0.95fr, 1.95fr),
      stroke: (x, y) => (
        top: if y == 0 { 1.2pt + black } else if y == 1 { 0.8pt + black } else { 0.4pt + luma(180) },
        bottom: 1.2pt + black,
        left: none,
        right: none,
      ),
      inset: (x: 4.5pt, y: 5pt),
      align: (left + top, left + top, left + top, left + top, left + top),
      table.header(
        [*Cultura (`Entities`)*],
        [*Item Gerado*],
        [*Solo Exigido*],
        [*Custo de Plantio*],
        [*Comportamento no Jogo e Trava Lógica Associada*],
      ),

      [*1. Grama*\ `Entities.Grass`],
      [Feno\ `Items.Hay`],
      [Pastagem\ `Grassland`],
      [Gratuito],
      [Brota sozinha após a colheita sem exigir `plant()`. Introduz o ciclo contínuo (`while True:`) e a varredura de colunas e linhas (`for i in range()`).],

      [*2. Arbusto*\ `Entities.Bush`],
      [Madeira\ `Items.Wood`],
      [Pastagem ou\ Solo Arado],
      [Gratuito],
      [Exige semeadura ativa com `plant(Entities.Bush)` e verificação `can_harvest()`. Demanda dividir a fazenda com `if / else` para não zerar a produção de Feno.],

      [*3. Cenoura*\ `Entities.Carrot`],
      [Cenoura\ `Items.Carrot`],
      [Solo Arado\ `Grounds.Soil`],
      [Feno (`Hay`) +\ Madeira (`Wood`)],
      [Exige arar a terra antes com `till()`. Como `till()` reverte o solo arado para grama se repetido, exige usar `clear()` no início ou checar `get_ground_type()`.],

      [*4. Árvore*\ `Entities.Tree`],
      [Madeira\ (alto volume)],
      [Pastagem ou\ Solo Arado],
      [Gratuito\ (usa `Water`)],
      [Sofre severo atraso se houver outra árvore colada ao Norte, Sul, Leste ou Oeste. Exige padrão xadrez (`% 2`), função `def` e rega condicional (`if get_water() < 0.5:`).],

      [*5. Abóbora*\ `Entities.Pumpkin`],
      [Abóbora\ `Items.Pumpkin`],
      [Solo Arado\ `Grounds.Soil`],
      [Cenouras\ `Items.Carrot`],
      [Quadrado $N times N$ maduro funde-se em Mega-Abóbora ($n^3$ ou $6n^2$), mas 20% viram `Dead_Pumpkin`. Exige separar plantio da colheita e usar `while not can_harvest():`.],

      [*6. Girassol*\ `Entities.Sunflower`],
      [Energia\ `Items.Power`],
      [Solo Arado\ `Grounds.Soil`],
      [Cenouras\ `Items.Carrot`],
      [Nasce com 7 a 15 pétalas (`measure()`). Com $>= 10$ flores no campo, colher da maior para a menor rende bônus $8 times$. Exige função `go_to()`, variáveis em listas (`list`) e seleção decrescente.],
    )
  ],
)

// =====================================================================
#pagebreak()

//  SEÇÃO 5: DESENHO METODOLÓGICO DA INTERVENÇÃO
// =====================================================================

= Desenho Metodológico da Intervenção

== Por que uma Maratona Colaborativa por Conquistas e não uma Competição

O formato metodológico do evento foi intencionalmente desenhado como uma maratona colaborativa guiada por marcos de conquista (*Achievements*), descartando o modelo competitivo tradicional dos _hackathons_. Essa decisão apoia-se nas evidências empíricas de Blikstein (2016, p. 852, 854, 855): como a tecnologia constitui uma ferramenta nova na qual "os professores desçam do patamar de quem 'sabe tudo' e se tornem aprendizes", o ambiente requer abertura à investigação compartilhada e rejeita disputas artificiais entre os estudantes:

#citacao-longa[
  Por exemplo, nas oficinas seguintes, os professores tentaram negar o direito dos alunos de escolherem seus projetos e companheiros de grupo, ou restringiram unilateralmente o acesso aos equipamentos. Os resultados foram muito negativos: os alunos se desconectaram das atividades ou começaram a se comportar como de costume nas salas de aula tradicionais. Observei o mesmo resultado quando tentaram estimular uma competição desnecessária, forçar o trabalho em grupo, planejar demais as atividades: mesmo com as mesmas ferramentas tecnológicas, o clima de trabalho e o compromisso com a aprendizagem ruíram. (BLIKSTEIN, 2016, p. 854).
]

Como os estudantes participantes partirão do marco zero na linguagem de programação, o encontro opera sob o princípio das "ferramentas sem 'dono'" (BLIKSTEIN, 2016, p. 852), convertendo a tecnologia em um "novo cavalo de Troia" capaz de instaurar "um aprendizado libertador, profundo e emancipatório" (BLIKSTEIN, 2016, p. 855). Os alunos trabalharão em duplas no modelo de programação em pares (_Pair Programming_), alternando a cada conquista os papéis de *Piloto* (quem digita o código no celular) e *Navegador* (quem lê o Caderno de Conquistas, analisa o comportamento do drone na tela e propõe hipóteses lógicas).

== Progressão Pedagógica das Seis Culturas Agrícolas (Sem Entrega de Respostas Prontas)

Para preservar a autonomia intelectual dos estudantes e garantir que ocorra o ciclo _descrição-execução-reflexão-depuração_ (VALENTE, 2016, p. 871), o *Caderno de Conquistas e Desafios do Aluno* elaborado para o evento *não fornece o código pronto da solução*. Além de integrar as artes e _sprites_ originais extraídos diretamente do motor do jogo para ilustrar cada entidade e insumo agrícola, o material realiza a curadoria dos marcos de conquista (*Achievements*) oficiais da plataforma Steam pertinentes ao escopo formativo da oficina — abrangendo desde o primeiro programa executado (*Hello World*) e a valorização pedagógica da depuração de erros de execução (*Error* / "Detetive de Bugs") até o domínio das estruturas algorítmicas avançadas. Em cada fase, o guia apresenta a regra biológica/mecânica da planta, as peças sintáticas da linguagem, a insígnia oficial do jogo e a problematização lógica:

1. *Fase 1 — Grama (`Entities.Grass`): O Ciclo Infinito (`while True:`) e a Varredura 2D (`for i in range()`):*
  - _Conquista 01 (Colheita Perpétua):_ Embora a grama cresça espontaneamente e sem custo em `Grounds.Grassland`, clicar manualmente para executar `harvest()` uma única vez é ineficiente. O estudante é introduzido imediatamente ao laço condicional infinito `while True:` e à verificação de maturação `if can_harvest():`.
  - _Conquista 02 (Navegador de Matrizes):_ Com a expansão do terreno para um tabuleiro bidimensional, mover o drone apenas para o Norte (`move(North)`) percorre uma única coluna. O desafio introduz o laço contado `for i in range(get_world_size()):` combinado a `move(North)` e `move(East)` para varrer todas as linhas e colunas da matriz.
2. *Fase 2 — Arbusto (`Entities.Bush`): Objetos de Constantes (`Entities.`) e Decisão (`if / else`):*
  - _Conquista 03 (Silvicultura Inteligente):_ Para produzir madeira (`Items.Wood`), o estudante precisa chamar `plant(Entities.Bush)`. A oficina desmistifica a estrutura `Entities.Bush`, explicando o conceito de objeto/catálogo de constantes passado como argumento de função. Em seguida, desafia as duplas a utilizarem os sensores de coordenada (`get_pos_x()`, `get_pos_y()`) e estruturas condicionais (`if / elif / else`) para dividir a fazenda em zonas de policultura (mantendo a produção simultânea de Feno e Madeira).
3. *Fase 3 — Cenoura (`Entities.Carrot`): A Função `clear()`, o Preparo do Solo (`till()`) e a Gestão de Recursos:*
  - _Conquista 04 (O Segredo do Arado):_ A cenoura exige solo arado (`Grounds.Soil`) e consome Feno e Madeira a cada semente plantada. Como a função `till()` opera como um interruptor (revertendo o solo arado de volta para grama se chamada repetidamente dentro do `while True:`), os estudantes são apresentados à função `clear()` (que reseta a fazenda e posiciona o drone em `(0,0)`) e desafiados a estruturar uma etapa prévia de preparo do terreno antes do laço principal ou a implementar a verificação de estado `if get_ground_type() != Grounds.Soil: till()`.
4. *Fase 4 — Árvore (`Entities.Tree`): Funções Próprias (`def`), Paridade no Padrão Xadrez (`% 2`) e Irrigação (`get_water()`):*
  - _Conquista 05 (Arquitetura em Xadrez e Irrigação Inteligente):_ Árvores sofrem severa penalidade de crescimento quando plantadas adjacentes umas às outras na vertical ou na horizontal e demandam maior tempo de maturação. O desafio exige que os estudantes criem uma função própria (`def`) para organizar duas rotinas simultâneas: (a) utilizar comparações lógicas e o operador de resto da divisão inteira por 2 (`% 2`) sobre `get_pos_x()` e `get_pos_y()` (identificando coordenadas pares e ímpares) para alternar automaticamente entre o plantio de uma Árvore (`Entities.Tree`) e de uma Cenoura (`Entities.Carrot`), formando um padrão xadrez perfeito; e (b) monitorar a umidade do solo por meio do sensor `get_water()`, aplicando uma comparação com número decimal (`if get_water() < 0.5: use_item(Items.Water)`) para acelerar o crescimento das plantas sem desperdiçar os tanques de água da fazenda.
5. *Fase 5 — Abóbora (`Entities.Pumpkin`): Fusão $N times N$, Abóboras Mortas e Laços Aninhados (`while not can_harvest():`):*
  - _Conquista 06 (O Desafio da Grande Abóbora):_ A abóbora exige solo arado, consome cenouras e funde-se em uma Mega-Abóbora quando todas as plantas de um quadrado $N times N$ amadurecem simultaneamente (rendendo $n^3$ até $5 times 5$ e $6n^2$ para $n >= 6$). Contudo, cerca de 20% das abóboras degeneram ao crescer, tornando-se abóboras mortas (`Entities.Dead_Pumpkin`) nas quais `can_harvest()` retorna `False`. Caso o tempo da oficina permita que as duplas alcancem este estágio, o guia orienta os alunos a perceberem uma solução matemática elegante: sem precisar armazenar matrizes complexas de estado ou consultar `get_entity_type()`, o estudante pode separar a etapa de plantio da etapa de colheita e utilizar um laço `while not can_harvest(): plant(Entities.Pumpkin)` em cada casa para substituir abóboras mortas até que toda a matriz $N times N$ esteja viva e fundida.
6. *Fase 6 — Girassol (`Entities.Sunflower`): Função `go_to()`, Variáveis em Listas (`list`) e Colheita Decrescente por Pétalas:*
  - _Conquista 07 (Energia Máxima dos Girassóis):_ Como etapa de culminância para as duplas mais avançadas, o girassol exige solo arado (`Grounds.Soil`) e produz energia (`Items.Power`), dobrando a velocidade do drone. Cada flor nasce com 7 a 15 pétalas (lidas com `measure()`), e o jogo concede um bônus de $8 times$ apenas quando existem ao menos 10 girassóis no campo e a colheita ocorre estritamente do exemplar com maior número de pétalas para o próximo, em ordem decrescente. Sem fornecer o código pronto, o guia desafia os estudantes a definirem uma função simples de navegação com parâmetros (`def go_to(x, y):`), utilizarem variáveis estruturadas em listas (`list`) para guardar as coordenadas e pétalas medidas durante o plantio e implementarem a lógica de seleção para colher primeiro o girassol mais rico em pétalas e prosseguir sucessivamente até o menor.

// =====================================================================
//  SEÇÃO 6: AVALIAÇÃO FORMATIVA E RESULTADOS ESPERADOS
// =====================================================================

= Avaliação Formativa e Resultados Esperados

Em consonância com a matriz tridimensional proposta por Brennan e Resnick (2012 _apud_ VALENTE, 2016, p. 875; RAABE; COUTO; BLIKSTEIN, 2020, p. 5-6), o acompanhamento pedagógico durante a oficina contempla simultaneamente as três dimensões do pensamento computacional: *conceitos computacionais* ("conceitos empregados na definição de programas, como interação, paralelismo, condicionais"), *práticas computacionais* ("práticas de como desenvolver programas, como ser incremental ou interativo, depurar, reusar") e *perspectivas computacionais* ("perspectivas que o programador desenvolve sobre o mundo à sua volta e sobre si mesmo, como capacidade de expressão, de conexão") (VALENTE, 2016, p. 875).

Por conseguinte, como demonstram as investigações analisadas por Valente (2016, p. 890-892), "para entender o nível de compreensão do aluno, essa avaliação não pode ser feita somente por meio de testes de múltipla escolha, nem por meio da programação de projetos de livre escolha dos alunos" sem mediação docente, exigindo observar a tomada de consciência conceitual em ação:

#citacao-longa[
  [...] as implicações dessas atividades desenvolvidas pelos alunos devem ser estudadas por meio de observações das atividades que realizam e por meio de atividades que permitam entender o grau de consciência que os alunos têm sobre os conceitos relacionados com o pensamento computacional. [...] o foco da avaliação não deve ser se o aluno aprendeu ou não a programar, mas o nível de consciência que ele tem sobre conceitos computacionais e como isso se manifesta nas diversas atividades que realiza. (VALENTE, 2016, p. 892).
]

Na dinâmica da metodologia proposta, cada conquista desbloqueada no _Caderno de Conquistas do Aluno_ funciona como um marco de verificação qualitativa (*Diário de Depuração da Equipe*) articulado a uma estratégia de *gamificação tátil por insígnias físicas (adesivos colecionáveis)*. Ao concluir uma fase, a dupla apresenta oralmente ao professor como estruturou seu algoritmo e como superou os erros encontrados no percurso; uma vez validado o domínio conceitual da estrutura (como o laço contínuo `while True`, a decisão condicional `if / can_harvest()`, a varredura matricial `for i in range()`, o preparo de solo `till()`, a paridade em xadrez `% 2 == 0`, o controle hídrico `get_water()`, a regeneração da Mega-Abóbora com `while not can_harvest()`, a função parametrizada `go_to()`, o uso de variáveis em listas `list` ou a colheita ordenada por número de pétalas no Girassol), os estudantes recebem o respectivo *selo adesivo circular* para colar no espaço demarcado de seu caderno. Esse artefato físico materializa de forma visível e afetiva o progresso cognitivo da equipe sem recorrer a rankings competitivos, consolidando uma experiência autêntica de autoria tecnológica, cooperação intelectual e letramento científico no encerramento da atividade formativa.

// =====================================================================
//  SEÇÃO 7: LOGÍSTICA OPERACIONAL, RECURSOS E ORÇAMENTO
// =====================================================================

= Planejamento Logístico, Gestão de Recursos e Viabilidade Orçamentária

== Dinâmica de Sala e Organização do Trabalho

A oficina foi dimensionada para um período concentrado de aproximadamente quatro tempos de aula (cerca de 3h20min a 4h de atividade pedagógica), a ser realizada em sala de aula convencional devidamente arejada e provida de tomadas ou extensões para eventual recarga dos aparelhos. Os estudantes inscritos atuarão organizados em duplas de trabalho, adotando a dinâmica de programação em pares (_Pair Programming_), na qual alternam ciclicamente os papéis de *Piloto* (responsável direto pela digitação dos comandos) e *Navegador* (encarregado de acompanhar o Caderno de Conquistas, analisar os padrões do drone e discutir a estratégia algorítmica). Essa configuração metodológica não apenas potencializa a aprendizagem dialógica e a cooperação entre pares, mas também otimiza a infraestrutura necessária, reduzindo pela metade o número de aparelhos ativos simultaneamente.

== Recursos Tecnológicos e Diretrizes de Conformidade Ético-Digital

A execução do projeto não requer reserva de laboratórios dedicados de informática nem a disponibilização prévia de computadores, uma vez que a atividade apoia-se inteiramente no uso dos dispositivos móveis (_smartphones_ Android ou iOS) dos próprios participantes mediante estratégia pedagógica de BYOD (_Bring Your Own Device_).

No que tange ao acesso ao software, o jogo didático _The Farmer Was Replaced_ é disponibilizado comercialmente nas lojas oficiais de aplicativos (Google Play Store e App Store) pelo valor aproximado de *R\$ 25,00 na plataforma Android (Google Play Store)* e *R\$ 30,00 na plataforma iOS (App Store)* por licença. Cabe destacar que tal investimento recai sobre o próprio estudante interessado (ou seus responsáveis legais), haja vista que a licença adquirida vincula-se à conta pessoal do usuário na respectiva loja, sendo, portanto, individual e intransferível. Esse modelo confere um benefício formativo continuado: após o término das atividades escolares, o estudante mantém posse definitiva do aplicativo em seu dispositivo, podendo seguir explorando os desafios computacionais de forma contínua e autônoma.

Embora existam, no ecossistema Android, mecanismos técnicos paralelos para contornar essa cobrança (como a instalação de pacotes modificados ou vias de pirataria de software), o projeto estabelece como princípio basilar o alinhamento estrito aos preceitos éticos, legais e formativos de uma cidadania digital responsável. A recusa expressa a tais expedientes constitui, em si mesma, uma oportunidade pedagógica deliberada para debater com os jovens a cidadania digital, o respeito aos direitos autorais de desenvolvedores independentes e os riscos de segurança cibernética associados a instalações não autenticadas.

== Materiais Didáticos Impressos, Insígnias Adesivas e Previsão Orçamentária

Para apoiar o trabalho das duplas durante a maratona, o kit didático autoral da oficina compreende dois materiais físicos complementares:
1. *Reprodução interna do Caderno de Conquistas e Desafios do Aluno (sem custo adicional de aquisição):* cada dupla (ou estudante) utiliza um exemplar impresso do guia ilustrado, dimensionado em *21 páginas A4* (aproximadamente *11 folhas A4 por exemplar* em impressão frente e verso). Por utilizar insumos regulares de papelaria e reprografia já disponíveis na infraestrutura escolar, esse item não gera despesa extraordinária.
2. *Aquisição de papel fotográfico adesivo para as Cartelas de Conquistas:* cada folha A4 diagramada comporta 12 selos circulares colecionáveis referentes aos marcos de programação e às insígnias do jogo. Para a confecção dessas cartelas, prevê-se a aquisição de *1 pacote de papel fotográfico adesivo A4 (com 50 folhas)*, cujo custo médio de mercado é de aproximadamente *R\$ 25,00* (suprindo integralmente as equipes participantes).

Adicionalmente, como marco de culminância do projeto e celebração coletiva do percurso trilhado no Caderno de Conquistas, prevê-se um momento de confraternização e socialização ao término do quarto tempo de aula. Para viabilizar esse encerramento integrador, estima-se um aporte orçamentário calculado sob a base de *R\$ 12,00 a R\$ 15,00 por aluno inscrito*.

O montante concedido será destinado à composição de uma mesa comunitária de lanches, abrangendo:
- *Panificação e salgados assados:* minipães recheados, pães de queijo ou esfirras;
- *Bebidas:* sucos integrais de frutas, refrigerantes e água mineral;
- *Hortifrúti:* frutas frescas da estação, devidamente higienizadas e fracionadas (como melancia, uvas, maçãs e bananas).

A adoção de um parâmetro de custo _per capita_ assegura previsibilidade e flexibilidade ao planejamento pedagógico, ajustando o investimento real com exatidão ao número efetivo de estudantes participantes.

// =====================================================================
//  SEÇÃO 8: CONSIDERAÇÕES FINAIS E CONCLUSÃO
// =====================================================================

= Considerações Finais e Conclusão

A concepção e execução da presente oficina reflete o compromisso com uma prática pedagógica contemporânea, crítica e rigorosa, capaz de articular conhecimentos científicos e tecnológicos às demandas formativas dos jovens do século XXI. Ao transformar um período habitualmente marcado pela descompressão e ociosidade em um espaço qualificado de autoria intelectual, a proposta responde com rigor técnico e sensibilidade formativa às exigências do mundo digital.

Longe de se restringir ao aprendizado instrumental de comandos de máquina, o trabalho mediado por _The Farmer Was Replaced_ consolida os pilares do construcionismo e da educação emancipatória. O estudante deixa de ser mero espectador passivo das tecnologias que o cercam para assumir o protagonismo como formulador de hipóteses, depurador de erros e arquiteto de soluções algorítmicas, integrando de maneira viva a ecologia vegetal, a matemática matricial e a ética digital.

Do ponto de vista da gestão escolar, a intervenção caracteriza-se por sua alta viabilidade operacional e reduzido atrito logístico: não onera os laboratórios institucionais, prescinde de investimentos vultosos em infraestrutura física e estabelece uma previsão orçamentária módica e previsível voltada unicamente à culminância afetivo-social dos estudantes. O modelo adotado, pautado na aquisição legítima das licenças e na colaboração em pares (_Pair Programming_), reforça a cidadania e assegura que a autonomia conquistada permaneça como patrimônio cognitivo do aluno para além dos muros da escola.

Esta proposta consolida, portanto, um modelo pedagógico autoral, rigoroso e replicável, pronto para implementação em ambientes escolares, projetos extracurriculares ou programas de formação continuada, evidenciando competências em design instrucional, articulação curricular com a BNCC e mediação docente centrada na autoria reflexiva do estudante.

// =====================================================================
//  REFERÊNCIAS (ABNT NBR 6023:2018)
// =====================================================================

#v(1.2em)
#block(below: 0.9em, sticky: true)[
  #text(font: "Times New Roman", size: 12pt, weight: "bold")[REFERÊNCIAS]
]

#block[
  #set par(justify: false, leading: 0.6em, spacing: 1.1em, first-line-indent: 0cm)
  #set text(font: "Times New Roman", size: 11pt)

  BLIKSTEIN, Paulo. Viagens em Troia com Freire: a tecnologia como um agente de emancipação. *Educação e Pesquisa*, São Paulo, v. 42, n. 3, p. 837-856, jul./set. 2016. DOI: `10.1590/S1517-970220164203003`.

  BRASIL. Ministério da Educação. *Base Nacional Comum Curricular*: Educação é a Base. Brasília, DF: MEC, 2018.

  BRASIL. Ministério da Educação. Conselho Nacional de Educação. Câmara de Educação Básica. *Parecer CNE/CEB nº 2, de 17 de fevereiro de 2022*. Normas sobre Computação na Educação Básica – Complemento à Base Nacional Comum Curricular (BNCC). Brasília, DF: MEC/CNE, 2022a.

  BRASIL. Ministério da Educação. Conselho Nacional de Educação. Câmara de Educação Básica. *Resolução CNE/CEB nº 1, de 4 de outubro de 2022*. Institui as Diretrizes Operacionais para a implementação das Normas sobre Computação na Educação Básica – Complemento à Base Nacional Comum Curricular (BNCC). *Diário Oficial da União*: seção 1, Brasília, DF, n. 190, p. 35, 5 out. 2022b.

  MORAES, Maria Candida. Informática educativa no Brasil: uma história vivida, algumas lições aprendidas. *Revista Brasileira de Informática na Educação*, Porto Alegre, v. 1, n. 1, p. 19-44, set. 1997.

  RAABE, André; COUTO, Natália Ellery Ribeiro; BLIKSTEIN, Paulo. Diferentes abordagens para a computação na educação básica. _In_: RAABE, André; ZORZO, Avelino F.; BLIKSTEIN, Paulo (org.). *Computação na educação básica*: fundamentos e experiências. Porto Alegre: Penso, 2020. cap. 1, p. 3-15.

  THE FARMER WAS REPLACED. Desenvolvimento: Metaroot / Ateo. [S. l.]: Metaroot, 2026. Jogo eletrônico para dispositivos móveis (Android e iOS). Disponível em: https://play.google.com/store/apps/details?id=com.TheFarmerWasReplaced.TheFarmerWasReplaced. Acesso em: 7 nov. 2026.

  VALENTE, José Armando. Informática na educação no Brasil: análise e contextualização histórica. _In_: VALENTE, José Armando (org.). *O computador na sociedade do conhecimento*. Campinas: UNICAMP/NIED, 1999. cap. 1, p. 1-27.

  VALENTE, José Armando. Integração do pensamento computacional no currículo da educação básica: diferentes estratégias usadas e questões de formação de professores e avaliação do aluno. *Revista e-Curriculum*, São Paulo, v. 14, n. 3, p. 864-897, jul./set. 2016. DOI: `10.23925/1809-3876.2016v14i3p0864`.

  WING, Jeannette Marie. Computational thinking. *Communications of the ACM*, New York, v. 49, n. 3, p. 33-35, mar. 2006. DOI: `10.1145/1118178.1118215`.
]
