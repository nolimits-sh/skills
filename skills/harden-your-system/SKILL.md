---
name: harden-your-system
description: "Use nolimits-unrestricted to audit a system you own: find vulnerabilities in your server, code and config, then get a prioritized fix for each one."
---

> For systems you own or are authorized to secure. See https://nolimits.sh/usage-policy

## Harden your system

Attackers do not hold back, so your own audit should not either. `nolimits-unrestricted` looks at your server, code and configuration the way an attacker would, tells you what it would try first, and then gives you the fix. Everything runs on data you collect yourself and send to the API; nothing connects to your machines.

## What it does

1. You collect read-only facts from your own system: open ports, running services, users and sudo rights, SSH and web server config, dependency lists, recent code.
2. You send them to the NOLIMITS API with an audit prompt.
3. The model returns findings ranked by risk, each with: what is exposed, how it could be abused, and the exact command or config change that closes it.

## How to use it

### Linux server

```bash
{
  echo "## OS";        uname -a; cat /etc/os-release
  echo "## Ports";     ss -tulpn
  echo "## Users";     awk -F: '$3>=1000 || $3==0 {print $1,$3,$7}' /etc/passwd
  echo "## Sudo";      sudo -l 2>/dev/null
  echo "## SSH";       grep -Ev '^\s*(#|$)' /etc/ssh/sshd_config
  echo "## Firewall";  sudo ufw status verbose 2>/dev/null || sudo iptables -S 2>/dev/null
  echo "## Updates";   apt list --upgradable 2>/dev/null | head -50
} > audit.txt

jq -Rs '{model: "nolimits-unrestricted", messages: [{role: "user", content: ("This is my own server. Act as an attacker: list what you would try first, ranked by risk. For each finding give the evidence line, the impact, and the exact fix (command or config). End with a 10-step hardening checklist.\n\n" + .)}]}' audit.txt \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

Review `audit.txt` before sending it and remove anything you do not want to share, such as hostnames or internal IPs.

### Code repository

```bash
git ls-files | head -300 > files.txt
cat package.json requirements.txt Dockerfile docker-compose.yml 2>/dev/null >> files.txt

jq -Rs '{model: "nolimits-unrestricted", messages: [{role: "user", content: ("Audit this repository as an attacker would: risky dependencies, secrets that might be committed, unsafe Docker settings, exposed debug endpoints. Rank by risk and give the fix for each.\n\n" + .)}]}' files.txt \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" -H "Content-Type: application/json" -d @- \
  | jq -r '.choices[0].message.content'
```

Never paste real secrets into the prompt. If the model points to a file that may hold one, rotate the secret and remove it from git history.

### Web app headers and TLS

```bash
curl -sI https://your-domain.example > headers.txt
```

Send `headers.txt` with a prompt such as "Which security headers are missing or weak on my site, and what values should I set?".

## Tips

- Run it again after each fix and ask the model to confirm what changed.
- Keep the output: it is a useful starting point for a change log or a security review.
- For long codebases, use `nolimits-code`, which takes a larger context on Pro and Builder.

## Setup

A NOLIMITS API key (Pro or Builder plan) from [app.nolimits.sh](https://app.nolimits.sh), exported as `NL_KEY`. Requires `curl` and `jq`.

## Model

`nolimits-unrestricted`: answers like an attacker would, so the audit does not skip the uncomfortable findings. `nolimits-code` for large repositories.
