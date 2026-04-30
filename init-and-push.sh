#!/bin/bash
# init-and-push.sh — Inicializa o git, faz primeiro commit e sobe para o GitHub
# Pré-requisitos: git instalado, gh CLI instalado e autenticado (gh auth login)

set -e

REPO_NAME="sus-atlas"
DESCRIPTION="Atlas visual interativo do Sistema Único de Saúde brasileiro"

echo "🩺 Inicializando o projeto SUS Atlas..."
echo ""

# 1. Inicializar git
if [ ! -d ".git" ]; then
  echo "📦 Inicializando repositório git..."
  git init -b main
else
  echo "ℹ️  Repositório git já inicializado"
fi

# 2. Adicionar tudo
echo "📥 Adicionando arquivos..."
git add .

# 3. Primeiro commit
if ! git rev-parse HEAD &>/dev/null; then
  echo "💾 Fazendo primeiro commit..."
  git commit -m "feat: estrutura inicial do SUS Atlas

- Setup Astro com configuração para GitHub Pages
- Layout base, página index com catálogo de visualizações
- Primeira visualização: Teia de Cuidado Interligado (35 nós, 73+ arestas)
- Documentação: README, CONTRIBUTING, arquitetura, fontes, glossário
- Licenciamento dual: MIT (código) + CC BY-SA 4.0 (conteúdo)
- GitHub Action para deploy automático no GitHub Pages"
else
  echo "ℹ️  Commits já existem, pulando primeiro commit"
fi

# 4. Criar repo no GitHub via gh CLI
if command -v gh &>/dev/null; then
  echo ""
  echo "🚀 Criando repositório público no GitHub..."

  if gh repo view "$REPO_NAME" &>/dev/null; then
    echo "ℹ️  Repositório $REPO_NAME já existe na sua conta"
  else
    gh repo create "$REPO_NAME" \
      --public \
      --description "$DESCRIPTION" \
      --source=. \
      --remote=origin \
      --push
    echo "✅ Repositório criado e código enviado!"
  fi

  echo ""
  echo "⚙️  Habilitando GitHub Pages..."
  gh api -X POST "/repos/$(gh api user --jq .login)/$REPO_NAME/pages" \
    -f "build_type=workflow" 2>/dev/null || echo "ℹ️  GitHub Pages provavelmente já habilitado"

  REPO_URL=$(gh repo view --json url --jq .url)
  USER=$(gh api user --jq .login)

  echo ""
  echo "✨ Pronto!"
  echo ""
  echo "📂 Repositório: $REPO_URL"
  echo "🌐 Site (após primeiro deploy): https://$USER.github.io/$REPO_NAME"
  echo ""
  echo "Próximos passos:"
  echo "  1. Aguardar o GitHub Action terminar (~2 min) — ver em $REPO_URL/actions"
  echo "  2. Acessar o site quando o badge ficar verde"
  echo "  3. Compartilhar! 🚀"
else
  echo ""
  echo "⚠️  GitHub CLI (gh) não encontrado."
  echo ""
  echo "Para subir manualmente:"
  echo "  1. Crie um repo público chamado '$REPO_NAME' em github.com/new"
  echo "  2. Execute:"
  echo "     git remote add origin git@github.com:SEU_USUARIO/$REPO_NAME.git"
  echo "     git push -u origin main"
  echo "  3. Habilite GitHub Pages em Settings → Pages → Source: GitHub Actions"
  echo ""
  echo "Ou instale o gh CLI: https://cli.github.com/"
fi
