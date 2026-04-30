---
title: "Gestão do Financiamento na Saúde — disciplina compilada"
type: readme
disciplina: "Gestão do Financiamento na Saúde"
disciplina_slug: gestao-financiamento-saude
professor: "Carolina Vasconcelos de Almeida Neves"
instituicao: "UNINASSAU Digital — Pós-MBA em Gestão Hospitalar e Saúde Pública"
audience: humano+agente-ia
tldr: "Disciplina foco em financiamento do SUS — vinculação constitucional, blocos de financiamento, fluxo do dinheiro, SIOPS. Primeira disciplina compilada do projeto. Materiais: 3 aulas + ebook + RENASES + RENAME (estes 2 são fontes primárias normativas, não da aula)."
status: em-compilacao
updated: 2026-04-30
total_aulas: 3
aulas_compiladas: 0
tags: [disciplina, financiamento, sus]
---

# Gestão do Financiamento na Saúde — disciplina compilada

> **Professor**: Carolina Vasconcelos de Almeida Neves
> **Instituição**: UNINASSAU Digital — Pós-MBA em Gestão Hospitalar e Saúde Pública
> **Estado**: 📝 em compilação (Aula 1 inicial)

## Por que esta disciplina vem primeiro

1. **Financiamento é categoria temática inteira do atlas** (`💰 Financiamento` no `src/pages/index.astro`) e ainda está toda em status `planejado`. Compilar Carolina alimenta diretamente essa categoria.
2. **Materiais já citados em `docs/fontes.md`** — Carolina é uma das duas únicas referências didáticas explícitas do projeto.
3. **Conecta com pesquisa RENASES x camadas vivas** (ADR-006 pendente) — financiamento é onde "o que o SUS oferta hoje vs o que está escrito" tem maior tensão prática (PCDTs, blocos, vinculação).

## Materiais disponíveis

Ficam em `Materiais de aulas/Gestão do Financiamento na Saúde/` (gitignored — privado).

| Arquivo | Tipo | Tamanho | Páginas | Uso na compilação |
|---|---|---|---|---|
| `Carolina Vasconcelos - Aulas 1, 2 e 3.pdf` | Slides + transcrição | 6.6 MB | (a confirmar) | Fonte primária para `aula-NN-*.md` |
| `Ebook da Disciplina - Gestão do financiamento na saúde.pdf` | Ebook estruturado | 1.1 MB | ~45 | Fonte complementar / referência cruzada |
| `RENASES (...).pdf` | Norma oficial MS — Portaria 841/2012 | 191 KB | 38 | Fonte primária normativa (já analisada na sessão de pesquisa) |
| `RENAME ... .pdf` | RENAME 2024 2ª ed. — Portaria GM/MS 6.324/2024 | 1.4 MB | 267 | Fonte primária normativa (referência para Aula 3 quando tratar AF) |
| `Avaliação - Gestão do Financiamento na Saúde.pdf` | Prova feita pelo aluno | 636 KB | — | NÃO compilar (fora de escopo público) |

## Plano de compilação

### Turno 1 (próxima sessão de Claude)

- [ ] Ler integralmente Aulas 1, 2 e 3 do PDF principal (paginação a confirmar)
- [ ] Compilar `aula-01-{titulo}.md` com fidelidade ao material
- [ ] Iniciar `conceitos-extraidos.md` com conceitos da Aula 1
- [ ] PAUSA para revisão humana antes do Turno 2

### Turno 2

- [ ] Compilar `aula-02-{titulo}.md`
- [ ] Compilar `aula-03-{titulo}.md`
- [ ] Cruzar com Ebook da Disciplina para complementos
- [ ] Cruzar com RENASES para referências normativas
- [ ] Finalizar `conceitos-extraidos.md`
- [ ] (Opcional) Emitir `conceitos.jsonl` derivado se ≥10 conceitos identificados

### Pós-compilação

- [ ] Atualizar `src/pages/index.astro` — categoria 💰 Financiamento ganha cards `wip`/`pronto` derivados dos conceitos
- [ ] Atualizar `docs/glossario.md` com termos novos identificados
- [ ] Atualizar `docs/fontes.md` se novas referências bibliográficas forem citadas

## Aulas (índice — preencher conforme compilação avança)

- [ ] Aula 01 — {{título a confirmar}}
- [ ] Aula 02 — {{título a confirmar}}
- [ ] Aula 03 — {{título a confirmar}}

## Conceitos extraídos

[`conceitos-extraidos.md`](conceitos-extraidos.md) (a criar no Turno 1)
