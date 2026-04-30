---
title: "Pesquisas profundas — índice"
type: readme
tldr: "Catálogo de pesquisas profundas do SUS Atlas sob padrão QA-002 lite (claims tipados A/B/C/D, cutoff, confidence, §Claims rejeitados obrigatória). Pesquisas alimentam decisões da plataforma e do conteúdo do atlas — separadas das compilações de disciplinas (matéria-prima) por design."
audience: humano+agente-ia
updated: 2026-04-30
tags: [pesquisa, indice, qa-002]
---

# Pesquisas profundas — índice

Pesquisas profundas do SUS Atlas. Padrão **QA-002 lite** (adaptado do projeto Forje — ver [ADR-007](../decisoes/adr-007-protocolos-forje.md), item A2).

## Distinção em relação a `docs/disciplinas/`

- **`docs/disciplinas/`** = compilação de **fontes** (matéria-prima dos materiais da pós, fiel ao material).
- **`docs/pesquisa/`** = **respostas a perguntas** sobre o SUS, a paisagem competitiva, o estado normativo etc. Síntese opinativa com fontes verificadas.

Pesquisas podem citar disciplinas; disciplinas raramente citam pesquisas (são fonte, não derivado).

## Convenções (QA-002 lite)

Toda pesquisa em `docs/pesquisa/` deve ter:

1. **Frontmatter QA-003+QA-002** com `cutoff`, `confidence` (0.0-1.0), `template_version`, `status`.
2. **TL;DR no topo** (≤500 chars).
3. **Claims classificados em 4 tipos**:
   - `[A]` academic — paper, teoria, resultado experimental
   - `[B]` tool/lib — biblioteca, ferramenta, framework
   - `[C]` market/service — produto, plataforma, dado de mercado
   - `[D]` best-practice — convenção, padrão, RFC
4. **Verificação por tipo**:
   - [A] — WebFetch arXiv/DOI confirma autor + ano + venue + claim
   - [B] — WebFetch repo confirma versão + licença + última release
   - [C] — fonte primária com data (página oficial / Crunchbase / TechCrunch)
   - [D] — ≥2 fontes convergentes independentes
5. **§ "Claims rejeitados" obrigatória** com ≥1 entrada — lista vazia = sinal de rigor insuficiente.
6. **Confidence < 0.7 não é entregue** — refazer.
7. **Banner DESCONTINUADO** em versões superadas.

Template canônico: a criar quando primeira pesquisa for produzida (deferred D3 do ADR-007 — só catalogar quando ≥3 prompt-mestres).

## Catálogo

### Ativas

(vazio — primeira pesquisa profunda formal ainda não foi conduzida sob este padrão)

### Pesquisas informais já realizadas (a formalizar)

| Tema | Sessão | Achado central | Status |
|---|---|---|---|
| RENASES tem versão mais recente que 2012? | 2026-04-30 | **Não** — 1ª versão 2012 segue vigente; atualizações são fragmentadas via CONITEC; descompasso normativo é em si um ângulo didático | a formalizar como `01-renases-status-vigente.md` |
| Existe paisagem competitiva no espaço SUS + visualização + RAG? | (a fazer) | — | planejada |

### Planejadas

| Slug previsto | Pergunta | Prioridade |
|---|---|---|
| `01-renases-status-vigente` | RENASES tem versão atualizada? Como o SUS preenche o gap? | Alta — formaliza pesquisa já feita |
| `02-paisagem-competitiva` | O que existe na intersecção SUS + visualização + acesso a normas? | Alta |
| `03-publicos-e-dores` | Cidadão / estudante / gestor / pesquisador / advogado: o que cada um precisa? | Alta |
| `04-corpus-normativo-mapa` | Onde vivem as normas SUS? Formato? Cadência? Quem agrega? | Alta — fundamenta frente RAG |
| `05-visualizacoes-existentes` | Tabnet, Painel APS, OpenDataSUS, dashboards FioCruz: o que cobrem? | Média |
| `06-rag-juridico-analogos` | Querido Diário, normas.gov.br, JusBrasil: lições para nosso RAG futuro | Baixa (frente RAG é deferida) |
| `07-ancoragem-academica` | Letramento sanitário, judicialização, governança de informação no SUS | Média |

## Pattern §13 — absorção rastreada

Adoção pendente — ver ADR-007 D5. Quando 2+ pesquisas tiverem informado decisões formais, adotamos a §13 do template Forje (mapping recomendação → ADR/issue).
