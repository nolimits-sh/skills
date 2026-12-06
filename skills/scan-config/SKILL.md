---
name: scan-config
description: "Review .env, docker-compose, or Kubernetes YAML for security misconfigurations through the NOLIMITS API."
---

Skill

## Scan Config

Pipe in an env file, compose YAML, or k8s manifest. Get back a list of misconfigurations ranked by severity.

Production outages often start with a bad config file. Send your .env, docker-compose.yml, or Kubernetes manifests to the NOLIMITS API. The model flags exposed secrets, overly permissive bind mounts, missing resource limits, default credentials, and insecure network policies — with the exact line and a suggested fix.

## What it does

You send one or more configuration files through the chat completions endpoint with a security audit prompt. The model scans for common misconfigurations: secrets committed in plaintext, containers running as root, ports exposed to 0.0.0.0 unnecessarily, missing health checks, and overly broad IAM or RBAC rules.

## How to use it

Pipe the file through curl. For multi-file configs, concatenate them or send them as separate messages.

```
cat docker-compose.yml \
  | jq -Rs '{model: "nolimits-code", messages: [{role: "user", content: ("Security review of this docker-compose.yml. Flag exposed secrets, privileged containers, missing resource limits, and insecure network config. Rank findings by severity.\n\n" + .)}]}' \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

## Setup

NOLIMITS API key on the Pro or Builder plan. No other tooling required.

- NOLIMITS API key (Pro or Builder plan)

- curl or any HTTP client

## Model

nolimits-code (Pro and Builder). The model is trained on Docker, Kubernetes, and cloud provider best practices — it catches patterns that static analyzers miss, like context-dependent privilege escalation paths.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/scan-config
