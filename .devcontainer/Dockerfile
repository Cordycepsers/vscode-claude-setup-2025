FROM mcr.microsoft.com/devcontainers/python:3.12

# Set Node.js version (change as needed)
ARG NODE_VERSION=22

# Install system packages, Node.js, npm tools, and Python tools
RUN export DEBIAN_FRONTEND=noninteractive \
    && apt-get update \
    && apt-get -y install --no-install-recommends \
    ca-certificates \
    curl \
    gnupg \
    lsb-release \
    build-essential \
    git \
    wget \
    unzip \
    sudo \
    python3-venv \
    python3-pip \
    postgresql-client \
    redis-tools \
    vim \
    nano \
    htop \
    tree \
    jq \
    git-lfs \
    libcairo2-dev \
    libgirepository1.0-dev \
    && if [ "${NODE_VERSION}" != "none" ]; then \
    curl -fsSL https://deb.nodesource.com/setup_${NODE_VERSION}.x | bash - && \
    apt-get install -y --no-install-recommends nodejs && \
    npm install -g npm@latest; \
    fi \
    && npm install -g pnpm yarn typescript ts-node nodemon create-react-app create-next-app vite eslint prettier || true \
    && python3 -m pip install --upgrade pip pipx poetry pdm || true \
    && pipx ensurepath || true \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Ensure pipx binaries are on PATH
ENV PATH="/root/.local/bin:${PATH}"

# Python environment defaults
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

# Create and set workspace
WORKDIR /workspace

# Use non-root vscode user
USER vscode

# Ensure pipx path for vscode user
RUN pipx ensurepath || true

ENV SHELL=/bin/zsh
