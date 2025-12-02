#!/bin/bash
# ╔══════════════════════════════════════════════════════════════════════════╗
# ║                    POST-START SCRIPT                                       ║
# ║           Runs every time the container starts                             ║
# ╚══════════════════════════════════════════════════════════════════════════╝

echo "🔄 Container started!"

# Activate Python virtual environment if it exists
if [ -d ".venv" ]; then
    echo "🐍 Python virtual environment available at .venv"
fi

# Show helpful info
echo ""
echo "════════════════════════════════════════════════════════════════"
echo "🚀 Development Environment Ready!"
echo ""
echo "Forwarded Ports:"
echo "  3000 - React/Next.js"
echo "  5000 - Flask"
echo "  5173 - Vite"
echo "  8000 - Django/FastAPI"
echo "  8080 - Web Server"
echo ""
echo "Tips:"
echo "  - Use 'code .' to open VS Code"
echo "  - Use 'Cmd+Shift+P' > 'Ports' to see forwarded ports"
echo "════════════════════════════════════════════════════════════════"
