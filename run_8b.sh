#!/bin/bash

# SERA-8B vLLM 推理服务器
# 需要 1x 24GB+ GPU

MODEL="allenai/SERA-8B"
PORT=${1:-8000}

echo "启动 SERA-8B vLLM 服务器..."
echo "模型: $MODEL"
echo "端口: $PORT"

source venv/bin/activate

python -m vllm.entrypoints.openai.api_server \
    --model "$MODEL" \
    --max-model-len 32768 \
    --tensor-parallel-size 1 \
    --port "$PORT" \
    --trust-remote-code
