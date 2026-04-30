# Como contribuir com o SUS Atlas

Obrigado pelo interesse em contribuir! Este projeto se beneficia de várias formas de colaboração — não apenas código.

## 🎯 Tipos de contribuição

### 📝 Correções e revisões de conteúdo

A precisão técnica é fundamental. Se você identificar:

- Erro factual em uma visualização ou texto;
- Atualização normativa (lei nova, portaria revogada, etc.);
- Imprecisão conceitual em um modelo;
- Tradução ou redação que pode ser melhorada;

→ **Abra uma issue** descrevendo o problema, com link para a fonte oficial que sustenta a correção.

### 💡 Novas visualizações ou tópicos

Se você identifica um tema relevante do SUS que ainda não está coberto:

→ **Abra uma issue** com a tag `nova-visualizacao`, descrevendo:
- Qual conceito/tema precisa ser visualizado;
- Que tipo de visualização parece adequado (grafo, fluxograma, timeline, mapa, etc.);
- Quais fontes embasam o tema.

### 🐛 Bugs e melhorias técnicas

Bugs visuais, problemas de performance, melhorias de acessibilidade, suporte a dispositivos:

→ **Abra uma issue** com tag `bug` ou `melhoria` e descrição clara para reproduzir.

### 🌍 Traduções

O atlas pode ser muito útil para outros sistemas de saúde latino-americanos (especialmente em espanhol). Se você quer ajudar:

→ **Abra uma issue** com tag `i18n` e indique qual idioma quer trabalhar.

## 🛠️ Fluxo de contribuição via Pull Request

1. **Faça um fork** do repositório;
2. **Crie uma branch** com nome descritivo: `feat/timeline-marco-legal` ou `fix/correcao-renases`;
3. **Faça suas alterações** seguindo as convenções abaixo;
4. **Teste localmente** com `npm run dev` e `npm run build`;
5. **Abra um Pull Request** referenciando a issue relacionada (se houver).

### Convenções de commit

Seguimos [Conventional Commits](https://www.conventionalcommits.org/pt-br/) com escopo:

```
feat(jornadas): adiciona jornada da pessoa com deficiência
fix(teia): corrige aresta UPA → hospital com fluxo invertido
docs(readme): atualiza lista de visualizações disponíveis
content(financiamento): atualiza emenda 95 com revogação de 2023
refactor(componentes): extrai parser CSV para src/lib
```

Tipos comuns: `feat`, `fix`, `docs`, `content`, `refactor`, `style`, `test`, `chore`.

### Padrões de código

- **Componentes Astro** em PascalCase: `GrafoTeia.astro`;
- **Páginas** em kebab-case nas rotas, agrupadas por categoria: `src/pages/financiamento/blocos.astro`;
- **Dados** em CSV ou JSON, sempre com cabeçalho/schema documentado em `docs/`;
- **Acessibilidade** — alt text em imagens, contraste adequado, navegação por teclado em componentes interativos;
- **Modo escuro** — toda visualização deve funcionar bem em modo claro e escuro.

### Padrões de conteúdo

- **Citação obrigatória de fonte** — toda afirmação factual sobre o SUS deve referenciar lei, portaria, decreto ou bibliografia acadêmica;
- **Linguagem clara** — público alvo são alunos e profissionais, não juristas; preferir clareza a tecnicismo desnecessário;
- **Neutralidade** — o atlas descreve o SUS como ele é (e como deveria ser segundo a norma), não defende ou critica políticas específicas;
- **Português brasileiro** — variante padrão, com termos técnicos do SUS em português (RAS, APS, RUE, etc.).

## 🧭 Estrutura para novos infográficos

Cada nova visualização deve ter:

1. **Página dedicada** em `src/pages/<categoria>/<slug>.astro`;
2. **Dados separados** em `src/data/<categoria>/<slug>.csv` ou `.json`;
3. **Conteúdo descritivo** em `src/content/<slug>.md` (intro, contexto, fontes);
4. **Card no índice** em `src/pages/index.astro`;
5. **Entrada na seção correspondente** do `README.md`.

## 🤔 Dúvidas?

Abra uma issue marcando como `pergunta` ou entre em contato direto com o mantenedor:

📧 jailtoncarlos@gmail.com
🔗 [LinkedIn](https://www.linkedin.com/in/jailtoncarlos)

Toda contribuição construtiva é bem-vinda. 🤝
