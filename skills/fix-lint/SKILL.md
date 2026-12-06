---
name: fix-lint
description: "Paste lint output into the NOLIMITS API and get fixes for each warning."
---

Skill

## Fix Lint

Pipe in ESLint, ruff, or clippy output. Get back the exact fix for every warning.

A hundred lint warnings and no energy to triage them. Send the raw lint output to the NOLIMITS API and the model returns a file-by-file, line-by-line fix list. It groups related warnings, explains the rule behind each one, and writes the corrected code.

## What it does

You pipe the output of your linter — ESLint, Prettier, ruff, mypy, clippy, golangci-lint, or any tool that emits file:line:message — into the chat API. The model parses the output, deduplicates related issues, and produces a fix for each warning. It handles the most common rules for each ecosystem.

## How to use it

Run your linter, capture stderr and stdout, and pipe it all in one message. Include the source files if the linter output does not contain enough context.

```
npm run lint 2>&1 \
  | jq -Rs '{model: "nolimits-code", messages: [{role: "user", content: ("Fix every lint warning in this output. For each issue, show the file, line, rule violated, and the corrected code. Group related issues.\n\n" + .)}]}' \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

## Setup

NOLIMITS API key. Your linter of choice is on your side — the model only processes the output.

- NOLIMITS API key (Pro or Builder plan)

- A linter installed locally (ESLint, ruff, clippy, etc.)

## Model

nolimits-code (Pro and Builder). The model knows ESLint, typescript-eslint, ruff, mypy, pylint, clippy, golangci-lint, and shellcheck rule sets well enough to explain the rule and write the correct fix.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/fix-lint
