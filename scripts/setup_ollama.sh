#!/usr/bin/env bash
# setup_ollama.sh  —  Install Ollama and pull common starter models
# Usage: bash scripts/setup_ollama.sh

set -e

echo "=== Ollama Setup Script ==="
echo ""

# Check if already installed
if command -v ollama &>/dev/null; then
    echo "Ollama is already installed: $(ollama --version)"
else
    echo "Installing Ollama..."
    curl -fsSL https://ollama.com/install.sh | sh
    echo "Ollama installed successfully."
fi

echo ""
echo "Available model choices:"
echo "  1) llama3.2        (2GB)  — Fast, good general use"
echo "  2) mistral         (4GB)  — High quality general"
echo "  3) codellama       (4GB)  — Code generation"
echo "  4) phi3            (2GB)  — Compact and fast"
echo "  5) Skip model download"
echo ""
read -r -p "Which model to pull? [1-5]: " choice

case $choice in
    1) ollama pull llama3.2 ;;
    2) ollama pull mistral ;;
    3) ollama pull codellama ;;
    4) ollama pull phi3 ;;
    5) echo "Skipping model download." ;;
    *) echo "Invalid choice. Skipping." ;;
esac

echo ""
echo "=== Setup Complete ==="
echo "Start a chat:     ollama run <model-name>"
echo "List models:      ollama list"
echo "API endpoint:     http://localhost:11434"
echo ""
