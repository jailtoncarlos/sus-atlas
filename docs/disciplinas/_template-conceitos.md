---
title: "{{Disciplina}} — Conceitos extraídos para o atlas"
type: conceitos-extraidos
disciplina: "{{Nome completo da disciplina}}"
disciplina_slug: "{{slug-da-disciplina}}"
audience: humano+agente-ia
tldr: "Síntese opinativa dos conceitos da disciplina {{nome}} que viram (ou podem virar) elementos do SUS Atlas. Cada conceito traz definição, fonte rastreável (autor + aula + página) e proposta de visualização."
status: rascunho
updated: AAAA-MM-DD
total_conceitos: 0
conceitos_no_atlas: 0
tags: [conceitos, sintese, {{slug-da-disciplina}}]
---

# {{Disciplina}} — Conceitos extraídos para o atlas

> **Disciplina**: {{nome completo}} · **Professor**: {{nome}}
> **Compilado por**: {{nome ou Claude+autor}} · **Atualizado**: AAAA-MM-DD
> **Status do mapeamento**: {{N de M conceitos identificados; X já no atlas}}

## Como ler este documento

Cada conceito tem:

- **ID** — slug único usado em `<!-- conceito: id -->` nos arquivos de aula e em `src/data/conceitos/{id}.json` quando virar dado do atlas.
- **Definição operacional** — 1-3 frases que captam o conceito de forma utilizável (não acadêmica abstrata).
- **Fonte primária** — autor + aula + página específica.
- **Fonte normativa** (quando aplicável) — lei/portaria/decreto que sustenta.
- **Estado no atlas** — `não-mapeado | proposto | implementado | obsoleto`.
- **Proposta visual** — tipo de visualização que melhor representa.

## Mapa de conceitos

### Conceito 1 — {{nome humano-legível}}

- **ID**: `id-conceito-1`
- **Definição**: {{1-3 frases}}
- **Fonte primária**: {{Autor}}, "{{Disciplina}}", Aula {{N}}, p. {{M}}.
- **Fonte normativa**: {{Lei/Decreto/Portaria, artigo}}.
- **Estado no atlas**: não-mapeado | proposto | implementado | obsoleto
- **Proposta visual**: grafo · timeline · sankey · fluxograma · treemap · mapa conceitual · pirâmide-vs-rede · diagrama estrutural · ficha técnica
- **Conexões**: lista de IDs de conceitos relacionados desta ou de outras disciplinas

### Conceito 2 — ...

...

## Conceitos transversais (cross-disciplina)

Conceitos cujo entendimento exige cruzar disciplinas. Marcar aqui para consolidação no grafo conceitual cross-disciplina (futuro `docs/disciplinas/.grafo/`).

| Conceito | Disciplinas envolvidas | Por que precisa cruzamento |
|---|---|---|
| ... | ... | ... |

## Estado de adoção no atlas

| Conceito | ID atlas (se existir) | Visualização | Status |
|---|---|---|---|
| Conceito X | `src/data/teia/nos.csv#X` | Teia | implementado |
| Conceito Y | — | — | proposto |

## Lacunas identificadas

Tópicos importantes da disciplina que **não viraram** conceitos extraídos (intencional ou por escopo). Documentar evita re-derivação futura.

- **{{tópico Z}}**: fora de escopo do atlas porque {{razão}}.
