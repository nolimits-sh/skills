---
name: migrate-dependencies
description: "Feed a package.json or requirements.txt to the NOLIMITS API and get updated versions with breaking change notes."
---

Skill

## Migrate Dependencies

Drop in a manifest. Get back the latest versions plus a list of what will break.

Upgrading dependencies is risky when the changelog is 40 pages long. Send your package.json, requirements.txt, Cargo.toml, or go.mod to the NOLIMITS API. The model lists the newer versions it knows about, flags major bumps, and outlines the breaking changes to check.

## What it does

The model reads each dependency and returns a migration plan. For each major or minor bump, it lists the relevant changelog entries and suggests replacement APIs when functions were removed.

## How to use it

Pipe your manifest file and ask for the migration report. The model reads the versions you pin today. Confirm the latest releases against the registry before you upgrade.

```
cat package.json \
  | jq -Rs '{model: "nolimits-code", messages: [{role: "user", content: ("Audit this package.json. For each dependency, list the latest stable version, whether it is a major bump, and what breaking changes I need to handle. Format as a table.\n\n" + .)}]}' \
  | curl -s https://api.nolimits.sh/v1/chat/completions \
      -H "Authorization: Bearer $NL_KEY" \
      -H "Content-Type: application/json" \
      -d @- \
  | jq -r '.choices[0].message.content'
```

## Setup

NOLIMITS API key. No local tooling required.

- NOLIMITS API key (Pro or Builder plan)

- curl or any HTTP client

## Model

nolimits-code (Pro and Builder). It reads large manifests and lock files in one request. Check versions and advisories against the registry before you upgrade.

## More

- API docs

- Blog

Source: https://nolimits.sh/skills/migrate-dependencies
