# Vela Compiler Build Environment
# ================================
# Docker image for building the Vela compiler via Bazel with resource limits.
# Includes: LLVM 22, Go 1.25, Bazel 9, Python 3, build-essential.
#
# Usage:
#   docker build -t vela-builder docker/
#   docker run --memory=12g --cpus=8 -v $(pwd):/workspace vela-builder \
#     bazel test //bootstrap/...
#
# For BuildBarn workers, this image is used as the execution environment.

FROM ubuntu:24.04 AS base

ARG LLVM_VERSION=22
ARG GO_VERSION=1.25.0
ARG BAZEL_VERSION=9.0.0
ARG TARGETARCH

ENV DEBIAN_FRONTEND=noninteractive
ENV LC_ALL=C.UTF-8

# System packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    curl \
    gawk \
    git \
    gnupg \
    lsb-release \
    python3 \
    python3-dev \
    sed \
    software-properties-common \
    wget \
    && rm -rf /var/lib/apt/lists/*

# LLVM 22 from apt.llvm.org
RUN wget -qO- https://apt.llvm.org/llvm-snapshot.gpg.key | gpg --dearmor -o /usr/share/keyrings/llvm.gpg && \
    echo "deb [signed-by=/usr/share/keyrings/llvm.gpg] http://apt.llvm.org/noble/ llvm-toolchain-noble-${LLVM_VERSION} main" \
      > /etc/apt/sources.list.d/llvm.list && \
    apt-get update && apt-get install -y --no-install-recommends \
    llvm-${LLVM_VERSION} \
    llvm-${LLVM_VERSION}-dev \
    llvm-${LLVM_VERSION}-tools \
    clang-${LLVM_VERSION} \
    lld-${LLVM_VERSION} \
    libllvm${LLVM_VERSION} \
    && rm -rf /var/lib/apt/lists/*

# Symlink LLVM tools to /usr/local/bin for Bazel toolchain detection
RUN for tool in llc clang clang++ llvm-config llvm-ar llvm-dis opt ld.lld; do \
      ln -sf /usr/lib/llvm-${LLVM_VERSION}/bin/$tool /usr/local/bin/$tool 2>/dev/null || true; \
    done && \
    llc --version | head -2

# Go (for stage0 bootstrap compiler)
RUN GOARCH=$([ "$TARGETARCH" = "arm64" ] && echo "arm64" || echo "amd64") && \
    wget -q "https://go.dev/dl/go${GO_VERSION}.linux-${GOARCH}.tar.gz" -O /tmp/go.tar.gz && \
    tar -C /usr/local -xzf /tmp/go.tar.gz && \
    rm /tmp/go.tar.gz
ENV PATH="/usr/local/go/bin:${PATH}"
ENV GOPATH="/root/go"

# Bazel 9 via Bazelisk
RUN BAZELISK_ARCH=$([ "$TARGETARCH" = "arm64" ] && echo "arm64" || echo "amd64") && \
    wget -q "https://github.com/bazelbuild/bazelisk/releases/latest/download/bazelisk-linux-${BAZELISK_ARCH}" \
      -O /usr/local/bin/bazel && \
    chmod +x /usr/local/bin/bazel
ENV USE_BAZEL_VERSION=${BAZEL_VERSION}

# Resource limit defaults (can be overridden via docker run --ulimit)
# These prevent runaway allocations from crashing the host.
# Virtual memory: 12GB per process (compilation + linking headroom)
# Max processes: 256 (prevent fork bombs)
# Open files: 4096 (Bazel needs many)
ENV VELA_ULIMIT_VMEM=12582912
ENV VELA_ULIMIT_NPROC=256
ENV VELA_ULIMIT_NOFILE=4096

# LLVM detection for Bazel toolchain
ENV LLVM_DIR="/usr/lib/llvm-${LLVM_VERSION}"

WORKDIR /workspace

# Verify tools
RUN echo "=== Tool Versions ===" && \
    llc --version 2>&1 | head -1 && \
    clang --version 2>&1 | head -1 && \
    go version && \
    bazel --version && \
    python3 --version && \
    echo "=== Ready ==="

# Entrypoint: apply ulimits then exec the command
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["bazel", "test", "//bootstrap/..."]
