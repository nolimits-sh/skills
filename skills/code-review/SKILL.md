---
name: code-review
description: "Pipe a diff to the NOLIMITS API for a security-focused code review. Catches injection, auth bypass, and logic bugs."
---

Skill

## Code Review

Security-first diff review via API. Catches injection, auth bypass, and logic bugs before they ship.

Pipe a diff or source file to the NOLIMITS API and get a line-by-line security review. The model is trained to flag OWASP Top 10 patterns, missing input validation, broken access control, and risky cryptography choices.

## What it does

You send a git diff or any code snippet through the chat completions endpoint with a review prompt. The model returns structured findings: severity, file, line range, and a suggested fix. Use it in CI, in your editor, or as a pre-commit hook.

## How to use it

Pipe your latest diff directly into the API. Wrap the prompt in a messages array like any OpenAI-compatible call. The response is a standard chat completion — parse the content field for the review.

```
git diff HEAD~1 \
  | jq -Rs '{model: "nolimits-code", messages: [{role: "user", content: ("Review this diff for security issues. Flag injection vectors, auth bypass risks, and unsafe deserialization.\n\n" + .)}]}' \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

## Setup

A NOLIMITS API key is all you need. Grab it from the API keys tab of your account at app.nolimits.sh.

- API key (Pro or Builder plan)

## Model

nolimits-code (Pro and Builder). Optimized for code analysis with a large context window — handles diffs up to 128K tokens on Pro and up to 1M on Builder. Also works with nolimits-fast for lighter reviews.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/code-review
