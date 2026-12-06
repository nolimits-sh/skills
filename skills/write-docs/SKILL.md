---
name: write-docs
description: "Paste a module header into the NOLIMITS API and get Markdown documentation back."
---

Skill

## Write Documentation

Feed a module to the API. Get back Markdown docs — JSDoc, docstrings, or a README.

Documentation is the first thing to slip when you are shipping. Send a module or a batch of source files to the NOLIMITS API and it generates clean Markdown: function signatures, parameter tables, return types, usage examples, and edge case notes. Works for TypeScript, Python, Go, Rust, and any language where the model can read the source.

## What it does

The model reads the public API surface of your code — exports, public methods, type signatures — and produces documentation in the format you request. JSDoc annotations for TypeScript, Google-style docstrings for Python, godoc comments for Go, or a standalone Markdown README.

## How to use it

Pipe all source files in scope and tell the model what format you want. For multi-file projects, concatenate or send as separate messages.

```
cat src/*.ts \
  | jq -Rs '{model: "nolimits-code", messages: [{role: "user", content: ("Generate JSDoc annotations for every exported function and class in this codebase. For each, include the signature, a description, @param for every argument, @returns, and an @example. Return only the annotated source.\n\n" + .)}]}' \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

## Setup

NOLIMITS API key. The output is plain text — paste it into your editor or pipe it into a file.

- NOLIMITS API key (Pro or Builder plan)

- curl or any HTTP client

## Model

nolimits-code (Pro and Builder). The large context window means you can send an entire module at once. The model writes idiomatic doc comments for each language — it knows the conventions for JSDoc, TSDoc, Sphinx, pydoc, and godoc.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/write-docs
