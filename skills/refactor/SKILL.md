---
name: refactor
description: "Feed a file or function to the NOLIMITS API and get a cleaner, faster version back."
---

Skill

## Refactor

Drop a file in, get clean code back. Readability, performance, and fewer bugs — without changing behavior.

Feed any function or source file to the NOLIMITS API and get a safer, faster, more idiomatic rewrite. The model preserves the original behavior and comments while simplifying control flow, removing dead code, and tightening variable scope.

## What it does

You send source code through the chat completions endpoint with a refactoring prompt. The model returns the refactored version inline. It handles most languages — JavaScript, TypeScript, Python, Go, Rust, Java, and C# are all well-supported.

## How to use it

Pipe the file through curl. The model needs the full source in the user message and a clear instruction to return only the refactored code.

```
cat src/auth.js \
  | jq -Rs '{model: "nolimits-code", messages: [{role: "user", content: ("Refactor this for readability and performance. Keep behavior identical. Return only the code.\n\n" + .)}]}' \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

## Setup

API key plus any HTTP client. Works with curl, the OpenAI SDK (base URL https://api.nolimits.sh/v1) or the Anthropic SDK (base URL https://api.nolimits.sh).

- NOLIMITS API key (Pro or Builder plan)

- curl, Python requests, or any HTTP client

## Model

nolimits-code (Pro and Builder). The large context window means you can send entire modules at once. For quick single-function refactors, nolimits-fast also works well.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/refactor
