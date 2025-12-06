# Use Python 3.11 slim image as base
FROM python:3.11-slim

# Set working directory
WORKDIR /workspace

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    curl \
    poppler-utils \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements files
COPY requirements.in requirements.txt ./

# Install uv and use it to install dependencies
COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv

# Install Python dependencies using uv (much faster than pip)
RUN uv pip install --system -r requirements.txt && \
    uv pip install --system jupyter jupyterlab ipywidgets

# Create directory for notebooks
RUN mkdir -p /workspace/notebooks /workspace/data /workspace/exercise /workspace/images /workspace/themes

# Expose Jupyter port
EXPOSE 8888

# Set up Jupyter to run without token/password for local development
# and allow access from host machine
CMD ["jupyter", "lab", \
     "--ip=0.0.0.0", \
     "--port=8888", \
     "--no-browser", \
     "--allow-root", \
     "--NotebookApp.token=''", \
     "--NotebookApp.password=''"]
