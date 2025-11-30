# go-dev-base

A VS Code DevContainer with Go 1.24, including comprehensive development tooling for Go projects.

## Features

- **Go 1.24** with DevContainer setup
- **Development Tools:**
  - Kratos framework tools
  - Wire for dependency injection
  - Ent for entity generation
  - Delve debugger
  - Buf for protocol buffers
  - golangci-lint for linting
  - And more...

- **System Tools:**
  - GDB and RR for debugging
  - Protobuf compiler

## Building

### Prerequisites

- Docker and Docker Buildx
- GitHub credentials for pushing to GHCR

### Build the Docker Image

```bash
docker build \
  --build-arg GO_VERSION=1.24 \
  -t ghcr.io/yourusername/go-dev-base:latest .
```

### Automated Builds

This repository uses GitHub Actions to automatically build and push Docker images to GitHub Container Registry (GHCR):

- **On push to master**: Builds with `latest`, branch, and SHA tags
- **On tagged releases**: Builds with go version tags (1.24, 1.25, ...)
- **Build caching**: Leverages GitHub Actions cache for faster builds

## GitHub Container Registry

Images are published to: `ghcr.io/mehmetcuneyit/go-dev-base`

Pull the latest image:

```bash
docker pull ghcr.io/mehmetcuneyit/go-dev-base:1.24
```

## License

MIT
