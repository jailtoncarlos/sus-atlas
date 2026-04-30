---
title: "Decisões arquiteturais — índice"
type: readme
tldr: "Catálogo de ADRs (Architecture Decision Records) conversacionais do SUS Atlas. Toda decisão não-trivial vira ADR com Contexto / Decisão / Rationale / Alternativas rejeitadas / Consequências. ADR-007 é o inventário vivo de protocolos adotados e deferidos — leia primeiro."
audience: humano+agente-ia
updated: 2026-04-30
tags: [adr, decisoes, governanca]
---

# Decisões arquiteturais — índice

Este diretório guarda ADRs (Architecture Decision Records) **conversacionais** do SUS Atlas. O formato é inspirado nos princípios AI-Native do projeto Forje (`/home/jailton/workspace/forje/docs/ai-native.md §2.6`), adaptado ao escopo menor desta plataforma.

## Por que ADRs conversacionais

Decisão não-trivial sem ADR é **conhecimento que evapora**. Próxima sessão de Claude (ou próximo contribuidor humano) tem que re-derivar o raciocínio do zero, e frequentemente erra. ADR conversacional registra **não só o que foi decidido, mas por que NÃO foi diferente** — alternativas rejeitadas com razão prática.

## Catálogo

### Ativos

- [ADR-005 — PR como fluxo padrão (não commit direto em main)](adr-005-pr-workflow.md)
- [ADR-007 — Adoção parcial dos protocolos do Forje](adr-007-protocolos-forje.md) ← **inventário vivo de adoções + deferrals com triggers**

### Pendentes (decisões já tomadas implicitamente, falta formalizar)

| ID | Título | Origem |
|---|---|---|
| ADR-001 | Stack: Astro + Cytoscape via CDN + GitHub Pages | commit inicial `da031c6` |
| ADR-002 | Plataforma viva sobre o SUS (3 frentes: atlas / cidadão / RAG futuro) | conversa 2026-04-30 |
| ADR-003 | `docs/disciplinas/` é fonte compilada; `docs/pesquisa/` é síntese | conversa 2026-04-30 |
| ADR-004 | Modal Variante D no atlas (clique = painel · duplo = modal · Cmd+clique = página) | conversa anterior (compartilhada) |
| ADR-006 | RENASES como piso normativo, não teto (camadas vivas) | pesquisa web 2026-04-30 |

Cada um vira arquivo `.md` em sessão futura. Status atual: tarefa pendente, ver TaskList.

## Convenções

1. **ID sequencial** com prefixo numérico (ADR-NNN).
2. **Status declarado** no frontmatter: `proposto | aceito | superseded | descontinuado`.
3. **`superseded` em vez de delete** — preserva trilha de decisão. Banner "DESCONTINUADO" no topo apontando para ADR substituta.
4. **Toda decisão de "deferir" alguma coisa** vai pra `ADR-007 §Deferido` com **trigger objetivo** de reativação. Não há deferral silencioso.
5. **Template canônico** em [`_template-adr.md`](_template-adr.md). Novo ADR copia o template e preenche.
6. **Antes de criar novo `.md` em qualquer parte do projeto**, conferir [`_classes-de-doc.md`](_classes-de-doc.md) — catálogo das classes válidas. Nova classe entra via PR explícito; nunca silenciosamente.

## Documentos meta deste diretório

- [`_template-adr.md`](_template-adr.md) — template canônico de ADR conversacional
- [`_classes-de-doc.md`](_classes-de-doc.md) — catálogo de classes de doc do projeto (vira seed dos JSON Schemas quando D1 do ADR-007 disparar)
