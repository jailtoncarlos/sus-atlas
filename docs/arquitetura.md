# Arquitetura do SUS Atlas

Este documento descreve as decisões conceituais e técnicas que sustentam o atlas.

## Modelo conceitual em três camadas

O atlas organiza o conhecimento do SUS em **três camadas hierárquicas** de granularidade crescente:

### Camada 1 — Microscópica (estrutura)

A unidade básica é o **ponto de atenção** (nó) e a **conexão entre pontos** (aresta). Esta camada representa o que existe na rede e como os pontos podem se articular.

Exemplos: UBS, CAPS, hospital geral, central de regulação. Conexões: encaminhamento, contrarreferência, regulação, matriciamento.

Implementação: CSVs em `src/data/teia/`, renderizados como grafo Cytoscape.

### Camada 2 — Mesoscópica (padrões de fluxo)

Padrões são **subgrafos nomeados e reutilizáveis** que se repetem em múltiplas situações. Não são jornadas inteiras — são "peças de Lego" que compõem jornadas.

Exemplos:
- *Encaminhamento Especializado* — APS → especializada → APS, com regulação no meio;
- *Urgência Pré-Hospitalar* — SAMU → estabilização → porta hospitalar;
- *Apoio Diagnóstico* — qualquer ponto → exame regulado → laudo de volta;
- *Cuidado Paliativo* — especializada → SAD → APS, com foco em qualidade de vida.

Implementação: JSON em `src/data/padroes/`, com referência a IDs de nós/arestas da camada 1.

### Camada 3 — Macroscópica (jornadas)

Jornadas são **sequências ordenadas de padrões** aplicados a uma condição clínica específica, com gatilho de início e critério de fim definidos.

Exemplos:
- *Rede Cegonha (risco habitual)* = Cuidado Crônico Compartilhado (pré-natal) + Internação Eletiva (parto) + Reabilitação Pós-Aguda (puerpério);
- *AVC agudo* = Urgência Pré-Hospitalar + Internação UTI + Reabilitação Pós-Aguda + Cuidado Crônico Compartilhado;
- *Câncer de mama* = Apoio Diagnóstico + Encaminhamento Especializado + Internação Eletiva + Cuidado Crônico Compartilhado.

Implementação: JSON em `src/data/jornadas/`, com referência a padrões da camada 2.

## As cinco dimensões analíticas

Cada elemento da camada 1 pode ser analisado por **cinco dimensões ortogonais**:

| Dimensão | Pergunta que responde | Exemplos de valores |
|---|---|---|
| **Funcional** | O que o ponto faz? | APS, especializada, hospitalar, urgência, psicossocial, vigilância |
| **Territorial** | Onde está localizado? | Microárea, municipal, microrregional, regional, macrorregional |
| **Temática** | A que rede temática pertence? | RAPS, RUE, Cegonha, crônica, oncológica, transversal |
| **Integração** | Como articula com outros pontos? | Vertical, horizontal, ambas |
| **Governança** | Quem coordena, regula, financia? | Tripartite, estadual, municipal |

Os filtros do atlas operam sobre essas dimensões.

## Tipos de visualização

Cada conceito do SUS tem uma forma visual ideal. O atlas comporta múltiplos tipos:

| Tipo | Quando usar | Exemplo |
|---|---|---|
| **Grafo (rede)** | Pontos com conexões complexas | Teia de cuidado, RAPS |
| **Fluxograma** | Processo linear ou ramificado com decisões | Encaminhamento via regulação |
| **Sankey** | Fluxo quantitativo entre categorias | Financiamento (origem → destino) |
| **Timeline** | Evolução temporal | Marcos legais do SUS |
| **Treemap** | Composição hierárquica com proporções | Orçamento federal de saúde |
| **Mapa conceitual** | Hierarquia de ideias | Princípios e diretrizes |
| **Pirâmide vs rede** | Comparação de modelos organizacionais | Concepção piramidal vs poliárquica |
| **Diagrama estrutural** | Containment lógico ou físico | Territórios sanitários aninhados |

## Princípios de design

### 1. Forma segue conteúdo

Cada visualização escolhe seu tipo de diagrama com base no conceito que representa. Não force grafo onde fluxograma serve melhor.

### 2. Multidimensionalidade

Quando possível, permitir que o usuário **filtre** o que vê por dimensão. Filtros são interseccionais (múltipla escolha) ou exclusivos (escolha única) dependendo do uso.

### 3. Citação como cidadania visual

Toda afirmação factual deve ser **rastreável** a uma fonte oficial. Visualizações incluem referências bibliográficas no rodapé ou em painel lateral.

### 4. Acessibilidade não opcional

- Modo escuro nativo (sem CSS adicional do usuário);
- Texto alternativo em diagramas;
- Navegação por teclado em componentes interativos;
- Contraste mínimo WCAG AA.

### 5. Standalone-first

Idealmente, cada visualização funciona offline depois do carregamento inicial. Bibliotecas externas (Cytoscape, D3, etc.) carregadas via CDN para reuso de cache.

## Estrutura técnica

```
src/
├─ pages/                    # rotas — uma página por visualização
│  ├─ index.astro            # portal/catálogo
│  ├─ teia/                  # Teia de Cuidado
│  ├─ dimensoes/             # As 5 dimensões da RAS
│  ├─ financiamento/         # Fluxos financeiros
│  ├─ jornadas/              # Jornadas do paciente
│  └─ ...
├─ components/               # componentes Astro reutilizáveis
│  ├─ Layout.astro
│  ├─ Card.astro
│  ├─ GrafoCytoscape.astro
│  └─ ...
├─ data/                     # dados estruturados
│  ├─ teia/{nos,arestas}.csv
│  ├─ padroes/*.json
│  ├─ jornadas/*.json
│  └─ ...
├─ content/                  # conteúdo MDX (markdown + componentes)
├─ lib/                      # utilitários
│  ├─ csvParser.ts
│  ├─ graphHelpers.ts
│  └─ ...
└─ styles/global.css         # CSS global, variáveis, tema escuro
```

## Decisões e trade-offs registrados

| Decisão | Alternativa rejeitada | Razão |
|---|---|---|
| Astro como framework | Next.js, HTML puro | Equilíbrio entre simplicidade e poder; melhor para sites de conteúdo |
| GitHub Pages como host | Vercel, Netlify | Gratuito, integrado ao repo, sem vendor lock-in |
| Cytoscape.js para grafos | D3 force-directed | Filtros por seletor CSS-like, layouts plug-and-play |
| CSV para dados de grafo | JSON, banco | Editável manualmente, versionável, importável em NetworkX/Gephi |
| MIT + CC BY-SA dual licensing | Single license | Código pode ser reusado livremente; conteúdo educacional protege contra apropriação |
| Português como idioma primário | Inglês | Público primário é Brasil; i18n é roadmap futuro |

## Roadmap de evolução

Ver issues abertas no repositório com tag `roadmap` para o estado atual do plano.
