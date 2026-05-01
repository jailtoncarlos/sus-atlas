---
title: "ADR-002 — Plataforma viva sobre o SUS (3 frentes complementares)"
type: adr
tldr: "SUS Atlas reposiciona-se de 'atlas didático estático' para 'plataforma viva sobre o SUS' com 3 frentes complementares: (1) atlas visual do estado atual do SUS, (2) trilha do cidadão orientada a tarefa, (3) corpus normativo + RAG (frente futura). Frentes 1 e 2 cabem no Astro estático atual; frente 3 é repo separado quando vier. Foco imediato: maturar atlas visual antes de abrir frentes novas."
audience: humano+agente-ia
status: aceito
updated: 2026-04-30
data_decisao: 2026-04-30
autor: jailtoncarlos+claude
tags: [escopo, plataforma, visao, frentes]
supersedes: null
superseded_by: null
---

# ADR-002 — Plataforma viva sobre o SUS (3 frentes complementares)

> **Status**: aceito · **Data**: 2026-04-30 · **Autor**: jailtoncarlos + Claude
> **Supersedes**: — · **Superseded by**: —

## Contexto

O projeto nasceu (commit `da031c6`, 2026-04-27) com framing de **"atlas visual interativo do SUS"** — visualizações didáticas estáticas, foco em estudantes e profissionais. README, CONTRIBUTING e arquitetura.md refletem esse escopo inicial.

Conversa de 2026-04-30 (sessão de Claude documentada nesta repo) reformulou o escopo. Citação do mantenedor:

> *"penseo em deixar esse projeto vivo e que de forma visual conseguindo enteder o sus e acompanhar sua evolução. (...) um cidadão precisa saber como entrar na rede, como acionar um serviço no SUS, podemos inclusive ter um projeto que centraliza, busca, atualiza documetnos legais relacionado nos sus, como um repositório em um unico local, já que são espalhado em varios lugares. Inclusvie penso que poderiamos fazer usso de LLM para buscar esses documetnos e contruir um RAG especifico para doucmentos do sus"*

Três expansões emergiram simultaneamente:

1. **Estado atual, não estado passado** — atlas representa o SUS *como está hoje*, evoluindo (RENASES como piso vivo, não snapshot 2012 — ver ADR-006).
2. **Cidadão como público adicional** — não só estudante/gestor; jornadas práticas tipo "como acionar X no SUS".
3. **Corpus normativo + RAG** — normas SUS estão espalhadas (Planalto, bvsms, gov.br/conitec, in.gov.br, SES estaduais, Anvisa, ANS); centralizar + tornar buscável via LLM resolveria dor real.

Risco identificado na mesma sessão: scope creep. RAG é "tese de mestrado por si só"; abrir 3 frentes simultaneamente paralisa um projeto solo.

## Decisão

Reposicionar o SUS Atlas como **plataforma viva sobre o SUS** com **3 frentes complementares**, declaradas hoje mas implementadas em ritmo controlado:

### Frente 1 — Atlas visual (em curso)

Visualizações interativas do **estado atual** do SUS — estrutura, fluxos, jornadas. Reflete o que o SUS é/entrega *hoje*, com mecanismos para acompanhar evolução (camadas, timelines secundárias). É o que existe no projeto hoje.

**Cabe na stack atual** (Astro + Cytoscape via CDN — ver ADR-001).

### Frente 2 — Trilha do cidadão (planejada para entrar em curso)

Visualizações orientadas **a tarefa**, não a estrutura. Categoria nova "🧭 Cidadão" no índice, com cards tipo:

- Como acionar SAMU
- Como conseguir consulta especializada
- Como ter acesso a medicamento de alto custo
- Como funciona vacinação
- Como denunciar problema no SUS (ouvidoria, conselhos)

**Cabe na stack atual** — mesmas ferramentas, escopo diferente.

### Frente 3 — Corpus normativo + RAG (roadmap, fora de escopo imediato)

Repositório centralizado das normas SUS + busca semântica + Q&A via LLM. **Não cabe** no Astro estático — exige crawler agendado, vector DB, embedding API, LLM por requisição.

Quando vier, será **repo separado** (`sus-corpus` ou similar), com marca compartilhada e nav linkando os dois. Provavelmente Python + FastAPI + pgvector (não Node).

## Rationale

1. **"Plataforma viva" captura o problema real** — fragmentação da informação do SUS é a dor central (normas espalhadas, RENASES desatualizada, gestores cruzando 5+ fontes). Atlas didático estático ataca uma fração dessa dor; "plataforma viva" ataca o todo.
2. **Cidadão é o maior público sub-atendido** — gestores têm CONASS/CONASEMS; pesquisadores têm academia; cidadão tem cartilhas dispersas e atendimento na fila. Trilha do cidadão preenche gap real.
3. **3 frentes declaradas + ritmo controlado evita ambos os erros** — declarar todas hoje deixa o longo prazo claro (orienta priorização, atrai contribuidores certos); implementar em ritmo controlado evita scope creep que paralisa.
4. **Frente 3 separada do início** — RAG sobre normas é projeto operacional (custos, manutenção contínua) com natureza diferente do atlas estático. Forçar tudo num repo cria fricção (build híbrido, deploys diferentes, stack mista). Repo separado de início é mais sustentável.
5. **Foco imediato em atlas visual** — temos 1 visualização funcional (teia) hoje. Antes de abrir frente nova com complexidade operacional, vale chegar a 4-5 visualizações para validar formato e atrair contribuidores.

## Alternativas rejeitadas

- **Manter framing "atlas didático" e crescer só dentro disso**: rejeitado. Escopo estreito para o problema real; perde oportunidade de servir cidadão.
- **Abrir as 3 frentes em paralelo**: rejeitado. Frente 3 (RAG) tem complexidade operacional desproporcional ao estágio atual; tentaria distribuir tempo de mantenedor solo entre stack estática + backend, paralisando ambas. Recomendação foi explícita na conversa: "atlas + cidadão agora, RAG no roadmap".
- **Frente 3 no mesmo repo, mesmo Astro**: rejeitado. Astro não é runtime para crawler agendado, RAG, vector DB. Forçar quebra a stack.
- **Frente 2 como "categoria do atlas" sem reposicionamento global**: rejeitado. Cidadão precisa de UX diferente (orientada a tarefa), navegação diferente (busca por sintoma/situação), tom diferente (linguagem clara, não acadêmica). Reposicionamento explícito como "plataforma" abre espaço para isso sem confundir os dois públicos.
- **Não adotar nada formalmente, manter no implícito**: rejeitado. Sem ADR, próxima sessão de Claude ou colaborador re-deriva o escopo do zero — risco de divergir.

## Consequências

**Prós**:

- Visão clara de longo prazo orienta priorização de cada PR.
- Cidadão como público explícito atrai contribuição de quem tem essa expertise (saúde pública, comunicação em saúde).
- Frente 3 separada permite explorar RAG sem comprometer atlas.
- Trilha do cidadão pode entrar logo (mesma stack), expandindo alcance.

**Contras** (com mitigação):

- **Risco de scope creep** — declarar 3 frentes pode tentar implementar todas. *Mitigação*: ADR-007 deferimentos com triggers + foco imediato em atlas visual + RAG explicitamente fora de escopo curto prazo.
- **README e arquitetura.md ainda usam framing antigo** ("atlas didático") — pendência de refactor. *Mitigação*: tarefa rastreada (não neste ADR) para reescrever moldura quando pesquisas profundas (frente Cidadão e Públicos&Dores) maturarem o framing.
- **Frente 3 vira "intenção sem prazo"** se ninguém retomar. *Mitigação*: ADR-007 D-N do RAG com trigger objetivo (provavelmente ligado a maturidade do atlas + apoio externo / financiamento).

## Triggers de revisão

- Atlas visual maturar para 5+ visualizações funcionais → reabrir prioridade de Frente 2 (Cidadão) → entrar em desenvolvimento.
- Frente 2 maturar para 3+ jornadas práticas + base de usuários cidadãos identificada → reabrir Frente 3 (RAG).
- Apoio institucional ou financiamento aparecer (FioCruz, IDISA, OPAS, secretaria de saúde) → reavaliar ritmo de todas as frentes.
- Surgir plataforma análoga competidora cobrindo bem alguma frente → reposicionar (foco onde diferencial existe).

**Checkpoint default**: 2026-10-30 (6 meses).

## Referências

- Conversa de 2026-04-30 (sessão Claude — decisão original)
- ADR-001 — Stack atual (alinhada com Frente 1 e 2; insuficiente para Frente 3)
- ADR-006 — RENASES como piso normativo (sustenta o "viva" de "plataforma viva")
- ADR-007 — Adoção parcial dos protocolos do Forje (D-N futuros podem capturar RAG)
- README.md — moldura ainda usa framing antigo "atlas didático" (pendente refactor)
- `docs/arquitetura.md` — modelo de 3 camadas + 5 dimensões continua válido para Frente 1
