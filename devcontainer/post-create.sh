#!/bin/bash
# ╔══════════════════════════════════════════════════════════════════════════╗
# ║                    POST-CREATE SCRIPT                                      ║
# ║           Runs once after the container is created                         ║
# ╚══════════════════════════════════════════════════════════════════════════╝

set -e

echo "🚀 Running post-create setup..."

# ─────────────────────────────────────────────────────────────────────────────
# PYTHON SETUP
# ─────────────────────────────────────────────────────────────────────────────
if [ -f "requirements.txt" ] || [ -f "pyproject.toml" ] || [ -f "setup.py" ]; then
    echo "📦 Setting up Python environment..."
    
    # Create virtual environment if it doesn't exist
    if [ ! -d ".venv" ]; then
        python -m venv .venv
    fi
    
    # Activate virtual environment
    source .venv/bin/activate
    
    # Upgrade pip
    pip install --upgrade pip wheel setuptools
    
    # Install dependencies
    if [ -f "requirements.txt" ]; then
        echo "📦 Installing from requirements.txt..."
        pip install -r requirements.txt
    fi
    
    if [ -f "requirements-dev.txt" ]; then
        echo "📦 Installing dev requirements..."
        pip install -r requirements-dev.txt
    fi
    
    if [ -f "pyproject.toml" ]; then
        echo "📦 Installing from pyproject.toml..."
        if grep -q "\[tool.poetry\]" pyproject.toml; then
            poetry install
        elif grep -q "\[tool.pdm\]" pyproject.toml; then
            pdm install
        else
            pip install -e ".[dev]" 2>/dev/null || pip install -e .
        fi
    fi
    
    echo "✅ Python setup complete!"
fi

# ─────────────────────────────────────────────────────────────────────────────
# NODE.JS SETUP
# ─────────────────────────────────────────────────────────────────────────────
if [ -f "package.json" ]; then
    echo "📦 Setting up Node.js environment..."
    
    # Detect package manager
    if [ -f "pnpm-lock.yaml" ]; then
        echo "📦 Installing with pnpm..."
        pnpm install
    elif [ -f "yarn.lock" ]; then
        echo "📦 Installing with yarn..."
        yarn install
    else
        echo "📦 Installing with npm..."
        npm install
    fi
    
    echo "✅ Node.js setup complete!"
fi

# ─────────────────────────────────────────────────────────────────────────────
# GIT SETUP
# ─────────────────────────────────────────────────────────────────────────────
echo "🔧 Configuring Git..."

# Set up git config if not already set
if [ -z "$(git config --global user.email)" ]; then
    echo "⚠️  Git email not set. Run: git config --global user.email 'your@email.com'"
fi

if [ -z "$(git config --global user.name)" ]; then
    echo "⚠️  Git name not set. Run: git config --global user.name 'Your Name'"
fi

# Enable git hooks
git config --local core.hooksPath .git/hooks 2>/dev/null || true

# Install pre-commit hooks if config exists
if [ -f ".pre-commit-config.yaml" ]; then
    echo "📦 Installing pre-commit hooks..."
    pre-commit install
fi

# ─────────────────────────────────────────────────────────────────────────────
# ENVIRONMENT FILES
# ─────────────────────────────────────────────────────────────────────────────
if [ -f ".env.example" ] && [ ! -f ".env" ]; then
    echo "📄 Creating .env from .env.example..."
    cp .env.example .env
    echo "⚠️  Remember to update .env with your values!"
fi

# ─────────────────────────────────────────────────────────────────────────────
# DATABASE SETUP (if using Docker Compose services)
# ─────────────────────────────────────────────────────────────────────────────
# Uncomment if you need to wait for database
# echo "⏳ Waiting for database..."
# sleep 5

echo ""
echo "════════════════════════════════════════════════════════════════"
echo "✅ Dev container setup complete!"
echo ""
echo "Quick commands:"
echo "  Python:  source .venv/bin/activate"
echo "  Node:    npm run dev / pnpm dev / yarn dev"
echo "  Tests:   pytest / npm test"
echo "════════════════════════════════════════════════════════════════"
