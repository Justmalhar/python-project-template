# Build stage
FROM python:3.11-slim as builder

WORKDIR /app

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/uv

# Copy dependency definition
COPY requirements.txt .

# Install dependencies into a virtual environment
RUN uv venv /opt/venv && \
    uv pip install --no-cache -r requirements.txt

# Final stage
FROM python:3.11-slim

WORKDIR /app

# Copy virtual env from builder
COPY --from=builder /opt/venv /opt/venv

# Make sure we use the venv
ENV PATH="/opt/venv/bin:$PATH"

# Copy application code
COPY src/ src/
COPY .env.example .env

# Create a non-root user
RUN useradd -m appuser && chown -R appuser /app
USER appuser

# Entry point
CMD ["python", "-m", "python_project_template.main"]
