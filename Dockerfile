########################
#### APP  BASE IMAGE ###
########################

FROM python:3.11-slim-bookworm AS appbase

ARG VENV_PATH=/opt/venv

# Install system dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Install uv
COPY --from=ghcr.io/astral-sh/uv:0.9.4 /uv /uvx /bin/

# Create virtual environment
RUN uv venv ${VENV_PATH}

# Activate virtual environment
ENV PATH="${VENV_PATH}/bin:$PATH"
ENV VIRTUAL_ENV="${VENV_PATH}"

WORKDIR /app

# Copy dependency files
COPY pyproject.toml uv.lock* ./

# Install dependencies (use --frozen if uv.lock exists)
RUN uv sync --no-dev

# Copy application code
COPY . /app

# Add user app
RUN groupadd --gid 1000 app && \
    useradd --uid 1000 --gid 1000 --create-home --shell /bin/bash app

######################
#### Tester Stage ####
######################
FROM appbase AS testerbase

# Install dev dependencies
RUN uv sync

FROM testerbase AS tester
RUN python -m pytest -vv

##################
#### APP IMAGE ###
##################
FROM appbase AS app

ENV PATH="${VENV_PATH}/bin:${PATH}"
ENV PYTHONPATH="${PYTHONPATH}:/app"

WORKDIR /app
USER app

EXPOSE 8000

CMD ["python", "-m", "server.main"]
