
# Base Image: Use a VS Code DevContainer with Go and Node.js support.
# The GO_VERSION and NODE_VERSION build arguments allow customization of the image.
ARG GO_VERSION
ARG VARIANT=2-${GO_VERSION}-bullseye
FROM mcr.microsoft.com/vscode/devcontainers/go:${VARIANT}


# Install essential apt packages, GPG keys. Includes packages for Watchman, Go Debug, and Proto dependencies.
RUN curl -fsSL https://dl.yarnpkg.com/debian/pubkey.gpg | sudo gpg --yes --dearmor -o /usr/share/keyrings/yarnkey.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/yarnkey.gpg] https://dl.yarnpkg.com/debian stable main" | tee /etc/apt/sources.list.d/yarn.list > /dev/null && \
    apt-get update && export DEBIAN_FRONTEND=noninteractive && apt-get -y install --no-install-recommends \
    # Go Debug deps
    gdb rr graphviz tcpdump \
    # Proto deps
    protobuf-compiler && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Switch to 'vscode' user.
USER vscode

# Install Go modules.
RUN go env -w GOTOOLCHAIN=go${GO_VERSION}+auto
RUN go install github.com/go-kratos/kratos/cmd/kratos/v2@latest && \
    go install github.com/google/wire/cmd/wire@latest && \
    # Database
    go install entgo.io/ent/cmd/ent@v0.14.5 && \
    # go install ariga.io/atlas/cmd/atlas@latest && \
    go install github.com/a8m/enter@latest && \
    # Debug
    go install github.com/go-delve/delve/cmd/dlv@master && \        
    # Protobuf
    go install github.com/bufbuild/buf/cmd/buf@v1.61.0 && \
    go install github.com/go-kratos/kratos/cmd/protoc-gen-go-http/v2@latest && \    
    go install github.com/go-kratos/kratos/cmd/protoc-gen-go-errors/v2@latest && \
    go install github.com/mehmetcuneyit/protoc-gen-go-sugar@v1.0.5 && \    
    go install github.com/kollalabs/protoc-gen-openapi@latest && \
    go install github.com/pseudomuto/protoc-gen-doc/cmd/protoc-gen-doc@latest && \
    # Test    
    go install github.com/cweill/gotests/gotests@latest && \
    go install github.com/onsi/ginkgo/v2/ginkgo@latest && \
    go install github.com/golang/mock/mockgen@v1.6.0 && \
    # Doc
    go install golang.org/x/tools/cmd/godoc@latest && \	        
    # Analysis
    go install github.com/loov/goda@latest && \
    go install github.com/psampaz/go-mod-outdated@latest && \
    # Linting
    go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.6.2

# Keep container running without starting any service by default
CMD ["sleep", "infinity"]
