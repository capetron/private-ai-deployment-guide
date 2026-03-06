#!/bin/bash
# =============================================================================
# GPU Benchmark Script for AI Inference
# Tests GPU performance for LLM workloads
# By Petronella Technology Group (https://petronellatech.com)
#
# Usage: ./gpu-benchmark.sh
#
# Prerequisites: nvidia-smi (NVIDIA) or rocm-smi (AMD), ollama installed
# =============================================================================

set -euo pipefail

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "============================================="
echo "  GPU AI Inference Benchmark"
echo "  Petronella Technology Group"
echo "============================================="
echo ""

# Detect GPU
detect_gpu() {
    if command -v nvidia-smi &>/dev/null; then
        echo -e "${GREEN}[NVIDIA GPU Detected]${NC}"
        nvidia-smi --query-gpu=name,memory.total,driver_version,compute_cap --format=csv,noheader
        GPU_TYPE="nvidia"
    elif command -v rocm-smi &>/dev/null; then
        echo -e "${GREEN}[AMD GPU Detected]${NC}"
        rocm-smi --showproductname
        GPU_TYPE="amd"
    else
        echo -e "${YELLOW}[No GPU detected - CPU only]${NC}"
        GPU_TYPE="cpu"
    fi
    echo ""
}

# System info
system_info() {
    echo -e "${BLUE}=== System Information ===${NC}"
    echo "OS: $(uname -sr)"
    echo "CPU: $(grep -m1 'model name' /proc/cpuinfo 2>/dev/null | cut -d: -f2 | xargs || echo 'Unknown')"
    echo "RAM: $(free -h | awk '/^Mem:/ {print $2}')"
    echo "Date: $(date)"
    echo ""
}

# Check for ollama
check_ollama() {
    if ! command -v ollama &>/dev/null; then
        echo "Error: ollama is not installed."
        echo "Install with: curl -fsSL https://ollama.com/install.sh | sh"
        exit 1
    fi

    # Check if ollama is running
    if ! curl -s http://localhost:11434/api/tags &>/dev/null; then
        echo "Starting ollama serve..."
        ollama serve &>/dev/null &
        sleep 3
    fi
}

# Benchmark function
run_benchmark() {
    local model="$1"
    local prompt="$2"
    local description="$3"

    echo -e "${BLUE}--- ${description} ---${NC}"
    echo "Model: ${model}"

    # Pull model if not present
    if ! ollama list 2>/dev/null | grep -q "${model}"; then
        echo "Pulling model (this may take a while)..."
        ollama pull "${model}" 2>/dev/null
    fi

    # Warm-up run
    echo "Warm-up run..."
    ollama run "${model}" "Hi" --verbose 2>/dev/null | tail -1 || true

    # Benchmark run
    echo "Benchmark run..."
    local start_time=$(date +%s%N)

    local output
    output=$(ollama run "${model}" "${prompt}" --verbose 2>&1)

    local end_time=$(date +%s%N)
    local elapsed_ms=$(( (end_time - start_time) / 1000000 ))

    # Extract metrics from verbose output
    local eval_rate=$(echo "${output}" | grep -oP 'eval rate:\s+\K[\d.]+' || echo "N/A")
    local prompt_eval=$(echo "${output}" | grep -oP 'prompt eval duration:\s+\K[\d.]+' || echo "N/A")
    local total_tokens=$(echo "${output}" | grep -oP 'eval count:\s+\K[\d]+' || echo "N/A")

    echo "  Total time: ${elapsed_ms}ms"
    echo "  Eval rate: ${eval_rate} tokens/sec"
    echo "  Tokens generated: ${total_tokens}"
    echo ""
}

# GPU monitoring during test
monitor_gpu() {
    if [ "${GPU_TYPE}" = "nvidia" ]; then
        echo -e "${BLUE}=== GPU Status ===${NC}"
        nvidia-smi --query-gpu=utilization.gpu,memory.used,memory.total,temperature.gpu,power.draw --format=csv,noheader,nounits | \
            awk -F',' '{printf "  GPU Utilization: %s%%\n  VRAM Used: %s MB / %s MB\n  Temperature: %s C\n  Power: %s W\n", $1, $2, $3, $4, $5}'
        echo ""
    fi
}

# Main
detect_gpu
system_info
check_ollama

echo -e "${BLUE}=== Starting Benchmarks ===${NC}"
echo ""

# Test 1: Small model - short prompt
run_benchmark "llama3.2:1b" \
    "What are the three main phases of incident response? Answer in exactly 3 bullet points." \
    "Test 1: Small Model (1B) - Short Generation"

monitor_gpu

# Test 2: Medium model - medium prompt
run_benchmark "llama3.2:3b" \
    "Write a brief paragraph explaining why organizations need private AI deployments for handling sensitive data like PHI and CUI. Keep it under 100 words." \
    "Test 2: Medium Model (3B) - Medium Generation"

monitor_gpu

echo "============================================="
echo "  Benchmark Complete"
echo ""
echo "  For larger model benchmarks (7B, 13B, 70B)"
echo "  ensure you have sufficient VRAM and run:"
echo "    ollama run llama3.1:8b --verbose"
echo "    ollama run llama3.1:70b --verbose"
echo ""
echo "  For production AI deployment assistance:"
echo "  Petronella Technology Group"
echo "  https://petronellatech.com"
echo "  919-348-4912"
echo "============================================="
