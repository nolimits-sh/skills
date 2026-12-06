---
name: explain-code
description: "Paste a function or file into the NOLIMITS API and get a plain-English explanation."
---

Skill

## Explain Code

Drop in a function you do not understand. Get back plain English, line by line.

Found a cryptic one-liner someone shipped at 2 AM? Paste it into the NOLIMITS API and get a human-readable walkthrough. The model explains control flow, data transformations, and the "why" behind each block — not just a line-by-line translation.

## What it does

You send a function, class, or whole file through the chat API with an explanation prompt. The model returns a structured breakdown: what the code does at a high level, how each section works, and what inputs and outputs look like. It flags surprising behavior and hidden assumptions.

## How to use it

Pipe the file and ask for an explanation. The more specific your prompt, the better the answer.

```
cat mystery.js \
  | jq -Rs '{model: "nolimits-code", messages: [{role: "user", content: ("Explain this code in plain English. Walk through the main function step by step. Flag anything surprising.\n\n" + .)}]}' \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

## Setup

NOLIMITS API key and curl — or any HTTP client.

- NOLIMITS API key (Pro or Builder plan)

- curl, Python SDK, or OpenAI SDK pointed at https://api.nolimits.sh/v1

## Model

nolimits-code (Pro and Builder) for complex, multi-file codebases. nolimits-fast handles single functions and standard library code well.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/explain-code
