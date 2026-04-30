---
title: "ADR-005 — Pull Request como fluxo padrão (não commit direto em main)"
type: adr
tldr: "Todo trabalho a partir de 2026-04-30 segue fluxo de feature branch + Pull Request contra main, mesmo em projeto solo. Razão: revisão explícita antes de merge protege qualidade e cria trilha de discussão por unidade de mudança. Aceito custo extra de overhead em troca de rastreabilidade."
audience: humano+agente-ia
status: aceito
updated: 2026-04-30
data_decisao: 2026-04-30
autor: jailtoncarlos
tags: [git, workflow, pr, governanca]
supersedes: null
superseded_by: null
---

# ADR-005 — Pull Request como fluxo padrão (não commit direto em main)

> **Status**: aceito · **Data**: 2026-04-30 · **Autor**: jailtoncarlos
> **Supersedes**: — · **Superseded by**: —

## Contexto

Até este ADR, o repositório teve apenas 1 commit (`da031c6 feat: estrutura inicial`) feito direto em `main`. Sessões com agente IA (Claude Code) começaram a gerar mudanças de docs, refactors e novas estruturas — todas em `main` por default.

Mesmo sendo projeto solo (autoria principal: jailtoncarlos), o usuário identificou que misturar trabalho de IA + trabalho próprio direto em `main` cria três problemas:

1. **Sem ponto de revisão** — mudanças geradas por IA mergeam sem inspeção dedicada (diff rápido em terminal não substitui revisão estruturada).
2. **Trilha de discussão se perde** — conversa que motivou cada mudança fica na sessão de Claude (efêmera), não no histórico do repo.
3. **Risco em projeto público acadêmico** — qualquer regressão em docs ou no atlas é visível imediatamente. Sem PR, não há gate.

Decisão tomada em conversa de 2026-04-30: *"vamos criar PR ao invés de commit direto para branch."*

## Decisão

**Adotar fluxo de Pull Request como padrão obrigatório** para todo trabalho a partir desta data:

1. Toda mudança nasce em feature branch (`tipo/escopo-curto`, ex: `docs/base-decisoes`, `feat/teia-filtros`, `fix/index-base-url`).
2. Branches são abertas a partir de `main` atualizada.
3. PR é aberto contra `main` via `gh pr create`.
4. **Merge só após revisão humana explícita** — mesmo que o autor seja o próprio mantenedor.
5. **Exceção única**: hotfix crítico em produção (atlas quebrado, vulnerabilidade ativa) pode mergeado direto, mas sempre seguido de PR retroativo documentando o que foi feito.

Convenções de branch:

| Prefixo | Uso |
|---|---|
| `feat/` | Nova funcionalidade ou visualização |
| `fix/` | Correção de bug |
| `docs/` | Mudanças apenas em docs |
| `refactor/` | Reorganização sem mudança funcional |
| `chore/` | Build, deps, config |
| `content/` | Mudanças de conteúdo educacional (textos, dados de visualização) |

## Rationale

1. **Revisão explícita > diff rápido em terminal** — PR força olhar bloco por bloco, com contexto. Diff em `git diff` na pressa raramente pega problemas conceituais (ex: erro factual em texto sobre SUS, link interno sem `BASE_URL`).
2. **Trilha de discussão em PR description** — o "por que" da mudança fica no PR, indexável, vinculado aos commits. Fica mais fácil voltar 6 meses depois e entender o raciocínio.
3. **Co-Authored-By: Claude funciona bem em commits dentro de PRs** — autoria transparente (princípio Forje §2.7) ganha contexto adicional do PR onde o trabalho foi discutido.
4. **Workflow de contribuição da comunidade fica natural** — `CONTRIBUTING.md` já documenta fluxo via fork + PR; mantenedor seguir o mesmo fluxo é coerente.
5. **GitHub Pages só faz deploy a partir de `main`** — mantém `main` sempre deployable; trabalho em curso fica isolado em branches.

## Alternativas rejeitadas

- **Manter commit direto em `main` e adotar PR só pra contribuições externas**: rejeitado. Cria dois fluxos (eu uso A, você usa B), aumenta superfície para erros do mantenedor passarem direto.
- **Branch `develop` intermediária + PR para develop, merge agrupado para main**: rejeitado. Overhead alto demais para projeto solo. GitHub Flow simples (branch curta → PR → merge) é o padrão da indústria atual e suficiente aqui.
- **PR opcional, só para mudanças "grandes"**: rejeitado. Critério subjetivo vira "nunca" na prática. Regra clara é a única que se sustenta.

## Consequências

**Prós**:

- Toda mudança ganha gate de revisão antes de afetar `main`/produção
- Histórico do repo mostra unidades de trabalho coesas (não commits aleatórios)
- Trabalho de IA ganha "ponto de pausa" obrigatório onde humano pode interromper
- Alinha mantenedor + colaboradores externos no mesmo fluxo
- Permite ativar GitHub Actions de validação por PR no futuro (lint, typecheck, link check) sem quebrar nada

**Contras** (com mitigação):

- **Overhead por mudança pequena** (typo, fix de 1 linha): cada um vira PR. *Mitigação*: PRs pequenos são merged rápidos; overhead real é ~30s; aceito como custo do método.
- **Branches acumulando se não forem deletadas após merge**: *Mitigação*: usar `--delete-branch` no merge (`gh pr merge --squash --delete-branch`) ou habilitar auto-delete no GitHub Settings.
- **Pre-deploy review humano vira gargalo se mantenedor estiver indisponível**: aceito — projeto não tem SLA de produção, atrasar PR não causa dano material.

## Triggers de revisão

- Quando o projeto adicionar 2+ mantenedores ativos (modelo solo deixa de fazer sentido isolado).
- Quando volume de PRs mensais passar de ~10/mês (vale automatizar mais).
- Quando aparecer ferramenta IA confiável de "auto-review estrutural" que torne PR menos necessário (improvável a curto prazo).

**Checkpoint default**: 2026-10-30 (6 meses).

## Referências

- Conversa de 2026-04-30 (decisão original)
- `CONTRIBUTING.md` — já documenta fluxo via fork + PR para contribuidores externos
- ADR-007 — Adoção parcial dos protocolos do Forje (este ADR é uma das adoções)
- GitHub Flow: <https://docs.github.com/en/get-started/using-github/github-flow>
