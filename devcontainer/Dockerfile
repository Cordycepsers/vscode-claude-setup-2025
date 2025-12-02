# ╔══════════════════════════════════════════════════════════════════════════╗
# ║           DEV CONTAINER DOCKERFILE - 2025 EDITION                         ║
# ║       Python + Node.js + React Full-Stack Development                     ║
# ╚══════════════════════════════════════════════════════════════════════════╝

ARG VARIANT="3.12"
FROM mcr.microsoft.com/devcontainers/python:${VARIANT}

# Node.js version
ARG NODE_VERSION="22"

# Install Node.js
RUN if [ "${NODE_VERSION}" != "none" ]; then \
    curl -fsSL https://deb.nodesource.com/setup_${NODE_VERSION}.x | bash - \
    && apt-get install -y nodejs \
    && npm install -g npm@latest; \
    fi

# Install additional system packages
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
        # Build essentials
        build-essential \
        # Database clients
        postgresql-client \
        redis-tools \
        # Utilities
        curl \
        wget \
        vim \
        nano \
        htop \
        tree \
        jq \
        unzip \
        # Git utilities
        git-lfs \
        # SSL/TLS
        ca-certificates \
        # Graphics (for some Python libs)
        libcairo2-dev \
        libgirepository1.0-dev \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install global npm packages
RUN npm install -g \
    pnpm \
    yarn \
    typescript \
    ts-node \
    nodemon \
    create-react-app \
    create-next-app \
    vite \
    @anthropic-ai/claude-code \
    eslint \
    prettier

# Install Python tools globally
RUN pip install --no-cache-dir \
    uv \
    pipx \
    poetry \
    pdm

# Install Python dev tools via pipx (isolated)
RUN pipx install ruff \
    && pipx install black \
    && pipx install mypy \
    && pipx install pytest \
    && pipx install pre-commit \
    && pipx install httpie \
    && pipx install cookiecutter

# Ensure pipx binaries are in PATH
ENV PATH="/root/.local/bin:${PATH}"

# Set Python defaults
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

# Create workspace directory
WORKDIR /workspace

# Switch to non-root user
USER vscode

# Ensure pipx works for vscode user
RUN pipx ensurepath

# Set default shell to zsh
ENV SHELL=/bin/zsh
