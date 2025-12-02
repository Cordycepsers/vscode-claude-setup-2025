# Dev Container Setup

Containerized development environment for Python, Node.js, and React.

## Quick Start

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/)
2. Install VS Code extension: `ms-vscode-remote.remote-containers`
3. Copy `.devcontainer` folder to your project root
4. Open project in VS Code
5. Press `Cmd+Shift+P` → "Dev Containers: Reopen in Container"

## Files

```
.devcontainer/
├── devcontainer.json      # Main config (standalone)
├── devcontainer-compose.json  # Config with services (rename to use)
├── Dockerfile             # Container image
├── docker-compose.yml     # Additional services
├── post-create.sh         # Runs once after creation
└── post-start.sh          # Runs on every start
```

## Two Options

### Option 1: Standalone (No Services)

Use `devcontainer.json` as-is. Good for simple projects.

### Option 2: With Database Services

1. Rename `devcontainer-compose.json` to `devcontainer.json`
2. Includes PostgreSQL and Redis automatically

## Included Tools

### Python

- Python 3.12
- uv, pip, poetry, pdm
- ruff, mypy, pytest
- Pylance language server

### Node.js

- Node.js 22
- npm, pnpm, yarn
- TypeScript, ESLint, Prettier

### Services (Option 2)

- PostgreSQL 16
- Redis 7

## Forwarded Ports

| Port | Service          |
| ---- | ---------------- |
| 3000 | React / Next.js  |
| 5000 | Flask            |
| 5173 | Vite             |
| 5432 | PostgreSQL       |
| 6379 | Redis            |
| 8000 | Django / FastAPI |
| 8080 | Web Server       |

## Environment Variables

Set in container:

```
DATABASE_URL=postgresql://postgres:postgres@postgres:5432/devdb
REDIS_URL=redis://redis:6379
```

## Customization

### Change Python Version

Edit `devcontainer.json`:

```json
"args": {
  "VARIANT": "3.11"
}
```

### Change Node Version

Edit `devcontainer.json`:

```json
"args": {
  "NODE_VERSION": "20"
}
```

### Add Extensions

Edit `customizations.vscode.extensions` array in `devcontainer.json`.

### Add Services

Uncomment MongoDB or Mailhog in `docker-compose.yml`.

## Commands

```bash
# Rebuild container
Cmd+Shift+P → "Dev Containers: Rebuild Container"

# View logs
Cmd+Shift+P → "Dev Containers: Show Container Log"

# Open terminal
Ctrl+` or Cmd+`
```

**Forwarded Ports (configured in `.devcontainer/devcontainer.json`)**

- `3000` — React / Next.js (label: React/Next.js)
- `5173` — Vite (label: Vite)
- `5000` — Flask (label: Flask)
- `8000` — Django / FastAPI (label: Django/FastAPI)
- `8080` — Generic web server (label: Web Server)

When a service inside the container listens on one of these ports, VS Code will auto-forward it. Use the "Ports" view (⇧⌘P → "Ports: Focus on Ports View") to inspect and open forwarded ports in the browser.

**Common run commands (examples)**

- Node (React / Vite):

```bash
# inside container
npm install
npm run dev
# or
pnpm install
pnpm dev
```

- Python (Flask):

```bash
# inside container (activate venv if created)
source .venv/bin/activate
export FLASK_APP=app.py
flask run --host=0.0.0.0 --port=5000
```

- Python (FastAPI / Uvicorn):

```bash
uvicorn app:app --host 0.0.0.0 --port 8000 --reload
```

- Django:

```bash
python manage.py runserver 0.0.0.0:8000
```

**Useful Dev Container commands**

- Show build log in VS Code: ⇧⌘P → `Dev Containers: Show Log`
- Rebuild container: ⇧⌘P → `Dev Containers: Rebuild Container`
- Open the forwarded ports view: ⇧⌘P → `Ports: Focus on Ports View`

**If something fails**

- If extension installation or build errors appear, open the Dev Containers log and copy the failure message.
- If containers fail to start, increase Docker Desktop resources (Preferences → Resources).

**Customize**

- To change ports, edit `/.devcontainer/devcontainer.json` → `forwardPorts` and `portsAttributes`.
- To add/remove extensions, edit `/.vscode/extensions.json` or `customizations.vscode.extensions` in `devcontainer.json`.

# Install devcontainer CLI (one of these)
npm install -g @devcontainers/cli
# or (Homebrew)
brew install --cask docker
brew tap devcontainers/devcontainers
brew install --cask devcontainers
# Then
devcontainer up --workspace-folder "/path/to/your/project"
```
