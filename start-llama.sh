#!/usr/bin/env bash
set -e
if [ ! -d llama.cpp ]; then
  git clone --depth 1 https://github.com/ggml-org/llama.cpp.git
  cmake -B llama.cpp/build -S llama.cpp && cmake --build llama.cpp/build --target llama-server -j$(nproc)
fi
mkdir -p models
MODEL=models/qwen2.5-coder-1.5b-instruct-q4_k_m.gguf
if [ ! -f "$MODEL" ]; then
  curl -L -o "$MODEL" "https://huggingface.co/Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF/resolve/main/qwen2.5-coder-1.5b-instruct-q4_k_m.gguf"
fi
echo "SAMAL Cortex GGUF API ready on port 8080 -> /v1"
./llama.cpp/build/bin/llama-server -m "$MODEL" --host 0.0.0.0 --port 8080 --ctx-size 4096
