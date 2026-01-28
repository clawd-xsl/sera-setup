#!/usr/bin/env python3
"""
测试 SERA 推理
"""

from openai import OpenAI

# 连接本地 vLLM 服务器
client = OpenAI(
    base_url="http://localhost:8000/v1",
    api_key="dummy"  # vLLM 不需要真实 key
)

# 测试请求
response = client.chat.completions.create(
    model="allenai/SERA-32B",  # 或 SERA-8B
    messages=[
        {"role": "user", "content": "Fix the bug in this Python code:\n\n```python\ndef add_numbers(a, b):\n    return a - b  # BUG: should be addition\n```"}
    ],
    max_tokens=1024,
    temperature=0.0
)

print(response.choices[0].message.content)
