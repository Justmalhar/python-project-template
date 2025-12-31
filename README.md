# Python Project Template

A modern, "one-click" setup Python project template for reusability.  
*Supports macOS, Linux, and Windows (via WSL or Git Bash)*.

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

## Features

- ⚡️ **Blazing Fast Setup**: Auto-detects and installs [`uv`](https://github.com/astral-sh/uv) for lightning-fast upgrades, falling back to standard `pip` if needed.
- 📦 **Standard Structure**: Uses the `src/` layout for better packaging handling and import safety.
- 🔧 **Configuration**: Ready-to-go `pyproject.toml`, `.env` handling, and `logging`.
- 🤖 **Agent Ready**: Includes `AGENTS.md` to guide AI coding assistants.
- 🐳 **Docker Ready**: Multi-stage `Dockerfile` included.
- 🚀 **CI/CD**: GitHub Actions workflow for linting and testing.

## Getting Started

### 1. Create a New Project

You can use this repository as a template to start your own project.

**Option A: GitHub Template Button**  
Click the "Use this template" button at the top of the repository page.

**Option B: Clone and Rename**
```bash
git clone https://github.com/justmalhar/python-project-template.git my-new-project
cd my-new-project
rm -rf .git  # Optional: remove history to start fresh
git init     # Optional: initialize new repo
```

### 2. One-Click Setup

Run the setup script to initialize your environment. This script will:
1. Check for `uv` (installs it if missing).
2. Create a virtual environment (`.venv`).
3. Install dependencies from `requirements.txt`.
4. Create `.env` from `.env.example`.

```bash
./setup.sh
```

### 3. Run the Application

```bash
# Activate the environment
source .venv/bin/activate

# Run the app
python -m python_project_template.main
```

## Project Structure

```text
.
├── .github/workflows/    # CI/CD pipelines
├── src/
│   └── python_project_template/  # Your source code (rename this!)
│       ├── __init__.py
│       └── main.py       # Entry point
├── AGENTS.md             # Instructions for AI Agents
├── Dockerfile            # Docker build definition
├── pyproject.toml        # Build system & config
├── README.md             # This file
├── requirements.txt      # Project dependencies
└── setup.sh              # Setup automation script
```

## Development

- **Add Dependencies**:
  ```bash
  # Using uv (fast)
  uv pip install package_name
  # Or standard pip
  pip install package_name
  ```
  *Remember to update `requirements.txt`!*

- **Docker**:
  ```bash
  docker build -t my-app .
  docker run my-app
  ```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## About Me

Malhar Ujawane
• Twitter/X: [https://x.com/justmalhar](https://x.com/justmalhar)
• GitHub: [https://github.com/justmalhar](https://github.com/justmalhar)
