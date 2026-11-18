# Oficina Colaborativa de Programação com *The Farmer Was Replaced*

**Título completo:** *Educação para a Liberdade e Pensamento Computacional no Ensino Fundamental: Proposta de Oficina Colaborativa de Programação com o Jogo The Farmer Was Replaced*  
**Autor:** Prof. Nícolas Chenquel Nogueira (Docente de Ciências da Natureza e Pensamento Computacional)  
**Público-alvo:** Ensino Fundamental — Anos Finais

---

## Visão Geral

Esta subpasta concentra todos os documentos, ativos gráficos, referências primárias e scripts da proposta de oficina colaborativa de introdução à programação textual baseada na versão *mobile* (Android e iOS) do jogo *The Farmer Was Replaced*.

A sequência didática utiliza programação em pares (*Pair Programming*) e organiza o aprendizado em torno de seis culturas agrícolas interdependentes (**Grama, Arbusto, Cenoura, Árvore, Abóbora e Girassol**), conectando conceitos de programação em sintaxe inspirada em Python (`while`, `for`, `if/else`, `def`, aritmética modular `% 2`, variáveis, listas e funções de sensoriamento) a restrições ecológicas e agronômicas, em diálogo com Paulo Freire, Seymour Papert, Paulo Blikstein, José Armando Valente, Jeannette Wing, a BNCC e o Complemento à BNCC de Computação (Parecer CNE/CEB nº 2/2022 e Resolução CNE/CEB nº 1/2022).

---

## Arquivos e Entregáveis

### Documentos Principais (Typst e PDF)

- **[`proposta_pedagogica_portfolio.pdf`](proposta_pedagogica_portfolio.pdf)** ([`.typ`](proposta_pedagogica_portfolio.typ)): versão da proposta pedagógica em padrão ABNT voltada para apresentação em portfólio docente.
- **[`proposta_coordenacao_abnt.pdf`](proposta_coordenacao_abnt.pdf)** ([`.typ`](proposta_coordenacao_abnt.typ)): versão da proposta pedagógica em padrão ABNT endereçada à coordenação pedagógica escolar (CERT).
- **[`guia_conquistas_aluno_v2.pdf`](guia_conquistas_aluno_v2.pdf)** ([`.typ`](guia_conquistas_aluno_v2.typ)) e **[`guia_conquistas_aluno.pdf`](guia_conquistas_aluno.pdf)** ([`.typ`](guia_conquistas_aluno.typ)): Caderno de Conquistas e Desafios do Aluno, diagramado com tema visual próprio ([`custom-theme.typ`](custom-theme.typ)) e sem entrega de código pronto, estimulando a construção lógica em duplas.
- **[`gabarito_codigos_professor.pdf`](gabarito_codigos_professor.pdf)** ([`.typ`](gabarito_codigos_professor.typ)): Caderno Gabarito do Professor e Monitores com versões progressivas de código comentadas para cada desafio do jogo.
- **[`folha_adesivos_conquistas.pdf`](folha_adesivos_conquistas.pdf)** ([`.typ`](folha_adesivos_conquistas.typ)): folha A4 de adesivos colecionáveis de conquistas para culminância e engajamento da oficina.

### Fundamentação, Planejamento e Auditoria Bibliográfica

- [`rastreamento_evidencias_bibliograficas.md`](rastreamento_evidencias_bibliograficas.md) e [`rastreamento_evidencias_bibliograficas.json`](rastreamento_evidencias_bibliograficas.json): quadro completo de auditoria documental com trechos literais, páginas e articulação argumentativa das fontes primárias.
- [`references.bib`](references.bib): base bibliográfica utilizada nos documentos ABNT.
- [`referencias/`](referencias/): arquivos PDF das referências bibliográficas e normativas auditadas.
- [`plano_implementacao.md`](plano_implementacao.md) e [`implementation_plan.md`](implementation_plan.md): planos de desenvolvimento e arquitetura do material.

### Ativos Visuais, Fontes e Scripts

- [`images/`](images/): capturas de tela do jogo, badges da Steam, logo institucional, capa/contracapa e margens procedurais em pixel-art 16-bit (`images/margins/`).
- [`fonts/`](fonts/): famílias tipográficas utilizadas nos documentos e na renderização da arte (`IBM Plex Sans`, `IBM Plex Mono`, `Space Grotesk`, `Roboto`, `Font Awesome 6`).
- [`scripts/`](scripts/): scripts em R/JavaScript/HTML (`generate_assets.R`, `art_farmer.js`, `cover.html`, `margins.html`) para gerar as artes 16-bit e scripts em Python para extração de assets e badges.

---

## Como Recompilar os PDFs

Execute os comandos a partir desta pasta (`the-farmer-was-replaced/`):

```powershell
typst compile --font-path fonts proposta_pedagogica_portfolio.typ
typst compile --font-path fonts proposta_coordenacao_abnt.typ
typst compile --font-path fonts guia_conquistas_aluno_v2.typ
typst compile --font-path fonts gabarito_codigos_professor.typ
typst compile --font-path fonts folha_adesivos_conquistas.typ
```

Para regenerar a capa e as 30 margens em pixel-art 16-bit (requer R com os pacotes `chromote` e `jsonlite`):

```powershell
Rscript scripts/generate_assets.R
```
