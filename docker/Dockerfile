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

# QEMU + cross-compilation toolchains for M7 cross-compilation tests
# Packages:
#   qemu-system-arm     — qemu-system-aarch64, qemu-system-arm (bare-metal)
#   qemu-system-misc    — qemu-system-riscv64, qemu-system-avr
#   qemu-user-static    — qemu-x86_64 (Linux user-mode, static build)
#   gcc-arm-none-eabi   — arm-none-eabi-ld (ARM32 bare-metal linker)
#   binutils-avr        — avr-ld (AVR bare-metal linker)
#   binutils-riscv64-linux-gnu  — riscv64-linux-gnu-ld (works for bare-metal with linker script)
#   binutils-aarch64-linux-gnu  — aarch64-linux-gnu-ld (works for bare-metal with linker script)
#   gcc-x86-64-linux-gnu        — x86_64-linux-gnu-gcc (AMD64 cross-compiler/linker)
#   libc6-dev-amd64-cross       — AMD64 sysroot (libc, crt1.o, etc.)
RUN apt-get update && apt-get install -y --no-install-recommends \
    qemu-system-arm \
    qemu-system-misc \
    qemu-system-data \
    qemu-user-static \
    gcc-arm-none-eabi \
    binutils-avr \
    binutils-riscv64-linux-gnu \
    binutils-aarch64-linux-gnu \
    gcc-x86-64-linux-gnu \
    libc6-dev-amd64-cross \
    && rm -rf /var/lib/apt/lists/*

# Symlink cross-linkers to names expected by qemu.bzl
# RISC-V: Ubuntu's linux-gnu-ld works with -bios loading
# AArch64: Use ld.lld (LLVM universal linker) — no bare-metal aarch64 linker in Ubuntu repos
# ARM32: gcc-arm-none-eabi provides arm-none-eabi-ld directly (no symlink needed)
# x86_64: qemu-user-static provides qemu-x86_64-static; qemu.bzl expects qemu-x86_64
RUN ln -sf /usr/bin/riscv64-linux-gnu-ld /usr/local/bin/riscv64-unknown-elf-ld && \
    ln -sf /usr/local/bin/ld.lld /usr/local/bin/aarch64-none-elf-ld && \
    ln -sf /usr/bin/qemu-x86_64-static /usr/local/bin/qemu-x86_64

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

# Resource limit defaults (can be overridden via docker run -e)
# VMEM: disabled by default — Docker --memory handles physical RAM limits.
#   Set VELA_ULIMIT_VMEM to a KB value to enable (e.g., 12582912 = 12GB).
#   WARNING: Setting VMEM too low will crash Bazel's JVM (thread stacks need
#   large virtual address space). Only use for compiled Vela programs, not Bazel.
# Max processes: 2048 (Bazel JVM needs ~500+ threads for analysis)
# Open files: 8192 (Bazel + LLVM need many FDs)
ENV VELA_ULIMIT_VMEM=0
ENV VELA_ULIMIT_NPROC=2048
ENV VELA_ULIMIT_NOFILE=8192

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
    echo "=== Cross-compilation tools ===" && \
    qemu-system-aarch64 --version 2>&1 | head -1 && \
    qemu-system-arm --version 2>&1 | head -1 && \
    qemu-system-riscv64 --version 2>&1 | head -1 && \
    qemu-x86_64 --version 2>&1 | head -1 && \
    arm-none-eabi-ld --version 2>&1 | head -1 && \
    riscv64-unknown-elf-ld --version 2>&1 | head -1 && \
    aarch64-none-elf-ld --version 2>&1 | head -1 && \
    ld.lld --version 2>&1 | head -1 && \
    echo "=== Ready ==="

# Entrypoint: apply ulimits then exec the command
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["bazel", "test", "//bootstrap/..."]
