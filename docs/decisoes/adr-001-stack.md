---
title: "ADR-001 — Stack: Astro + Cytoscape via CDN + GitHub Pages"
type: adr
tldr: "Adotar Astro 5 como framework de site estático, Cytoscape carregado via CDN para grafos, GitHub Pages como host com deploy via GitHub Actions. Razão: equilíbrio simplicidade × poder × custo zero × sem vendor lock-in. Trade-off aceito: limitado a SSG (sem backend) — alinhado à fase atual do projeto."
audience: humano+agente-ia
status: aceito
updated: 2026-04-30
data_decisao: 2026-04-27
autor: jailtoncarlos
tags: [stack, astro, cytoscape, github-pages, infraestrutura]
supersedes: null
superseded_by: null
---

# ADR-001 — Stack: Astro + Cytoscape via CDN + GitHub Pages

> **Status**: aceito · **Data**: 2026-04-27 (decisão), 2026-04-30 (formalização) · **Autor**: jailtoncarlos
> **Supersedes**: — · **Superseded by**: —

## Contexto

O SUS Atlas nasce como projeto integrador da Pós-MBA em Gestão Hospitalar e Saúde Pública. Requisitos de partida:

- **Conteúdo predominantemente estático** — visualizações, textos, dados modelados (CSVs/JSONs versionáveis).
- **Público acadêmico/educacional** — SEO importa (alunos, professores, profissionais consultam via busca).
- **Mantenedor solo** — sem orçamento de infraestrutura, sem time de DevOps.
- **Projeto público open-source** (MIT código + CC BY-SA conteúdo) — comunidade contribui via PR.
- **Componente interativo central** — visualização de grafo (teia de cuidado, jornadas) que precisa de filtros, zoom, pan, ego-network.

Decisão tomada implicitamente no commit inicial `da031c6` (2026-04-27) sem ADR formal. Esta ADR formaliza retroativamente.

## Decisão

Adotar a seguinte stack:

1. **Astro 5** como framework de site estático (com `@astrojs/mdx` para conteúdo).
2. **Cytoscape 3.30** carregado via **CDN** (`cdnjs.cloudflare.com`) dentro das páginas que usam grafo, com `<script src="..." is:inline>`. A dependência npm `cytoscape` + `@types/cytoscape` existe **só pelos tipos TypeScript**.
3. **GitHub Pages** como host, com deploy automático via **GitHub Actions** (`.github/workflows/deploy.yml`).
4. **TypeScript strict** (`astro/tsconfigs/strict`).
5. **Node 20+** como versão mínima.
6. **`base: '/sus-atlas'`** em `astro.config.mjs` — todo link interno usa `import.meta.env.BASE_URL`.

## Rationale

1. **Astro encaixa o caso de uso melhor que alternativas** — combinação de HTML estático com hidratação seletiva apenas onde há interatividade (Cytoscape, filtros). Para um atlas com 95% de conteúdo descritivo + 5% de visualizações interativas, isso minimiza JS no cliente.
2. **Cytoscape via CDN reduz bundle** — biblioteca de ~300KB minificada não precisa entrar no build do Astro. CDN também aproveita cache compartilhado entre projetos que usam a mesma URL.
3. **GitHub Pages remove fricção operacional** — sem cadastro em Vercel/Netlify, sem cartão de crédito, sem dashboard externo. Repo público + Action = deploy. Para projeto solo + acadêmico, é a opção certa.
4. **GitHub Actions é o CI nativo** — workflow simples (`build → upload-pages-artifact → deploy-pages`) cabe em <60 linhas, mantido pelo próprio GitHub. Sem servidor próprio, sem agendador externo.
5. **MDX dá flexibilidade de conteúdo** — markdown puro para textos longos, componentes Astro embarcados para interativos pontuais. Facilita evolução do conteúdo educacional sem refatorar componentes.
6. **TypeScript strict desde o início** — projeto solo + IA assistente; tipos previnem regressões silenciosas que ninguém pegaria em revisão.

## Alternativas rejeitadas

- **Next.js (com SSG)**: rejeitado. Mais poder do que precisamos (server components, route handlers, middleware). Build mais lento, bundle maior, mais conceitos a explicar para colaboradores. Ganho marginal para caso de uso 100% estático.
- **HTML + JS puro (sem framework)**: rejeitado. Componentes reutilizáveis (Card, Layout) + hot reload + TypeScript pagam o overhead do framework. Reescrever isso à mão produziria atrito por toda evolução.
- **Vercel ou Netlify como host**: rejeitado. Vendor lock-in para projeto público sem necessidade. Free tier é suficiente, mas se mudar regras (ex: Vercel já mudou limites), projeto fica refém. GitHub Pages é commodity.
- **Cytoscape bundlado via npm**: rejeitado. Adicionaria ~300 KB ao bundle, sem ganho prático (Cytoscape não precisa de bundling para funcionar). CDN é o padrão recomendado pela própria documentação Cytoscape.
- **D3 em vez de Cytoscape**: rejeitado para grafos. D3 é mais geral mas exige escrever layout, eventos, filtros à mão. Cytoscape entrega tudo isso plug-and-play (cose, concentric, breadthfirst, circle, grid + selectors CSS-like). Para outros tipos de visualização (Sankey, treemap, timeline), D3 ou bibliotecas dedicadas serão consideradas caso a caso.
- **Hugo / Jekyll / 11ty**: rejeitados. Bons para blog/docs, fracos para componentes interativos com hidratação seletiva. Astro nasceu nesse nicho exato.

## Consequências

**Prós**:

- Custo de hospedagem: **zero** (GitHub Pages para repos públicos).
- Performance: HTML estático + hidratação seletiva = TTFB rápido, Lighthouse alto.
- SEO: indexável por padrão, importante para alcance educacional.
- Manutenção simples: markdown para texto, componentes para visualização, build determinístico.
- Sem vendor lock-in: arquivos estáticos rodam em qualquer host se algum dia migrar.
- Tipo-segurança via TypeScript strict.

**Contras** (com mitigação):

- **Sem backend nativo** — não dá pra ter formulários, busca dinâmica server-side, autenticação. *Mitigação*: alinhado à fase atual; quando RAG entrar (frente 3 do ADR-002), provavelmente será **repo separado** com backend dedicado (não tentar forçar no Astro).
- **Cytoscape via CDN cria dependência externa** — se cdnjs cair, grafo não carrega. *Mitigação*: SLA do cdnjs é altíssimo na prática; fallback para `unpkg.com` ou self-host pode ser adicionado se incidente acontecer (até hoje, zero ocorrências).
- **GitHub Pages tem limites** (1 GB repo, 100 GB bandwidth/mês). *Mitigação*: ainda muito longe (atual: ~3 MB). Se passar, migra para Cloudflare Pages (também gratuito) ou similar.
- **Astro 5 ainda é jovem** — possíveis breaking changes em versões maiores. *Mitigação*: changelog do Astro é responsável, migrations bem documentadas; commitar `package-lock.json` mantém versão pinada.

## Triggers de revisão

- **Frente 3 do ADR-002 (corpus normativo + RAG) entrar em desenvolvimento** — provavelmente justifica repo separado com backend dedicado, mas pode reabrir a discussão se faz sentido manter o atlas no mesmo monolito.
- **Alguma visualização nova exigir backend** (busca semântica server-side, dados dinâmicos por região) — reconsiderar host.
- **Lighthouse score cair abaixo de 90** em alguma página principal — investigar se Astro continua sendo a melhor escolha.
- **GitHub Pages passar a cobrar** ou impor limites incompatíveis — migrar para Cloudflare Pages.

**Checkpoint default**: 2026-10-30 (6 meses).

## Referências

- Commit inicial `da031c6 feat: estrutura inicial do SUS Atlas` (2026-04-27)
- `docs/arquitetura.md` — documenta a estrutura técnica decorrente
- `astro.config.mjs` — configuração concreta (`base: '/sus-atlas'`)
- `.github/workflows/deploy.yml` — pipeline de deploy
- Cytoscape.js: <https://js.cytoscape.org/>
- Astro: <https://astro.build/>
- GitHub Pages: <https://pages.github.com/>
