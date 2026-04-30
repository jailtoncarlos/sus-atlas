---
title: "Catálogo de classes de documento"
type: design
tldr: "Catálogo das classes de documento usadas no SUS Atlas. Cada classe define seu campo type, campos comuns obrigatórios, campos específicos da classe, template canônico e onde vive. Antes de criar novo .md no projeto, conferir aqui se a classe existe ou propor uma nova via PR. Vira seed direto dos JSON Schemas quando o trigger D1 do ADR-007 disparar."
audience: humano+agente-ia
status: aceito
updated: 2026-04-30
tags: [classes, frontmatter, governanca, schemas]
---

# Catálogo de classes de documento

Este catálogo lista **as classes de documento válidas** no SUS Atlas. Toda criação de novo `.md` deve usar uma classe deste catálogo no campo `type:` do frontmatter — ou propor nova classe via PR antes.

## Por que existe

Sem catálogo, cada novo `.md` inventa um valor de `type:` (ex: `aula`, `aula-compilada`, `compilacao-aula` — todos significando o mesmo). Isso vira **drift** que paralisa schemas, validação e recuperação por LLM. O Forje aprendeu isso na auditoria de 2026-04-22 que detectou 78 docs sem frontmatter padronizado — corrigir depois é mais caro que prevenir agora (4 docs no momento desta criação).

Este catálogo é **fonte única** de classes válidas. Quando o trigger **D1 do [ADR-007](adr-007-protocolos-forje.md)** disparar (>30 docs in-scope), cada linha aqui vira um arquivo JSON Schema em `.forje-style/doc-schemas/{classe}.schema.json` — sem retrabalho, é conversão direta da tabela.

## Campos comuns a todas as classes

Todo frontmatter, independentemente de classe, tem estes campos:

| Campo | Tipo | Obrigatório | Restrição |
|---|---|---|---|
| `title` | string | sim | ≥3 chars |
| `type` | string | sim | enum (ver tabela abaixo) |
| `tldr` | string | sim | 20-500 chars |
| `audience` | enum | sim | `humano \| agente-ia \| humano+agente-ia \| rag \| todos` |
| `updated` | ISO 8601 date | sim | `YYYY-MM-DD` |
| `tags` | array&lt;string&gt; | opcional | máx 10, kebab-case |
| `status` | enum | opcional | `draft \| review \| accepted \| superseded \| descontinuado` |

> Princípio: frontmatter aceita **campos extras** além dos catalogados. Schema impõe **mínimo**, não máximo. Inspirado no Forje (`additionalProperties: true`).

## Classes

### `adr` — Architecture Decision Record

| | |
|---|---|
| **Onde vive** | `docs/decisoes/adr-NNN-*.md` |
| **Template** | [`_template-adr.md`](_template-adr.md) |
| **Origem** | Forje `ai-native.md §2.6` + `qualidade-processo.md §QA-002` (ADR conversacional adotado em ADR-007 A3) |

Campos específicos:

| Campo | Tipo | Obrigatório | Descrição |
|---|---|---|---|
| `data_decisao` | ISO 8601 date | sim | Data em que a decisão foi tomada (pode diferir de `updated`) |
| `autor` | string | sim | Nome do humano + agente IA quando aplicável (ex: `jailtoncarlos+claude`) |
| `supersedes` | string ou null | opcional | Path do ADR substituído (se este o substitui) |
| `superseded_by` | string ou null | opcional | Path do ADR que substitui este (preenchido quando ele for substituído) |

Exemplos atuais: [ADR-005](adr-005-pr-workflow.md), [ADR-007](adr-007-protocolos-forje.md).

---

### `aula-compilada` — Compilação de aula da pós

| | |
|---|---|
| **Onde vive** | `docs/disciplinas/{slug-disciplina}/aula-NN-{titulo}.md` |
| **Template** | [`../disciplinas/_template-aula.md`](../disciplinas/_template-aula.md) |
| **Origem** | Decisão da sessão 2026-04-30 (estrutura `docs/disciplinas/`) |

Campos específicos:

| Campo | Tipo | Obrigatório | Descrição |
|---|---|---|---|
| `disciplina` | string | sim | Nome completo da disciplina |
| `disciplina_slug` | string | sim | kebab-case |
| `aula_numero` | int | sim | 1, 2, 3... |
| `aula_titulo` | string | sim | Título humano-legível da aula |
| `professor` | string | sim | Nome completo do professor |
| `instituicao` | string | sim | Instituição (ex: "UNINASSAU Digital — Pós-MBA em Gestão Hospitalar e Saúde Pública") |
| `source_pdfs` | array&lt;string&gt; | sim | Paths relativos aos PDFs originais (em `Materiais de aulas/`, gitignored) |
| `source_paginas` | string | sim | Range de páginas no PDF (ex: `"1-37"`) |
| `conceitos_emitidos` | array&lt;string&gt; | sim | IDs de conceitos extraídos (slugs) |
| `normativos_citados` | array&lt;string&gt; | sim | Leis/decretos/portarias referenciados |

---

### `conceitos-extraidos` — Síntese opinativa por disciplina

| | |
|---|---|
| **Onde vive** | `docs/disciplinas/{slug-disciplina}/conceitos-extraidos.md` |
| **Template** | [`../disciplinas/_template-conceitos.md`](../disciplinas/_template-conceitos.md) |
| **Origem** | Decisão da sessão 2026-04-30 |

Campos específicos:

| Campo | Tipo | Obrigatório | Descrição |
|---|---|---|---|
| `disciplina` | string | sim | Nome completo da disciplina |
| `disciplina_slug` | string | sim | kebab-case |
| `total_conceitos` | int | sim | Quantidade de conceitos mapeados |
| `conceitos_no_atlas` | int | sim | Quantos viraram visualização ou nó da teia |

---

### `pesquisa` — Pesquisa profunda QA-002 lite

| | |
|---|---|
| **Onde vive** | `docs/pesquisa/NN-{slug-tema}.md` |
| **Template** | a criar (deferido D3 do ADR-007 — só catalogar formal quando ≥3 prompt-mestres) |
| **Origem** | Forje `qualidade-processo.md §QA-002` (adotado em ADR-007 A2) |

Campos específicos:

| Campo | Tipo | Obrigatório | Descrição |
|---|---|---|---|
| `cutoff` | ISO 8601 date | sim | Data de cutoff da pesquisa — fontes posteriores não foram consideradas |
| `confidence` | number 0.0-1.0 | sim | Confiança auto-reportada. **<0.7 não é entregue, é refeita** |
| `template_version` | string | sim | Versão do template usado (`"1.0"`, `"1.1"`...) |
| `supersedes` | string ou null | opcional | Path da pesquisa v anterior substituída |
| `prompt_mestre` | string | opcional | Path do prompt-mestre que produziu (se houver) |

---

### `readme` — README de diretório ou subprojeto

| | |
|---|---|
| **Onde vive** | qualquer `README.md` dentro de `docs/` (e o root `README.md`, eventualmente — pendente retrofit) |
| **Template** | (sem template — README é descritivo livre) |
| **Origem** | Convenção universal |

Campos específicos:

| Campo | Tipo | Obrigatório | Descrição |
|---|---|---|---|
| `entry_point` | bool | opcional | Se `true`, marca este README como entrada raiz de uma seção (ex: `docs/decisoes/README.md`) |

Exemplos atuais: `docs/decisoes/README.md`, `docs/disciplinas/README.md`, `docs/disciplinas/gestao-financiamento-saude/README.md`, `docs/pesquisa/README.md`.

---

### `claude-rules` — Instruções operacionais para Claude

| | |
|---|---|
| **Onde vive** | `CLAUDE.md` (root) — possivelmente `AGENTS.md` no futuro |
| **Template** | (sem template — instância única por enquanto) |
| **Origem** | Forje `ai-native.md §2.1` (Explícito sobre implícito) |

Campos específicos: nenhum hoje. Classe singular — `audience: agente-ia` por padrão.

---

### `design` — Documento de modelo conceitual

| | |
|---|---|
| **Onde vive** | `docs/*.md` que descrevem modelos / princípios / catálogos (este arquivo é exemplo) |
| **Template** | (sem template — design docs têm estrutura variável) |
| **Origem** | Forje `ai-native.md`, `modelo-de-artefatos.md` (mesmo `type: design`) |

Campos específicos: nenhum hoje além dos comuns.

> O `docs/arquitetura.md` existente é um candidato natural a esta classe quando ganhar frontmatter (não retroativo per ADR-007 A1 — só quando o doc for significativamente reformulado).

---

## Classes propostas / em discussão

Classes consideradas mas ainda não em uso. Cada uma tem trigger de criação.

| Proposta | Quando criar | Notas |
|---|---|---|
| `glossario` | Quando `docs/glossario.md` ganhar frontmatter | Pode reusar `reference`/`design` |
| `fontes` | Quando `docs/fontes.md` ganhar frontmatter | Pode reusar `reference`/`design` |
| `gen-index` | Quando criarmos qualquer `_gen_*.md` (índice gerado automaticamente) | Forje usa para `decisoes-arquiteturais/_gen_index.md` |
| `prompt-mestre` | Quando criarmos `docs/prompts/` formal (deferido D3 do ADR-007) | Forje usa para `docs/prompts/pesquisa-profunda.md.j2` |

## Convenção: como adicionar nova classe

Toda nova classe entra **via PR explícito**, nunca silenciosamente:

1. **Identificar a necessidade** — você está criando um `.md` que não cabe em nenhuma classe existente. Avaliar primeiro: a classe existente serve com campos extras? (lembre: `additionalProperties: true`)
2. **Propor o slug** — kebab-case, descritivo. Evitar abreviações não óbvias.
3. **Listar campos específicos** obrigatórios + opcionais.
4. **Escolher onde a classe vive** (path/glob).
5. **Criar template** (se for classe com múltiplas instâncias futuras) ou marcar "sem template" (instância única).
6. **Adicionar linha** neste catálogo na seção `## Classes`.
7. **Atualizar referência** no [ADR-007 D1](adr-007-protocolos-forje.md) se a classe afetar a contagem de docs in-scope que dispararia o trigger de criação dos schemas JSON.
8. **Abrir PR** com:
   - este arquivo atualizado
   - template (se houver)
   - exemplo (se possível)

## Convenção: como descontinuar classe

Classe que deixou de fazer sentido **não é deletada**. Recebe banner no catálogo:

```markdown
### `nome-classe` — ⚠️ DESCONTINUADA (AAAA-MM-DD)

Substituída por `nova-classe`. Motivo: {razão}.
Docs existentes desta classe ganharam banner próprio + foram migrados para nova-classe ou marcados `superseded`.

(catalogação preservada para audit trail)
```

Esta convenção segue ADR-007 A4 (banner DESCONTINUADO).
