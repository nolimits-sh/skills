---
name: shell-assistant
description: "Describe what you want in the terminal and NOLIMITS gives you the exact command."
---

Skill

## Shell Assistant

Describe what you want to do. Get a bash one-liner, a PowerShell snippet, or a docker command back.

You know what you want the terminal to do, but the flags are escaping you. Tell the NOLIMITS API what you need and it returns the exact command — with a short explanation of each flag so you learn as you go.

## What it does

The shell assistant mode turns natural language into working commands. Describe your goal — "find all .log files older than 7 days and compress them" — and the model returns the one-liner. It handles bash, zsh, PowerShell, and docker CLI equally well.

## How to use it

In the NOLIMITS chat or API, describe what you want. The model returns only the command by default, plus flag explanations if you ask.

```
# In the NOLIMITS chat:
"Give me a bash one-liner that finds all TypeScript files modified in the last 24 hours and runs eslint on them, failing on any warning. Explain each flag."
```

## Setup

A NOLIMITS account. Works in the web chat or via API.

- NOLIMITS account (the free trial works for help in chat)

- Web chat at app.nolimits.sh or API

## Model

nolimits-fast is the sweet spot for shell commands. The model knows man pages, common gotchas, and OS-specific differences (GNU vs BSD sed, for example).

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/shell-assistant
