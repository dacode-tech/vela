# Makefile for JSON parser benchmarks (B3)
#
# Builds standalone C/C++ benchmarks for cJSON, yyjson, and simdjson.
# Usage:
#   make              # build all
#   make run          # build + run on all 3 fixtures
#   make clean        # remove binaries
#
# Prerequisites:
#   brew install cjson yyjson
#   3py/simdjson/ must exist (git submodule)

BREW_PREFIX := $(shell brew --prefix)
CJSON_PREFIX := $(shell brew --prefix cjson)
YYJSON_PREFIX := $(shell brew --prefix yyjson)
BENCH_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
REPO_ROOT := $(abspath $(BENCH_DIR)/../../../)
SIMDJSON_DIR := $(REPO_ROOT)/3py/simdjson

CC := clang
CXX := clang++
CFLAGS := -O2 -Wall
CXXFLAGS := -O2 -Wall -std=c++17

FIXTURES_DIR := $(REPO_ROOT)/3py/simdjson/jsonexamples
FIXTURES := $(FIXTURES_DIR)/example_config.json \
            $(FIXTURES_DIR)/twitter.json \
            $(FIXTURES_DIR)/citm_catalog.json

BINDIR := $(REPO_ROOT)/tmp/bench

.PHONY: all run clean

all: $(BINDIR)/bench_cjson $(BINDIR)/bench_yyjson $(BINDIR)/bench_simdjson

$(BINDIR):
	mkdir -p $(BINDIR)

$(BINDIR)/bench_cjson: bench_cjson.c | $(BINDIR)
	$(CC) $(CFLAGS) -I$(CJSON_PREFIX)/include -L$(CJSON_PREFIX)/lib \
		-o $@ $< -lcjson

$(BINDIR)/bench_yyjson: bench_yyjson.c | $(BINDIR)
	$(CC) $(CFLAGS) -I$(YYJSON_PREFIX)/include -L$(YYJSON_PREFIX)/lib \
		-o $@ $< -lyyjson

$(BINDIR)/bench_simdjson: bench_simdjson.cpp $(SIMDJSON_DIR)/singleheader/simdjson.cpp | $(BINDIR)
	$(CXX) $(CXXFLAGS) -I$(SIMDJSON_DIR)/singleheader \
		-o $@ $< $(SIMDJSON_DIR)/singleheader/simdjson.cpp

clean:
	rm -rf $(BINDIR)/bench_cjson $(BINDIR)/bench_yyjson $(BINDIR)/bench_simdjson

run: all
	@echo ""
	@echo "=== example_config.json (tiny, 181B) ==="
	$(BINDIR)/bench_cjson   $(FIXTURES_DIR)/example_config.json 100000
	$(BINDIR)/bench_yyjson  $(FIXTURES_DIR)/example_config.json 100000
	$(BINDIR)/bench_simdjson $(FIXTURES_DIR)/example_config.json 100000
	@echo ""
	@echo "=== twitter.json (medium, 617KB) ==="
	$(BINDIR)/bench_cjson   $(FIXTURES_DIR)/twitter.json 500
	$(BINDIR)/bench_yyjson  $(FIXTURES_DIR)/twitter.json 500
	$(BINDIR)/bench_simdjson $(FIXTURES_DIR)/twitter.json 500
	@echo ""
	@echo "=== citm_catalog.json (large, 1.7MB) ==="
	$(BINDIR)/bench_cjson   $(FIXTURES_DIR)/citm_catalog.json 200
	$(BINDIR)/bench_yyjson  $(FIXTURES_DIR)/citm_catalog.json 200
	$(BINDIR)/bench_simdjson $(FIXTURES_DIR)/citm_catalog.json 200
