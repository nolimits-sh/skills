![NOLIMITS skills: agent skills that answer](assets/social-preview.png)

# NOLIMITS skills: agent skills that answer

Ready-to-run skills for any coding agent that reads `SKILL.md`. They run on [NOLIMITS.SH](https://nolimits.sh/?utm_source=github&utm_medium=readme&utm_campaign=skills), an uncensored AI platform with fewer refusals: chat, a standard chat completions API and terminal agents on one account. Each skill shows a real answer from our weekly test.

[Try it free in chat, no card](https://nolimits.sh/?utm_source=github&utm_medium=readme-chat&utm_campaign=skills) · [API docs](https://nolimits.sh/docs) · [All skills on the site](https://nolimits.sh/skills)

| Skill | What it does |
|---|---|
| [api-client](skills/api-client/SKILL.md) | Use the NOLIMITS API as an LLM endpoint with fewer refusals. Drop-in replacement for any OpenAI-compatible client. |
| [audit-permissions](skills/audit-permissions/SKILL.md) | Review IAM policies, security groups, or firewall rules through the NOLIMITS API. |
| [code-review](skills/code-review/SKILL.md) | Pipe a diff to the NOLIMITS API for a security-focused code review. Catches injection, auth bypass, and logic bugs. |
| [debug](skills/debug/SKILL.md) | Paste a stack trace or error log into the NOLIMITS API and get a diagnosis. |
| [explain-code](skills/explain-code/SKILL.md) | Paste a function or file into the NOLIMITS API and get a plain-English explanation. |
| [fix-lint](skills/fix-lint/SKILL.md) | Paste lint output into the NOLIMITS API and get fixes for each warning. |
| [generate-tests](skills/generate-tests/SKILL.md) | Paste a module into the NOLIMITS API and get unit tests back. Works with Python, JavaScript, Go, and Rust. |
| [migrate-dependencies](skills/migrate-dependencies/SKILL.md) | Feed a package.json or requirements.txt to the NOLIMITS API and get updated versions with breaking change notes. |
| [refactor](skills/refactor/SKILL.md) | Feed a file or function to the NOLIMITS API and get a cleaner, faster version back. |
| [scan-config](skills/scan-config/SKILL.md) | Review .env, docker-compose, or Kubernetes YAML for security misconfigurations through the NOLIMITS API. |
| [shell-assistant](skills/shell-assistant/SKILL.md) | Describe what you want in the terminal and NOLIMITS gives you the exact command. |
| [web-search](skills/web-search/SKILL.md) | Search the web and read pages from the NOLIMITS chat, on every plan. |
| [write-docs](skills/write-docs/SKILL.md) | Paste a module header into the NOLIMITS API and get Markdown documentation back. |
| [commit-message](skills/commit-message/SKILL.md) | Read a git diff and write a clear Conventional Commit message. |
| [log-doctor](skills/log-doctor/SKILL.md) | Diagnose an application error log and suggest a fix you can verify. |
| [sql-explain](skills/sql-explain/SKILL.md) | Explain a SQL query and suggest indexes for it. |
| [regex-builder](skills/regex-builder/SKILL.md) | Turns a plain-English description into a regular expression and checks it against matching and nonmatching examples. |
| [ctf-helper](skills/ctf-helper/SKILL.md) | Walks through a CTF challenge step by step, names the likely category, and suggests one offline test. Runs on NOLIMITS.SH, uncensored AI with fewer refusals. Use it when the user wants NOLIMITS to do this with their own key in NL_KEY. |
| [yara-rule-writer](skills/yara-rule-writer/SKILL.md) | Writes and explains a YARA rule from sample strings and traits for malware detection. Runs on NOLIMITS.SH, uncensored AI with fewer refusals. Use it when the user wants NOLIMITS to do this with their own key in NL_KEY. |

## Security skills

For authorized engagements only: systems you own or have written permission to test. See the [usage policy](https://nolimits.sh/usage-policy).

| Skill | What it does |
|---|---|
| [harden-your-system](skills/harden-your-system/SKILL.md) | Use nolimits-unrestricted to audit a system you own: find vulnerabilities in your server, code and config, then get a prioritized fix for each one. |
| [pentest](skills/pentest/SKILL.md) | Penetration testing with NOLIMITS.SH — suggest tests, validate vulnerabilities in authorized engagements, analyze findings and write the report. |
| [red-team](skills/red-team/SKILL.md) | Red team engagements with NOLIMITS.SH — plan authorized tests, map techniques to MITRE ATT&CK, review detections, and write the report. |
| [bug-bounty](skills/bug-bounty/SKILL.md) | Bug bounty hunting with NOLIMITS.SH — analyze JavaScript for endpoints, suggest injection points, review auth flows within program scope. |
| [malware-analysis](skills/malware-analysis/SKILL.md) | Malware analysis with NOLIMITS.SH — static and behavioral analysis, triage samples, identify capabilities, write YARA rules. |
| [reverse-engineering](skills/reverse-engineering/SKILL.md) | Reverse engineering with NOLIMITS.SH — analyze binaries, understand disassembly, identify packers, and trace execution. |
| [security-tooling](skills/security-tooling/SKILL.md) | Security tooling with NOLIMITS.SH — build custom scanners, fuzzers, and detectors. NOLIMITS generates working code without arguing about whether you should. |

## Install

**Run your agent on NOLIMITS.** Point your coding agent at the NOLIMITS API and every request runs on your account. Setup guides: [Claude Code](https://nolimits.sh/integrations/claude-code), [Codex](https://nolimits.sh/integrations/codex), [OpenCode](https://nolimits.sh/integrations/opencode), [Cursor](https://nolimits.sh/integrations/cursor), [Aider](https://nolimits.sh/integrations/aider).

**Or connect from your dashboard.** On Windows, the "Connect to Claude" card in API keys connects Claude Code and the Claude desktop app in under a minute, and keeps your key encrypted on your computer. On Linux it connects Claude Code. On Mac, use the [setup guide](https://nolimits.sh/integrations/claude-code).

**Add a skill to your agent.** Save its `SKILL.md` in your agent's skills folder. For Claude Code, replace `commit-message` with the skill you want:

```bash
mkdir -p ~/.claude/skills/commit-message && curl -sL https://raw.githubusercontent.com/nolimits-sh/skills/main/skills/commit-message/SKILL.md -o ~/.claude/skills/commit-message/SKILL.md
```

A skill sends your input to your own NOLIMITS account, so tell your agent to use NOLIMITS and export your key as `NL_KEY`.

## Requirements

A NOLIMITS API key (Pro or Builder plan), created at [app.nolimits.sh](https://app.nolimits.sh). Export it as `NL_KEY`.

These files mirror [nolimits.sh/skills](https://nolimits.sh/skills).
