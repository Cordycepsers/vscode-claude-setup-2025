#!/bin/bash

# ╔══════════════════════════════════════════════════════════════════════════╗
# ║           VS CODE EXTENSIONS INSTALLER - 2025 EDITION                     ║
# ║       For Python, Node.js, React & TypeScript Development                 ║
# ╚══════════════════════════════════════════════════════════════════════════╝
#
# Usage: chmod +x install-vscode-extensions.sh && ./install-vscode-extensions.sh

echo "🚀 Installing VS Code Extensions..."
echo "=================================="

# ─────────────────────────────────────────────────────────────────────────────
# PYTHON
# ─────────────────────────────────────────────────────────────────────────────
echo ""
echo "📦 Installing Python extensions..."
code --install-extension ms-python.python
code --install-extension ms-python.vscode-pylance
code --install-extension charliermarsh.ruff
code --install-extension ms-python.debugpy
code --install-extension ms-toolsai.jupyter
code --install-extension ms-toolsai.jupyter-keymap
code --install-extension ms-toolsai.jupyter-renderers

# ─────────────────────────────────────────────────────────────────────────────
# JAVASCRIPT / TYPESCRIPT / REACT
# ─────────────────────────────────────────────────────────────────────────────
echo ""
echo "📦 Installing JavaScript/TypeScript/React extensions..."
code --install-extension dbaeumer.vscode-eslint
code --install-extension esbenp.prettier-vscode
code --install-extension dsznajder.es7-react-js-snippets
code --install-extension formulahendry.auto-rename-tag
code --install-extension steoates.autoimport
code --install-extension christian-kohler.path-intellisense
code --install-extension wix.vscode-import-cost
code --install-extension bradlc.vscode-tailwindcss
code --install-extension styled-components.vscode-styled-components
code --install-extension ms-vscode.vscode-typescript-next

# ─────────────────────────────────────────────────────────────────────────────
# NODE.JS
# ─────────────────────────────────────────────────────────────────────────────
echo ""
echo "📦 Installing Node.js extensions..."
code --install-extension christian-kohler.npm-intellisense
code --install-extension eg2.vscode-npm-script

# ─────────────────────────────────────────────────────────────────────────────
# GIT & VERSION CONTROL
# ─────────────────────────────────────────────────────────────────────────────
echo ""
echo "📦 Installing Git extensions..."
code --install-extension eamodio.gitlens
code --install-extension mhutchie.git-graph
code --install-extension github.vscode-pull-request-github

# ─────────────────────────────────────────────────────────────────────────────
# CODE QUALITY & PRODUCTIVITY
# ─────────────────────────────────────────────────────────────────────────────
echo ""
echo "📦 Installing productivity extensions..."
code --install-extension usernamehw.errorlens
code --install-extension streetsidesoftware.code-spell-checker
code --install-extension gruntfuggly.todo-tree
code --install-extension wayou.vscode-todo-highlight
code --install-extension editorconfig.editorconfig
code --install-extension mikestead.dotenv

# ─────────────────────────────────────────────────────────────────────────────
# UI & THEMES
# ─────────────────────────────────────────────────────────────────────────────
echo ""
echo "📦 Installing UI/Theme extensions..."
code --install-extension pkief.material-icon-theme
code --install-extension aaron-bond.better-comments
code --install-extension oderwat.indent-rainbow

# ─────────────────────────────────────────────────────────────────────────────
# WEB DEVELOPMENT
# ─────────────────────────────────────────────────────────────────────────────
echo ""
echo "📦 Installing web development extensions..."
code --install-extension ritwickdey.liveserver
code --install-extension humao.rest-client
code --install-extension rangav.vscode-thunder-client
code --install-extension ecmel.vscode-html-css

# ─────────────────────────────────────────────────────────────────────────────
# DOCKER & REMOTE
# ─────────────────────────────────────────────────────────────────────────────
echo ""
echo "📦 Installing Docker & Remote extensions..."
code --install-extension ms-azuretools.vscode-docker
code --install-extension ms-vscode-remote.remote-containers
code --install-extension ms-vscode-remote.remote-ssh

# ─────────────────────────────────────────────────────────────────────────────
# AI ASSISTANTS (Optional - uncomment if you have licenses)
# ─────────────────────────────────────────────────────────────────────────────
echo ""
echo "📦 Installing AI extensions..."
code --install-extension github.copilot
code --install-extension github.copilot-chat

# ─────────────────────────────────────────────────────────────────────────────
# UNINSTALL CONFLICTING/DEPRECATED EXTENSIONS
# ─────────────────────────────────────────────────────────────────────────────
echo ""
echo "🗑️  Removing conflicting extensions..."
code --uninstall-extension hookyqr.beautify 2>/dev/null
code --uninstall-extension ms-python.isort 2>/dev/null
code --uninstall-extension ms-python.black-formatter 2>/dev/null
code --uninstall-extension ms-python.flake8 2>/dev/null
code --uninstall-extension ms-python.pylint 2>/dev/null
code --uninstall-extension coenraads.bracket-pair-colorizer-2 2>/dev/null

echo ""
echo "=================================="
echo "✅ All extensions installed!"
echo ""
echo "Next steps:"
echo "1. Restart VS Code"
echo "2. Open settings: Cmd+Shift+P → 'Preferences: Open User Settings (JSON)'"
echo "3. Paste your settings.json contents"
echo ""
