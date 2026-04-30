---
title: "CLAUDE.md — instruções operacionais para Claude no SUS Atlas"
type: claude-rules
audience: agente-ia
tldr: "Notas de retomada de contexto para próximas sessões de Claude no SUS Atlas. Inclui stack, convenções, decisões já tomadas, débitos arquiteturais com triggers, e ângulos didáticos descobertos. Próxima sessão LEIA PRIMEIRO docs/decisoes/adr-007-protocolos-forje.md (inventário de protocolos adotados e deferidos)."
updated: 2026-04-30
tags: [claude, instrucoes, contexto]
---

# CLAUDE.md — Notas para futuras sessões

> ⚠️ **Próxima sessão de Claude — leia primeiro:**
>
> 1. [`docs/decisoes/README.md`](docs/decisoes/README.md) — catálogo de ADRs ativas
> 2. [`docs/decisoes/adr-007-protocolos-forje.md`](docs/decisoes/adr-007-protocolos-forje.md) — **inventário vivo** de protocolos adotados (A1-A6) e deferidos com triggers (D1-D5). Sem isso, você re-deriva o que já foi decidido.
> 3. [`docs/decisoes/adr-005-pr-workflow.md`](docs/decisoes/adr-005-pr-workflow.md) — todo trabalho daqui em diante via **Pull Request**, não commit direto em main.

Este arquivo serve para o Claude Code retomar o contexto do projeto sem reinspecionar tudo. Para o panorama conceitual completo, ver `README.md` + `docs/arquitetura.md` (já cobrem o "porquê" e o modelo de 3 camadas / 5 dimensões).

## Fluxo de trabalho — PR-only (ADR-005)

**Toda mudança nasce em feature branch e vai para `main` via Pull Request.**

- Prefixos de branch: `feat/`, `fix/`, `docs/`, `refactor/`, `chore/`, `content/`
- PR criado via `gh pr create`
- Merge só após revisão humana (mesmo que autor seja o próprio mantenedor)
- Commits incluem `Co-Authored-By: Claude` quando geração foi assistida (ADR-007 A5)
- Detalhes completos em [`docs/decisoes/adr-005-pr-workflow.md`](docs/decisoes/adr-005-pr-workflow.md)

## Protocolos editoriais adotados (ADR-007)

Resumo do que está em vigor — referência completa em `docs/decisoes/adr-007-protocolos-forje.md`.

- **A1 — Frontmatter YAML em todo `.md`** novo (campos comuns: `title, type, tldr, audience, updated, tags`). Este arquivo já tem. **Antes de criar novo `.md`**, consultar [`docs/decisoes/_classes-de-doc.md`](docs/decisoes/_classes-de-doc.md) para escolher a classe (`type:`) correta — nova classe entra via PR explícito.
- **A2 — QA-002 lite em `docs/pesquisa/`**: claims tipados [A/B/C/D], `cutoff`, `confidence`, §"Claims rejeitados" obrigatória.
- **A3 — ADR conversacional em `docs/decisoes/`** para decisões não-triviais.
- **A4 — Banner "DESCONTINUADO"** em vez de delete.
- **A5 — `Co-Authored-By: Claude`** nos commits.
- **A6 — Módulos pequenos** (`.md` de aulas ≤400 linhas; dividir se passar).

Deferidos (D1-D5) **com triggers objetivos** — ver ADR-007 §Deferido. Não há deferral silencioso fora dela.

## Stack e como rodar

- **Astro 5 + MDX** (site estático). `npm run dev` (porta 4321), `npm run build`, `npm run preview`.
- **Node 20+** exigido pelo workflow do GitHub Actions.
- **TypeScript strict** (`astro/tsconfigs/strict`) — sem testes, sem ESLint configurado.
- **Cytoscape 3.30** está em `dependencies` no package.json **mas é carregado via CDN** dentro de `src/pages/teia/index.astro` (`<script src="https://cdnjs..." is:inline>`). A dependência npm existe só para os tipos.
- Deploy: GitHub Pages via `.github/workflows/deploy.yml` (push em `main` → build → Pages).
- **`base: '/sus-atlas'`** em `astro.config.mjs` — todo link interno DEVE usar `import.meta.env.BASE_URL` (não hardcode `/`).

## Estado atual da implementação

| Item | Status |
|---|---|
| Layout, header/nav, footer | ✅ pronto (`src/layouts/Layout.astro`) |
| Tema claro+escuro via `prefers-color-scheme` | ✅ pronto (`src/styles/global.css`) — todas as cores são CSS vars |
| Componente `Card` com status pronto/wip/planejado | ✅ pronto (`src/components/Card.astro`) |
| Página índice com catálogo de 7 categorias / 22 visualizações | ✅ pronto (`src/pages/index.astro`) |
| **Teia de Cuidado** (Cytoscape, 35 nós, 73 arestas, filtros) | ✅ pronto (`src/pages/teia/index.astro` + `src/data/teia/*.csv`) |
| Todo o resto (financiamento, jornadas, padrões, dimensões…) | ⏳ `status: 'planejado'` no index, sem páginas ainda |

A página `/teia` é a única visualização real. Tudo o mais é card de placeholder com `href: '#'`.

## Convenções importantes (que não estão nos docs)

1. **Links internos sempre com `BASE_URL`**: `<a href={`${baseUrl}/teia`}>` — NUNCA `/teia` puro, quebra no GitHub Pages.
2. **Cytoscape via CDN com `is:inline`** — não tente importar `cytoscape` no frontmatter. Se for adicionar outra biblioteca de visualização (D3 etc.), siga o mesmo padrão CDN para manter bundle pequeno.
3. **Dados CSV importados com `?raw`**: `import nosCSV from '../../data/teia/nos.csv?raw';` — depois parseados em runtime no script inline. Há um `parseCSV` artesanal embutido na página da teia (suporta vírgulas/aspas em campos). Reusá-lo se criar visualização nova com CSV — extrair para `src/lib/csvParser.ts` quando aparecer o segundo uso (ainda não existe `src/lib/`).
4. **Schema do CSV de nós** (`src/data/teia/nos.csv`): `id, rotulo, tipo_servico, nivel_atencao, dimensao_tematica, dimensao_territorial, criterio_acesso_renases (1-6), procedimentos_renases (separados por ;), descricao`.
5. **Schema do CSV de arestas** (`src/data/teia/arestas.csv`): `origem, destino, tipo_fluxo, direcao, instrumento, etapa_jornada, descricao`. `tipo_fluxo` tem estilos visuais especiais para `contrarreferencia` (verde tracejado), `matriciamento` (roxo bidirecional), `emergencial`/`transporte` (laranja grosso), `regulacao` (amarelo pontilhado).
6. **Paleta por dimensão temática** está hardcoded em `teia/index.astro` (objeto `PALETA`). Se criar nova visualização que use as mesmas dimensões, replicar a paleta — ainda não foi extraída para CSS vars.
7. **`criterio_acesso_renases`** mapeia: 1=acesso direto, 2=encaminhamento, 3=regulação prévia, 4=habilitação, 5=protocolo clínico, 6=saúde coletiva. Tamanho do nó na teia é proporcional a esse valor.
8. **Estrutura prevista mas inexistente** (planejada em `docs/arquitetura.md`):
   - `src/data/padroes/*.json` — camada 2
   - `src/data/jornadas/*.json` — camada 3
   - `src/content/` — MDX descritivo
   - `src/lib/` — utilitários (csvParser, graphHelpers)
   Criar conforme necessário, não preventivamente.
9. **Linguagem**: tudo em **pt-BR**. Conteúdo, comentários, nomes de slugs (kebab-case em pt: `regionalizacao`, não `regionalization`). i18n é roadmap futuro.
10. **Commits seguem Conventional Commits com escopo em pt** (ver `CONTRIBUTING.md`): `feat(teia):`, `content(financiamento):`, `fix(jornadas):` etc. Tipo `content` é específico do projeto para mudanças de conteúdo educacional.

## Coisas para NÃO tocar / cuidados

- **`Materiais de aulas/`** — pasta com PDFs/slides originais da pós-MBA, **gitignored** (linha em `.gitignore`). Fonte privada, não publicar nada que cite trechos diretos sem checar a licença do material original. Os 12 subdiretórios cobrem disciplinas amplas — só "Gestão do Financiamento" e "Legislação e Normas" foram explicitamente referenciadas em `docs/fontes.md`. Além dos subdiretórios, há **2 PDFs oficiais do MS soltos na raiz da pasta** (ver seção "Fontes primárias locais" abaixo).
- **Licença dual** (MIT código + CC BY-SA 4.0 conteúdo) — toda afirmação factual nova precisa de fonte rastreável (lei, portaria, bibliografia em `docs/fontes.md`). Não inventar números, percentuais ou citar normas sem confirmar.
- **`init-and-push.sh`** já foi executado uma vez — não rodar de novo (o repo já existe no GitHub). Se aparecer trabalho de bootstrap, pular este script.
- **`.idea/`** existe localmente (JetBrains) mas está gitignored.

## Fontes primárias locais (em `Materiais de aulas/`, gitignored)

Estes 2 PDFs são **fontes oficiais do Ministério da Saúde** disponíveis localmente. Use-os como referência primária antes de buscar online.

### `RENASES (Relação Nacional de Ações e Serviços de Saúde.pdf` — 38 pp.

- **1ª versão, 2012** — publicada pela Portaria nº 841/GM/MS de 02/05/2012, fundamentada no art. 22 do Decreto 7.508/2011.
- É a **fonte autoritativa direta do schema do CSV** `src/data/teia/nos.csv`:
  - A coluna `criterio_acesso_renases` (1-6) replica exatamente o Art. 7º da Portaria 841 / Lista de Critérios (p. 8): **1**=acesso direto pelo usuário (porta de entrada), **2**=encaminhamento de serviço próprio do SUS, **3**=autorização prévia de dispositivo de regulação, **4**=habilitação pelo gestor, **5**=protocolo clínico ou diretriz terapêutica, **6**=saúde coletiva/vigilância.
  - A coluna `procedimentos_renases` é redação direta extraída das tabelas "Ação ou Serviço · Descrição" das Partes I-V.
- **Estrutura** (Art. 3º — 5 componentes):
  - Parte I — Atenção Primária (pp. 9-13)
  - Parte II — Urgência e Emergência (pp. 14-15)
  - Parte III — Atenção Psicossocial (pp. 16-18)
  - Parte IV — Atenção Especializada (pp. 19-33): 4.1 ambulatorial, 4.2 odontológica/protética, 4.3 hospitalar
  - Parte V — Vigilância em Saúde (pp. 34-37)
- **Quando consultar:** ao adicionar/revisar nó na teia, ao escrever conteúdo sobre integralidade/acesso, ao validar terminologia oficial. Documento de domínio público (norma do MS).
- 📌 **A 1ª versão de 2012 segue sendo a versão vigente em abril/2026** — confirmado em pesquisa em bvsms.saude.gov.br, gov.br/conitec e gov.br/saude. Apesar do Art. 4º, §3º da Portaria 841 prever consolidação **a cada 2 anos**, isso nunca aconteceu na prática: as atualizações ocorrem de forma fragmentada via portarias da CONITEC, sem nova versão consolidada. O Decreto 12.716/2025 e a Portaria GM/MS 8.817/2025 (modernização da CONITEC) também não tocaram na RENASES. **Contraste com a RENAME**, que tem ciclo regular (2017, 2018, 2020, 2022, 2024). Esse descompasso normativo é em si um ponto didático interessante para destacar em qualquer visualização sobre RENASES.

### `RENAME  - Relação Nacional de Medicamentos Essenciais.pdf` — 267 pp.

- **RENAME 2024, 2ª edição (2025)** — publicada pela Portaria GM/MS nº 6.324 de 26/12/2024. ISBN 978-65-5993-913-8. Muito mais recente que a referência genérica em `docs/glossario.md`.
- **Estrutura:**
  - **Apêndice A** — RENAME por Classificação Anatômica Terapêutica Química (ATC): A digestivo, B sangue, C cardiovascular, D dermatológicos, G geniturinário, H hormonais, J anti-infecciosos, L antineoplásicos, M musculoesquelético, N sistema nervoso, P antiparasitários, R respiratório, S órgãos sensitivos, V vários, H\* fitoterápicos.
  - **Apêndice B** — RENAME por Anexos:
    - Anexo I — Componente **Básico** da Assistência Farmacêutica
    - Anexo II — Componente **Estratégico**
    - Anexo III — Componente **Especializado**
    - Anexo IV — Insumos
    - Anexo V — Medicamentos por Procedimento Hospitalar
  - Listas de Inclusões / Exclusões / Ampliações de Uso (revisão da edição).
- **Quando consultar:** ao criar visualização sobre Assistência Farmacêutica, blocos de financiamento (CBAF/CESAF/CEAF), PCDTs, ou ao mapear medicamentos a pontos da rede.
- ⚠️ **Atenção à licença**: o RENAME tem **CC BY-NC-SA 4.0** (Não Comercial), **mais restritiva** que a CC BY-SA 4.0 do conteúdo do projeto. Citar como fonte normativa é OK (uso justo / norma de domínio público); reproduzir tabelas extensas literalmente exige cuidado — preferir paráfrase com atribuição explícita ao MS.

## Ângulos didáticos confirmados (insights para conteúdo original)

Coisas que **não estão nos docs do projeto** mas emergiram de conversas e merecem virar conteúdo do atlas. Não são apenas "o que o SUS é" — são *as tensões* do SUS que uma visualização interativa pode explicitar.

### Camadas da oferta do SUS (RENASES como piso, não como teto)

A RENASES 2012 é o **piso normativo consolidado**. O que o SUS entrega *hoje* é a soma viva de várias camadas que se acumularam sobre ela, sem nunca ter sido reconsolidadas:

| Camada | O que adiciona |
|---|---|
| RENASES 2012 (base) | Inventário consolidado original |
| Portarias da CONITEC | Incorporação/exclusão pontual de tecnologias (medicamentos, procedimentos, terapias) |
| Portarias específicas de redes/programas | Novos pontos de atenção, novos serviços estruturantes |
| Portarias de Consolidação 2 e 3 de 2017 | Reorganizam normas anteriores em corpo único (não a RENASES) |
| **SIGTAP** (Tabela de Procedimentos do SUS) | Catálogo *operacional* atualizado **mensalmente** — o que pode ser faturado/registrado |
| Atualizações da RENAME | Novos medicamentos da Assistência Farmacêutica (RENAME 2024 2ª ed. é de 2025) |

**Por que importa:** essa fragmentação afeta planejamento (PDR, COAP, PPI), alimenta a judicialização da saúde (Judiciário acaba como "atualizador de fato"), e dilui o letramento sanitário do cidadão. Existe um descompasso real entre "o que está escrito" e "o que é entregue" — esse é o tipo de gap que uma visualização interativa pode aliviar.

**Visualização sugerida**: card "Camadas da oferta SUS" foi adicionado a `src/pages/index.astro` na categoria *Fundamentos do SUS* (status `planejado`). A ideia é uma timeline em camadas (stacked) ou diagrama incremental mostrando: piso 2012 → adições por CONITEC → adições por portarias de redes → SIGTAP. Filtros por fonte normativa e período.

## Workflow padrão para nova visualização

Conforme `CONTRIBUTING.md` §"Estrutura para novos infográficos":
1. Página em `src/pages/<categoria>/<slug>.astro`
2. Dados em `src/data/<categoria>/<slug>.{csv,json}`
3. Conteúdo descritivo em `src/content/<slug>.md` (ainda não há nenhum)
4. Atualizar card no `src/pages/index.astro` (mudar `status` de `planejado` para `wip`/`pronto`, ajustar `href`)
5. Mencionar na seção correspondente do `README.md`

## Estrutura documental viva (criada 2026-04-30)

```
docs/
├── arquitetura.md           # já existia — modelo conceitual de 3 camadas + 5 dimensões
├── fontes.md                # já existia — referências bibliográficas/normativas
├── glossario.md             # já existia — termos do SUS
├── decisoes/                # NOVO — ADRs conversacionais (ADR-005, ADR-007 ativos; 001-004,006 pendentes)
│   ├── README.md
│   ├── _template-adr.md
│   ├── adr-005-pr-workflow.md
│   └── adr-007-protocolos-forje.md  ← LER PRIMEIRO em qualquer sessão futura
├── disciplinas/             # NOVO — compilações das aulas da pós (matéria-prima)
│   ├── README.md
│   ├── _template-aula.md
│   ├── _template-conceitos.md
│   └── gestao-financiamento-saude/
│       └── README.md        # primeira disciplina em compilação (Carolina Vasconcelos)
└── pesquisa/                # NOVO — perguntas respondidas com QA-002 lite
    └── README.md            # índice; nenhuma pesquisa formal ainda
```

**Convenção rígida:**
- `disciplinas/` = **fonte compilada** (fiel ao material da pós, citado).
- `pesquisa/` = **síntese opinativa** de perguntas (consome disciplinas + web + outros docs).

## Git / branch

- Branch principal: `main`.
- **Workflow PR-only obrigatório (ADR-005)** — nada de commit direto em `main`.
- Sessão de 2026-04-30 está produzindo branch `docs/base-decisoes-disciplinas` com toda esta estrutura (PR aberto separadamente).
- Commits incluem `Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>` quando geração foi assistida (ADR-007 A5).
