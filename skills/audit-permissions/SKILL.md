---
name: audit-permissions
description: "Review IAM policies, security groups, or firewall rules through the NOLIMITS API."
---

Skill

## Audit Permissions

Paste an IAM policy or security group. Get back over-privilege findings and least-privilege recommendations.

An IAM policy with one wildcard too many is the fastest path to a breach. Send AWS IAM policies, GCP role bindings, Azure RBAC definitions, security group rules, or firewall configs to the NOLIMITS API. The model flags overly broad permissions, missing conditions, unused roles, and paths to unintended privilege escalation.

## What it does

You send a policy document — JSON for IAM, YAML for firewall rules, Terraform HCL — through the chat completions endpoint. The model parses the policy, identifies each grant, and checks for common anti-patterns: "Resource": "*" paired with "Action": "*", missing Condition blocks, permissive security group ingress rules, and service accounts with project-level scopes.

## How to use it

Paste the policy JSON directly in the prompt or pipe it from a file.

```
cat iam-policy.json \
  | jq -Rs '{model: "nolimits-code", messages: [{role: "user", content: ("Audit this IAM policy for over-privilege. Flag any statement with wildcard resource or action. For each finding, show the statement, the risk, and the least-privilege replacement.\n\n" + .)}]}' \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

## Setup

NOLIMITS API key. No AWS or cloud access is needed — the audit runs purely on the policy text you provide.

- NOLIMITS API key (Pro or Builder plan)

- curl or any HTTP client

## Model

nolimits-code (Pro and Builder). The model is trained on AWS, GCP, and Azure IAM reference docs and security best practices. It catches patterns that static policy validators miss, like transitive access paths across roles.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/audit-permissions
