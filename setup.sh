#!/bin/bash
set -e

# Colors for logging
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_info "Starting project setup..."

# Check for uv
if ! command -v uv &> /dev/null; then
    log_info "uv not found. Installing uv for faster dependency management..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    # Ensure uv is on path for this session
    source $HOME/.cargo/env 2>/dev/null || true
else
    log_info "uv is already installed."
fi

# Create virtual environment
if [ -d ".venv" ]; then
    log_info "Virtual environment .venv already exists."
else
    log_info "Creating virtual environment..."
    if command -v uv &> /dev/null; then
        uv venv .venv
    else
        log_info "uv could not be found/used. Falling back to python3 -m venv..."
        python3 -m venv .venv
    fi
fi

# Activate venv
log_info "Activating virtual environment..."
source .venv/bin/activate

# Install dependencies
log_info "Installing dependencies..."
if command -v uv &> /dev/null; then
    uv pip install -r requirements.txt
else
    pip install -r requirements.txt
fi

# Setup .env
if [ ! -f ".env" ]; then
    log_info "Creating .env from .env.example..."
    cp .env.example .env
else
    log_info ".env already exists. Skipping copy."
fi

log_success "Setup complete!"
echo ""
echo "To activate the environment, run:"
echo "    source .venv/bin/activate"
echo ""
echo "To run the application:"
echo "    python -m python_project_template.main"
