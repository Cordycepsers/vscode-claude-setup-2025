

# VS Code & Claude Development Setup (2025)

Complete configuration for Python, Node.js, React, and TypeScript development with VS Code, Claude Desktop, and Claude Code.

---

## 📁 Files Overview

| File | Purpose | Location |
|------|---------|----------|
| `settings.json` | VS Code editor settings | User Settings |
| `install-vscode-extensions.sh` | Install all extensions | Run in Terminal |
| `vscode-mcp.json` | MCP servers for VS Code | User MCP Config |
| `claude_desktop_config.json` | MCP servers for Claude Desktop | See below |
| `project-mcp.json` | MCP servers for Claude Code | `.mcp.json` in project |
| `.devcontainer/` | Containerized dev environment | Project root |

---

## 🔄 Reinstall VS Code (Clean Install on Mac)

If you need a fresh start, follow these steps to completely remove and reinstall VS Code.

### Step 1: Quit VS Code

```bash
# Force quit if needed
killall "Visual Studio Code" 2>/dev/null
```

### Step 2: Remove VS Code Application

```bash
rm -rf /Applications/Visual\ Studio\ Code.app
```

### Step 3: Remove All User Data (for clean install)

```bash
# Settings, keybindings, snippets
rm -rf ~/Library/Application\ Support/Code

# Cached data
rm -rf ~/Library/Caches/com.microsoft.VSCode

# Extensions
rm -rf ~/.vscode

# Saved state
rm -rf ~/Library/Saved\ Application\ State/com.microsoft.VSCode.savedState

# Logs
rm -rf ~/Library/Logs/Code
```

**Or run all at once:**

```bash
rm -rf /Applications/Visual\ Studio\ Code.app \
       ~/Library/Application\ Support/Code \
       ~/Library/Caches/com.microsoft.VSCode \
       ~/.vscode \
       ~/Library/Saved\ Application\ State/com.microsoft.VSCode.savedState \
       ~/Library/Logs/Code
```

### Step 4: Reinstall VS Code

**Option A - Download from website:**
1. Go to [code.visualstudio.com](https://code.visualstudio.com)
2. Download the Mac version (Apple Silicon or Intel)
3. Open the `.zip` file
4. Drag `Visual Studio Code.app` to Applications folder

**Option B - Using Homebrew (recommended):**

```bash
# Install Homebrew if not installed
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install VS Code
brew install --cask visual-studio-code
```

### Step 5: Enable CLI Command

After installing, enable the `code` command in Terminal:

1. Open VS Code
2. Press `Cmd+Shift+P`
3. Type: `Shell Command: Install 'code' command in PATH`
4. Press Enter

Now you can open files/folders with:
```bash
code .                    # Open current folder
code myfile.js            # Open specific file
code ~/Projects/myapp     # Open specific folder
```

---

## 🚀 Quick Start

### Step 1: Install VS Code Extensions

```bash
# Download and run the script
chmod +x install-vscode-extensions.sh
./install-vscode-extensions.sh
```

**Or install manually** - Press `Cmd+Shift+X` and search for:
- Python
- Pylance
- Ruff
- ESLint
- Prettier
- GitLens
- Error Lens
- Material Icon Theme

### Step 2: Apply VS Code Settings

1. Press `Cmd+Shift+P` (Mac) or `Ctrl+Shift+P` (Windows/Linux)
2. Type: `Preferences: Open User Settings (JSON)`
3. Paste contents of `settings.json`
4. Save the file

### Step 3: Configure MCP Servers (Optional)

See [MCP Configuration](#-mcp-configuration) section below.

---

## 📝 File Details

### settings.json

**Location:** `~/Library/Application Support/Code/User/settings.json`

**How to apply:**
```
Cmd+Shift+P → "Preferences: Open User Settings (JSON)" → Paste → Save
```

**Key features:**
- Format on save enabled
- Ruff for Python (linting + formatting)
- Prettier for JS/TS/React
- ESLint integration
- Font ligatures with Fira Code
- Bracket pair colorization
- File nesting (groups related files)
- Performance optimizations (excludes node_modules, __pycache__, etc.)

**Language-specific settings:**

| Language | Tab Size | Formatter | Linter |
|----------|----------|-----------|--------|
| Python | 4 | Ruff | Ruff |
| JavaScript | 2 | Prettier | ESLint |
| TypeScript | 2 | Prettier | ESLint |
| React (JSX/TSX) | 2 | Prettier | ESLint |
| JSON | 2 | Prettier | - |
| HTML/CSS | 2 | Prettier | - |

---

### install-vscode-extensions.sh

**How to use:**
```bash
# Make executable
chmod +x install-vscode-extensions.sh

# Run
./install-vscode-extensions.sh
```

**Installed extensions (40+):**

| Category | Extensions |
|----------|------------|
| **Python** | Python, Pylance, Ruff, Debugpy, Jupyter |
| **JavaScript/React** | ESLint, Prettier, React Snippets, Import Cost, Tailwind CSS |
| **Node.js** | NPM Intellisense, NPM Scripts |
| **Git** | GitLens, Git Graph, GitHub Pull Requests |
| **Productivity** | Error Lens, Todo Tree, Code Spell Checker, Path Intellisense |
| **UI/Theme** | Material Icon Theme, Better Comments, Indent Rainbow |
| **Web Dev** | Live Server, Thunder Client, REST Client |
| **Docker** | Docker, Remote Containers, Remote SSH |
| **AI** | GitHub Copilot, Copilot Chat |

**Also removes conflicting extensions:**
- ~~Beautify~~ (use Prettier)
- ~~Black Formatter~~ (use Ruff)
- ~~isort~~ (use Ruff)
- ~~Flake8~~ (use Ruff)
- ~~Pylint~~ (use Ruff)
- ~~Bracket Pair Colorizer~~ (built into VS Code)

---

## 🔌 MCP Configuration

MCP (Model Context Protocol) connects AI assistants to external tools and data.

### For VS Code (GitHub Copilot)

**File:** `vscode-mcp.json`

**Location:** 
```
Cmd+Shift+P → "MCP: Open User Configuration" → Paste → Save
```

**Included servers:**

| Server | Purpose |
|--------|---------|
| `filesystem` | Read/write local files |
| `git` | Git repository operations |
| `github` | GitHub API (PRs, issues, repos) |
| `fetch` | Fetch web content |
| `brave-search` | Privacy-focused web search |
| `sequential-thinking` | Step-by-step reasoning |
| `memory` | Persistent knowledge graph |
| `postgres` | PostgreSQL database |
| `sqlite` | SQLite database |
| `playwright` | Browser automation |
| `puppeteer` | Web scraping |
| `time` | Time/timezone operations |

**Required API keys:**
- GitHub Personal Access Token → [Get here](https://github.com/settings/tokens)
- Brave Search API Key → [Get here](https://brave.com/search/api/) (free tier: 2000 queries/month)

---

### For Claude Desktop

**File:** `claude_desktop_config.json`

**Location:**
```bash
# macOS
~/Library/Application Support/Claude/claude_desktop_config.json

# Windows
%APPDATA%\Claude\claude_desktop_config.json

# Linux
~/.config/Claude/claude_desktop_config.json
```

**How to apply:**
```bash
# macOS - Create directory if needed
mkdir -p ~/Library/Application\ Support/Claude

# Copy file
cp claude_desktop_config.json ~/Library/Application\ Support/Claude/

# Edit to add your credentials
nano ~/Library/Application\ Support/Claude/claude_desktop_config.json
```

**Replace these placeholders:**
- `<YOUR_GITHUB_TOKEN_HERE>` - Your GitHub PAT
- `<YOUR_BRAVE_API_KEY_HERE>` - Your Brave API key
- `YOUR_USERNAME` - Your macOS username
- Other optional keys for Slack, Notion, Google Drive

**Restart Claude Desktop after editing.**

---

### For Claude Code (Project-Level)

**File:** `project-mcp.json` → rename to `.mcp.json`

**Location:** Project root directory

```bash
# Copy to your project
cp project-mcp.json /path/to/your/project/.mcp.json
```

**Set environment variable for GitHub token:**
```bash
# Add to ~/.zshrc or ~/.bashrc
export GITHUB_TOKEN="ghp_xxxxxxxxxxxx"
```

**CLI commands:**
```bash
# List servers
claude mcp list

# Add server
claude mcp add github --scope user

# Remove server
claude mcp remove github

# Test server
claude mcp get github
```

---

## 🐳 Dev Container Setup

Containerized development environment with Python, Node.js, and optional services.

### Files

```
.devcontainer/
├── devcontainer.json          # Main config (standalone)
├── devcontainer-compose.json  # Config with services
├── Dockerfile                 # Container image
├── docker-compose.yml         # PostgreSQL, Redis services
├── post-create.sh             # Setup script (runs once)
├── post-start.sh              # Startup script (runs each time)
└── README.md                  # Documentation
```

### Installation

1. **Extract** `devcontainer.zip`
2. **Rename** folder to `.devcontainer`
3. **Move** to your project root
4. **Choose option:**
   - **Standalone:** Use `devcontainer.json` as-is
   - **With services:** Replace `devcontainer.json` with `devcontainer-compose.json`
5. **Open** project in VS Code
6. **Run:** `Cmd+Shift+P` → "Dev Containers: Reopen in Container"

### What's Included

| Tool | Version |
|------|---------|
| Python | 3.12 |
| Node.js | 22 |
| npm, pnpm, yarn | Latest |
| uv, poetry, pdm | Latest |
| Ruff, Prettier, ESLint | Pre-configured |

### Services (docker-compose option)

| Service | Port | Connection |
|---------|------|------------|
| PostgreSQL 16 | 5432 | `postgresql://postgres:postgres@postgres:5432/devdb` |
| Redis 7 | 6379 | `redis://redis:6379` |

### Forwarded Ports

| Port | Use |
|------|-----|
| 3000 | React / Next.js |
| 5000 | Flask |
| 5173 | Vite |
| 8000 | Django / FastAPI |
| 8080 | Generic web server |

**With `devcontainer-compose.json`, `5432` (PostgreSQL) and `6379` (Redis) are also forwarded.**

---

## 🔑 API Keys Reference

| Service | Get Key | Free Tier |
|---------|---------|-----------|
| GitHub | [github.com/settings/tokens](https://github.com/settings/tokens) | Unlimited |
| Brave Search | [brave.com/search/api](https://brave.com/search/api/) | 2,000/month |
| Slack | [api.slack.com/apps](https://api.slack.com/apps) | Yes |
| Notion | [notion.so/my-integrations](https://www.notion.so/my-integrations) | Yes |
| Google Drive | [console.cloud.google.com](https://console.cloud.google.com) | Yes |

### GitHub Token Scopes

When creating your GitHub PAT, select:
- `repo` - Full control of private repositories
- `read:org` - Read org membership
- `gist` - Create gists (optional)

---

## 📂 Project Structure Recommendation

```
your-project/
├── .devcontainer/           # Dev container config
│   ├── devcontainer.json
│   ├── Dockerfile
│   └── ...
├── .vscode/                 # Workspace settings (optional)
│   └── settings.json        # Project-specific overrides
├── .mcp.json                # Claude Code MCP config
├── .env                     # Environment variables
├── .gitignore
├── package.json             # Node.js
├── pyproject.toml           # Python
└── README.md
```

---

## 🛠️ Troubleshooting

### VS Code Settings Not Working

1. Check JSON syntax (use [jsonlint.com](https://jsonlint.com))
2. Ensure you're editing User Settings, not Workspace
3. Restart VS Code

### Extensions Not Installing

```bash
# Check if code CLI is available
which code

# If not found, install it:
# Open VS Code → Cmd+Shift+P → "Shell Command: Install 'code' command in PATH"

# Alternative: specify full path
/Applications/Visual\ Studio\ Code.app/Contents/Resources/app/bin/code --install-extension ms-python.python
```

### MCP Servers Not Starting

```bash
# Check Node.js is installed
node --version  # Should be 18+

# Check uv is installed (for Python servers)
pip install uv

# Test a server manually
npx -y @modelcontextprotocol/server-github
```

### Dev Container Not Building

1. Ensure Docker Desktop is running
2. Check Docker has enough resources (RAM/CPU)
3. Try rebuilding: `Cmd+Shift+P` → "Dev Containers: Rebuild Container"

### VS Code is Slow or Buggy

Try a clean reinstall (see [Reinstall VS Code](#-reinstall-vs-code-clean-install-on-mac) section above).

---

## 🍺 Install Prerequisites (macOS)

```bash
# Install Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install Node.js
brew install node

# Install Python
brew install python@3.12

# Install uv (fast Python package manager)
brew install uv

# Install Docker Desktop
brew install --cask docker

# Install VS Code
brew install --cask visual-studio-code

# Install Claude Desktop (if available)
brew install --cask claude
```

---

## 📚 Resources

- [VS Code Documentation](https://code.visualstudio.com/docs)
- [MCP Protocol](https://modelcontextprotocol.io)
- [MCP Servers Repository](https://github.com/modelcontextprotocol/servers)
- [Dev Containers](https://containers.dev)
- [Ruff Documentation](https://docs.astral.sh/ruff/)
- [Prettier Documentation](https://prettier.io/docs/en/)

---

## 📄 License

These configuration files are provided as templates. Customize for your needs.
