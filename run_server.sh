#!/bin/bash

# SERA vLLM 推理服务器
# 需要 1x 80GB GPU (A100/H100)

MODEL=${1:-"allenai/SERA-32B"}
PORT=${2:-8000}

echo "启动 SERA vLLM 服务器..."
echo "模型: $MODEL"
echo "端口: $PORT"

source venv/bin/activate

# 启动 vLLM OpenAI-compatible 服务器
python -m vllm.entrypoints.openai.api_server \
    --model "$MODEL" \
    --max-model-len 32768 \
    --tensor-parallel-size 1 \
    --port "$PORT" \
    --trust-remote-code

# 如果多卡:
# --tensor-parallel-size 2  # 2x GPU
# --tensor-parallel-size 4  # 4x GPU
