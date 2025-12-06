# Docker Development Environment Setup

This project includes a Docker container setup for running Jupyter Notebooks without installing dependencies on your Windows host.

## Features

- ✅ Full Python environment with all project dependencies
- ✅ Jupyter Lab ready to use
- ✅ Bidirectional file synchronization (host ↔ container)
- ✅ VS Code Dev Containers support for debugging
- ✅ No local Python installation required

## Prerequisites

1. **Docker Desktop** - Install from https://www.docker.com/products/docker-desktop
2. **VS Code** with **Dev Containers** extension - Install from the Extensions marketplace

## Quick Start

### Option 1: Using VS Code Dev Containers (Recommended)

1. Open this folder in VS Code
2. Press `F1` or `Ctrl+Shift+P`
3. Select: **Dev Containers: Reopen in Container**
4. Wait for the container to build (first time only)
5. Once ready, you can:
   - Open and debug Jupyter notebooks directly in VS Code
   - Use the integrated terminal with all dependencies installed
   - All file changes sync automatically between host and container

### Option 2: Using Docker Compose

```powershell
# Build and start the container
docker-compose up -d

# Access Jupyter Lab in your browser
# Open: http://localhost:8888
```

## File Synchronization

The entire project directory (`.`) is mounted to `/workspace` in the container with `:cached` option for optimal performance. This means:

- Any file you edit on Windows appears immediately in the container
- Any file created/modified in the container appears immediately on Windows
- Notebooks, data files, and all resources are shared bidirectionally

## Debugging Notebooks in VS Code

When using the Dev Container:

1. Open any `.ipynb` file
2. Select the Python kernel (should auto-detect the container's Python)
3. Run cells normally with `Shift+Enter`
4. Set breakpoints and use the debugger as usual
5. All changes are saved to your Windows host automatically

## Managing the Container

```powershell
# Stop the container
docker-compose down

# Rebuild after Dockerfile changes
docker-compose up -d --build

# View logs
docker-compose logs -f jupyter

# Access container shell
docker exec -it advanced-rag-jupyter bash
```

## Ports

- **8888** - Jupyter Lab interface

## Troubleshooting

### Container won't start
```powershell
docker-compose down
docker-compose up --build
```

### VS Code can't connect to container
1. Ensure Docker Desktop is running
2. Check that the container is running: `docker ps`
3. Try: **Dev Containers: Rebuild Container**

### Files not syncing
- Verify the container is running
- Check Docker Desktop file sharing settings include your project directory
- Restart Docker Desktop if needed

## Additional Notes

- The container runs as root for simplicity in development
- No authentication is required for Jupyter (local development only)
- Python dependencies are defined in `requirements.txt`
