---
title: "{{Disciplina}} — Aula NN: {{Título da aula}}"
type: aula-compilada
disciplina: "{{Nome completo da disciplina}}"
disciplina_slug: "{{slug-da-disciplina}}"
aula_numero: NN
aula_titulo: "{{Título da aula}}"
professor: "{{Nome completo do professor}}"
instituicao: "UNINASSAU Digital — Pós-MBA em Gestão Hospitalar e Saúde Pública"
source_pdfs:
  - "Materiais de aulas/{{Disciplina}}/{{nome-do-pdf}}.pdf"
source_paginas: "X-Y"
audience: humano+agente-ia
tldr: "{{1-2 frases descrevendo o que esta aula cobre e por que importa para o atlas. Máx 500 chars.}}"
conceitos_emitidos:
  - id-conceito-1
  - id-conceito-2
normativos_citados:
  - "Lei nº 8.080/1990"
  - "Decreto nº 7.508/2011"
status: rascunho
updated: AAAA-MM-DD
tags: [aula, compilacao, {{slug-da-disciplina}}]
---

# {{Disciplina}} — Aula NN: {{Título da aula}}

> **Professor**: {{nome}} · **Disciplina**: {{nome completo}}
> **Fonte PDF**: `Materiais de aulas/{{Disciplina}}/{{pdf}}.pdf` (pp. X-Y)
> **Compilado em**: AAAA-MM-DD por {{nome ou Claude+autor}}
> **Status**: rascunho · revisão pendente

## TL;DR

{{2-3 frases que resumem a aula. O que se aprende ao ler? Por que importa para o atlas?}}

## 1. {{Primeiro tópico da aula — usar título do slide ou seção do ebook}}

{{Compilação parafraseada do conteúdo. Manter fidelidade ao que o professor disse, mas com redação própria. Se um trecho específico precisa ser literal, use blockquote curto.}}

> Citação literal curta (Sobrenome, "Disciplina", Aula N, p.M).

<!-- conceito: id-do-conceito -->
**Conceito extraível**: {{nome do conceito que pode virar visualização ou nó da teia}}

### 1.1 {{Subtópico}}

...

## 2. {{Segundo tópico}}

...

## Glossário desta aula

- **Termo 1** — definição em 1 frase.
- **Termo 2** — definição em 1 frase.

Termos novos que ainda não estão em `docs/glossario.md` devem ser propostos via PR.

## Normativos referenciados

| Norma | Artigo/Tópico | Onde aparece nesta aula |
|---|---|---|
| Lei nº 8.080/1990 | Art. 7º (princípios) | §1, §2.3 |
| ... | ... | ... |

## Conexões com o atlas

Conceitos desta aula que podem virar (ou já viraram) visualizações:

- **{{conceito X}}** → potencial visualização tipo {{grafo/timeline/sankey/...}} em `src/pages/{{categoria}}/`
- **{{conceito Y}}** → reforça nó existente `{{id-do-no}}` em `src/data/teia/nos.csv`

## Notas críticas

(Opcional — questões factuais, atualizações normativas posteriores ao material, contradições com outras fontes.)

## Próxima aula

[Aula NN+1 — {{título}}](aula-NN+1-{{slug}}.md)
