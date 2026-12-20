# Portfólio de Propostas de Projetos Educacionais

**Autor:** Prof. Nícolas Chenquel Nogueira  
**Áreas de atuação:** Ciências da Natureza, Pensamento Computacional e Educação Tecnológica

Este repositório reúne propostas de projetos educacionais, sequências didáticas, cadernos de atividades, gabaritos docentes, materiais gráficos e fundamentações teórico-normativas (alinhadas à BNCC e ao Complemento de Computação) desenvolvidos para a Educação Básica.

Cada projeto é empacotado em uma subpasta própria e autocontida, permitindo versionamento independente de textos-fonte (Typst/Markdown), ativos visuais, scripts auxiliares e PDFs prontos para uso ou impressão.

---

## Catálogo de Projetos

| Projeto | Público-Alvo | Eixos / Áreas | Principais Entregáveis | Pasta |
| :--- | :--- | :--- | :--- | :--- |
| **Oficina Colaborativa de Programação com *The Farmer Was Replaced*** | Ensino Fundamental (Anos Finais) | Pensamento Computacional, Programação em Python, Ciências da Natureza (BNCC e CNE/CEB nº 1/2022) | Proposta Pedagógica (ABNT), Caderno de Conquistas do Aluno, Gabarito do Professor, Folha de Adesivos, Auditoria Bibliográfica | [`the-farmer-was-replaced/`](the-farmer-was-replaced/) |
| **Interclasse Multissetorial (Modelo Titular–Reserva)** | Ensino Fundamental (Anos Finais) | Ciências da Natureza, Educação Física, Língua Portuguesa, Matemática e Arte (BNCC) | Proposta Pedagógica (ABNT) | [`interclasse-multissetorial/`](interclasse-multissetorial/) |
| **Feira de Ciências Integrada (6º ao 9º Ano)** | Ensino Fundamental (Anos Finais — 6º ao 9º ano) | Ciências da Natureza (Química, Física, Biologia, Ciências da Terra), Matemática, Língua Portuguesa, Arte, Geografia e História (BNCC) | Proposta Pedagógica (ABNT, 12 pág.), Guia de Roteiros do Aluno folha a folha (25 pág., 24 experimentos) | [`feira-de-ciencias-integrada/`](feira-de-ciencias-integrada/) |

---

## Estrutura do Repositório

```text
.
├── README.md                          # Visão geral e índice do portfólio
├── .gitattributes                     # Normalização de fim de linha
├── .gitignore                         # Arquivos temporários ignorados
├── feira-de-ciencias-integrada/       # Projeto 3: Feira de ciências integrada (6º ao 9º ano)
│   ├── README.md                      # Documentação específica do projeto
│   ├── proposta_feira_ciencias_portfolio.typ / .pdf
│   └── guia_experimentos_aluno.typ / .pdf
├── interclasse-multissetorial/        # Projeto 2: Interclasse multissetorial (Titular–Reserva)
│   ├── README.md                      # Documentação específica do projeto
│   ├── proposta_interclasse_portfolio.typ
│   └── proposta_interclasse_portfolio.pdf
└── the-farmer-was-replaced/           # Projeto 1: Oficina de programação com drone agrícola
    ├── README.md                      # Documentação específica e guia de compilação do projeto
    ├── proposta_pedagogica_portfolio.pdf
    ├── guia_conquistas_aluno.pdf
    ├── gabarito_codigos_professor.pdf
    ├── folha_adesivos_conquistas.pdf
    ├── rastreamento_evidencias_bibliograficas.md
    ├── images/                        # Ilustrações, capturas, badges e artes 16-bit
    ├── fonts/                         # Fontes tipográficas locais para compilação
    └── scripts/                       # Scripts de geração de ativos
```

---

## Padrão para Novos Projetos

Conforme novos projetos forem desenvolvidos, recomenda-se adicioná-los como novas subpastas na raiz do repositório em formato `kebab-case` (por exemplo, `nome-do-novo-projeto/`), mantendo tudo o que pertence a cada iniciativa dentro da respectiva pasta:

```text
nome-do-novo-projeto/
├── README.md                  # Resumo, objetivos, público-alvo e instruções de uso
├── proposta_*.typ / .pdf      # Proposta pedagógica ou plano de ensino
├── material_aluno_*.typ / .pdf# Guia, roteiro ou caderno do estudante
├── gabarito_*.typ / .pdf      # Material de apoio e gabarito docente (quando aplicável)
├── images/                    # Figuras, diagramas e ativos visuais do projeto
├── fonts/                     # Fontes necessárias para reprodutibilidade
└── scripts/                   # Scripts de automação, gráficos ou simulações
```

Ao adicionar uma nova pasta:
1. Crie um `README.md` próprio dentro da pasta do novo projeto descrevendo o contexto, os objetivos pedagógicos e os arquivos gerados.
2. Mantenha os caminhos internos (`.typ`, scripts, imagens e `.bib`) relativos à pasta do projeto para que ele permaneça portátil e compilável de forma isolada.
3. Atualize a tabela **Catálogo de Projetos** neste `README.md` com o link para a nova subpasta.

---

## Compilação dos Documentos (Typst)

Os documentos diagramados deste portfólio são escritos em [Typst](https://typst.app/). Para recompilar qualquer arquivo `.typ` de um projeto, entre na subpasta correspondente e informe a pasta local de fontes quando aplicável:

```powershell
cd the-farmer-was-replaced
typst compile --font-path fonts proposta_pedagogica_portfolio.typ
```
