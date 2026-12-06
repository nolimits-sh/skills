---
name: api-client
description: "Use the NOLIMITS API as an LLM endpoint with fewer refusals. Drop-in replacement for any OpenAI-compatible client."
---

Skill

## API Client

An OpenAI-compatible endpoint with fewer refusals. Drop it into any existing client.

NOLIMITS is an LLM API with fewer refusals, under a short usage policy. If you are using the OpenAI SDK, the Anthropic SDK, LangChain, or any other client that talks to chat completions, you can point it at NOLIMITS with a base URL swap and get direct answers instead of canned refusals.

## What it does

The /v1/chat/completions endpoint is a drop-in replacement for the OpenAI chat API. It supports streaming, system messages and function calling. Any tool or library that works with OpenAI will work with NOLIMITS — just change the base URL and the model name to a NOLIMITS model.

## How to use it

Swap the base_url in your OpenAI SDK client. The rest of your code stays identical.

```
from openai import OpenAI

client = OpenAI(
    api_key="<your-key>",
    base_url="https://api.nolimits.sh/v1"
)

response = client.chat.completions.create(
    model="nolimits-code",
    messages=[{"role": "user", "content": "Audit this diff for security issues."}],
    stream=True
)

for chunk in response:
    if chunk.choices[0].delta.content:
        print(chunk.choices[0].delta.content, end="")
```

## Setup

An API key and any OpenAI-compatible SDK. The endpoint is identical to OpenAI's in request and response shape.

- NOLIMITS API key (Pro or Builder plan)

- openai Python package, or any HTTP client

## Model

Any NOLIMITS model works through the unified API. nolimits-code for development workflows, or nolimits-fast for general tasks. The API is on the Pro and Builder plans.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/api-client
