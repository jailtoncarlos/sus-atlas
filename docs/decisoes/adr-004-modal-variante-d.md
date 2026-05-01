---
title: "ADR-004 — Modal Variante D no atlas (clique = painel · duplo = modal · Cmd+clique = página)"
type: adr
tldr: "Para detalhamento de nós/conceitos no atlas, adotar interação híbrida em 3 níveis de profundidade: clique simples abre painel lateral (resumo rápido, já existe na teia); duplo clique abre modal médio com ficha técnica rica; Cmd/Ctrl+clique (ou link no modal) abre página dedicada com URL própria. Cada gesto = uma intenção (espiar / aprofundar / estudar)."
audience: humano+agente-ia
status: aceito
updated: 2026-04-30
data_decisao: 2026-04-30
autor: jailtoncarlos+claude
tags: [atlas, ux, modal, cytoscape, interacao]
supersedes: null
superseded_by: null
---

# ADR-004 — Modal Variante D no atlas (clique = painel · duplo = modal · Cmd+clique = página)

> **Status**: aceito · **Data**: 2026-04-30 · **Autor**: jailtoncarlos + Claude
> **Supersedes**: — · **Superseded by**: —

## Contexto

A teia de cuidado (`src/pages/teia/index.astro`) já tem **painel lateral à direita** que mostra atributos do nó clicado: tipo, nível, dimensão, território, critério de acesso RENASES, descrição, procedimentos, conexões. Funciona bem para "espiar" rapidamente.

Conforme o conteúdo do atlas evoluir (compilações de disciplinas, conceitos extraídos, citações de fontes), surgiu a pergunta: como um usuário acessa **conteúdo profundo** sobre um nó específico — definição completa, citações dos materiais com referência (autor, disciplina, aula), mini-mapa mostrando posição na rede, links para outras visualizações relacionadas?

Sessão anterior (compartilhada pelo usuário em 2026-04-30) discutiu 4 variantes:

- **A — Modal pequeno** com resumo + link "ver mais"
- **B — Modal grande** ocupando ~70% da tela com ficha técnica completa
- **C — Página dedicada** com URL própria (`/teia/no/caps-iii`)
- **D — Híbrida** combinando os 3 gestos com intenções distintas

Decisão direta na conversa: *"Variante D — híbrida (clique = painel, duplo = modal, Cmd+clique = página)"*.

## Decisão

Adotar **Variante D híbrida** para detalhamento de nós/conceitos em qualquer visualização interativa do atlas (não só teia, mas jornadas, padrões, redes temáticas etc. quando vierem):

| Gesto | Camada | Intenção | Conteúdo |
|---|---|---|---|
| **Clique simples no nó** | Painel lateral à direita (já existe na teia) | Espiar | Resumo rápido: rótulo, tipo, dimensão, conexões, atributos diretos |
| **Duplo clique no nó** | Modal médio centralizado (~60-70% da viewport) | Aprofundar | Ficha técnica rica: definição completa, citações dos materiais (autor, disciplina, aula, página), mini-mapa de posição, links para visualizações relacionadas, botão "Abrir página dedicada" |
| **Cmd/Ctrl+clique** ou link "Página dedicada" no modal | Página completa com URL própria | Estudar | URL compartilhável (`/teia/no/<id>`), indexável por buscadores, sem limite de conteúdo, melhor acessibilidade |

Cada gesto tem semântica:

- **Espiar** = não tirar do contexto do grafo.
- **Aprofundar** = abrir camada extra mantendo grafo no fundo.
- **Estudar** = sair do grafo para conteúdo dedicado, com URL para compartilhar/citar.

## Rationale

1. **Cada gesto resolve uma intenção diferente** — usuário curioso só quer espiar; usuário pesquisando quer aprofundar; usuário citando precisa de URL. Variante única (só A, só B, ou só C) força sempre a mesma profundidade.
2. **Painel lateral já está em uso** — substrato existe; modal e página entram como camadas adicionais sem refatorar o que funciona.
3. **Página dedicada gera valor de SEO** — URLs como `/teia/no/caps-iii` indexam, viram resultado de busca de quem procura "CAPS III SUS". Atlas didático precisa disso para alcance.
4. **Modal mantém contexto** — usuário vendo o modal ainda enxerga onde o nó está no grafo (atrás), reduzindo desorientação ao voltar.
5. **Convenção comum (Cmd/Ctrl+clique = nova aba/página)** — usuários web já conhecem esse gesto; não precisa de tutorial.
6. **Camadas opcionais** — implementação pode ser incremental: painel já existe; modal pode entrar como segunda fase; página dedicada pode entrar como terceira fase, à medida que conteúdo amadurece.

## Alternativas rejeitadas

- **Variante A (só modal pequeno)**: rejeitado. Limita conteúdo; não dá conta de citações longas, mini-mapas, listas de procedimentos RENASES + referências bibliográficas. Vira frustração para usuário que quer aprofundar.
- **Variante B (só modal grande)**: rejeitado. Sempre abrir modal pesado quebra o fluxo "espiar rápido". Para o caso comum (curiosidade), é overkill.
- **Variante C (só página dedicada)**: rejeitado. Tira o usuário do grafo a cada clique; perde a sensação de exploração contínua que é diferencial de atlas visual.
- **Variante D mas sem painel lateral** (só modal + página): rejeitado. Painel lateral já entrega valor real e está bem implementado; remover seria regressão.
- **Tooltip on hover como camada zero**: considerado e rejeitado para now. Conflita com pan/zoom em mobile/tablet (sem hover real). Pode entrar depois como melhoria opcional para desktop, mas não é base.

## Consequências

**Prós**:

- 3 níveis de profundidade cobrem diferentes intenções de uso sem forçar escolha errada.
- URL compartilhável (`/teia/no/X`) gera SEO + facilita citação acadêmica do próprio atlas.
- Implementação incremental: cada camada pode entrar separadamente sem quebrar as anteriores.
- Padrão reusável em outras visualizações (jornadas, padrões, redes temáticas) — não é específico da teia.
- Acessibilidade: página dedicada permite navegação por teclado, screen reader, sem depender de eventos JS de modal.

**Contras** (com mitigação):

- **Modal e página dedicada exigem trabalho adicional** — não estão implementados hoje. *Mitigação*: faseamento — modal médio primeiro (alinhado a quando primeiro `aula-compilada.md` virar fonte de conteúdo de modal), página dedicada quando volume de conceitos justificar.
- **Cmd/Ctrl+clique pode não ser óbvio para usuário leigo** — foco do atlas é educacional, inclui não-técnicos. *Mitigação*: link explícito "Abrir página dedicada →" dentro do modal cobre quem não conhece o atalho.
- **Triplo path para cada nó aumenta superfície de teste** — 3 estados, 3 fontes de conteúdo. *Mitigação*: conteúdo vem de Astro Content Collections (gerado a partir de `docs/disciplinas/X/conceitos-extraidos.md` via ADR-003); single source of truth reduz divergência.
- **Mobile não tem Cmd/Ctrl** — usuário mobile só consegue 2 níveis (painel + modal via duplo-tap, se implementado). *Mitigação*: aceitável, página dedicada cobre o nível 3 via link interno no modal.

## Triggers de revisão

- Quando primeiro `aula-compilada.md` virar fonte de conteúdo de modal → reabrir para validar layout/estrutura do modal.
- Quando 10+ páginas dedicadas existirem → reavaliar se URL pattern (`/teia/no/<id>`) escala ou precisa namespace por categoria (`/financiamento/blocos`).
- Quando feedback de usuário real (Google Analytics, formulário, conversa) indicar que algum nível não é usado → revisar se vale manter.
- Quando implementação revelar atrito não previsto (ex: duplo clique conflita com zoom default do Cytoscape) → reavaliar gesto-camada.

**Checkpoint default**: quando primeira página dedicada estrear (sem prazo fixo).

## Referências

- Conversa anterior compartilhada pelo usuário em 2026-04-30 (decisão original — escolha "Variante D híbrida")
- `src/pages/teia/index.astro` — painel lateral existente (camada 1)
- ADR-003 — separação `disciplinas/` vs `pesquisa/` (conteúdo do modal vem de `conceitos-extraidos.md`)
- ADR-002 — plataforma viva (modais e páginas dedicadas servem ambas Frente 1 atlas e Frente 2 cidadão)
- Astro Content Collections: <https://docs.astro.build/en/guides/content-collections/>
