---
title: "ADR-007 — Adoção parcial dos protocolos do Forje (inventário vivo de adoções + deferrals)"
type: adr
tldr: "SUS Atlas adota 6 protocolos do projeto Forje (frontmatter QA-003, QA-002 lite para pesquisas, ADR conversacional, banner DESCONTINUADO, Co-Authored-By, módulos pequenos) e DEFERE outros 5 com triggers objetivos de reativação. Esta ADR é o inventário vivo de débitos arquiteturais — não há deferral silencioso fora dela."
audience: humano+agente-ia
status: aceito
updated: 2026-04-30
data_decisao: 2026-04-30
autor: jailtoncarlos+claude
tags: [protocolos, forje, governanca, adocao, deferrals]
supersedes: null
superseded_by: null
---

# ADR-007 — Adoção parcial dos protocolos do Forje (inventário vivo)

> **Status**: aceito · **Data**: 2026-04-30 · **Autor**: jailtoncarlos + Claude
> **Supersedes**: — · **Superseded by**: —

## Contexto

O projeto Forje (`/home/jailton/workspace/forje/`) é uma plataforma AI-Native madura mantida pelo mesmo autor. Ela enfrentou e resolveu problemas concretos de qualidade documental que o SUS Atlas vai começar a enfrentar agora que entrará em fase de compilação intensiva de materiais (12 disciplinas da pós-MBA, pesquisas profundas sobre o SUS, ADRs próprias).

Inspeção dos protocolos do Forje em 2026-04-30 (sessão de Claude documentada nesta repo) identificou 11 protocolos potencialmente aplicáveis:

- **QA-002** — Prompt-mestre + artefato canônico com verificação obrigatória (claims tipados A/B/C/D, cutoff, confidence, claims rejeitados)
- **QA-003** — Frontmatter dual-audience YAML em todo `.md`
- **AI-Native §2.1-§2.7** — explícito, auto-descritivo, verificação automatizada, módulos pequenos, reprodutibilidade, raciocínio preservado, autoria transparente
- **Pattern template-em-par** — `docs/templates/<x>.md.j2` + `docs/prompts/<x>.md.j2`
- **Modelo de artefatos formal** — entidades com id/version/status/dependencies
- **Pattern §13 absorção rastreada** — pesquisa registra como recomendações foram absorvidas em ADRs/issues
- **FSM para ciclos editoriais** — estados executáveis com contratos
- **Banner DESCONTINUADO** — preserva audit trail de versões antigas

Adotar todos seria overkill — Forje é plataforma multi-projeto; SUS Atlas é projeto único e menor. Mas **não adotar e silenciar** vira "nunca será adotado" porque a próxima sessão de Claude perde o mapa.

Esta ADR resolve isso explicitando o que adotamos, o que deferimos, e **com triggers objetivos** de reativação para cada deferral.

## Decisão

**Adotar 6 protocolos e deferir 5 com triggers explícitos.** Esta ADR é o **inventário vivo** — toda nova decisão de adotar ou deferir um protocolo do Forje (ou de outro projeto referência) atualiza esta ADR; **não há deferral silencioso fora dela**.

### Adotado

| ID local | Protocolo | Origem no Forje | Status |
|---|---|---|---|
| **A1** | Frontmatter YAML dual-audience em todo `.md` | `qualidade-processo.md §QA-003` | ✅ aceito |
| **A2** | QA-002 lite para `docs/pesquisa/` (claims tipados [A/B/C/D], cutoff, confidence, §"Claims rejeitados") | `qualidade-processo.md §QA-002` | ✅ aceito |
| **A3** | ADR conversacional para decisões não-triviais (Contexto / Decisão / Rationale / Alternativas / Consequências / Triggers) | `ai-native.md §2.6` | ✅ aceito (este ADR é evidência) |
| **A4** | Banner "⚠️ DESCONTINUADO (data) — substituído por X. Motivo: Y. Não citar." | `qualidade-processo.md §QA-002 item 5` | ✅ aceito |
| **A5** | Co-Authored-By na assinatura de commits gerados em sessão com Claude | `ai-native.md §2.7` | ✅ aceito |
| **A6** | Módulos pequenos: `.md` de aula ≤400 linhas; dividir se passar | `ai-native.md §2.4` (adaptado de ≤320) | ✅ aceito |

### Deferido — inventário com triggers de reativação

#### **D1 — Schema JSON validando frontmatter + hook pre-commit strict**

- **Origem no Forje**: `qualidade-processo.md §QA-003` (`tools/validate_doc_schemas.py`)
- **Razão de deferir**: temos ~7 `.md` hoje; criar 7 schemas + hook custa mais que o ganho. Drift de frontmatter ainda não é problema empírico.
- **Trigger de reativação** (qualquer um basta):
  - Quantidade de `.md` in-scope > 30
  - Detectarmos drift de frontmatter em ≥2 docs em revisão
  - Algum agente IA gerar frontmatter mal-formado em sessão real
- **Checkpoint default**: 2026-10-30 (6 meses)
- **Quem retoma**: próxima sessão que tocar `docs/decisoes/` após o trigger disparar

#### **D2 — FSM para pesquisas profundas (estados executáveis)**

- **Origem no Forje**: `FSM-CAND-006`, addendum em `qualidade-processo.md §QA-002`
- **Razão de deferir**: complexidade desproporcional ao escopo. Forje precisa porque é plataforma; SUS Atlas é projeto único.
- **Trigger de reativação**: SUS Atlas virar base de templates para outras instâncias (ex: "SUS Atlas-RJ", "SUS Atlas-Especialidades"). Improvável.
- **Checkpoint default**: indefinido — só abre se o trigger acima virar real
- **Status atual**: monitoramento passivo

#### **D3 — Catálogo formal `docs/prompts/` versionado**

- **Origem no Forje**: `qualidade-processo.md §QA-002 item 1`, `docs/prompts/pesquisa-profunda.md.j2`
- **Razão de deferir**: 1 prompt-mestre (pesquisa profunda) basta no início. Catalogar 1 item é overhead burocrático.
- **Trigger de reativação**: quando tivermos ≥3 prompt-mestres distintos em uso (ex: pesquisa, extração de aula, geração de visualização)
- **Checkpoint default**: 2026-07-30 (3 meses — antes do checkpoint padrão porque prompt-mestres tendem a multiplicar rápido em fase de compilação intensiva)

#### **D4 — Modelo formal de artefatos (id/version/status/dependencies)**

- **Origem no Forje**: `modelo-de-artefatos.md`
- **Razão de deferir**: Forje produz N projetos via geração; SUS Atlas é UM projeto. Sem multiplicidade, modelo formal é overkill.
- **Trigger de reativação**: SUS Atlas virar gerador de instâncias regionais/temáticas (mesmo trigger que D2, mas com consequência diferente)
- **Checkpoint default**: indefinido

#### **D5 — Pattern §13 "absorção rastreada" nas pesquisas**

- **Origem no Forje**: `qualidade-processo.md §QA-002 Addendum`, template `docs/templates/pesquisa-profunda.md.j2 §13`
- **Razão de deferir**: ainda não temos pesquisa em `docs/pesquisa/` informando ADR derivada. Pattern só faz sentido com volume.
- **Trigger de reativação**: quando 2+ pesquisas em `docs/pesquisa/` tiverem informado decisões formais (ADR ou issue do GitHub)
- **Checkpoint default**: 2026-07-30 (3 meses)

## Rationale

1. **Adotar parcialmente é mais sustentável que adotar tudo** — Forje tem 34+ ADRs e mantém ferramental dedicado (validators, generators, FSMs). SUS Atlas é projeto solo de pós-graduação. Adotar tudo geraria overhead que paralisa a entrega de conteúdo.

2. **Deferral com trigger objetivo evita "limbo arquitetural"** — preocupação levantada na conversa de 2026-04-30: *"o que você mapeou pode ficar no limbo, se perder em outra janela de contexto, aí o 'não adotar agora' ficará 'nunca será adotado'."* Triggers verificáveis ("> 30 docs", "≥3 prompt-mestres") transformam débito em fila com critério de promoção.

3. **CLAUDE.md aponta para esta ADR no topo** — toda sessão de Claude lê CLAUDE.md primeiro. Apontar daqui pro inventário garante que próxima sessão veja em ≤30 segundos.

4. **Cron-agent semestral é a camada operacional** — ao final da sessão, mantenedor pode aceitar `/schedule` que abre esta ADR a cada 6 meses, lê cada `D-N`, confere se trigger disparou, e relata ou abre issue. Transforma "lembrar de revisar" de tarefa humana em automação.

5. **A separação adotado/deferido é dual-audience** — humano lê tabela e entende prioridades; agente IA lê frontmatter e tabelas estruturadas e sabe exatamente o que pode ou não usar como referência sem perguntar.

## Alternativas rejeitadas

- **Adotar todos os 11 protocolos imediatamente**: rejeitado. Custo de criar 7 schemas JSON, validador, FSM de pesquisa, catálogo de prompts, modelo formal de artefatos paralisaria o projeto antes da primeira disciplina ser compilada. Forje materializou esses ao longo de meses; não temos esse runway.

- **Adotar zero e referenciar Forje quando precisar**: rejeitado. Sem adoção formal, princípios viram "boas intenções" — primeira pressão de prazo abandona. Os 6 adotados (A1-A6) têm custo zero ou baixíssimo e ganho imediato.

- **Listar deferrals em CLAUDE.md sem ADR**: rejeitado. CLAUDE.md cresce desordenadamente; sem estrutura de ADR (Contexto, Rationale, Alternativas), próxima sessão de Claude não tem material para *justificar* a adoção parcial — só vê a lista.

- **Trigger por tempo apenas (revisão a cada X meses)**: rejeitado. Triggers temporais sem critério objetivo viram "ah, ainda não é hora". Triggers quantitativos forçam reavaliação no momento certo (ex: "passou de 30 docs → cria os schemas").

- **Issues do GitHub para cada deferral**: considerado. Vantagem: rastreabilidade externa, labels, milestones. Desvantagem: requer Issues habilitadas + manutenção paralela. **Aceito como complemento futuro** (D6 candidato), não substituto da ADR.

## Consequências

**Prós**:

- Mapa explícito do que adotamos (e o que NÃO) — próxima sessão lê ADR-007, alinha em ≤2 minutos.
- Triggers objetivos transformam débito em fila com critério de promoção.
- Convenção "deferral só nesta ADR" elimina drift silencioso.
- Adoção dos 6 protocolos imediatos eleva qualidade documental sem custo de infra.
- Padrão para futuras adoções de protocolos de **outros** projetos referência (não só Forje).

**Contras** (com mitigação):

- **ADR pode crescer ao longo do tempo** se muitos protocolos forem mapeados/deferidos. *Mitigação*: dividir em ADRs separadas se passar de ~500 linhas (princípio A6).
- **Trigger pode ser ambíguo se mal escrito** ("quando volume crescer"). *Mitigação*: revisão crítica de cada trigger no momento de adicionar — número, condição binária, ou data fixa. Sem subjetivo.
- **Manutenção do inventário depende de disciplina**: se a próxima sessão deferir algo sem registrar aqui, mecanismo quebra. *Mitigação*: convenção documentada nesta ADR + lembrete explícito em CLAUDE.md.

## Triggers de revisão da própria ADR-007

Eventos que devem reabrir esta ADR:

- Qualquer item D-N teve trigger disparado.
- Adoção de novo conjunto de protocolos de projeto referência diferente (ex: pesquisamos Querido Diário e queremos adotar padrões de lá).
- Mudança substantiva no Forje que invalide referência atual (ex: Forje refatora `docs/qualidade-processo.md`).
- Tamanho do inventário deferido passar de ~10 itens (sinal de que estamos deferindo demais).

**Checkpoint default**: 2026-10-30 (6 meses).

## Mecanismos de proteção contra esquecimento

| Camada | Como funciona |
|---|---|
| **CLAUDE.md aponta para esta ADR no topo** | Toda sessão de Claude lê CLAUDE.md → segue link em ≤30s |
| **Trigger objetivo em cada D-N** | "Quando X acontecer" é verificável, não subjetivo |
| **Checkpoint temporal default** | Mesmo se nenhum trigger disparar, há revisão mínima |
| **Convenção: deferral só nesta ADR** | Não há lugar para "decisão informal de não fazer" |
| **Cron-agent semestral (opcional)** | `/schedule` agente que abre esta ADR, checa triggers, relata |

## Referências

- Forje — `/home/jailton/workspace/forje/docs/decisoes-arquiteturais/includes/qualidade-processo.md` (QA-002, QA-003)
- Forje — `/home/jailton/workspace/forje/docs/ai-native.md` (princípios §2.1-§2.7)
- Forje — `/home/jailton/workspace/forje/docs/modelo-de-artefatos.md`
- Forje — `/home/jailton/workspace/forje/docs/templates/pesquisa-profunda.md.j2`
- Forje — `/home/jailton/workspace/forje/docs/prompts/pesquisa-profunda.md.j2`
- Conversa de 2026-04-30 (decisão original) — sessão Claude que motivou esta ADR
- ADR-005 (este repo) — primeira ADR conversacional do projeto, evidência de A3
