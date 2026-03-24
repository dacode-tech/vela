#!/usr/bin/env bash
# run_docker_bench.sh — Wrapper to run docker_bench.sh inside Docker.
set -e
cd "$(dirname "$0")/../.."

docker run --rm --memory=12g --cpus=8 \
  -v "$PWD":/workspace -w /workspace \
  vela-builder:arm64 \
  bash scripts/bench/docker_bench.sh
