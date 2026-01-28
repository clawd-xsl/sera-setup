#!/bin/bash
set -e

echo "=== SERA 环境设置 ==="

# 检查 GPU
if ! command -v nvidia-smi &> /dev/null; then
    echo "警告: 未检测到 nvidia-smi，确保在 GPU 服务器上运行"
fi

# 创建虚拟环境
echo "创建 Python 虚拟环境..."
python3 -m venv venv
source venv/bin/activate

# 升级 pip
pip install --upgrade pip

# 安装依赖
echo "安装依赖..."
pip install torch --index-url https://download.pytorch.org/whl/cu124
pip install vllm transformers accelerate huggingface_hub

# 安装 sera CLI
pip install ai2-sera-cli

# 登录 HuggingFace (如果需要)
echo ""
echo "如果模型需要认证，运行: huggingface-cli login"

# 下载模型 (可选，也可以让 vLLM 自动下载)
echo ""
echo "=== 设置完成 ==="
echo ""
echo "下一步:"
echo "  1. source venv/bin/activate"
echo "  2. ./run_server.sh  # 启动 vLLM 服务器"
echo "  或"
echo "  3. sera --modal     # 使用 Modal 云端运行"
