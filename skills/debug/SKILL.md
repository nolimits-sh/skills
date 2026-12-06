---
name: debug
description: "Paste a stack trace or error log into the NOLIMITS API and get a diagnosis."
---

Skill

## Debug

Paste a stack trace. Get back the root cause, the fix, and how to prevent it next time.

Stop scrolling through GitHub issues. Send a crash log, stack trace, or error dump to the NOLIMITS API and get a diagnosis in seconds. The model explains what went wrong, shows the exact fix, and flags whether this is a known pattern in your language ecosystem.

## What it does

You send an error log through the chat completions endpoint. The model parses the stack trace, identifies the root cause, and returns a structured answer: the problem, the fix, and a prevention note. It handles runtime errors, compile errors, CI failures, and infrastructure error logs.

## How to use it

Pipe the error log directly. Include any relevant context — language version, framework, and what you were doing when it broke — in the prompt for a tighter answer.

```
cat error.log \
  | jq -Rs '{model: "nolimits-code", messages: [{role: "user", content: ("Diagnose this error. Give me the root cause, the fix, and how to prevent it.\n\n" + .)}]}' \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

## Setup

A NOLIMITS API key. That is it.

- NOLIMITS API key (Pro or Builder plan)

## Model

nolimits-code (Pro and Builder) for deep stack traces and multi-file context. nolimits-fast works well for quick runtime errors and single-frame traces.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/debug
