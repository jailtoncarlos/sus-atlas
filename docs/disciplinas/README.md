---
title: "Disciplinas — base de conhecimento compilada"
type: readme
tldr: "Compilação estruturada das disciplinas da Pós-MBA em Gestão Hospitalar e Saúde Pública (UNINASSAU) que alimentam o SUS Atlas. Cada disciplina vira um subdiretório com aulas em .md (uma por aula) + conceitos-extraidos.md (síntese para o atlas). Citação obrigatória autor + disciplina + aula em todo conceito derivado."
audience: humano+agente-ia
updated: 2026-04-30
tags: [disciplinas, conhecimento, compilacao, fontes]
---

# Disciplinas — base de conhecimento compilada

Este diretório guarda **compilações estruturadas** das disciplinas da Pós-MBA em Gestão Hospitalar e Saúde Pública (UNINASSAU Digital) que servem de matéria-prima para o SUS Atlas. Os PDFs originais ficam em `Materiais de aulas/` (privado, gitignored). Aqui ficam **só as compilações** — texto parafraseado, conceitos sistematizados, citações curtas com referência.

## Por que existir

1. **Rastreabilidade** — cada conceito do atlas pode citar `docs/disciplinas/X/aula-Y.md#secao-Z`, criando cadeia de evidências verificável. Projeto público acadêmico exige isso.
2. **Separação fonte ↔ síntese** — arquivos `aula-NN-*.md` são compilação fiel do material; `conceitos-extraidos.md` é destilação opinativa. Misturar os dois compromete neutralidade.
3. **Reuso por outros estudantes** — outros alunos da pós (ou de cursos similares) podem consultar como material de revisão sistematizada. Spin-off natural.
4. **Pipeline contínuo** — disciplina nova → compilação → conceitos extraídos → atualização do atlas. Crescimento orgânico.
5. **LLM-friendly** — frontmatter QA-003 + estrutura previsível permite que próxima sessão consulte só o `.md` (15-30 KB) em vez de reler PDF (1-9 MB).

Ver [ADR-003](../decisoes/) (pendente) para a separação `disciplinas/` (fonte) vs `pesquisa/` (síntese de perguntas).

## Estrutura padrão

```
docs/disciplinas/
├── README.md                       # este arquivo
├── _template-aula.md               # template para nova aula
├── _template-conceitos.md          # template para conceitos extraídos
└── {slug-disciplina}/
    ├── README.md                   # ementa + autor + estado de compilação
    ├── aula-01-{titulo-curto}.md
    ├── aula-02-{titulo-curto}.md
    ├── aula-03-{titulo-curto}.md
    └── conceitos-extraidos.md      # síntese opinativa para o atlas
```

## Convenções de nomenclatura

- **Slug da disciplina**: kebab-case em PT-BR, sem acentos. Ex: `gestao-financiamento-saude`, `legislacao-normas-regulamentadoras`.
- **Slug da aula**: `aula-NN-titulo-curto.md`. NN é zero-padded (01, 02, 03). Título curto descreve o foco da aula.
- **Anchor de seção**: minúsculo, kebab-case. Citação exemplo: `docs/disciplinas/gestao-financiamento-saude/aula-01-base-legal.md#vinculacao-constitucional`.

## Convenções de conteúdo

- **Frontmatter QA-003 obrigatório** — ver [`_template-aula.md`](_template-aula.md). Inclui `source_pdf`, `source_paginas`, `professor`, `disciplina`, `conceitos_emitidos`, `normativos_citados`.
- **Citação dentro do texto** — `> Citação literal curta (Coneglian, "Legislação...", Aula 2, p.45)`. Trechos curtos para fim educacional (uso justo).
- **Sem cópia literal extensa** — paráfrase é o padrão. Se um trecho específico precisa ser literal (ex: redação de norma legal), copie a fonte original (lei, portaria), não o material da aula.
- **Marcar conceitos extraíveis** — qualquer conceito que possa virar visualização do atlas recebe marcador `<!-- conceito: id-do-conceito -->`. O `conceitos-extraidos.md` agrega todos.
- **Linguagem PT-BR** — variante padrão.

## Catálogo

### Em compilação

| Slug | Disciplina | Professor | Estado |
|---|---|---|---|
| [gestao-financiamento-saude](gestao-financiamento-saude/) | Gestão do Financiamento na Saúde | Carolina Vasconcelos de Almeida Neves | 📝 Iniciado — Aula 1 em compilação |

### Planejadas (PDFs disponíveis em `Materiais de aulas/`)

| Slug previsto | Disciplina | Professor | Prioridade para o atlas |
|---|---|---|---|
| `legislacao-normas-regulamentadoras` | Legislação e Normas Regulamentadoras em Saúde | Lucimar Aparecida Garcia Coneglian | Alta — fundamenta camada legal |
| `sistema-informacoes-gerenciais` | Sistema de Informações Gerenciais em Saúde | Silvana Camilotti de Souza | Alta — alimenta visualizações de dados |
| `vigilancia-sanitaria-epidemiologica-ambiental` | Vigilância Sanitária, Epidemiológica e Ambiental | (a confirmar) | Alta — Parte V da RENASES |
| `logistica-saude` | Logística na Saúde | Kamila Amorim | Média — gestão operacional |
| `gestao-qualidade-acreditacao` | Gestão da Qualidade e Acreditação Hospitalar | Renata de Mendonça | Média |
| `controle-infeccao-biosseguranca` | Controle de Infecção Hospitalar e Biossegurança | Andrêza Cavalcanti | Média |
| `hotelaria-hospital` | Hotelaria no Hospital | Simone Lugon da Silva Almeida | Baixa — específico hospital |
| `business-design` | Business Design | Fábio Codo | Baixa — método, não conteúdo SUS |
| `evolucao-gestao` | Evolução da Gestão | Mônica Queiroz | Baixa — contexto histórico |
| `assessment-coaching` | Assessment e Coaching | Daniel Martins | Baixa |
| `gestao-talentos` | Gestão de Talentos | Armando Lourenzo | Baixa |

Prioridade orienta ordem de compilação; pode mudar conforme demanda do atlas.

## Cadência de compilação

Aprendizado da sessão de 2026-04-30: compilação em **2 turnos por disciplina** mantém qualidade.

- **Turno 1**: estrutura + Aula 1 completa + esboço de conceitos. Pausa para revisão humana.
- **Turno 2**: Aulas 2 e 3 + ebook + finalização de `conceitos-extraidos.md` + emissão de `conceitos.jsonl` derivado.

Não tentar comprimir em 1 turno — risco de erro factual em material acadêmico que vai público.
