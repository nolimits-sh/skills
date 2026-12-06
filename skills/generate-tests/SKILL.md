---
name: generate-tests
description: "Paste a module into the NOLIMITS API and get unit tests back. Works with Python, JavaScript, Go, and Rust."
---

Skill

## Generate Tests

Paste a module, get tests back. Python, JavaScript, Go, Rust — all covered with edge cases.

Send a source file to the NOLIMITS API and get a full unit test suite in return. The model picks the right framework for your language — pytest for Python, Jest for JS/TS, table-driven for Go, and #[test] for Rust. Edge cases and sad paths are included by default.

## What it does

You send one or more source files through the chat API with a prompt to generate tests. The model analyzes the public API surface — functions, classes, exported symbols — and produces tests that cover happy paths, boundary values, null/undefined inputs, and expected error conditions. The returned code is ready to paste into your test file.

## How to use it

Pipe the module through curl and ask for the framework you want. Explicitly requesting edge cases yields better coverage.

```
cat module.py \
  | jq -Rs '{model: "nolimits-code", messages: [{role: "user", content: ("Generate pytest unit tests for this module. Cover all public functions, include edge cases and error paths. Return only the test file.\n\n" + .)}]}' \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

## Setup

NOLIMITS API key. No other dependencies — the model outputs plain code.

- NOLIMITS API key (Pro or Builder plan)

- curl or any HTTP client

## Model

nolimits-code (Pro and Builder). The broad language support and large context window make it the best fit for generating complete test suites from multi-file modules.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/generate-tests
