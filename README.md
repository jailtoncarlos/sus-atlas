# 🩺 SUS Atlas

> **Atlas visual interativo do Sistema Único de Saúde brasileiro** — visualizações didáticas que transformam a complexidade do SUS em ferramentas navegáveis para estudo, ensino e gestão.

[![License: MIT](https://img.shields.io/badge/Code%20License-MIT-blue.svg)](LICENSE)
[![License: CC BY-SA 4.0](https://img.shields.io/badge/Content%20License-CC%20BY--SA%204.0-lightgrey.svg)](LICENSE-CONTENT.md)
[![Astro](https://img.shields.io/badge/Built%20with-Astro-FF5D01.svg)](https://astro.build/)
[![Status](https://img.shields.io/badge/Status-Em%20constru%C3%A7%C3%A3o-yellow.svg)](#roadmap)

🌐 **Acesse o atlas online:** [https://jailtoncarlos.github.io/sus-atlas](https://jailtoncarlos.github.io/sus-atlas)

---

## 🎯 Sobre o projeto

O SUS é um dos maiores sistemas públicos de saúde do mundo, com regras, fluxos e estruturas multidimensionais que desafiam o entendimento mesmo de profissionais experientes. Este atlas nasce como projeto integrador da **Pós-MBA em Gestão Hospitalar e Saúde Pública** e tem três objetivos:

1. **Consolidar conhecimento** — transformar materiais didáticos densos (legislação, RENASES, portarias) em representações visuais navegáveis;
2. **Apoiar ensino e estudo** — servir como referência consultável para alunos, professores e profissionais da saúde pública;
3. **Convidar à colaboração** — abrir o conteúdo para que outros estudantes, educadores e gestores possam contribuir, adaptar e expandir.

## 📚 O que você encontra aqui

O atlas está organizado em **categorias temáticas**, cada uma com visualizações interativas específicas:

### 🏛️ Fundamentos do SUS
- Linha do tempo da Reforma Sanitária e dos marcos legais
- Princípios e diretrizes constitucionais
- Mapa dos instrumentos legais (CF/88, Leis 8.080 e 8.142, Decreto 7.508/2011)

### 🌐 Estrutura da Rede
- **[Teia de cuidado interligado](#)** — grafo policêntrico navegável da Rede de Atenção à Saúde
- As 5 dimensões da RAS (funcional, territorial, temática, integração, governança)
- Pirâmide vs rede poliárquica (modelo conceitual)

### 💰 Financiamento
- Fluxo do dinheiro (de onde vem, para onde vai)
- Vinculação constitucional (15% União, 12% Estados, 15% Municípios)
- Blocos de financiamento (Portaria 3.992/2017)
- SIOPS e transparência

### 🤝 Governança
- Pacto tripartite (União, Estados, Municípios)
- Instâncias colegiadas (CIT, CIB, CIR, Conselhos de Saúde)
- Participação social (Conferências, Conselhos)

### 🗺️ Regionalização
- Territórios sanitários aninhados
- COAP, PDR, Mapa da Saúde, PPI
- Comissões intergestoras regionais

### 🔄 Padrões de fluxo
- Encaminhamento especializado
- Urgência pré-hospitalar
- Internação eletiva
- Cuidado crônico compartilhado
- Reabilitação pós-aguda
- Cuidado paliativo
- Crise psicossocial
- Apoio diagnóstico

### 🚶 Jornadas do paciente
- Rede Cegonha — risco habitual
- AVC agudo
- Câncer de mama
- Saúde mental com crise
- Doença renal crônica

### 🕸️ Redes Temáticas (Portaria de Consolidação 3/2017)
- RAPS — Saúde Mental
- RUE — Urgência e Emergência
- Rede de Doenças Crônicas
- Rede de Cuidados à Pessoa com Deficiência
- E outras

## 🚀 Como rodar localmente

Pré-requisitos: **Node.js 20+** e **npm** instalados.

```bash
# clonar o repositório
git clone https://github.com/jailtoncarlos/sus-atlas.git
cd sus-atlas

# instalar dependências
npm install

# rodar servidor de desenvolvimento
npm run dev

# abre em http://localhost:4321
```

Para gerar o site estático para produção:

```bash
npm run build
npm run preview
```

## 🏗️ Arquitetura

O atlas é construído como **site estático** em [Astro](https://astro.build/), com componentes interativos para cada visualização. A escolha do Astro permite:

- **Performance** — HTML estático com hidratação seletiva onde houver interatividade;
- **SEO** — atlas é indexável por buscadores, importante para alcance educacional;
- **Manutenção simples** — markdown para conteúdo textual, componentes para visualizações;
- **Deploy gratuito** — GitHub Pages via GitHub Actions.

```
sus-atlas/
├─ src/
│  ├─ pages/           # rotas do site (uma por visualização)
│  ├─ components/      # componentes Astro reutilizáveis
│  ├─ layouts/         # templates de página
│  ├─ data/            # CSVs e JSONs com os dados modelados
│  ├─ content/         # conteúdo MDX (markdown + componentes)
│  ├─ lib/             # utilitários JS (parsers, helpers de grafo)
│  └─ styles/          # CSS global
├─ public/             # assets estáticos
├─ docs/               # documentação do projeto e referências
├─ .github/workflows/  # CI/CD para deploy no GitHub Pages
└─ astro.config.mjs    # configuração do Astro
```

Para detalhes da arquitetura conceitual, ver `docs/arquitetura.md`.

## 📖 Fontes e referências

O conteúdo é baseado em:

- **Constituição Federal de 1988**, especialmente os arts. 196 a 200 (Seção da Saúde);
- **Lei nº 8.080/1990** (Lei Orgânica da Saúde);
- **Lei nº 8.142/1990** (participação popular e financiamento);
- **Decreto nº 7.508/2011** (regulamentação da Lei 8.080);
- **RENASES — Relação Nacional de Ações e Serviços de Saúde** (Portaria 841/2012);
- **Portaria nº 4.279/2010** (diretrizes para organização das RAS);
- **Portaria de Consolidação nº 3/2017** (consolidação das normas sobre as redes);
- **Portaria nº 3.992/2017** (blocos de financiamento);
- **MENDES, Eugênio Vilaça** — *As Redes de Atenção à Saúde* (Brasília: OPAS, 2011);
- Materiais didáticos da Pós-MBA em Gestão Hospitalar e Saúde Pública.

Lista completa em `docs/fontes.md`.

## 🤝 Como contribuir

Contribuições são muito bem-vindas! Há várias formas de colaborar:

- **Conteúdo** — sugerir correções, novas visualizações, complementos a temas existentes;
- **Código** — melhorias de performance, acessibilidade, novos componentes;
- **Revisão técnica** — profissionais e acadêmicos revisando precisão dos modelos;
- **Tradução** — abrir o atlas para outros idiomas (espanhol especialmente útil para América Latina).

Veja `CONTRIBUTING.md` para detalhes do fluxo de contribuição.

## 📜 Licença

- **Código** licenciado sob [MIT](LICENSE) — uso livre, incluindo comercial;
- **Conteúdo educacional** (textos, diagramas, narrativas) licenciado sob [CC BY-SA 4.0](LICENSE-CONTENT.md) — atribuição + compartilhamento na mesma licença.

## 👤 Autor

**Jailton Paiva**
Analista de TI no IFRN · Pesquisador no LAIS/UFRN · CEO da TechInnova
Doutor em Engenharia Elétrica e Computação (UFRN)
Pós-MBA em Gestão Hospitalar e Saúde Pública (em andamento)

🌐 [LinkedIn](https://www.linkedin.com/in/jailtoncarlos) · 📧 jailtoncarlos@gmail.com

---

> *"Trabalhar com a saúde é saber que existe uma medida prevista por lei, que existem necessidades que precisam ser pactuadas e que precisam ser, de fato, necessidades reais à população."* — Carolina Vasconcelos
