---
title: "ADR-NNN — {{título curto da decisão}}"
type: adr
tldr: "{{1-2 frases — o que foi decidido e a razão central. Máx 500 chars.}}"
audience: humano+agente-ia
status: proposto
updated: AAAA-MM-DD
data_decisao: AAAA-MM-DD
autor: "{{nome ou agente}}"
tags: []
supersedes: null
superseded_by: null
---

# ADR-NNN — {{título curto da decisão}}

> **Status**: proposto · **Data**: AAAA-MM-DD · **Autor**: {{nome}}
> **Supersedes**: — · **Superseded by**: —

## Contexto

{{1-3 parágrafos descrevendo o problema real, com referências concretas a arquivos, conversas, ou fatos observados. Sem teoria — só o que motivou a decisão. Se houver evidência empírica (incidente, métrica, citação), inclua aqui.}}

## Decisão

{{Frase curta e imperativa. Ex: "Adotar X.", "Substituir Y por Z.", "Postergar W até Q."}}

Detalhes da decisão em itens, se necessário:

1. ...
2. ...

## Rationale

Lista numerada com **peso** (por que cada razão importa, não só o que é a razão):

1. **{{razão 1}}** — {{explicação prática + por que essa razão pesa mais que outras}}
2. **{{razão 2}}** — ...
3. **{{razão 3}}** — ...

## Alternativas rejeitadas

Cada alternativa considerada e descartada, **com a razão prática da rejeição**. Sem isso, próxima sessão re-deriva e pode escolher diferente.

- **{{alternativa A}}**: rejeitada porque {{razão}}.
- **{{alternativa B}}**: rejeitada porque {{razão}}.

## Consequências

**Prós**:

- ...
- ...

**Contras** (com mitigação quando aplicável):

- **{{contra 1}}**: {{descrição}}. *Mitigação*: {{como reduzimos esse custo}}.
- **{{contra 2}}**: ...

## Triggers de revisão

Eventos que devem reabrir esta decisão **antes** do checkpoint default:

- {{trigger objetivo, ex: "quando volume de X passar de Y"}}
- {{trigger objetivo, ex: "quando ferramenta Z for descontinuada"}}

**Checkpoint default**: AAAA-MM-DD (6 meses por padrão).

## Referências

- {{link para conversa, PR, issue, doc do Forje, paper, etc.}}
- {{contexto cruzado com outros ADRs deste projeto}}
