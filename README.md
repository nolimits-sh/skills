# NOLIMITS skills

Agent skills that call the [NOLIMITS API](https://nolimits.sh/docs). Each folder has a `SKILL.md` you can drop into any agent that reads skills (Claude Code, Codex, OpenCode and others), or follow by hand.

| Skill | What it does |
|---|---|
| [api-client](skills/api-client/SKILL.md) | Use the NOLIMITS API as an LLM endpoint with fewer refusals. Drop-in replacement for any OpenAI-compatible client. |
| [audit-permissions](skills/audit-permissions/SKILL.md) | Review IAM policies, security groups, or firewall rules through the NOLIMITS API. |
| [code-review](skills/code-review/SKILL.md) | Pipe a diff to the NOLIMITS API for a security-focused code review. Catches injection, auth bypass, and logic bugs. |
| [debug](skills/debug/SKILL.md) | Paste a stack trace or error log into the NOLIMITS API and get a diagnosis. |
| [explain-code](skills/explain-code/SKILL.md) | Paste a function or file into the NOLIMITS API and get a plain-English explanation. |
| [fix-lint](skills/fix-lint/SKILL.md) | Paste lint output into the NOLIMITS API and get fixes for each warning. |
| [generate-tests](skills/generate-tests/SKILL.md) | Paste a module into the NOLIMITS API and get unit tests back. Works with Python, JavaScript, Go, and Rust. |
| [migrate-dependencies](skills/migrate-dependencies/SKILL.md) | Feed a package.json or requirements.txt to the NOLIMITS API and get updated versions with breaking change notes. |
| [refactor](skills/refactor/SKILL.md) | Feed a file or function to the NOLIMITS API and get a cleaner, faster version back. |
| [scan-config](skills/scan-config/SKILL.md) | Review .env, docker-compose, or Kubernetes YAML for security misconfigurations through the NOLIMITS API. |
| [shell-assistant](skills/shell-assistant/SKILL.md) | Describe what you want in the terminal and NOLIMITS gives you the exact command. |
| [web-search](skills/web-search/SKILL.md) | Search the web and read pages from the NOLIMITS chat, on every plan. |
| [write-docs](skills/write-docs/SKILL.md) | Paste a module header into the NOLIMITS API and get Markdown documentation back. |

## Requirements

A NOLIMITS API key (Pro or Builder plan), created at [app.nolimits.sh](https://app.nolimits.sh). Export it as `NL_KEY`.

These files mirror [nolimits.sh/skills](https://nolimits.sh/skills).
