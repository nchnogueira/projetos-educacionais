#import "custom-theme.typ": *

#show: apply-farmer-theme

// =====================================================================
//  SEÇÃO 1: BEM-VINDO À FAZENDA AUTOMATIZADA
// =====================================================================

= Bem-vindo à Fazenda Automatizada

Em *_The Farmer Was Replaced_*, você não controla um personagem com botões. O único operador da fazenda é um *drone autônomo*, comandado por código em uma linguagem baseada em *Python*.

Vocês trabalharão em duplas (*Programação em Pares*), alternando os papéis a cada conquista:
- *Piloto:* digita o código no editor do jogo e executa os testes.
- *Navegador:* lê este guia, acompanha o drone no tabuleiro e planeja a lógica com o Piloto.

#nota(title: "Sobre este guia")[
  Este caderno mostra o que desbloquear na Árvore de Tecnologias, quais comandos usar e qual é o objetivo de cada fase — mas *sem entregar o código pronto*. A solução é construção da sua dupla.
]

== Como o Jogo Funciona

1. *Editor e Execução:* Escreva os comandos na janela `Main` e toque em *Play* para o drone executar de cima para baixo (a linha em execução fica destacada). Toque em *Stop* para editar.
2. *Estoque e Árvore de Tecnologias (Unlocks):* Os recursos colhidos (`Hay`, `Wood`, `Carrot`, `Pumpkin`) são usados como moeda na Árvore de Tecnologias para:
   - *Expandir a fazenda* ($1 times 1 -> 1 times 3 -> 3 times 3 -> 4 times 4...$), aumentar velocidade e liberar água/novas plantas.
   - *Liberar comandos de programação* (`while`, `if`, `for`, sensores, operadores e `def`).

== Regras Básicas da Linguagem

1. *Ações usam parênteses `()`:* `harvest()`, `till()`, `clear()`.
2. *Parâmetros vão dentro dos parênteses:* `move(North)`, `move(South)`, `move(East)`, `move(West)`.
3. *Sensores respondem perguntas:* `can_harvest()` retorna `True` ou `False`; `get_pos_x()`, `get_pos_y()`, `get_world_size()`, `get_ground_type()` e `get_water()` leem o estado do tabuleiro.
4. *Catálogos com ponto (`.`):*
   - `Entities.` — `Grass`, `Bush`, `Carrot`, `Tree`, `Pumpkin`, `Dead_Pumpkin`
   - `Items.` — `Hay`, `Wood`, `Carrot`, `Pumpkin`, `Water`
   - `Grounds.` — `Grassland` (grama natural), `Soil` (terra arada)
   - `Hats.` — chapéus decorativos (ex.: `Hats.Straw_Hat`)
5. *Dois-pontos `:` e recuo (`Tab`):* Blocos de `while`, `for`, `if`, `elif`, `else` e `def` terminam a linha de abertura com `:` e têm o conteúdo recuado com `Tab`.

```python
# Aquecimento rápido (digite, aperte Play e depois apague):
change_hat(Hats.Straw_Hat)
do_a_flip()
```

#pagebreak()

// =====================================================================
//  SEÇÃO 2: FASE 1 — A GRAMA (GRASS), O CICLO INFINITO E O SENSOR IF
// =====================================================================

= Fase 1: A Grama (`Grass`), o Ciclo Infinito e o Sensor `if`

#conquista-header(
  numero: "01",
  titulo: "Colheita Perpétua no Bloco Inicial (1×1)",
  subtitulo: "Automatize a coleta de Feno com while True: e use if can_harvest(): antes de colher.",
  planta: "Entities.Grass",
  recompensa: "harvest()  •  while True:  •  if can_harvest():",
  dificuldade: 1,
)

#arvore-skills(
  titulo: "O que comprar na Árvore de Tecnologias (Fase 1)",
  (
    [*Início (0 Fenos):* Execute `harvest()` manualmente até juntar *5 Fenos (`Items.Hay`)*.],
    [*`Loops` (`while` — 5 Fenos):* Libera o laço infinito `while True:` para o drone repetir ações sem parar.],
    [*`Speed` e `Grass` (20 Fenos):* Deixe o drone colhendo no `while True:` e compre `Speed` (acelera o drone e *desbloqueia `if` e `can_harvest()`*) e `Grass` (aumenta o feno por colheita).]
  )
)

*O Problema:* A Grama (`Entities.Grass`) nasce sozinha no chão natural (`Grounds.Grassland`). Porém, chamar `harvest()` direto no `while True:` faz o drone tentar colher grama que ainda não cresceu.

*As Peças:*
- `while True:` repete para sempre tudo o que estiver recuado (`Tab`) abaixo dele.
- `if can_harvest():` só executa o `harvest()` quando a planta estiver madura (`True`).

```python
# Laço infinito:
while True:
    # Tudo recuado aqui dentro repete para sempre

# Verificação antes de colher:
if can_harvest():
    harvest()
```

*Sua Missão na Conquista 01:*
1. Combine `while True:` com `if can_harvest():` e `harvest()`, respeitando os dois níveis de recuo (`Tab`).
2. Acumule *30 Fenos* para desbloquear a primeira expansão do mapa na próxima fase.

#espaco-adesivo(
  titulo-conquista: "Selo: Eu dominei loops while!",
  instrucao: "Valide a colheita automática com o monitor e cole aqui o seu adesivo.",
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
  titulo: "Movimento (1×3), Arbusto (Bush) e Varredura do Grid (3×3)",
  subtitulo: "Percorra a tira 1×3, produza Madeira com Entities.Bush e domine o laço for no grid 3×3.",
  planta: "Grass + Entities.Bush",
  recompensa: "move(North)  •  plant(Entities.Bush)  •  for i in range():  •  get_world_size()  •  if / else",
  dificuldade: 2,
)

#arvore-skills(
  titulo: "O que comprar na Árvore de Tecnologias (Etapa 2A)",
  (
    [*`Expand` Nível 1 (30 Fenos):* Transforma a fazenda em uma *tira vertical $1 times 3$* e libera `move()`.],
    [*`Plant` / `Bush` (50 Fenos):* Libera `plant()` e `Entities.Bush` para produzir *Madeira (`Items.Wood`)*.]
  )
)

== Etapa 2A — Tira $1 times 3$ e `Entities.Bush`

- O mapa é circular: ao dar `move(North)` na casa do topo `(0, 2)`, o drone volta automaticamente para `(0, 0)`.
- Diferente da grama, o arbusto *não nasce sozinho*: após colher, é preciso chamar `plant(Entities.Bush)`.

```python
move(North)
plant(Entities.Bush)
```

*Desafio 2A:* Adicione `move(North)` ao seu loop para colher feno nas 3 casas até comprar `Bush`. Depois, plante `Entities.Bush` nas 3 casas e junte *20 Madeiras*.

#arvore-skills(
  titulo: "O que comprar na Árvore de Tecnologias (Etapa 2B)",
  (
    [*`Expand` Nível 2 (20 Madeiras):* Amplia a fazenda para um *grid $3 times 3$* e libera `for i in range():` e `get_world_size()`.],
    [*`Operators` e `Senses`:* Liberam comparadores (`==`, `<`, `>`), `else:` e os sensores de posição `get_pos_x()` e `get_pos_y()`.]
  )
)

== Etapa 2B — Varrendo o Grid $3 times 3$ com `for`

Com 3 colunas, o drone precisa percorrer toda uma coluna com `for i in range(get_world_size()):` (fazendo `move(North)` a cada passo) e, ao terminar a coluna, dar um `move(East)` para passar à coluna seguinte.

Para não zerar o Feno, use `get_pos_x()` com `if / else`: deixe a coluna `0` só com Grama e plante `Entities.Bush` nas colunas `1` e `2`.

```python
# Varrer uma coluna inteira de tamanho N:
for i in range(get_world_size()):
    # colher, plantar e move(North)
# Fora do for: move(East) para mudar de coluna

# Escolher cultura pela coluna:
if get_pos_x() == 0:
    # Deixa a Grama nascer sozinha (gera Feno)
else:
    plant(Entities.Bush)
```

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 16pt,
  align: (left + horizon, center + horizon),
  [
    *Sua Missão na Conquista 02:*
    1. Percorra todas as 9 casas do grid $3 times 3$ usando `for i in range(get_world_size()):`, `move(North)` e `move(East)`.
    2. Use `if get_pos_x() == 0:` para manter Grama na coluna 0 e `else:` para plantar `Entities.Bush` nas colunas 1 e 2.
    3. Sempre cheque `if can_harvest():` antes de colher.
  ],
  esquema-tabuleiro(
    titulo: "Meta 3×3",
    objetivo: "Col 0 = Grass | Cols 1-2 = Bush",
  )[
    #set par(justify: false)
    #grid(
      columns: (44pt, 44pt, 44pt),
      rows: (24pt, 24pt, 24pt),
      gutter: 3pt,
      ..for y in (2, 1, 0) {
        for x in (0, 1, 2) {
          let is-grass = (x == 0)
          (box(
            width: 100%, height: 100%,
            fill: if is-grass { rgb("#dcf3e5") } else { rgb("#95d5b2") },
            stroke: 1pt + if is-grass { primary-green } else { dark-green },
            radius: 3pt,
            align(center + horizon)[
              #text(font: "IBM Plex Mono", size: 7pt, weight: "bold", fill: dark-green)[
                #if is-grass [Grass] else [Bush]
              ]
            ]
          ),)
        }
      }
    )
  ]
)

#espaco-adesivo(
  titulo-conquista: "Selo: Eu dominei a decisão com if/else!",
  instrucao: "Valide a colheita mista no grid 3×3 com o monitor e cole aqui o seu selo.",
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
  titulo: "O Arado (till) e a Cadeia de Insumos da Cenoura",
  subtitulo: "Prepare o solo sem reverter o till() e equilibre Feno, Madeira e Cenouras no 4×4.",
  planta: "Entities.Carrot",
  recompensa: "till()  •  clear()  •  plant(Entities.Carrot)  •  get_ground_type()  •  Grounds.Soil",
  dificuldade: 3,
)

#arvore-skills(
  titulo: "O que comprar na Árvore de Tecnologias (Fase 3)",
  (
    [*`Carrots` (abaixo de `Expand`):* Libera `Entities.Carrot`, `till()`, `get_ground_type()`, `Grounds.Soil` e `Grounds.Grassland`.],
    [*`Expand` Nível 3:* Amplia a fazenda para *$4 times 4$* (16 blocos). Como você usa `get_world_size()`, o `for` se adapta sozinho.]
  )
)

== Regras da Cenoura e o Interruptor `till()`

1. *Solo arado (`Grounds.Soil`):* Cenouras não germinam no gramado natural (`Grounds.Grassland`); o drone precisa preparar cada bloco com `till()`.
2. *Custo por semente:* Cada `plant(Entities.Carrot)` consome *Feno (`Items.Hay`)* e *Madeira (`Items.Wood`)* do estoque. Se qualquer um dos dois zerar, o comando falha silenciosamente e o bloco fica vazio.

#cuidado(title: "Armadilha do till(): ele é um interruptor!")[
  Se o chão for `Grassland`, `till()` transforma em `Soil`. Mas se já for `Soil` e você chamar `till()` de novo na próxima volta do `while True:`, ele *desfaz o arado* e volta o chão para `Grassland`!
]

*Como evitar o erro (escolha uma estratégia):*
- *Opção 1 (`clear()` + preparo único):* Chame `clear()` na 1ª linha do programa (reseta o mapa para grama e volta o drone para `(0, 0)`) e faça uma varredura inicial *antes* do `while True:` para arar apenas as colunas de cenoura uma única vez.
- *Opção 2 (Sensor de solo):* Dentro do loop, pergunte ao sensor antes de arar: `if get_ground_type() != Grounds.Soil: till()`. Assim o drone só ara se o chão ainda não estiver preparado.

```python
clear()  # Reseta a fazenda na linha 1 do programa

# Exemplo da Opção 2 (sensor de solo) + divisão do 4x4 com if / elif / else:
if get_pos_x() == 0:
    # Coluna 0: apenas colhe a Grama natural (gera Feno grátis)
elif get_pos_x() == 1:
    plant(Entities.Bush)  # Coluna 1: gera Madeira grátis
else:
    if get_ground_type() != Grounds.Soil:
        till()
    plant(Entities.Carrot)  # Colunas 2 e 3: consome Feno + Madeira
```

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 16pt,
  align: (left + horizon, center + horizon),
  [
    *Sua Missão na Conquista 03:*
    1. Comece com `clear()` no topo do código para partir sempre de um terreno limpo em `(0, 0)`.
    2. Percorra todo o grid $4 times 4$ com dois laços `for` aninhados (`move(North)` dentro da coluna e `move(East)` ao final dela).
    3. Use `if / elif / else` com `get_pos_x()` para manter Grama (col 0), Arbusto (col 1) e Cenoura em solo arado (cols 2 e 3) sem desarar o solo.
    4. Lembre-se de checar `if can_harvest(): harvest()` antes de replantar em cada casa.
  ],
  esquema-tabuleiro(
    titulo: "Meta 4×4 Sustentável",
    objetivo: "Feno + Madeira -> Cenoura",
  )[
    #set par(justify: false)
    #grid(
      columns: (42pt, 42pt, 42pt, 42pt),
      rows: (23pt, 23pt, 23pt, 23pt),
      gutter: 2.5pt,
      ..for y in (3, 2, 1, 0) {
        for x in (0, 1, 2, 3) {
          let bg = if x == 0 { rgb("#dcf3e5") } else if x == 1 { rgb("#95d5b2") } else { rgb("#ebd8c8") }
          let st = if x < 2 { primary-green } else { rgb("#b54821") }
          let fg = if x < 2 { dark-green } else { rgb("#5c220e") }
          let label = if x == 0 { "Grass" } else if x == 1 { "Bush" } else { "Carrot" }
          (box(
            width: 100%, height: 100%, fill: bg, stroke: 1pt + st, radius: 3pt,
            align(center + horizon)[
              #text(font: "IBM Plex Mono", size: 6.8pt, weight: "bold", fill: fg)[#label]
            ]
          ),)
        }
      }
    )
  ]
)

#espaco-adesivo(
  titulo-conquista: "Selo: Arador de Canteiros & Grid!",
  instrucao: "Valide o solo arado estável e a colheita tripla com o monitor e cole aqui seu selo.",
  crop-img: "images/game_assets/carrots.png",
  codigo-destaque: "till()",
  cor-destaque: rgb("#b35a1f")
)

#pagebreak()

// =====================================================================
//  SEÇÃO 5: FASE 4 — A ÁRVORE (TREE), O XADREZ (% 2) E A IRRIGAÇÃO (WATER)
// =====================================================================

= Fase 4: A Árvore (`Tree`), o Xadrez (`% 2`) e a Irrigação (`Water`)

#conquista-header(
  numero: "04",
  titulo: "Silvicultura em Xadrez (% 2), Irrigação e Funções (def)",
  subtitulo: "Evite a penalidade de vizinhança das árvores, acelere com água e organize o código com def.",
  planta: "Entities.Tree + Carrot + Water",
  recompensa: "Entities.Tree  •  % 2  •  get_water() < 0.5  •  use_item(Items.Water)  •  def funcao():",
  dificuldade: 4,
)

#arvore-skills(
  titulo: "O que comprar na Árvore de Tecnologias (Fase 4)",
  (
    [*`Trees` (abaixo de `Carrots`):* Libera `Entities.Tree`, que rende *5x mais madeira* que o arbusto.],
    [*`Watering` (ao lado de `Trees`):* Gera tanques `Items.Water` e libera `use_item(Items.Water)` e `get_water()`.],
    [*`Variables` e `Functions`:* Permitem guardar valores em variáveis e criar funções com `def`.]
  )
)

== Xadrez com `% 2`, Água e Funções `def`

#importante(title: "Penalidade de Vizinhança")[
  Árvores plantadas lado a lado (Norte, Sul, Leste ou Oeste) dobram o tempo de crescimento para cada vizinha — uma árvore cercada por 4 outras demora $2^4 = 16$ vezes mais! Para crescer na velocidade máxima, intercale *Árvores* e *Cenouras* em *padrão xadrez*.
]

- *Matemática do xadrez (`% 2`):* O operador `%` calcula o resto da divisão inteira (número par `% 2 == 0`; ímpar `% 2 == 1`). Somando coluna e linha em `(get_pos_x() + get_pos_y()) % 2 == 0`:
  - Casa `(0, 0)`: $0 + 0 = 0$ (par $->$ `Entities.Tree`)
  - Casa `(0, 1)`: $0 + 1 = 1$ (ímpar $->$ `Entities.Carrot`)
  - Casa `(1, 1)`: $1 + 1 = 2$ (par $->$ `Entities.Tree`)
  Como tanto `Tree` quanto `Carrot` crescem em `Grounds.Soil`, você pode arar o tabuleiro inteiro sem precisar trocar de solo.
- *Irrigação inteligente (`get_water()`):* O sensor retorna a umidade de `0.0` (seco) a `1.0` (encharcado, até 5x mais rápido). Como a água evapora e os tanques `Items.Water` são limitados, só use `use_item(Items.Water)` quando `get_water() < 0.5` — você pode inclusive regar apenas nas casas de árvore para economizar ainda mais.
- *Funções (`def`):* Empacotar a lógica da casa em uma função definida no topo do código deixa os laços `for` do loop principal curtos e fáceis de ler.

```python
def cuidar_do_bloco():
    if can_harvest():
        harvest()
    if get_ground_type() != Grounds.Soil:
        till()
    # Use (get_pos_x() + get_pos_y()) % 2 == 0 para plantar Tree ou Carrot
    if get_water() < 0.5:
        use_item(Items.Water)

# No loop principal (while True: -> for x -> for y), basta chamar:
cuidar_do_bloco()
```

#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 16pt,
  align: (left + horizon, center + horizon),
  [
    *Sua Missão na Conquista 04:*
    1. Crie uma função `def` no início do programa (após `clear()`) com a lógica de colheita, arado, plantio em xadrez e rega.
    2. Use `(get_pos_x() + get_pos_y()) % 2 == 0` para alternar `Tree` e `Carrot` sem nenhuma árvore encostada na outra.
    3. Regue com `use_item(Items.Water)` apenas quando `get_water() < 0.5`.
    4. Chame sua função dentro da varredura `for` do grid $4 times 4$.
  ],
  esquema-tabuleiro(
    titulo: "Xadrez 4×4 + Água",
    objetivo: "Par = Tree | Ímpar = Carrot",
  )[
    #set par(justify: false)
    #grid(
      columns: (42pt, 42pt, 42pt, 42pt),
      rows: (23pt, 23pt, 23pt, 23pt),
      gutter: 2.5pt,
      ..for y in (3, 2, 1, 0) {
        for x in (0, 1, 2, 3) {
          let is-tree = calc.rem(x + y, 2) == 0
          (box(
            width: 100%, height: 100%,
            fill: if is-tree { rgb("#1f7d50") } else { rgb("#fde8d7") },
            stroke: 1pt + if is-tree { rgb("#0284c7") } else { rgb("#d96b27") },
            radius: 3pt,
            align(center + horizon)[
              #text(font: "IBM Plex Mono", size: 6.8pt, weight: "bold", fill: if is-tree { white } else { rgb("#7c2d12") })[
                #if is-tree [Tree] else [Carrot]
              ]
            ]
          ),)
        }
      }
    )
  ]
)

#espaco-adesivo(
  titulo-conquista: "Selo: Estrategista do Xadrez Florestal & Água!",
  instrucao: "Valide o xadrez sem vizinhança e a rega inteligente com o monitor para colar seu selo.",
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
  titulo: "A Mega-Abóbora (N×N) e a Substituição das Dead_Pumpkin",
  subtitulo: "Substitua abóboras mortas com while not can_harvest(): até fundir todo o quadrado N×N.",
  planta: "Entities.Pumpkin",
  recompensa: "Entities.Pumpkin  •  Entities.Dead_Pumpkin  •  while not can_harvest():",
  dificuldade: 5,
)

#arvore-skills(
  titulo: "O que comprar na Árvore de Tecnologias (Fase 5)",
  (
    [*`Pumpkins` (abaixo de `Trees`):* Libera `Entities.Pumpkin` e `Entities.Dead_Pumpkin`.],
    [*`Expand`, `Speed` e `Watering`:* Amplie o mapa (ex.: $5 times 5$ ou $6 times 6$) e melhore velocidade e água para acelerar o desafio final.]
  )
)

== As Regras da Abóbora

1. *Fusão $N times N$:* Abóboras exigem `Grounds.Soil` e consomem Cenouras (`Items.Carrot`) ao plantar. Uma abóbora isolada rende apenas 1 unidade, mas quando *todas* as casas de um quadrado $N times N$ ficam vivas e maduras ao mesmo tempo, elas se fundem em uma *Mega-Abóbora*:
   - Até $5 times 5$, o rendimento é $n^3$ (um $3 times 3$ rende $27$ em vez de $9$; um $5 times 5$ rende $125$).
   - A partir de $6 times 6$, o rendimento é $6n^2$ (um $6 times 6$ entrega $216$ abóboras em um único `harvest()`).
2. *Abóbora Morta (`Dead_Pumpkin`):* 20% das abóboras apodrecem ao terminar de crescer. Uma `Dead_Pumpkin` retorna `can_harvest() == False` e abre um buraco que impede a fusão do quadrado.

#cuidado(title: "Não colha durante a passada!")[
  Se você usar `if can_harvest(): harvest()` em cada casa, a primeira abóbora madura será colhida isoladamente e o quadrado nunca ficará completo para fundir.
]

== Solução em 3 Etapas + `while not can_harvest():`

A palavra `not` inverte o valor lógico (`not False` vira `True`). Como tanto uma abóbora ainda crescendo quanto uma `Dead_Pumpkin` retornam `can_harvest() == False`, o laço `while not can_harvest():` faz o drone *ficar parado na casa* replantando e regando até que ela fique viva e madura (`True`).

Chamar `plant(Entities.Pumpkin)` sobre uma `Dead_Pumpkin` a substitui na hora — e, se a abóbora já estiver viva crescendo, o comando não a destrói nem gasta semente extra.

```python
# Na 2ª passada, o drone só avança para a próxima casa quando a atual estiver viva e madura:
while not can_harvest():
    plant(Entities.Pumpkin)
    if get_water() < 0.5:
        use_item(Items.Water)

# Dica: organize a Etapa 1 (semear_tudo) e a Etapa 2 (inspecionar) em funções com def!
```

*Sua Missão Final na Conquista 05 (3 Etapas dentro do `while True:`):*
1. *Etapa 1 — Semear tudo:* Percorra todas as colunas e linhas do grid garantindo `Grounds.Soil` e plantando `Entities.Pumpkin` em todas as casas (*sem chamar `harvest()`*).
2. *Etapa 2 — Inspecionar e replantar:* Percorra o grid inteiro novamente executando o bloco `while not can_harvest():` em cada casa. Quando o drone terminar esta 2ª passada, 100% das casas estarão vivas e maduras e a Mega-Abóbora terá se fundido.
3. *Etapa 3 — Colheita única:* Logo após o término da 2ª passada (fora dos laços `for`), execute um único `harvest()` para colher a Mega-Abóbora inteira de uma vez e reiniciar o ciclo!

#espaco-adesivo(
  titulo-conquista: "Selo: Criador de Mega-Abóboras & Funções!",
  instrucao: "Valide a fusão completa N×N da Mega-Abóbora com o monitor para colar seu selo final.",
  crop-img: "images/game_assets/pumpkins.png",
  codigo-destaque: "def",
  cor-destaque: rgb("#e65100")
)

#pagebreak()

// =====================================================================
//  SEÇÃO 7: FOLHA DE CONSULTA RÁPIDA DO PILOTO (CHEAT SHEET)
// =====================================================================

= Folha de Consulta Rápida (Cheat Sheet)

#set text(size: 8.5pt)
#set table(inset: (x: 5.5pt, y: 4.6pt))
#show figure: set block(above: 0.9em, below: 1.1em)
#show figure.caption: set text(size: 8.5pt)

#figure(
  caption: [Comandos de Ação e Sensores do Drone.],
  table(
    columns: (1.35fr, 0.95fr, 2.7fr),
    align: (left + horizon, left + horizon, left + horizon),
    [Comando / Função], [Tipo / Retorno], [O que faz],
    [`harvest()`], [Ação], [Colhe a planta madura sob o drone.],
    [`move(direcao)`], [Ação], [Move 1 casa: `North`, `South`, `East` ou `West`.],
    [`plant(entidade)`], [Ação], [Planta uma semente de `Entities.` na casa atual.],
    [`till()`], [Ação], [Alterna o solo entre `Grassland` (grama) e `Soil` (arado).],
    [`use_item(Items.Water)`], [Ação], [Aplica água no solo atual (acelera crescimento em até 5x).],
    [`clear()`], [Ação], [Reseta a fazenda para grama e volta o drone para `(0, 0)`.],
    [`change_hat(chapeu)`], [Cosmético], [Coloca um chapéu de `Hats.` no drone.],
    [`do_a_flip()`], [Cosmético], [Faz o drone dar uma cambalhota no ar.],
    [`can_harvest()`], [`True` / `False`], [Retorna `True` se a planta está viva e madura (`False` em `Dead_Pumpkin`).],
    [`get_pos_x()`, `get_pos_y()`], [Inteiro], [Coluna (`x`) e linha (`y`) atuais (de `0` até `get_world_size() - 1`).],
    [`get_world_size()`], [Inteiro], [Tamanho do lado do tabuleiro atual.],
    [`get_ground_type()`], [`Grounds.`], [Retorna `Grounds.Grassland` ou `Grounds.Soil`.],
    [`get_water()`], [`0.0` a `1.0`], [Nível de umidade do solo atual.],
    [`num_items(item)`], [Inteiro], [Quantidade do `Items.` disponível no estoque.]
  )
)

#figure(
  caption: [Resumo das 5 Culturas (`Entities.`).],
  table(
    columns: (auto, 0.95fr, 1.25fr, 1.1fr, 1.05fr, 1.9fr),
    align: (center + horizon, left + horizon, left + horizon, left + horizon, left + horizon, left + horizon),
    [Ícone], [`Entities.`], [Gera], [Solo], [Custo], [Regra Principal],
    image("images/game_assets/hay.png", width: 12pt, height: 12pt, fit: "contain"), [`Grass`], [`Items.Hay`], [`Grassland`], [Grátis], [Nasce sozinha sem `plant()`.],
    image("images/game_assets/wood.png", width: 12pt, height: 12pt, fit: "contain"), [`Bush`], [`Items.Wood`], [`Grassland`/`Soil`], [Grátis], [Exige `plant(Entities.Bush)` após colher.],
    image("images/game_assets/carrots.png", width: 12pt, height: 12pt, fit: "contain"), [`Carrot`], [`Items.Carrot`], [`Grounds.Soil`], [`Hay` + `Wood`], [Exige solo arado com `till()`.],
    image("images/game_assets/trees.png", width: 12pt, height: 12pt, fit: "contain"), [`Tree`], [`Items.Wood` (5x)], [`Grassland`/`Soil`], [Grátis], [Penalidade se vizinha: usar xadrez (`% 2`) e água.],
    image("images/game_assets/pumpkins.png", width: 12pt, height: 12pt, fit: "contain"), [`Pumpkin`], [`Items.Pumpkin`], [`Grounds.Soil`], [`Items.Carrot`], [Fusão $N times N$ ($n^3$ ou $6n^2$); 20% viram `Dead_Pumpkin`.]
  )
)

#figure(
  caption: [Estruturas de Controle e Operadores.],
  table(
    columns: (1.45fr, 2.55fr),
    align: (left + horizon, left + horizon),
    [Estrutura / Operador], [Uso Prático],
    [`while True:`], [Repete o bloco indentado infinitamente.],
    [`while not can_harvest():`], [Repete enquanto a planta não estiver pronta (replantar `Dead_Pumpkin`).],
    [`for i in range(n):`], [Repete exatamente `n` vezes (use com `get_world_size()`).],
    [`if / elif / else:`], [Executa blocos diferentes conforme a condição.],
    [`def nome():`], [Cria uma função reutilizável.],
    [`(x + y) % 2 == 0`], [Identifica casas pares no padrão xadrez das árvores.],
    [`get_water() < 0.5`], [Verifica se o solo precisa de água.],
    [`==` e `!=`], [Comparam igualdade (`==`) e diferença (`!=`).]
  )
)
