---
title: "ADR-003 — Separação rígida: docs/disciplinas/ é fonte; docs/pesquisa/ é síntese"
type: adr
tldr: "docs/disciplinas/ guarda compilação fiel das aulas da pós-MBA (matéria-prima); docs/pesquisa/ guarda síntese opinativa de perguntas (com claims verificados QA-002 lite). Pesquisa cita disciplina; disciplina raramente cita pesquisa. Misturar fonte com síntese compromete neutralidade educacional e quebra rastreabilidade. Diretórios separados, classes de doc separadas, propósitos separados."
audience: humano+agente-ia
status: aceito
updated: 2026-04-30
data_decisao: 2026-04-30
autor: jailtoncarlos+claude
tags: [estrutura-docs, disciplinas, pesquisa, rastreabilidade]
supersedes: null
superseded_by: null
---

# ADR-003 — Separação rígida: docs/disciplinas/ é fonte; docs/pesquisa/ é síntese

> **Status**: aceito · **Data**: 2026-04-30 · **Autor**: jailtoncarlos + Claude
> **Supersedes**: — · **Superseded by**: —

## Contexto

Sessão de 2026-04-30 começou a estruturar como compilar os materiais da pós-MBA em Gestão Hospitalar e Saúde Pública (UNINASSAU) para alimentar o atlas. Ao mesmo tempo, ficou claro que pesquisas profundas (paisagem competitiva, públicos-e-dores, estado vigente da RENASES, etc.) seriam necessárias e teriam natureza diferente.

Tentação inicial: jogar tudo num `docs/conhecimento/` ou similar.

Problema identificado: misturar **compilação fiel** (matéria-prima, ancorada no que professor X disse na aula Y) com **síntese opinativa** (resposta a "qual é a paisagem competitiva?", construída a partir de N fontes) é exatamente o erro que **compromete neutralidade educacional** e **quebra rastreabilidade**:

- Leitor de uma compilação esperaria fidelidade ao material da aula. Se o autor adicionou opinião sem marcação, fica ambíguo.
- Leitor de uma pesquisa esperaria síntese verificada. Se o autor mistura conclusão própria com transcrição, fica difícil saber o que é claim do autor vs. claim da fonte.
- Para uso por LLM/RAG, classes de doc misturadas degradam recuperação semântica (queries diferentes precisam recuperar tipos diferentes).

A inspeção dos protocolos do Forje (mesma sessão) reforçou: Forje separa `docs/decisoes-arquiteturais/` (raciocínio formal) de `docs/pesquisa/` (investigação) com intencionalidade.

## Decisão

Adotar **separação rígida** entre dois diretórios distintos com classes de doc distintas:

### `docs/disciplinas/` — fonte compilada

- **Conteúdo**: compilação parafraseada de aulas da pós, fiel ao material original.
- **Classe principal**: `aula-compilada` (uma por aula).
- **Classe complementar**: `conceitos-extraidos` (uma por disciplina, síntese para o atlas).
- **Estrutura**: `docs/disciplinas/{slug-disciplina}/aula-NN-*.md` + `conceitos-extraidos.md`.
- **Citação obrigatória**: autor + disciplina + aula + página em todo conceito derivado.
- **Trechos literais**: somente blockquotes curtos (uso justo educacional). Paráfrase é o padrão.
- **Frontmatter**: tem `source_pdfs`, `source_paginas`, `professor`, `instituicao`.

### `docs/pesquisa/` — síntese opinativa de perguntas

- **Conteúdo**: respostas verificadas a perguntas sobre o SUS, a paisagem, o estado normativo, etc.
- **Classe**: `pesquisa` (com QA-002 lite — claims tipados [A/B/C/D], cutoff, confidence, §"Claims rejeitados").
- **Estrutura**: `docs/pesquisa/NN-{slug-tema}.md`.
- **Fontes verificadas**: cada claim não-trivial tem WebFetch confirmando autor/versão/URL.
- **Pode citar disciplinas**: sim, como uma das fontes possíveis.
- **Disciplinas raramente citam pesquisas**: pesquisa é derivado, disciplina é fonte.

### Regras de cruzamento

- Pesquisa **PODE** citar `docs/disciplinas/X/aula-Y.md#secao-Z` como fonte.
- Pesquisa **NÃO PODE** ser citada **dentro** de uma compilação de aula (que tem que ser fiel ao que o professor disse, não à síntese posterior).
- `conceitos-extraidos.md` (classe `conceitos-extraidos`) é o **único** lugar onde compilação ganha camada opinativa — e está claramente marcado como "síntese para o atlas".

## Rationale

1. **Rastreabilidade educacional** — projeto público acadêmico exige cadeia de evidências verificável. Misturar fonte e síntese diluí essa cadeia.
2. **Neutralidade vs opinião explicitadas** — leitor sabe em que terreno está pisando. Aula compilada = fiel; pesquisa = opinião + fontes; conceitos-extraidos = ponte (síntese marcada).
3. **LLM/RAG mais eficiente** — classes diferentes permitem retrieval direcionado. "O que Carolina disse sobre vinculação?" → busca em `aula-compilada`. "Qual o estado vigente da RENASES?" → busca em `pesquisa`.
4. **Cadência diferente** — disciplinas atualizam quando há nova aula compilada (eventos discretos); pesquisas atualizam quando há nova fonte ou cutoff vence (cron de revisão). Diretórios separados refletem lifecycles diferentes.
5. **Convenção alinhada com Forje** — `docs/pesquisa/` no Forje tem mesmo papel; `docs/decisoes-arquiteturais/` é um terceiro tipo (formalização de decisão). Reusar nomenclatura facilita transferência de quem conhece um para o outro.

## Alternativas rejeitadas

- **Diretório único `docs/conhecimento/` com tudo**: rejeitado. Mistura tipos diferentes, complica recuperação por LLM, ambígua para leitor humano.
- **Subpastas dentro de cada disciplina** (`docs/disciplinas/X/aulas/`, `docs/disciplinas/X/pesquisas/`): rejeitado. Pesquisas podem ser cross-disciplina (ex: "Públicos e Dores" cobre várias); subpasta força um pertencimento que nem sempre existe.
- **`docs/conteudo/` com tags em vez de pastas**: rejeitado. Tags não substituem hierarquia para o caso de classes de doc com lifecycles e regras diferentes; aumenta cognição para colaborador novo.
- **Disciplinas como conteúdo privado (gitignored), só pesquisas públicas**: considerado e rejeitado. Compilações parafraseadas são trabalho original do mantenedor (não cópia); ficam públicas com citação ao material-fonte (fair use educacional). Material-fonte (PDFs originais) continua privado em `Materiais de aulas/` (gitignored).

## Consequências

**Prós**:

- Cadeia de evidências clara: atlas → conceito → aula compilada → PDF original (privado).
- Pesquisas podem ser conduzidas/atualizadas em ritmo próprio sem afetar compilações.
- Contribuidor humano sabe onde colocar trabalho novo (compilou aula → `disciplinas/`; respondeu pergunta → `pesquisa/`).
- LLM/RAG retrieval direcionado por classe.
- Banner "DESCONTINUADO" funciona naturalmente em ambos os tipos quando precisar.

**Contras** (com mitigação):

- **Possível duplicação de informação** entre uma aula compilada e uma pesquisa que cobre tema próximo. *Mitigação*: pesquisa cita aula em vez de duplicar trecho. Quando duplicação for inevitável, é sinal de que a aula compilada é forte demais e poderia virar pesquisa formal — caso a caso.
- **Colaborador externo pode confundir os dois** ao começar. *Mitigação*: README de cada diretório explica claramente o propósito + exemplos.
- **Conceitos transversais cross-disciplina** (mesmo conceito apareceu em 3 aulas) precisam de espaço próprio. *Mitigação*: `docs/disciplinas/.grafo/` planejado quando 2ª disciplina for compilada (ainda não criado — sem antecipar).

## Triggers de revisão

- Quando 5+ disciplinas estiverem compiladas → avaliar se a separação ainda escala bem (subpastas? namespace?).
- Quando 5+ pesquisas estiverem em `docs/pesquisa/` → avaliar necessidade de organização interna (numeração? tags? subpastas por tema?).
- Quando aparecer caso real de cruzamento que não cabe na regra (pesquisa que precisa virar compilação ou vice-versa) → reabrir.
- Quando contribuidor externo confundir os dois 2+ vezes → sinal de que doc/UX precisa melhorar.

**Checkpoint default**: 2026-10-30 (6 meses).

## Referências

- Conversa de 2026-04-30 (decisão original)
- `docs/disciplinas/README.md` — convenções concretas
- `docs/pesquisa/README.md` — convenções de QA-002 lite
- `docs/decisoes/_classes-de-doc.md` — define `aula-compilada`, `conceitos-extraidos`, `pesquisa` como classes distintas
- ADR-007 §A2 — adoção do QA-002 lite para pesquisas
- Forje `docs/pesquisa/` — referência de organização
