---
title: "ADR-006 — RENASES como piso normativo, não teto (camadas vivas da oferta SUS)"
type: adr
tldr: "Tratar a RENASES 2012 como piso normativo consolidado, não como descrição atualizada da oferta SUS. O atlas representa a oferta atual como soma viva de camadas que se acumulam sobre o piso: portarias da CONITEC, redes/programas, Portarias de Consolidação 2/3 de 2017, SIGTAP (mensal), atualizações da RENAME. O descompasso entre 'o que está escrito' e 'o que é entregue' é em si um ângulo didático central do atlas."
audience: humano+agente-ia
status: aceito
updated: 2026-04-30
data_decisao: 2026-04-30
autor: jailtoncarlos+claude
tags: [renases, normativo, conteudo, atlas, camadas]
supersedes: null
superseded_by: null
---

# ADR-006 — RENASES como piso normativo, não teto (camadas vivas da oferta SUS)

> **Status**: aceito · **Data**: 2026-04-30 · **Autor**: jailtoncarlos + Claude
> **Supersedes**: — · **Superseded by**: —

## Contexto

A RENASES (Relação Nacional de Ações e Serviços de Saúde) é o catálogo oficial das ações e serviços que o SUS oferta. Foi instituída pela **Portaria nº 841/GM/MS de 02/05/2012**, sob fundamento do Decreto 7.508/2011.

O Art. 4º, §3º da própria Portaria 841 prevê **consolidação a cada 2 anos**. Pesquisa conduzida em 2026-04-30 (sessão Claude documentada nesta repo) confirmou via WebFetch em bvsms.saude.gov.br, gov.br/conitec e gov.br/saude:

> **A 1ª versão de 2012 segue sendo a versão vigente em abril/2026.** Apesar do prazo legal de 2 anos, nunca houve nova consolidação. Atualizações ocorrem **fragmentadamente** via portarias da CONITEC, sem nova versão consolidada.

Achados convergentes da pesquisa:

- O Decreto 12.716/2025 e a Portaria GM/MS 8.817/2025 (modernização da CONITEC, novembro/2025) **não tocaram** na RENASES.
- A **RENAME** tem ciclo regular (2017, 2018, 2020, 2022, 2024 — 2ª edição da RENAME 2024 publicada em 2025) — contraste evidente.
- A **SIGTAP** (Tabela de Procedimentos do SUS) é atualizada **mensalmente** e funciona como o catálogo *operacional* de fato.
- Para gestores, o "que o SUS oferta hoje" exige cruzar 5+ fontes; é gargalo de planejamento (PDR, COAP, PPI).
- Para o Judiciário, a fragmentação alimenta a judicialização — Tribunal acaba como "atualizador de fato" da RENASES.

A questão prática: como o atlas representa a oferta SUS sem reproduzir esse descompasso silenciosamente?

## Decisão

Tratar a **RENASES 2012 como piso normativo consolidado**, e o atlas representa a oferta SUS como **soma viva de camadas** que se acumulam sobre esse piso. O descompasso entre "o que está escrito" e "o que é entregue" é **explicitamente apresentado** como ângulo didático.

### Camadas reconhecidas no atlas

| Camada | O que adiciona | Cadência |
|---|---|---|
| RENASES 2012 (base/piso) | Inventário consolidado original dos serviços ofertados | Estática desde 2012 |
| Portarias da CONITEC | Incorporação/exclusão pontual de tecnologias (medicamentos, procedimentos, terapias) | Contínua, fragmentada |
| Portarias específicas de redes/programas | Novos pontos de atenção, novos serviços estruturantes (RAPS, RUE, programas como Mais Médicos) | Eventual |
| Portarias de Consolidação 2 e 3 de 2017 | Reorganizam normas anteriores em corpo único (não a RENASES em si) | Pontuais (2017) + atualizações |
| **SIGTAP** (Tabela de Procedimentos do SUS) | Catálogo *operacional* de fato — o que pode ser faturado/registrado | **Mensal** |
| Atualizações da RENAME | Novos medicamentos da Assistência Farmacêutica | Bienal regular |

### Tradução no atlas

1. Quando uma visualização ou conceito do atlas faz afirmação sobre "o que o SUS oferta", **explicitar a camada-fonte** (RENASES 2012? Portaria CONITEC X de 2024? SIGTAP atual?).
2. Quando relevante, **mostrar evolução temporal** (timeline mostrando crescimento das camadas).
3. Card "**Camadas da Oferta SUS**" (já adicionado em `src/pages/index.astro` na categoria Fundamentos do SUS, status `planejado`) é a visualização primária desse conceito — provavelmente uma timeline em camadas (stacked) ou diagrama incremental.
4. Glossário (`docs/glossario.md`) já tem RENASES; atualizar entrada para refletir o status real (versão vigente é 2012, prazo legal não cumprido) — pendência de atualização.

### O que não fazer

- Não apresentar a RENASES como "atual" sem qualificação.
- Não inventar "RENASES atualizada" derivando do SIGTAP — são instrumentos diferentes (RENASES é catálogo das ações; SIGTAP é tabela operacional para faturamento).
- Não copiar listas extensas do RENAME ou RENASES literalmente (as licenças permitem citação como norma de domínio público, mas paráfrase + atribuição é o padrão).

## Rationale

1. **Verdade sobre status normativo > simplificação enganosa** — projeto público acadêmico não pode reproduzir o descompasso silenciosamente. Informar é parte da função educacional.
2. **O descompasso é ouro didático** — letramento sanitário, judicialização, governança da informação no SUS — todos têm aqui um caso concreto que conecta vários temas de uma vez. É exatamente o tipo de tensão que visualização interativa pode aliviar.
3. **Camadas explícitas tornam o atlas defensável academicamente** — qualquer afirmação rastreável a uma camada (e à fonte normativa específica daquela camada) sobrevive à crítica.
4. **Alinha com Frente 2 (cidadão) do ADR-002** — cidadão precisa saber o que o SUS oferta hoje; mostrar só RENASES 2012 seria desinformar.
5. **Cabe na arquitetura conceitual existente** — o modelo de 3 camadas + 5 dimensões (`docs/arquitetura.md`) já tem a noção de "ponto de atenção" desacoplada de "estabelecimento" — adicionar "camada normativa" como dimensão extra é coerente.

## Alternativas rejeitadas

- **Apresentar a RENASES como "a oferta SUS" sem qualificação**: rejeitado. Reproduz desinformação. Risco reputacional para projeto acadêmico.
- **Ignorar a RENASES e usar só SIGTAP como fonte**: rejeitado. SIGTAP é tabela operacional para faturamento — não cobre todos os princípios e diretrizes que a RENASES estabelece. Os dois se complementam.
- **Esperar o MS publicar RENASES atualizada antes de mostrar oferta**: rejeitado. Não há previsão; atlas ficaria parado indefinidamente. O descompasso *é* o conteúdo.
- **Criar uma "RENASES não-oficial atualizada" derivada das portarias**: rejeitado. Isso seria reescrever norma — fora do escopo (e do mandato) de um projeto educacional. Compete ao MS, não ao atlas.
- **Mostrar só a camada SIGTAP e ignorar as outras**: rejeitado. SIGTAP é operacional, não conceitual; perde a riqueza de princípios/diretrizes/integralidade que o cidadão e estudante precisam.

## Consequências

**Prós**:

- Atlas defensável academicamente — qualquer afirmação rastreável à camada-fonte.
- Conteúdo educacional rico — descompasso vira material de discussão sobre gestão do SUS, judicialização, governança da informação.
- Visualização "Camadas da Oferta SUS" diferencia o atlas de cartilhas ou catálogos estáticos.
- Trilha do cidadão (Frente 2) ganha base honesta sobre o que ele *realmente* tem direito hoje.

**Contras** (com mitigação):

- **Mais complexo de explicar** — usuário leigo pode ficar confuso com "camadas". *Mitigação*: visualização "Camadas da Oferta SUS" precisa ter onboarding visual (tooltip "saiba mais", mini-tour); linguagem clara ("RENASES é o que está escrito; SIGTAP é o que se entrega") ajuda.
- **Atualização contínua exige curadoria** — novas portarias da CONITEC saem semanalmente. *Mitigação*: na fase atual (Frente 1 atlas estático), não acompanhar tempo real; quando Frente 3 RAG entrar, crawler pode automatizar parte. Por enquanto, snapshot anotado com data de cutoff.
- **Risco de erro factual** se camada for atribuída errada. *Mitigação*: cada conceito derivado tem fonte rastreável (per ADR-003); erro vira issue corrigível, não sistêmico.

## Triggers de revisão

- **MS publicar nova versão consolidada da RENASES** (improvável a curto prazo, mas seria o trigger mais óbvio) → reavaliar todo o framing de "piso de 2012".
- **Reforma estrutural do SUS** (ex: nova Lei Orgânica, novo Decreto regulamentador) → reavaliar todo o modelo de camadas.
- **Surgimento de catálogo unificado oficial** (ex: portal único MS que junte RENASES + RENAME + SIGTAP + redes) → atlas pode reduzir esforço próprio e linkar a fonte oficial.
- **Pesquisa formal `01-renases-status-vigente.md`** (planejada) trazer dado novo que invalide algum claim deste ADR → atualizar.

**Checkpoint default**: 2026-10-30 (6 meses).

## Referências

- Pesquisa informal de 2026-04-30 (sessão Claude) — verificou status vigente via:
  - <https://bvsms.saude.gov.br/bvs/saudelegis/gm/2012/prt0841_02_05_2012.html> (Portaria 841/2012)
  - <https://bvsms.saude.gov.br/bvs/saudelegis/gm/2022/prt4228_07_12_2022.html> (Portaria 4.228/2022 da CONITEC — não toca RENASES)
  - <https://www.gov.br/conitec/pt-br/assuntos/noticias/2025/dezembro/ministerio-da-saude-moderniza-processo-de-avaliacao-da-conitec-e-reforca-participacao-social> (modernização CONITEC nov/2025 — não menciona RENASES)
  - <http://idisa.org.br/site/documento_8696_0__direito-a-saude-e-a-renases-...html> (Lenir Santos sobre RENASES)
- `docs/pesquisa/01-renases-status-vigente.md` — pesquisa formal a criar (Tarefa #7 da queue) que materializa esses achados sob QA-002 lite
- `docs/fontes.md` — referências normativas do projeto
- `docs/glossario.md` — entrada RENASES (a atualizar com qualificação de status)
- `src/pages/index.astro` — card "Camadas da Oferta SUS" placeholder (planejado)
- `Materiais de aulas/RENASES (Relação Nacional de Ações e Serviços de Saúde.pdf` (privado, gitignored) — fonte primária local, 1ª versão 2012
- `Materiais de aulas/RENAME - Relação Nacional de Medicamentos Essenciais.pdf` (privado, gitignored) — RENAME 2024 2ª ed., 2025 — exemplo de instrumento que tem ciclo regular
- ADR-002 — plataforma viva (este ADR sustenta o "viva")
- ADR-003 — disciplinas vs pesquisa (decisões fragmentadas viram pesquisa formal, não compilação)
