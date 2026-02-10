# SERA Setup - AI2 Open Coding Agent

[SERA](https://github.com/allenai/SERA) is an open-source coding agent released by AI2 (Tim Dettmers' team, Jan 2026).

## Models

| Model | Base | SWE-bench Verified | HuggingFace |
|-------|------|-------------------|-------------|
| **SERA-32B** | Qwen 3-32B | 49.5% | [allenai/SERA-32B](https://huggingface.co/allenai/SERA-32B) |
| SERA-32B-GA | Qwen 3-32B | 46.6% | [allenai/SERA-32B-GA](https://huggingface.co/allenai/SERA-32B-GA) |
| SERA-8B | Qwen 3-8B | 31.7% | [allenai/SERA-8B](https://huggingface.co/allenai/SERA-8B) |
| SERA-8B-GA | Qwen 3-8B | 31.7% | [allenai/SERA-8B-GA](https://huggingface.co/allenai/SERA-8B-GA) |

## Hardware Requirements

- **SERA-32B**: 1× 80GB GPU (A100/H100)
- **SERA-8B**: 1× 24GB+ GPU (may need quantization)

## Quick Start

### Option 1: sera CLI + Modal (easiest)

```bash
# Install CLI
uv tool install ai2-sera-cli

# Set up Modal
modal setup

# Run (first launch ~10 min to download model)
sera --modal
```

### Option 2: Local vLLM Deployment

```bash
# Run setup script
./setup.sh

# Start inference server
./run_server.sh

# Or interactive mode
./run_inference.sh
```

## Links

- **Paper**: https://allenai.org/papers/opencodingagents
- **Code**: https://github.com/allenai/SERA
- **CLI**: https://github.com/allenai/sera-cli
- **Blog**: https://timdettmers.com/2026/01/27/building-open-coding-agent-sera/
- **AI2 Blog**: https://allenai.org/blog/open-coding-agents

## Highlights

- Training cost: ~$2,000 (40 GPU-days)
- 57× cheaper than SWE-smith, 26× cheaper than SkyRL
- Fine-tunable on private codebases (~$1,300 for 8K samples)
- Integrates directly with Claude Code
