---
name: regex-builder
description: "Turns a plain-English description into a regular expression and checks it against matching and nonmatching examples."
---

## What it does

Builds a regex for the engine used by `jq`. It returns the pattern and a short explanation. The example script tests the returned pattern locally before printing the answer.

## How to use it

Describe what should match and whether the regex should match the whole string or find a substring. For the built-in sample, run `bash example.sh`. To request a pattern directly, use this Bash example:

```bash
system='Turn the user description into a regular expression for jq test. Use it only for defensive or productivity tasks. Return only a JSON object with two string fields: pattern and explanation. Put the regex in pattern without delimiters or code fences. Escape backslashes as required by JSON. Explain any assumptions and do not claim you ran tests.'
input='Match a whole string containing exactly three ASCII uppercase letters, a hyphen, and two ASCII digits. Reject trailing newlines.'
body=$(jq -n --arg system "$system" --arg input "$input" '{model:"nolimits-fast",messages:[{role:"system",content:$system},{role:"user",content:$input}]}')
curl --silent --show-error --fail-with-body https://api.nolimits.sh/v1/chat/completions \
  -H "Authorization: Bearer ${NL_KEY:?Set NL_KEY first}" \
  -H 'Content-Type: application/json' \
  --data "$body" | jq -er '.choices[0].message.content'
```

The direct request returns a candidate. Use the local checks in `example.sh` to verify it. If you change the description, update the test cases too.

## Tips

- Include examples that should match and examples that should fail.
- Test boundary cases such as empty input, extra characters, and trailing newlines.
- If you use the pattern outside `jq`, test it again in the target regex engine.

## Setup

Install Bash, `curl`, and `jq`. Export your NOLIMITS API key as `NL_KEY` before running either example: `export NL_KEY='your-api-key'`. Keep the key out of scripts and source control.

---

Get an API key at [nolimits.sh](https://nolimits.sh/?utm_source=github&utm_medium=skill&utm_campaign=regex-builder).
