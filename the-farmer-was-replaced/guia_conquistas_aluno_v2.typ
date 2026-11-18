#import "custom-theme.typ": *

#show: apply-farmer-theme

// =====================================================================
//  SEÇÃO 1: BEM-VINDO À FAZENDA AUTOMATIZADA
// =====================================================================

= Bem-vindo à Fazenda Automatizada

Você acaba de assumir o controle de uma propriedade rural muito diferente. Nos jogos de fazenda tradicionais, você controla um personagem apertando botões na tela para caminhar até o canteiro, capinar a terra, jogar sementes e clicar para colher. Em *_The Farmer Was Replaced_* (_"O Fazendeiro Foi Substituído"_), o trabalhador humano saiu de cena: não existem botões de "andar para cima", "plantar" ou "colher" na tela. O único operador do campo é um *drone agrícola autônomo*, e a única maneira de comandá-lo é escrevendo instruções em uma linguagem de programação baseada em *Python*.

Nesta oficina do *Centro Educacional Rico Talento (CERT)*, nossa regra de ouro é simples: *não estamos em uma competição*. Ninguém precisa saber programar antes de começar. Vocês trabalharão em duplas no formato de *Programação em Pares (_Pair Programming_)*, alternando a cada conquista dois papéis fundamentais:
- *O Piloto:* é quem está com o celular na mão digitando as linhas de código no editor do jogo e testando a execução.
- *O Navegador:* é quem lê este Caderno de Conquistas, observa o comportamento do drone no tabuleiro, consulta as tabelas de comandos e ajuda a planejar a lógica antes de digitar.

#nota(title: "Por que este caderno não entrega o código pronto?")[
  Em programação, copiar uma resposta pronta não ensina ninguém a resolver um desafio novo. Por isso, este guia funciona como um *mapa de engenharia*: em cada conquista, você descobrirá quais melhorias comprar na árvore do jogo, quais comandos foram liberados e qual é o esquema final que o seu tabuleiro deve atingir, mas a montagem do código será uma criação original da sua dupla!
]

== Como Funciona a Tela do Jogo e a Árvore de Tecnologias

Para situar você desde o primeiro minuto com o celular na mão, observe na Figura 1 os três elementos principais que compõem a tela do jogo e guiam a sua evolução:

1. *A Janela de Código e os Botões Play / Stop (Figura 1a e 1b):* Ao lado da plantação fica o seu editor de texto (`Main`). Quando você digita as primeiras letras de um comando, o próprio jogo exibe sugestões automáticas para facilitar a escrita, e o teclado virtual do celular traz teclas dedicadas para `Tab` (recuo), parênteses `()`, dois-pontos `:` e operadores. Ao tocar no botão verde *Play*, o drone ganha vida e executa suas ordens de cima para baixo. Repare em um detalhe visual muito útil: enquanto o drone voa, *o editor ilumina com uma faixa clara exatamente a linha de código que está sendo executada naquele instante*, permitindo enxergar na hora a causa e o efeito do seu algoritmo! Para editar o código, basta tocar em *Stop*.
2. *O Estoque de Recursos (Canto Superior Esquerdo):* Cada vez que o drone colhe uma planta madura, os produtos gerados — como Feno (`Hay`), Madeira (`Wood`), Cenouras (`Carrot`) e Abóboras (`Pumpkin`) — são somados automaticamente no painel do topo da tela.
3. *A Árvore de Tecnologias e Desbloqueios — Unlocks (Figura 1c):* Para que serve acumular feno, madeira e cenouras no estoque? Eles são a sua *moeda de pesquisa*! Ao abrir o menu da Árvore de Tecnologias, você gasta os itens colhidos para desbloquear novos quadrados que produzem dois efeitos simultâneos:
   - *Evolução física da fazenda:* aumenta o tamanho do tabuleiro (que começa com um único bloco $1 times 1$, vira uma tira $1 times 3$, depois um grid $3 times 3$, $4 times 4$, $6 times 6$...), acelera a velocidade do drone, libera tanques de água (`Water`) e destrava novas sementes.
   - *Evolução da linguagem de programação:* no início você só conhece o comando `harvest()`. Conforme avança na árvore tecnológica, você compra novos poderes de programação, como laços de repetição (`while` e `for`), decisões (`if / else`), sensores de posição e criação de funções próprias (`def`).

#figure(
  kind: image,
  supplement: [Figura],
  caption: [Interface de _The Farmer Was Replaced_: (a) editor de código ao lado do tabuleiro agrícola com sugestões automáticas; (b) teclado dedicado no celular; (c) Árvore de Tecnologias (_Unlocks_) onde você gasta sua colheita para evoluir.],
  block(
    width: 100%,
    inset: 10pt,
    fill: rgb("#f8fcf9"),
    stroke: 1pt + primary-green.lighten(35%),
    radius: 6pt,
    grid(
      columns: (1.35fr, 0.8fr, 1.35fr),
      column-gutter: 10pt,
      align: center + horizon,
      [
        #box(stroke: 0.6pt + luma(150), radius: 4pt, clip: true, image("images/jogo_primeiro_programa.jpg", height: 4.1cm, fit: "cover"))
        #v(4pt)
        #text(size: 8.5pt, weight: "bold", fill: dark-green)[(a) Editor de código + Fazenda]
      ],
      [
        #box(stroke: 0.6pt + luma(150), radius: 4pt, clip: true, image("images/mobile_teclado_programar.png", height: 4.1cm))
        #v(4pt)
        #text(size: 8.5pt, weight: "bold", fill: dark-green)[(b) Teclado no celular]
      ],
      [
        #box(stroke: 0.6pt + luma(150), radius: 4pt, clip: true, image("images/jogo_arvore_tecnologias.jpg", height: 4.1cm, fit: "cover"))
        #v(4pt)
        #text(size: 8.5pt, weight: "bold", fill: dark-green)[(c) Árvore de Tecnologias]
      ]
    )
  )
)

== As Regras da Linguagem do Drone (Gramática e Parâmetros)

Assim como o português tem regras de pontuação para que uma frase faça sentido, o Python do nosso drone segue cinco regras simples de gramática. Consulte este resumo sempre que o editor acusar algum erro de digitação:

1. *Comandos de Ação usam parênteses `()`:* Toda ordem direta que faz o drone agir termina com abre e fecha parênteses. Por exemplo: `harvest()` colhe a planta embaixo do drone; `till()` ara a terra; e `clear()` limpa toda a fazenda e traz o drone de volta ao ponto inicial `(0, 0)`.
2. *Parâmetros (Argumentos) vão dentro dos parênteses:* Algumas ações precisam de uma informação complementar para funcionar. Se você escrever apenas `move()`, o drone não saberá para qual direção voar. Você deve informar a direção como parâmetro dentro dos parênteses: `move(North)` (Norte/Cima), `move(South)` (Sul/Baixo), `move(East)` (Leste/Direita) ou `move(West)` (Oeste/Esquerda).
3. *Sensores fazem perguntas sobre o ambiente:* Além de agir, o drone possui sensores que inspecionam o terreno sem modificá-lo. A função `can_harvest()`, por exemplo, pergunta ao sensor óptico: _"A planta embaixo de mim já está madura?"_, devolvendo `True` (Verdadeiro) ou `False` (Falso). Outros sensores informam a coluna e a linha atuais (`get_pos_x()`, `get_pos_y()`), o tamanho da fazenda (`get_world_size()`), o tipo de solo (`get_ground_type()`) e o nível de água da terra (`get_water()`).
4. *Os 4 Catálogos de Constantes com Ponto (`.`):* Para evitar que dezenas de nomes de plantas, solos e itens fiquem misturados, o jogo guarda suas constantes dentro de quatro "gavetas" (chamadas de *objetos*). O sinal de ponto (`.`) serve para abrir a gaveta e pegar o elemento desejado:
   - *`Entities.` (Entidades vivas no tabuleiro):* `Entities.Grass` (Grama), `Entities.Bush` (Arbusto), `Entities.Carrot` (Cenoura), `Entities.Tree` (Árvore), `Entities.Pumpkin` (Abóbora) e `Entities.Dead_Pumpkin` (Abóbora Morta). Exemplo: `plant(Entities.Bush)`.
   - *`Items.` (Produtos e insumos no estoque):* `Items.Hay` (Feno), `Items.Wood` (Madeira), `Items.Carrot` (Cenoura), `Items.Pumpkin` (Abóbora) e `Items.Water` (Tanque de Água). Exemplo: `use_item(Items.Water)`.
   - *`Grounds.` (Estados físicos do solo):* `Grounds.Grassland` (gramado natural) e `Grounds.Soil` (terra arada pelo comando `till()`).
   - *`Hats.` (Chapéus decorativos do drone):* `Hats.Straw_Hat`, `Hats.Carrot_Hat`, `Hats.Pumpkin_Hat`, etc.
5. *Dois-pontos `:` e Indentação (`Tab`) nas Estruturas de Controle:* Sempre que usar um comando que controla outros comandos — como repetições (`while`, `for`), decisões (`if`, `elif`, `else`) ou criação de funções (`def`) —, a primeira linha deve terminar com *dois-pontos (`:`)*. As linhas seguintes que pertencem àquele bloco devem ter um recuo para a direita (*indentação*, feito com a tecla `Tab`).

#esquema-tabuleiro(
  titulo: "Mapa da Cadeia Ecológica da Fazenda (Como os Recursos se Conectam)",
  objetivo: "Compreender a dependência entre as 5 culturas da oficina",
)[
  #set par(justify: false)
  #grid(
    columns: (1fr, auto, 1fr, auto, 1.15fr, auto, 1.15fr, auto, 1.15fr),
    column-gutter: 5pt,
    align: center + horizon,
    box(fill: rgb("#dcf3e5"), stroke: 1.1pt + primary-green, radius: 5pt, inset: 6pt, width: 100%)[
      #image("images/game_assets/hay.png", width: 26pt, height: 26pt, fit: "contain")
      #v(2pt)
      #text(font: "IBM Plex Mono", size: 8.5pt, weight: "bold", fill: dark-green)[1. Grass]\
      #v(1pt)
      #text(size: 7.5pt)[Grátis no solo\ Gera *Feno*]
    ],
    text(font: "IBM Plex Mono", size: 11pt, weight: "bold", fill: primary-green)[->],
    box(fill: rgb("#b7e4c7"), stroke: 1.1pt + primary-green, radius: 5pt, inset: 6pt, width: 100%)[
      #image("images/game_assets/wood.png", width: 26pt, height: 26pt, fit: "contain")
      #v(2pt)
      #text(font: "IBM Plex Mono", size: 8.5pt, weight: "bold", fill: dark-green)[2. Bush]\
      #v(1pt)
      #text(size: 7.5pt)[Exige `plant()`\ Gera *Madeira*]
    ],
    text(font: "IBM Plex Mono", size: 11pt, weight: "bold", fill: primary-green)[->],
    box(fill: rgb("#fde8d7"), stroke: 1.1pt + rgb("#d96b27"), radius: 5pt, inset: 6pt, width: 100%)[
      #image("images/game_assets/carrots.png", width: 26pt, height: 26pt, fit: "contain")
      #v(2pt)
      #text(font: "IBM Plex Mono", size: 8.5pt, weight: "bold", fill: rgb("#7c2d12"))[3. Carrot]\
      #v(1pt)
      #text(size: 7.5pt)[Solo `till()`\ Custa *Feno+Mad.*]
    ],
    text(font: "IBM Plex Mono", size: 11pt, weight: "bold", fill: primary-green)[->],
    box(fill: rgb("#d8f3dc"), stroke: 1.1pt + primary-green, radius: 5pt, inset: 6pt, width: 100%)[
      #image("images/game_assets/trees.png", width: 26pt, height: 26pt, fit: "contain")
      #v(2pt)
      #text(font: "IBM Plex Mono", size: 8.5pt, weight: "bold", fill: dark-green)[4. Tree]\
      #v(1pt)
      #text(size: 7.5pt)[Xadrez `% 2`\ Rega `Water`]
    ],
    text(font: "IBM Plex Mono", size: 11pt, weight: "bold", fill: primary-green)[->],
    box(fill: rgb("#fff3cd"), stroke: 1.1pt + rgb("#d97706"), radius: 5pt, inset: 6pt, width: 100%)[
      #image("images/game_assets/pumpkins.png", width: 26pt, height: 26pt, fit: "contain")
      #v(2pt)
      #text(font: "IBM Plex Mono", size: 8.5pt, weight: "bold", fill: rgb("#78350f"))[5. Pumpkin]\
      #v(1pt)
      #text(size: 7.5pt)[Custa *Cenouras*\ Mega-Abóbora $N^3$]
    ]
  )
]

#v(4pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  badge-steam("images/steam_badges/run_your_first_code.jpg", title: "Hello World", desc: "Execute seu primeiro programa e veja o drone atuar no tabuleiro.", api-name: "RUN_YOUR_FIRST_CODE"),
  badge-steam("images/steam_badges/cause_a_runtime_error.jpg", title: "Error", desc: "Enfrente o primeiro Runtime Error e aprenda a depurar o código.", api-name: "CAUSE_A_RUNTIME_ERROR")
)

```python
# Teste rápido de aquecimento no seu editor (digite e aperte Play!):
change_hat(Hats.Straw_Hat)
do_a_flip()
```

#dica(title: "Aquecimento do Piloto e do Navegador")[
  Antes de iniciar a Conquista 01, digite as duas linhas acima no editor e aperte *Play*. A função `change_hat(Hats.Straw_Hat)` coloca o chapéu de palha no seu drone, e `do_a_flip()` faz ele dar uma cambalhota no ar! Funcionou? Então apague o teste e avance para a próxima página para começar a nossa primeira missão!
]

#pagebreak()

// =====================================================================
//  SEÇÃO 2: FASE 1 — A GRAMA (GRASS), O CICLO INFINITO E O SENSOR IF
// =====================================================================

= Fase 1: A Grama (`Grass`), o Ciclo Infinito e o Sensor `if`

#conquista-header(
  numero: "01",
  titulo: "Colheita Perpétua no Bloco Inicial (1×1)",
  subtitulo: "Automatize a coleta de Feno com while True: e aprenda a usar o condicional if can_harvest():.",
  planta: "Entities.Grass",
  recompensa: "harvest()  •  while True:  •  if can_harvest():",
  dificuldade: 1,
)

#arvore-skills(
  titulo: "Roteiro na Árvore de Tecnologias (Unlocks) — O que comprar na Conquista 01",
  (
    [*Início (0 Fenos):* Você começa com um tabuleiro de 1 único bloco `(0,0)` e apenas o comando `harvest()`. Digite `harvest()` e aperte *Play* repetidas vezes até juntar *5 Fenos (`Items.Hay`)* no estoque.],
    [*1ª Compra — `Loops` (`while`):* Abra a Árvore de Tecnologias e desbloqueie o topo da árvore (`while`, custa 5 Fenos). Isso libera o laço infinito `while True:` para você nunca mais precisar clicar manualmente!],
    [*2ª Compra — `Speed` (Velocidade 1) e `Grass` (Grama 1):* Deixe o drone colhendo com `while True:` até juntar *20 Fenos*. Abra a árvore e compre *`Speed`* (que acelera o drone e *desbloqueia a estrutura `if` e o sensor `can_harvest()`*!) e *`Grass`* (que aumenta o feno ganho por colheita).]
  )
)

*O Problema:* A Grama (`Entities.Grass`) nasce sozinha no chão natural (`Grounds.Grassland`) e é totalmente gratuita. Porém, quando você coloca apenas `harvest()` dentro do `while True:`, o drone tenta cortar a grama mesmo quando ela ainda está brotando, perdendo tempo de processamento. Assim que você compra a melhoria *`Speed`* na árvore de skills, como ensinar o drone a *perguntar* se a grama já está madura com `if can_harvest():` antes de acionar a lâmina de colheita?

*As Peças Disponíveis:*
- *O Laço Infinito (`while True:`):* A palavra `while` significa _"enquanto"_ e `True` significa _"Verdadeiro"_. Tudo o que estiver recuado (`Tab`) dentro do `while True:` é repetido sem parar em um ciclo eterno.
- *A Decisão Condicional (`if`) + Sensor (`can_harvest()`):* A palavra `if` significa _"se"_. Combinada ao sensor `can_harvest()`, ela cria uma regra inteligente: o drone só executa o `harvest()` recuado abaixo do `if` quando a planta estiver 100% crescida (`True`).

```python
# Peça A — O ciclo infinito (após comprar 'while' na árvore):
while True:
    # Tudo o que estiver indentado (com Tab) aqui dentro repete para sempre

# Peça B — A pergunta inteligente antes de colher (após comprar 'Speed' na árvore):
if can_harvest():
    harvest()
```

#esquema-tabuleiro(
  titulo: "Estado do Seu Tabuleiro na Conquista 01 (Terreno Inicial 1×1)",
  objetivo: "Colher Feno sem parar no bloco (0,0) até juntar 30+ Fenos para a Expansão",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, auto, auto, 1fr),
    column-gutter: 16pt,
    align: (center + horizon, center + horizon, center + horizon, left + horizon),
    block[
      #text(font: "IBM Plex Mono", size: 8.2pt, weight: "bold", fill: luma(90))[1. Antes (Manual)]
      #v(4pt)
      #box(
        width: 82pt, height: 60pt,
        fill: rgb("#dcf3e5"), stroke: 1.5pt + primary-green, radius: 5pt,
        align(center + horizon)[
          #text(font: "IBM Plex Mono", size: 8.8pt, weight: "bold", fill: dark-green)[(0, 0)\ Grass]\
          #v(2pt)
          #text(size: 7.8pt, fill: rgb("#9e1939"))[1 clique = 1 Feno]
        ]
      )
    ],
    text(font: "IBM Plex Mono", size: 15pt, weight: "bold", fill: primary-green)[==>],
    block[
      #text(font: "IBM Plex Mono", size: 8.2pt, weight: "bold", fill: primary-green)[2. Meta (Automático)]
      #v(4pt)
      #box(
        width: 96pt, height: 60pt,
        fill: rgb("#b7e4c7"), stroke: 2pt + rgb("#145a38"), radius: 5pt,
        align(center + horizon)[
          #text(font: "IBM Plex Mono", size: 8.8pt, weight: "bold", fill: dark-green)[Drone em (0, 0)\ `Entities.Grass`]\
          #v(2pt)
          #text(font: "IBM Plex Mono", size: 7.8pt, weight: "bold", fill: rgb("#0b4d2c"))[Feno infinito!]
        ]
      )
    ],
    block[
      #text(size: 9.2pt)[
        *Sua Missão na Conquista 01:*\
        1. Encaixe a *Peça B* (`if can_harvest():` + `harvest()`) dentro da *Peça A* (`while True:`), cuidando dos dois níveis de recuo (`Tab`).\
        2. Acumule *30 Fenos* para comprar a primeira expansão da fazenda (`Expand`) na próxima seção!
      ]
    ]
  )
]

#checkpoint-dupla((
  "Desbloqueamos 'while', 'Speed' e 'Grass' na Árvore de Tecnologias usando nossos primeiros fenos.",
  "Entendemos que o if dentro do while True: exige um primeiro Tab, e o harvest() dentro do if exige dois Tabs.",
  "Nosso drone está colhendo sozinho esperando a grama amadurecer e já juntamos 30+ Fenos para expandir o mapa!"
))

#badge-steam("images/steam_badges/infinite_loop.jpg", title: "Infinite Loop", desc: "Crie seu primeiro ciclo contínuo com while True: sem paradas manuais.", api-name: "INFINITE_LOOP")

#espaco-adesivo(
  titulo-conquista: "Selo: Eu dominei loops while!",
  instrucao: "Valide a automação perpétua com o monitor e cole aqui o seu adesivo circular oficial!",
  crop-img: "images/game_assets/grass.png",
  codigo-destaque: "while True",
  cor-destaque: rgb("#166944")
)

#pagebreak()

// =====================================================================
//  SEÇÃO 3: FASE 2 — DA TIRA 1×3 E DO ARBUSTO (BUSH) AO GRID 3×3 COM FOR
// =====================================================================

= Fase 2: Da Tira $1 times 3$ e do Arbusto (`Bush`) ao Grid $3 times 3$ com `for`

#conquista-header(
  numero: "02",
  titulo: "Aprendendo a Andar (1×3), Plantando Bush e Varrendo o Grid (3×3)",
  subtitulo: "Domine o movimento vertical na tira 1×3, produza Madeira com Entities.Bush e conquiste o laço for no 3×3.",
  planta: "Grass + Entities.Bush",
  recompensa: "move(North)  •  plant(Entities.Bush)  •  for i in range():  •  get_world_size()  •  if / else",
  dificuldade: 2,
)

#arvore-skills(
  titulo: "Árvore de Tecnologias (Parte 1) — A Primeira Expansão (1×3) e o Arbusto (Bush)",
  (
    [*1ª Compra — `Expand` (Expansão Nível 1 — custa 30 Fenos):* Abra a Árvore de Tecnologias abaixo de `Speed` e compre o primeiro nível de *`Expand`*. Atenção ao que acontece no seu mapa: a fazenda ainda *não* é um quadrado, ela vira uma *tira vertical de 3 casas ($1 times 3$: `(0,0)`, `(0,1)` e `(0,2)`)* e desbloqueia a função de movimento *`move()`*!],
    [*2ª Compra — `Plant` / `Bush` (Arbusto — custa 50 Fenos):* Continue colhendo feno nas 3 casas até juntar 50 Fenos e desbloqueie o nó do *Arbusto (`Bush`)* ao lado do `Expand`. Isso libera a função *`plant()`* e o objeto *`Entities.Bush`* para você produzir *Madeira (`Items.Wood`)*!]
  )
)

== Etapa 2A — Aprendendo a se Movimentar na Tira $1 times 3$ e Plantando `Entities.Bush`

*1. O Primeiro Movimento (`move(North)`):* Quando você compra a primeira expansão, sua fazenda ganha 3 casas empilhadas para cima. Neste ponto do jogo, o laço `for` ainda está trancado na árvore de skills! Como fazer o drone visitar as 3 casas?
- Basta usar `move(North)` dentro do seu `while True:`.
- *O segredo do mundo circular:* O mapa da fazenda dá a volta nele mesmo! Quando o drone está na casa do topo `(0, 2)` e executa mais um `move(North)`, ele atravessa a borda de cima e reaparece automaticamente na casa `(0, 0)` lá embaixo!

*2. Por que precisamos plantar Arbustos (`Entities.Bush`) agora?* Se você olhar na Árvore de Tecnologias, verá que a *segunda expansão da fazenda* (que transforma o mapa em um quadrado $3 times 3$ e libera o laço `for`) custa *20 Madeiras (`Items.Wood`)*!
- A única forma de conseguir madeira agora é plantando *Arbustos (`Entities.Bush`)*.
- Diferentemente da grama, o arbusto *não nasce sozinho*: depois de colher, se você não chamar `plant(Entities.Bush)`, o chão voltará a ter apenas grama. Além disso, o arbusto demora mais para crescer: *nunca* colha sem verificar `if can_harvest():` antes!

```python
# Peça Nova 1 — Como andar 1 casa para cima (Norte):
move(North)

# Peça Nova 2 — Como plantar um Arbusto na casa atual (após colher!):
plant(Entities.Bush)
```

#esquema-tabuleiro(
  titulo: "Evolução do Seu Tabuleiro na Etapa 2A: A Tira Vertical 1×3 (Coordenadas 0,0 até 0,2)",
  objetivo: "Plantar Entities.Bush nas 3 casas da tira 1×3 e juntar 20 Madeiras",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, auto, auto, 1fr),
    column-gutter: 16pt,
    align: (center + horizon, center + horizon, center + horizon, left + horizon),
    block[
      #text(font: "IBM Plex Mono", size: 8.2pt, weight: "bold", fill: primary-green)[Passo 1: Tira 1×3 (Grama)]
      #v(5pt)
      #grid(
        columns: (84pt,), rows: (30pt, 30pt, 30pt), gutter: 4pt,
        ..for y in (2, 1, 0) {
          (box(
            width: 100%, height: 100%, fill: rgb("#dcf3e5"), stroke: 1.2pt + primary-green, radius: 4pt,
            align(center + horizon)[#text(font: "IBM Plex Mono", size: 8.2pt, weight: "bold", fill: dark-green)[(0,#y) Grass ↑]]
          ),)
        }
      )
      #v(4pt)
      #text(size: 7.8pt, fill: luma(80))[`move(North)` sobe e volta ao `(0,0)`]
    ],
    text(font: "IBM Plex Mono", size: 15pt, weight: "bold", fill: primary-green)[==>],
    block[
      #text(font: "IBM Plex Mono", size: 8.2pt, weight: "bold", fill: rgb("#0f472c"))[Passo 2: Tira 1×3 (Bush)]
      #v(5pt)
      #grid(
        columns: (84pt,), rows: (30pt, 30pt, 30pt), gutter: 4pt,
        ..for y in (2, 1, 0) {
          (box(
            width: 100%, height: 100%, fill: rgb("#95d5b2"), stroke: 1.3pt + dark-green, radius: 4pt,
            align(center + horizon)[#text(font: "IBM Plex Mono", size: 8.2pt, weight: "bold", fill: dark-green)[(0,#y) Bush ↑]]
          ),)
        }
      )
      #v(4pt)
      #text(size: 7.8pt, fill: dark-green)[Gera *Madeira (`Items.Wood`)*!]
    ],
    block[
      #text(size: 9.2pt)[
        *Desafio na Tira 1×3:*\
        1. Adicione `move(North)` ao seu código da Conquista 01 para o drone percorrer as 3 fileiras colhendo feno até comprar o `Bush`.\
        2. Assim que desbloquear o `Bush`, inclua `plant(Entities.Bush)` para semear arbustos nas 3 fileiras e acumule *20 Madeiras*.\
        3. Juntou 20 Madeiras? Siga para a Etapa 2B!
      ]
    ]
  )
]

#arvore-skills(
  titulo: "Árvore de Tecnologias (Parte 2) — Desbloqueando o Grid 3×3, Laço for, Operadores e Sensores",
  (
    [*3ª Compra — `Expand` (Expansão Nível 2 — custa 20 Madeiras):* Gaste a madeira que você colheu na tira $1 times 3$ para comprar o segundo nível de *`Expand`*! Sua fazenda agora se transforma em um *tabuleiro bidimensional $3 times 3$* (3 colunas por 3 linhas) e desbloqueia o laço contado *`for i in range():`* e a função *`get_world_size()`*!],
    [*4ª Compra — `Operators` (`1 + 1`) e `Senses` (`(x, y)`):* Na ramificação à direita do `Bush`, desbloqueie *`Operators`* (libera comparadores `==`, `<`, `>` e o bloco `else:`) e, logo abaixo dele, *`Senses`* (libera os sensores de coordenada *`get_pos_x()`* e *`get_pos_y()`*).]
  )
)

== Etapa 2B — Varrendo o Tabuleiro $3 times 3$ com `for` e Equilibrando Feno + Madeira

*O Novo Problema no Grid $3 times 3$:* Agora que a fazenda tem 3 colunas (`x = 0`, `1` e `2`), se o drone executar apenas `move(North)`, ele ficará preso para sempre na coluna da esquerda (`x = 0`) e deixará dois terços da fazenda abandonados! Além disso, se você plantar `Entities.Bush` nas 9 casas, sua produção de Feno vai cair para zero.

*As Peças Disponíveis:*
- *O Laço Contado (`for i in range(get_world_size()):`):* Enquanto o `while True:` repete para sempre, o laço `for` repete um bloco de ações um número exato de vezes. Como `get_world_size()` descobre sozinho o tamanho do lado da fazenda (que agora é `3`), escrever `for i in range(get_world_size()):` faz o drone dar exatamente 3 passos `move(North)` — varrendo uma coluna inteira e voltando à base — para então dar *um passo `move(East)`* (fora do `for`) e passar para a coluna vizinha!
- *Dividindo o Mapa com `get_pos_x()` e `if / else`:* O sensor `get_pos_x()` informa em qual coluna o drone está (`0`, `1` ou `2`). Com `if get_pos_x() == 0:` (lembre-se de usar *dois sinais de igual `==`* para comparar!), você pode deixar a Coluna 0 produzindo Grama (Feno) e usar o `else:` para plantar `Entities.Bush` (Madeira) nas Colunas 1 e 2!

```python
# Peça A — Como varrer uma coluna inteira de tamanho N e depois mudar para a coluna ao lado:
for i in range(get_world_size()):
    # Comandos executados em cada casa da coluna (colher, plantar e dar move(North))
# Quando o laço 'for' termina a coluna, que movimento leva o drone para a coluna da direita (East)?

# Peça B — Como decidir o que plantar de acordo com o número da coluna atual (x):
if get_pos_x() == 0:
    # Na coluna 0, não plantamos arbusto (deixamos a Grama nascer sozinha para gerar Feno)
else:
    plant(Entities.Bush)
```

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 16pt,
  align: (left + horizon, center + horizon),
  [
    *Sua Missão na Conquista 02:*
    1. Percorra as 3 colunas e linhas do grid $3 times 3$ usando o laço `for i in range(get_world_size()):` com `move(North)` e `move(East)`.
    2. Use `if get_pos_x() == 0:` para deixar a coluna 0 produzindo Grama (Feno) e `else:` para plantar `Entities.Bush` (Madeira) nas outras duas.
    3. Mantenha a checagem `if can_harvest():` antes de colher para nunca cortar brotos antes da hora!
  ],
  esquema-tabuleiro(
    titulo: "Objetivo Final: Tabuleiro 3×3",
    objetivo: "Coluna 0 = Grass | Colunas 1 e 2 = Bush",
  )[
    #set par(justify: false)
    #align(center)[
      #grid(
        columns: (52pt, 52pt, 52pt),
        rows: (28pt, 28pt, 28pt),
        gutter: 3pt,
        ..for y in (2, 1, 0) {
          for x in (0, 1, 2) {
            let is-grass = (x == 0)
            (box(
              width: 100%, height: 100%,
              fill: if is-grass { rgb("#dcf3e5") } else { rgb("#95d5b2") },
              stroke: 1.2pt + if is-grass { primary-green } else { dark-green },
              radius: 3.5pt,
              align(center + horizon)[
                #text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: dark-green)[
                  (#x,#y) ↑\
                  #if is-grass [Grass] else [Bush]
                ]
              ]
            ),)
          }
        }
      )
    ]
  ]
)

#checkpoint-dupla((
  "Passamos pela tira 1×3 com move(North), plantamos Bush e juntamos Madeira para abrir o grid 3×3.",
  "Nosso drone agora percorre todas as 9 casas do 3×3 usando for i in range(get_world_size()): com move(North) e move(East).",
  "Usamos if / else com get_pos_x() para produzir Feno e Madeira ao mesmo tempo sem zerar nenhum estoque!"
))

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  badge-steam("images/steam_badges/plant_bush.jpg", title: "Bushes", desc: "Plante seu primeiro arbusto para produzir madeira.", api-name: "PLANT_BUSH"),
  badge-steam("images/steam_badges/expand.jpg", title: "It Grew", desc: "Expanda a fazenda além do bloco 1x1 inicial.", api-name: "EXPAND")
)

#espaco-adesivo(
  titulo-conquista: "Selo: Eu dominei a decisão com if/else!",
  instrucao: "Valide a colheita mista no grid com o monitor e cole aqui o seu selo circular oficial!",
  crop-img: "images/game_assets/wood.png",
  codigo-destaque: "can_harvest()",
  cor-destaque: rgb("#2b8a5c")
)

#pagebreak()

// =====================================================================
//  SEÇÃO 4: FASE 3 — A CENOURA (CARROT), CLEAR() E O SEGREDO DO ARADO
// =====================================================================

= Fase 3: A Cenoura (`Carrot`), a Função `clear()` e o Segredo do Arado

#conquista-header(
  numero: "03",
  titulo: "O Segredo do Arado (till) e a Cadeia de Insumos da Cenoura",
  subtitulo: "Prepare o solo sem cair na armadilha do interruptor till() e equilibre Feno, Madeira e Cenouras.",
  planta: "Entities.Carrot",
  recompensa: "till()  •  clear()  •  plant(Entities.Carrot)  •  get_ground_type()  •  Grounds.Soil",
  dificuldade: 3,
)

#arvore-skills(
  titulo: "Árvore de Tecnologias — Desbloqueando a Cenoura (Carrots) e Expandindo para 4×4",
  (
    [*1ª Compra — `Carrots` (Cenouras — abaixo do `Expand` na árvore):* Com o estoque de Feno e Madeira subindo no seu grid $3 times 3$, abra a Árvore de Tecnologias e desbloqueie *`Carrots`*. Isso libera a semente *`Entities.Carrot`*, a função de arar a terra *`till()`*, o sensor de solo *`get_ground_type()`* e os objetos `Grounds.Soil` e `Grounds.Grassland`!],
    [*2ª Compra — `Expand` (Nível 3 — Grid $4 times 4$):* Aproveite seus recursos para comprar mais um nível de *`Expand`*, ampliando seu tabuleiro para *$4 times 4$* (16 blocos) — como você usou `get_world_size()`, seu laço `for` continuará funcionando sozinho!]
  )
)

== Etapa 3A — As Duas Exigências da Cenoura e o Mistério do `till()`

Diferentemente da grama e do arbusto, a *Cenoura (`Entities.Carrot`)* introduz duas regras agronômicas e econômicas rigorosas:
1. *Exigência de Solo Arado (`Grounds.Soil`):* Sementes de cenoura não germinam no gramado natural (`Grounds.Grassland`). O drone precisa arar o bloco antes usando a função `till()`.
2. *Custo Econômico por Semente (Cadeia de Insumos):* Plantar cenoura não é grátis! Cada vez que o drone executa `plant(Entities.Carrot)`, o jogo desconta automaticamente unidades de *Feno (`Items.Hay`)* e de *Madeira (`Items.Wood`)* do seu inventário. Se o seu estoque de feno ou de madeira chegar a zero, o comando `plant(Entities.Carrot)` falhará silenciosamente e a terra ficará vazia!

#cuidado(title: "O Mistério do till(): Por que a minha terra arada sumiu na segunda volta?")[
  A função `till()` funciona exatamente como um *interruptor de luz reversível*:
  - Se o chão sob o drone for grama (`Grounds.Grassland`) e você chamar `till()`, ele vira *terra arada (`Grounds.Soil`)*.
  - Mas se o chão *já for terra arada (`Grounds.Soil`)* e o seu código chamar `till()` de novo na volta seguinte do `while True:`, o comando *desfaz o arado* e transforma o chão de volta em grama!
]

*Duas Estratégias Inteligentes para Dominar o Arado (Escolha com sua dupla!):*
- *Estratégia 1 — Reset com `clear()` e Preparo Único antes do `while True:`:* A função `clear()` limpa toda a fazenda para grama inicial e teletransporta o drone de volta para `(0, 0)`. Se você chamar `clear()` na *primeira linha do programa* e usar laços `for` logo abaixo (antes de entrar no `while True:`) para arar as colunas de cenoura uma única vez, dentro do `while True:` você nunca mais precisará chamar `till()`!
- *Estratégia 2 — Perguntar ao Sensor de Solo (`get_ground_type()`):* Dentro do percurso, antes de arar, pergunte ao sensor se o solo ainda *não* é terra arada (`if get_ground_type() != Grounds.Soil: till()`).

#esquema-tabuleiro(
  titulo: "Esquema no Tabuleiro: O Erro do Interruptor till() vs. Solo Arado Estabilizado",
  objetivo: "Arar o solo para Grounds.Soil sem revertê-lo para Grama na volta seguinte",
)[
  #set par(justify: false)
  #grid(
    columns: (1fr, auto, 1fr, auto, 1.05fr),
    column-gutter: 10pt,
    align: center + horizon,
    box(fill: rgb("#fff1f2"), stroke: 1.1pt + rgb("#e11d48"), radius: 5pt, inset: 8pt, width: 100%)[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: rgb("#9f1239"))[ERRO: till() na 2ª volta]\
      #v(5pt)
      #grid(
        columns: (48pt, 48pt), rows: (24pt, 24pt), gutter: 3pt,
        box(width: 100%, height: 100%, fill: rgb("#dcf3e5"), stroke: 0.9pt + rgb("#e11d48"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold")[Grass!]]),
        box(width: 100%, height: 100%, fill: rgb("#dcf3e5"), stroke: 0.9pt + rgb("#e11d48"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold")[Grass!]]),
        box(width: 100%, height: 100%, fill: rgb("#dcf3e5"), stroke: 0.9pt + rgb("#e11d48"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold")[Grass!]]),
        box(width: 100%, height: 100%, fill: rgb("#dcf3e5"), stroke: 0.9pt + rgb("#e11d48"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold")[Grass!]]),
      )
      #v(4pt)
      #text(size: 7.8pt)[`Soil` $->$ `Grassland`!\ Desfaz o arado na 2ª volta!]
    ],
    text(font: "IBM Plex Mono", size: 11pt, weight: "bold", fill: primary-green)[vs.],
    box(fill: rgb("#ecfdf5"), stroke: 1.1pt + primary-green, radius: 5pt, inset: 8pt, width: 100%)[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: dark-green)[SOLUÇÃO 1: clear() + for]\
      #v(5pt)
      #grid(
        columns: (48pt, 48pt), rows: (24pt, 24pt), gutter: 3pt,
        box(width: 100%, height: 100%, fill: rgb("#ebd8c8"), stroke: 0.9pt + rgb("#b54821"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: rgb("#5c220e"))[Soil]]),
        box(width: 100%, height: 100%, fill: rgb("#ebd8c8"), stroke: 0.9pt + rgb("#b54821"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: rgb("#5c220e"))[Soil]]),
        box(width: 100%, height: 100%, fill: rgb("#ebd8c8"), stroke: 0.9pt + rgb("#b54821"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: rgb("#5c220e"))[Soil]]),
        box(width: 100%, height: 100%, fill: rgb("#ebd8c8"), stroke: 0.9pt + rgb("#b54821"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: rgb("#5c220e"))[Soil]]),
      )
      #v(4pt)
      #text(size: 7.8pt)[`clear()` no topo + ara 1 só vez antes do `while True:`]
    ],
    text(font: "IBM Plex Mono", size: 11pt, weight: "bold", fill: primary-green)[ou],
    box(fill: rgb("#ecfdf5"), stroke: 1.1pt + primary-green, radius: 5pt, inset: 8pt, width: 100%)[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: dark-green)[SOLUÇÃO 2: Sensor de Solo]\
      #v(5pt)
      #grid(
        columns: (48pt, 48pt), rows: (24pt, 24pt), gutter: 3pt,
        box(width: 100%, height: 100%, fill: rgb("#ebd8c8"), stroke: 0.9pt + rgb("#b54821"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: rgb("#5c220e"))[Carrot]]),
        box(width: 100%, height: 100%, fill: rgb("#ebd8c8"), stroke: 0.9pt + rgb("#b54821"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: rgb("#5c220e"))[Carrot]]),
        box(width: 100%, height: 100%, fill: rgb("#ebd8c8"), stroke: 0.9pt + rgb("#b54821"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: rgb("#5c220e"))[Carrot]]),
        box(width: 100%, height: 100%, fill: rgb("#ebd8c8"), stroke: 0.9pt + rgb("#b54821"), radius: 3pt, align(center+horizon)[#text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: rgb("#5c220e"))[Carrot]]),
      )
      #v(4pt)
      #text(size: 7.8pt)[Checa `!= Grounds.Soil:` antes de chamar `till()`!]
    ]
  )
]

== Etapa 3B — Organizando as 3 Culturas para o Estoque Nunca Zerar

*O Desafio Econômico:* Se você arar 100% da sua fazenda e plantar cenouras em todos os blocos, seu estoque de Feno e Madeira vai acabar rapidamente e todas as cenouras vão parar de nascer! Por outro lado, se você usar a decisão múltipla *`if / elif / else`* lendo a coluna atual (`get_pos_x()`), você pode dividir o seu tabuleiro $4 times 4$ em três zonas especializadas que se sustentam sozinhas!

*As Peças Disponíveis para o Equilíbrio:*
- *O Reset Limpo (`clear()`):* Colocado na linha 1 do código (fora do `while True:`), garante que qualquer bagunça de testes anteriores seja limpa assim que você aperta *Play*.
- *A Decisão de Múltiplos Caminhos (`if / elif / else`):* A palavra `elif` (abreviação de _"else if"_, ou _"senão, se"_) permite testar uma segunda condição antes de cair no `else` final:

```python
# Peça A — Reset inicial na primeira linha do programa (ANTES do while True):
clear()

# Peça B — Como escolher entre 3 culturas diferentes dependendo da coluna (x):
if get_pos_x() == 0:
    # Coluna 0: Deixar na Grama natural (produz Feno / Items.Hay)
elif get_pos_x() == 1:
    # Coluna 1: Plantar Arbusto (produz Madeira / Items.Wood)
else:
    # Demais colunas (2 e 3): Garantir solo arado (Grounds.Soil) e plantar Entities.Carrot!
```

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 16pt,
  align: (left + horizon, center + horizon),
  [
    *Sua Missão na Conquista 03:*
    1. Inicie seu programa com `clear()` no topo para padronizar o terreno a partir de `(0, 0)`.
    2. Implemente a varredura de todas as colunas e linhas usando `for i in range(get_world_size()):` com `move(North)` e `move(East)`.
    3. Use `if / elif / else` com `get_pos_x()` para reservar colunas para *Grama*, *Arbusto* e *Cenoura* (arando o solo das cenouras com `till()` sem desarar na volta seguinte!).
  ],
  box(
    stroke: 1pt + primary-green.lighten(30%),
    radius: 5pt,
    clip: true,
    image("images/jogo_cenouras_solo_arado.jpg", width: 100%, height: 3.8cm, fit: "cover")
  )
)

#esquema-tabuleiro(
  titulo: "Objetivo Final da Conquista 03: Tabuleiro 4×4 Triplo Auto-Sustentável (Feno + Madeira → Cenoura)",
  objetivo: "Coluna 0 = Grass | Coluna 1 = Bush | Colunas 2 e 3 = Carrot (em Grounds.Soil)",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 18pt,
    align: (center + horizon, left + horizon),
    grid(
      columns: (56pt, 56pt, 56pt, 56pt),
      rows: (31pt, 31pt, 31pt, 31pt),
      gutter: 3.5pt,
      ..for y in (3, 2, 1, 0) {
        for x in (0, 1, 2, 3) {
          let bg = if x == 0 { rgb("#dcf3e5") } else if x == 1 { rgb("#95d5b2") } else { rgb("#ebd8c8") }
          let st = if x < 2 { primary-green } else { rgb("#b54821") }
          let fg = if x < 2 { dark-green } else { rgb("#5c220e") }
          let label = if x == 0 { "Grass" } else if x == 1 { "Bush" } else { "Carrot" }
          (box(
            width: 100%, height: 100%, fill: bg, stroke: 1.2pt + st, radius: 3.5pt,
            align(center + horizon)[
              #text(font: "IBM Plex Mono", size: 7.5pt, weight: "bold", fill: fg)[(#x,#y)\ #label]
            ]
          ),)
        }
      }
    ),
    block[
      #text(size: 9.2pt)[
        *Por que este tabuleiro nunca trava?*\
        - *Coluna `x = 0` (`Grassland`):* Gera Feno sem custo.\
        - *Coluna `x = 1` (`Grassland`):* Planta `Entities.Bush` e gera Madeira sem custo.\
        - *Colunas `x = 2, 3` (`Grounds.Soil`):* Mantêm o solo arado com `till()` e plantam `Entities.Carrot` consumindo o Feno e a Madeira gerados nas colunas 0 e 1!
      ]
    ]
  )
]

#checkpoint-dupla((
  "Testamos o comando clear() no início do programa e vimos a fazenda resetar limpa na posição (0, 0).",
  "Resolvemos a armadilha do interruptor till() e nossas colunas de cenoura permanecem aradas em todos os ciclos.",
  "Nossa fazenda produz Feno, Madeira e Cenouras simultaneamente para destravar as Árvores e a Água!"
))

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  badge-steam("images/steam_badges/plant_carrots.jpg", title: "Carrots", desc: "Plante cenouras em canteiros devidamente arados.", api-name: "PLANT_CARROTS"),
  badge-steam("images/steam_badges/carrot_farmer.jpg", title: "Carrot Farmer", desc: "Produza cenouras em escala industrial na fazenda.", api-name: "CARROT_FARMER")
)

#espaco-adesivo(
  titulo-conquista: "Selo: Arador de Canteiros & Grid!",
  instrucao: "Valide o preparo de solo estável e a colheita de cenouras para colar seu selo circular!",
  crop-img: "images/game_assets/carrots.png",
  codigo-destaque: "till()",
  cor-destaque: rgb("#b35a1f")
)

#pagebreak()

// =====================================================================
//  SEÇÃO 5: FASE 4 — A ÁRVORE (TREE), O XADREZ (% 2) E A IRRIGAÇÃO (WATER)
// =====================================================================

= Fase 4: A Árvore (`Tree`), a Matemática do Xadrez e a Irrigação (`Water`)

#conquista-header(
  numero: "04",
  titulo: "Silvicultura em Xadrez (% 2), Irrigação Inteligente e Funções (def)",
  subtitulo: "Vença a penalidade de vizinhança das árvores com paridade matemática e acelere tudo com água!",
  planta: "Entities.Tree + Carrot + Water",
  recompensa: "Entities.Tree  •  % 2  •  get_water() < 0.5  •  use_item(Items.Water)  •  def funcao():",
  dificuldade: 4,
)

#arvore-skills(
  titulo: "Árvore de Tecnologias — Desbloqueando Árvores (Trees), Água (Watering) e Funções (def)",
  (
    [*1ª Compra — `Trees` (Árvores — abaixo de `Carrots`):* Gaste suas cenouras recém-colhidas para desbloquear *`Trees`*. Isso libera *`Entities.Tree`*, que produz *5 vezes mais madeira* do que um arbusto comum!],
    [*2ª Compra — `Watering` (Irrigação — o barril de água ao lado de `Trees`):* Desbloqueie *`Watering`*! Você passará a receber tanques de água (*`Items.Water`*) automaticamente aos poucos e liberará a ação *`use_item(Items.Water)`* e o sensor de umidade do solo *`get_water()`*!],
    [*3ª Compra — `Variables` (`a = 2`) e `Functions` (`def f():`):* No ramo direito da árvore (abaixo de `1 + 1`), desbloqueie *`Variables`* e logo abaixo *`Functions`* para poder criar seus próprios comandos com `def`!]
  )
)

== Etapa 4A — A Regra da Vizinhança das Árvores e a Paridade do Xadrez (`% 2`)

As árvores são a fonte definitiva de madeira da fazenda, mas escondem uma armadilha espacial severa:

#importante(title: "A Penalidade de Vizinhança: Árvores odeiam ficar coladas!")[
  Se você plantar uma `Entities.Tree` imediatamente ao Norte, Sul, Leste ou Oeste de outra árvore, *o tempo de crescimento delas dobra para cada árvore vizinha*! Uma árvore cercada por 4 árvores vizinhas demora $2^4 = 16$ vezes mais tempo para amadurecer! Para que todas cresçam na velocidade máxima, *nenhuma árvore pode ter outra árvore nas 4 casas adjacentes (vertical ou horizontal)*.
]

*Qual é o desenho geométrico que coloca o máximo de árvores no grid sem nenhuma encostar na outra?*
Exatamente: *um tabuleiro de xadrez*, alternando *Árvores (`Entities.Tree`)* nas casas pares e *Cenouras (`Entities.Carrot`)* nas casas ímpares! Mas como ensinar o drone a saber em qual cor do xadrez ele está usando apenas matemática?
- Em Python, o operador *`%` (módulo)* calcula o *resto da divisão inteira*.
- Quando dividimos qualquer número *par* por `2`, o resto é `0` (`x % 2 == 0`). Quando dividimos um número *ímpar* por `2`, sobra resto `1` (`x % 2 == 1`).
- Olhe para as coordenadas `(x, y)` no esquema abaixo: se você somar a coluna com a linha (`get_pos_x() + get_pos_y()`), *em todas as casas de Árvore a soma é um número PAR (`% 2 == 0`)*, e em todas as casas de Cenoura a soma é ÍMPAR! (Você também pode comparar se `get_pos_x() % 2 == get_pos_y() % 2`!).

#esquema-tabuleiro(
  titulo: "Esquema na Etapa 4A: Conflito de Vizinhança vs. Padrão Xadrez Ótimo com (x + y) % 2 == 0",
  objetivo: "Alternar Tree (soma par) e Carrot (soma ímpar) em solo arado",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, auto, auto, 1fr),
    column-gutter: 14pt,
    align: (center + horizon, center + horizon, center + horizon, left + horizon),
    block[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: rgb("#9f1239"))[ERRO: Árvores Coladas]
      #v(4pt)
      #box(stroke: 1pt + rgb("#e11d48"), radius: 4pt, clip: true, image("images/jogo_arvores_vizinhanca.jpg", width: 96pt, height: 96pt, fit: "cover"))
      #v(3pt)
      #text(size: 7.5pt, fill: rgb("#9f1239"))[Crescimento super lento!]
    ],
    text(font: "IBM Plex Mono", size: 14pt, weight: "bold", fill: primary-green)[==>],
    block[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: dark-green)[XADREZ ÓTIMO 4×4]
      #v(4pt)
      #grid(
        columns: (44pt, 44pt, 44pt, 44pt),
        rows: (26pt, 26pt, 26pt, 26pt),
        gutter: 3pt,
        ..for y in (3, 2, 1, 0) {
          for x in (0, 1, 2, 3) {
            let is-even = calc.rem(x + y, 2) == 0
            (box(
              width: 100%, height: 100%,
              fill: if is-even { rgb("#1f7d50") } else { rgb("#f4a261").lighten(35%) },
              stroke: 1pt + dark-green, radius: 3pt,
              align(center + horizon)[
                #text(font: "IBM Plex Mono", size: 7pt, weight: "bold", fill: if is-even { white } else { rgb("#5c220e") })[
                  (#x,#y)\ #if is-even [Tree] else [Carrot]
                ]
              ]
            ),)
          }
        }
      )
    ],
    block[
      #text(size: 8.8pt)[
        *A Regra Matemática do Xadrez:*\
        - Casa `(0,0)`: $0+0=0$ (Par $->$ *Tree*)\
        - Casa `(0,1)`: $0+1=1$ (Ímpar $->$ *Carrot*)\
        - Casa `(1,1)`: $1+1=2$ (Par $->$ *Tree*)\
        - Como tanto a Árvore quanto a Cenoura crescem em *terra arada (`Grounds.Soil`)*, você pode arar o tabuleiro inteiro!
      ]
    ]
  )
]

== Etapa 4B — Acelerando as Árvores com Água (`get_water()`) e Organizando com `def`

*1. A Mecânica da Água (`Items.Water` e `get_water()`):* Mesmo sem vizinhas coladas, as árvores demoram mais segundos para crescer do que os arbustos. É aqui que entra a melhoria *`Watering`* que você desbloqueou na árvore de skills!
- Você ganha tanques de água (`Items.Water`) gratuitamente ao longo do tempo no seu estoque.
- Quando o drone executa `use_item(Items.Water)`, ele despeja um tanque de água no bloco atual, aumentando a umidade daquela terra.
- O sensor *`get_water()`* mede o nível de água do solo embaixo do drone como um número decimal entre *`0.0` (totalmente seco)* e *`1.0` (100% encharcado, onde as plantas crescem até 5 vezes mais rápido!)*.
- *Por que usar um `if` antes de jogar água?* A água do solo evapora aos poucos, mas seus tanques no estoque são limitados! Se você jogar água em todos os blocos sem checar antes, seus tanques vão zerar rapidamente. A solução é verificar se o nível de água caiu abaixo da metade (por exemplo, `< 0.5`, usando ponto decimal) — ou regar prioritariamente onde há árvores — antes de chamar `use_item(Items.Water)`!

*2. Criando Suas Próprias Funções com `def`:* Agora que o drone precisa checar o arado, escolher entre Árvore e Cenoura no xadrez e ainda verificar o nível de água do solo, colocar tudo solto dentro do `for` deixa o programa grande e difícil de ler. A palavra *`def`* permite empacotar essa lógica em um comando novo inventado por você!

```python
# Peça A — Como verificar o nível de água do solo e regar apenas quando estiver abaixo de 0.5:
if get_water() < 0.5:
    use_item(Items.Water)

# Peça B — Como criar uma função própria com 'def' para organizar o plantio em xadrez e a rega:
def cuidar_do_bloco():
    # 1. Garantir que o solo está arado (Grounds.Soil)
    # 2. Usar % 2 nas coordenadas (get_pos_x() e get_pos_y()) para plantar Tree ou Carrot
    # 3. Verificar if get_water() < 0.5: e aplicar use_item(Items.Water) para crescer rápido!
```

#esquema-tabuleiro(
  titulo: "Objetivo Final da Conquista 04: Tabuleiro 4×4 em Xadrez Irrigado Controlado por Função def",
  objetivo: "Xadrez Tree/Carrot em Soil + Irrigação ativa (get_water() < 0.5)",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 18pt,
    align: (center + horizon, left + horizon),
    grid(
      columns: (56pt, 56pt, 56pt, 56pt),
      rows: (32pt, 32pt, 32pt, 32pt),
      gutter: 3.5pt,
      ..for y in (3, 2, 1, 0) {
        for x in (0, 1, 2, 3) {
          let is-tree = calc.rem(x + y, 2) == 0
          let water-lvl = if is-tree { "0.82" } else { "0.65" }
          (box(
            width: 100%, height: 100%,
            fill: if is-tree { rgb("#d8f3dc") } else { rgb("#fde8d7") },
            stroke: 1.3pt + if is-tree { rgb("#0284c7") } else { rgb("#d96b27") },
            radius: 3.5pt,
            align(center + horizon)[
              #text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: if is-tree { rgb("#075985") } else { rgb("#7c2d12") })[
                (#x,#y) #if is-tree [Tree] else [Carrot]\
                Água: #water-lvl
              ]
            ]
          ),)
        }
      }
    ),
    block[
      #text(size: 9pt)[
        *O que deve acontecer no seu Tabuleiro 4×4:*\
        1. Todas as casas estão aradas (`Grounds.Soil`).\
        2. Em cada casa, o laço `for` chama a sua função `cuidar_do_bloco()`.\
        3. As casas pares recebem `Entities.Tree` e as ímpares recebem `Entities.Carrot` (ou `Bush` se precisar economizar feno).\
        4. Sempre que `get_water() < 0.5`, o drone aplica `use_item(Items.Water)`, mantendo a umidade alta (borda azul) para as árvores crescerem super rápido!
      ]
    ]
  )
]

#checkpoint-dupla((
  "Desbloqueamos Trees, Watering, Variables e Functions (def) na Árvore de Tecnologias.",
  "Montamos o padrão xadrez usando % 2 sobre get_pos_x() e get_pos_y() sem nenhuma árvore colada na outra.",
  "Incluímos a verificação if get_water() < 0.5: com use_item(Items.Water) dentro da nossa função def!"
))

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  badge-steam("images/steam_badges/plant_tree.jpg", title: "Trees", desc: "Cultive árvores intercaladas evitando a penalidade de vizinhança.", api-name: "PLANT_TREE"),
  badge-steam("images/steam_badges/wood_farmer.jpg", title: "Wood Farmer", desc: "Produza madeira em larga escala com silvicultura em xadrez.", api-name: "WOOD_FARMER")
)

#espaco-adesivo(
  titulo-conquista: "Selo: Estrategista do Xadrez Florestal & Água!",
  instrucao: "Valide o xadrez sem vizinhança e a irrigação inteligente para colar seu selo circular!",
  crop-img: "images/game_assets/trees.png",
  codigo-destaque: "% 2 == 0",
  cor-destaque: rgb("#155d36")
)

#pagebreak()

// =====================================================================
//  SEÇÃO 6: FASE 5 — A ABÓBORA (PUMPKIN), A FUSÃO N×N E A DEAD_PUMPKIN
// =====================================================================

= Fase 5: A Abóbora (`Pumpkin`), a Fusão $N times N$ e a Abóbora Morta

#conquista-header(
  numero: "05",
  titulo: "O Desafio da Grande Abóbora (N×N) e a Abóbora Morta",
  subtitulo: "Compreenda a matemática da fusão N×N, substitua as Dead_Pumpkin e colha a Mega-Abóbora!",
  planta: "Entities.Pumpkin",
  recompensa: "Entities.Pumpkin  •  Entities.Dead_Pumpkin  •  while not can_harvest():  •  Fusão N×N (n³ / 6n²)",
  dificuldade: 5,
)

#arvore-skills(
  titulo: "Árvore de Tecnologias — Desbloqueando as Abóboras (Pumpkins) e Ampliando o Mapa",
  (
    [*1ª Compra — `Pumpkins` (Abóboras — logo abaixo de `Trees`):* Com a madeira das árvores irrigadas e as cenouras do xadrez acumulando rápido, abra a Árvore de Tecnologias e desbloqueie *`Pumpkins`*. Isso libera *`Entities.Pumpkin`* e a entidade especial *`Entities.Dead_Pumpkin`*!],
    [*2ª Compra — Novos níveis de `Expand`, `Speed` e `Watering`:* Amplie sua fazenda (para $5 times 5$ ou $6 times 6$) e melhore a velocidade do drone e o estoque de tanques de água para sustentar o grande desafio final!]
  )
)

== Etapa 5A — As Duas Regras Únicas da Abóbora no Jogo

A *Abóbora (`Entities.Pumpkin`)* exige solo arado (`Grounds.Soil`) e cada semente plantada consome *Cenouras (`Items.Carrot`)* do estoque. Mas o que faz dela o chefão final da nossa oficina são duas mecânicas inéditas:

1. *A Fusão da Mega-Abóbora ($N times N$):* Se você colher uma abóbora de $1 times 1$ sozinha, ela rende apenas 1 abóbora. Mas quando *todas as abóboras dentro de um quadrado completo $N times N$ ficam vivas e maduras ao mesmo tempo*, elas se fundem sozinhas em uma única *Mega-Abóbora Gigante*!
   - De $1 times 1$ até $5 times 5$, uma Mega-Abóbora de lado $n$ rende *$n^3$ abóboras* de uma só vez (um quadrado $3 times 3$ ocupa 9 casas, mas fundido entrega $3^3 = 27$ abóboras; um $5 times 5$ entrega $5^3 = 125$ abóboras!).
   - A partir de $6 times 6$, o rendimento segue a fórmula *$6n^2$* (um quadrado $6 times 6$ rende $6 times 36 = 216$ abóboras em uma única colheita!).
2. *A Ameaça dos 20% de Abóbora Morta (`Entities.Dead_Pumpkin`):* Nem toda semente vinga! Quando uma abóbora termina de crescer, existe *20% de chance de ela apodrecer e virar uma Abóbora Morta (`Dead_Pumpkin`)* (escura e oca, veja na Figura abaixo). Uma abóbora morta não pode ser colhida (`can_harvest()` retorna *`False`*) e abre um "buraco" no quadrado que *impede a fusão da Mega-Abóbora*!

#cuidado(title: "Por que o nosso código antigo falha completamente nas Abóboras?")[
  Nas fases anteriores, nosso drone passava por cada casa dizendo: `if can_harvest(): harvest()`. Se você fizer isso agora, a primeira abóbora que amadurecer será arrancada na hora, e o quadrado $N times N$ *nunca* ficará completo ao mesmo tempo para se fundir!
]

#esquema-tabuleiro(
  titulo: "Esquema na Etapa 5A: O Bloqueio da Dead_Pumpkin no Tabuleiro e a Fusão no Jogo Real",
  objetivo: "Compreender por que precisamos substituir as abóboras mortas antes de colher",
)[
  #set par(justify: false)
  #grid(
    columns: (auto, 1fr, 1fr),
    column-gutter: 12pt,
    align: center + horizon,
    block[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: rgb("#9f1239"))[Quadrado 3×3 Travado]
      #v(4pt)
      #grid(
        columns: (44pt, 44pt, 44pt),
        rows: (30pt, 30pt, 30pt),
        gutter: 3pt,
        ..for i in range(9) {
          let dead = (i == 1 or i == 5)
          (box(
            width: 100%, height: 100%,
            fill: if dead { rgb("#4a4e69") } else { rgb("#f4a261") },
            stroke: 1.1pt + dark-green, radius: 3pt,
            align(center + horizon)[
              #text(font: "IBM Plex Mono", size: 7.2pt, weight: "bold", fill: if dead { white } else { rgb("#5c220e") })[
                #if dead [Morta\ False] else [Viva\ True]
              ]
            ]
          ),)
        }
      )
      #v(4pt)
      #text(size: 7.5pt, fill: rgb("#9f1239"))[2 `Dead_Pumpkin` impedem a fusão!]
    ],
    block[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: rgb("#5c220e"))[(a) No Jogo: Mortas no Canteiro]
      #v(4pt)
      #box(stroke: 0.9pt + luma(140), radius: 4pt, clip: true, image("images/jogo_abobora_morta_xadrez.jpg", width: 100%, height: 3.2cm, fit: "cover"))
      #v(4pt)
      #text(size: 7.5pt, fill: luma(80))[Carcaças escuras bloqueiam o bloco]
    ],
    block[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: primary-green)[(b) No Jogo: Mega-Abóbora Fundida!]
      #v(4pt)
      #box(stroke: 0.9pt + primary-green, radius: 4pt, clip: true, image("images/jogo_mega_abobora_fundida.jpg", width: 100%, height: 3.2cm, fit: "cover"))
      #v(4pt)
      #text(size: 7.5pt, fill: dark-green)[Quadrado 100% vivo vira Mega-Abóbora!]
    ]
  )
]

== Etapa 5B — O Segredo da Inspeção (`while not can_harvest():`) e a Decomposição em 3 Etapas

Como descobrir se uma abóbora morreu e substituí-la até que o tabuleiro inteiro fique maduro e se funda na Mega-Abóbora? Repare em dois fatos brilhantes das regras do jogo:
1. Quando uma abóbora ainda está crescendo *ou* quando ela morreu (`Dead_Pumpkin`), o sensor `can_harvest()` naquela casa retorna *`False`* (Falso).
2. Se você executar `plant(Entities.Pumpkin)` em cima de uma `Dead_Pumpkin`, o drone remove a abóbora morta e planta uma semente nova na hora! E se você executar `plant(Entities.Pumpkin)` em cima de uma abóbora que já está viva crescendo, nada de ruim acontece (ele não gasta semente extra nem destrói a planta viva!).

*A Peça Chave — O Laço `while not can_harvest():`:*
A palavra *`not`* inverte o valor lógico (`not False` vira `True`). Assim, se na *segunda passada* pelo tabuleiro você colocar `while not can_harvest():` dentro de cada casa, o drone passará direto pelas abóboras que já estão vivas e maduras, mas *ficará parado nas casas onde a abóbora morreu (ou ainda está crescendo), replantando `plant(Entities.Pumpkin)` (e regando!) até que aquela casa finalmente fique viva e madura*!

```python
# Peça Chave — Como obrigar o drone a consertar uma casa até que a abóbora fique viva e madura:
while not can_harvest():
    plant(Entities.Pumpkin)
    if get_water() < 0.5:
        use_item(Items.Water)
# O drone só sai desse 'while not' e avança para a próxima casa quando a abóbora atual estiver 100% viva e pronta!
```

*Sua Missão Final na Conquista 05 (Decomposição do Algoritmo em 3 Etapas):*
Em vez de fazer tudo em uma única passada, estruture o seu `while True:` (ou crie funções com `def`) dividindo o trabalho em *3 etapas sequenciais*:
1. *Etapa 1 (Semeadura Geral):* Percorra todas as colunas e linhas do tabuleiro (com dois laços `for` aninhados) garantindo que o solo está arado (`Grounds.Soil`) e plantando `Entities.Pumpkin` em todas as casas (sem colher!).
2. *Etapa 2 (Inspeção e Substituição das Mortas):* Percorra novamente todas as colunas e linhas do tabuleiro usando o bloco `while not can_harvest():` com `plant(Entities.Pumpkin)` em cada casa. Quando o drone terminar de visitar a última casa desta 2ª passada, 100% das abóboras estarão vivas e maduras ao mesmo tempo, e *a Mega-Abóbora $N times N$ terá acabado de se fundir*!
3. *Etapa 3 (A Grande Colheita):* Agora que o tabuleiro inteiro virou uma única Mega-Abóbora gigante, execute um único comando `harvest()` para recolher toda a fortuna de abóboras de uma só vez e recomeçar o ciclo!

#esquema-tabuleiro(
  titulo: "Objetivo Final da Conquista 05: As 3 Etapas no Tabuleiro até a Fusão da Mega-Abóbora N×N",
  objetivo: "Etapa 1: Plantar | Etapa 2: while not can_harvest() | Etapa 3: 1x harvest()",
)[
  #set par(justify: false)
  #grid(
    columns: (1fr, auto, 1.1fr, auto, 1.1fr),
    column-gutter: 10pt,
    align: center + horizon,
    // Etapa 1
    box(fill: rgb("#fde8d7"), stroke: 1.1pt + rgb("#d96b27"), radius: 5pt, inset: 8pt, width: 100%)[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: rgb("#7c2d12"))[ETAPA 1: Plantar Grid]\
      #v(5pt)
      #grid(
        columns: (32pt, 32pt, 32pt), rows: (22pt, 22pt, 22pt), gutter: 2.5pt,
        ..for i in range(9) {
          (box(width: 100%, height: 100%, fill: rgb("#f4a261"), stroke: 0.8pt + rgb("#7c2d12"), radius: 2.5pt, align(center + horizon)[#text(font: "IBM Plex Mono", size: 6.5pt, weight: "bold")[Pump]]),)
        }
      )
      #v(5pt)
      #text(size: 7.8pt)[Planta nas $N times N$ casas\ *(sem chamar `harvest`!)*]
    ],
    text(font: "IBM Plex Mono", size: 13pt, weight: "bold", fill: primary-green)[==>],
    // Etapa 2
    box(fill: rgb("#e0f2fe"), stroke: 1.1pt + rgb("#0284c7"), radius: 5pt, inset: 8pt, width: 100%)[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: rgb("#075985"))[ETAPA 2: while not]\
      #v(5pt)
      #grid(
        columns: (34pt, 34pt, 34pt), rows: (22pt, 22pt, 22pt), gutter: 2.5pt,
        ..for i in range(9) {
          let fix = (i == 1 or i == 5)
          (box(width: 100%, height: 100%, fill: if fix { rgb("#bae6fd") } else { rgb("#a7f3d0") }, stroke: 0.8pt + rgb("#0369a1"), radius: 2.5pt, align(center + horizon)[#text(font: "IBM Plex Mono", size: 6.5pt, weight: "bold")[#if fix [Replant] else [OK!]]]),)
        }
      )
      #v(5pt)
      #text(size: 7.8pt)[`while not can_harvest():`\ replanta as mortas até amadurecer]
    ],
    text(font: "IBM Plex Mono", size: 13pt, weight: "bold", fill: primary-green)[==>],
    // Etapa 3
    box(fill: rgb("#fef3c7"), stroke: 1.5pt + rgb("#d97706"), radius: 5pt, inset: 8pt, width: 100%)[
      #text(font: "IBM Plex Mono", size: 8pt, weight: "bold", fill: rgb("#92400e"))[ETAPA 3: Fusão Total!]\
      #v(5pt)
      #box(
        width: 104pt, height: 70pt, fill: rgb("#ffd166"), stroke: 2pt + rgb("#d95d39"), radius: 5pt,
        align(center + horizon)[
          #text(font: ("Segoe UI", "Arial"), size: 9pt, weight: "bold", fill: rgb("#5c220e"))[MEGA-ABÓBORA\ $N times N$ FUNDIDA!]\
          #v(2pt)
          #text(font: "IBM Plex Mono", size: 7.5pt, weight: "bold", fill: rgb("#943919"))[1x `harvest()` = $n^3$ ou $6n^2$]
        ]
      )
      #v(5pt)
      #text(size: 7.8pt)[Um único `harvest()` colhe tudo!]
    ]
  )
]

#checkpoint-dupla((
  "Separamos o algoritmo em etapas para não colher abóboras isoladas antes da fusão do quadrado.",
  "Usamos while not can_harvest(): com plant(Entities.Pumpkin) para substituir todas as Dead_Pumpkin.",
  "Conseguimos fundir e colher nossa primeira Mega-Abóbora N×N gigante! Parabéns, engenheiros!"
))

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  badge-steam("images/steam_badges/plant_pumpkin.jpg", title: "Pumpkins", desc: "Plante abóboras e encare o desafio da germinação coletiva.", api-name: "PLANT_PUMPKIN"),
  badge-steam("images/steam_badges/pumpkin_farmer.jpg", title: "Pumpkin Farmer", desc: "Funda um grid completo na mítica Mega-Abóbora dourada.", api-name: "PUMPKIN_FARMER")
)

#espaco-adesivo(
  titulo-conquista: "Selo: Criador de Mega-Abóboras & Funções!",
  instrucao: "Valide a fusão completa NxN da Mega-Abóbora com o monitor para colar o seu selo supremo!",
  crop-img: "images/game_assets/pumpkins.png",
  codigo-destaque: "def",
  cor-destaque: rgb("#e65100")
)

#pagebreak()

// =====================================================================
//  SEÇÃO 7: FOLHA DE CONSULTA RÁPIDA DO PILOTO (CHEAT SHEET)
// =====================================================================

= Folha de Consulta Rápida do Piloto (Cheat Sheet)

Use as tabelas abaixo para conferir rapidamente a grafia exata (letras maiúsculas, minúsculas, pontos e parênteses) de todas as funções, sensores, culturas e operadores durante a oficina.

#figure(
  caption: [Comandos de Ação e Sensores do Drone Agrícola.],
  table(
    columns: (1.35fr, 1.05fr, 2.6fr),
    align: (left + horizon, left + horizon, left + horizon),
    [Comando / Função], [Tipo / Retorno], [O que realiza na prática dentro da fazenda],
    [`harvest()`], [Ação Física], [Colhe a planta madura sob o drone e envia o item ao estoque.],
    [`move(direcao)`], [Ação Física], [Move o drone 1 casa para `North` (Cima), `South` (Baixo), `East` (Direita) ou `West` (Esquerda).],
    [`plant(entidade)`], [Ação Física], [Planta a semente escolhida do catálogo `Entities.` no quadrado atual.],
    [`till()`], [Ação Física], [Interruptor de solo: transforma grama (`Grassland`) em terra arada (`Soil`) e vice-versa.],
    [`use_item(Items.Water)`], [Ação Física], [Usa um tanque de água para molhar o solo atual e acelerar o crescimento em até 5x.],
    [`clear()`], [Ação Física], [Reseta toda a fazenda para grama inicial (`Grassland`) e leva o drone para `(0, 0)`.],
    [`change_hat(chapeu)`], [Ação Cosmética], [Coloca um chapéu do catálogo `Hats.` no drone (ex.: `Hats.Straw_Hat`).],
    [`do_a_flip()`], [Ação Cosmética], [Faz o drone dar uma cambalhota comemorativa no ar.],
    [`can_harvest()`], [`True` / `False`], [Retorna `True` se a planta atual está viva e madura para colher (retorna `False` em `Dead_Pumpkin`).],
    [`get_pos_x()`, `get_pos_y()`], [Número inteiro], [Informam o número da coluna (`x`) e da linha (`y`) atuais (de `0` até `get_world_size() - 1`).],
    [`get_world_size()`], [Número inteiro], [Informa o comprimento atual do lado do tabuleiro da fazenda.],
    [`get_ground_type()`], [Objeto `Grounds.`], [Informa se o chão atual é `Grounds.Grassland` (grama) ou `Grounds.Soil` (terra arada).],
    [`get_water()`], [`0.0` até `1.0`], [Informa o nível de umidade do solo sob o drone (ex.: `< 0.5` indica que precisa regar).],
    [`num_items(item)`], [Número inteiro], [Informa quantas unidades daquele `Items.` você possui guardadas no estoque.]
  )
)

#figure(
  caption: [Resumo das 5 Culturas da Oficina, Catálogo `Entities.`, Exigência de Solo, Custo e Regra Especial.],
  table(
    columns: (auto, 1.25fr, 1.05fr, 1.05fr, 1.1fr, 2fr),
    align: (center + horizon, left + horizon, left + horizon, left + horizon, left + horizon, left + horizon),
    [Sprite], [Constante `Entities.`], [Item Gerado], [Solo Exigido], [Custo p/ Plantar], [Regra Especial na Oficina],
    image("images/game_assets/hay.png", width: 16pt, height: 16pt, fit: "contain"), [`Entities.Grass`], [`Items.Hay`], [`Grassland`], [Grátis], [Nasce sozinha sem precisar chamar `plant()`.],
    image("images/game_assets/wood.png", width: 16pt, height: 16pt, fit: "contain"), [`Entities.Bush`], [`Items.Wood`], [`Grassland` ou `Soil`], [Grátis], [Exige chamar `plant(Entities.Bush)` após colher.],
    image("images/game_assets/carrots.png", width: 16pt, height: 16pt, fit: "contain"), [`Entities.Carrot`], [`Items.Carrot`], [`Grounds.Soil`], [`Hay` + `Wood`], [Exige arar antes com `till()` (cuidar do efeito interruptor).],
    image("images/game_assets/trees.png", width: 16pt, height: 16pt, fit: "contain"), [`Entities.Tree`], [`Items.Wood` (5x)], [`Grassland` ou `Soil`], [Grátis (usa `Water`)], [Penalidade se tiver árvore colada: usar xadrez (`% 2`) e regar (`< 0.5`).],
    image("images/game_assets/pumpkins.png", width: 16pt, height: 16pt, fit: "contain"), [`Entities.Pumpkin`], [`Items.Pumpkin`], [`Grounds.Soil`], [`Items.Carrot`], [Quadrado $N times N$ funde ($n^3$ ou $6n^2$); 20% viram `Dead_Pumpkin`.]
  )
)

#figure(
  caption: [Estruturas de Controle e Operadores Essenciais do Python Usados nas Conquistas.],
  table(
    columns: (1.45fr, 2.55fr),
    align: (left + horizon, left + horizon),
    [Estrutura / Operador], [Significado e Aplicação Prática no Código],
    [`while True:`], [Repete o bloco indentado infinitamente, ciclo após ciclo.],
    [`while not can_harvest():`], [Repete o bloco enquanto a planta ainda *não* puder ser colhida (ideal para replantar `Dead_Pumpkin`).],
    [`for i in range(n):`], [Repete o bloco exatamente `n` vezes seguidas (combinado com `get_world_size()` varre linhas/colunas).],
    [`if / elif / else:`], [Toma decisões: executa um bloco se a condição for verdadeira e outro caso contrário.],
    [`def nome_da_funcao():`], [Cria um comando novo personalizado que pode ser chamado pelo nome em qualquer parte do programa.],
    [`(x + y) % 2 == 0`], [Testa se o resto da divisão por `2` é zero (identifica casas pares no padrão xadrez das Árvores).],
    [`get_water() < 0.5`], [Testa se a umidade do solo caiu abaixo da metade (`0.5`), indicando hora de usar `use_item(Items.Water)`.],
    [`==` e `!=`], [Comparadores: `==` pergunta se dois valores são *iguais*; `!=` pergunta se são *diferentes*.]
  )
)
