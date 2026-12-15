#!/usr/bin/env bash
set -euo pipefail
: "${NL_KEY:?Export your NOLIMITS API key as NL_KEY}"

system='Turn the user description into a regular expression for jq test. Use it only for defensive or productivity tasks. Return only a JSON object with two string fields: pattern and explanation. Put the regex in pattern without delimiters or code fences. Escape backslashes as required by JSON. Explain any assumptions and do not claim you ran tests.'
input='Match a whole string containing exactly three ASCII uppercase letters, a hyphen, and two ASCII digits. Reject trailing newlines.'

body=$(jq -n --arg system "$system" --arg input "$input" '{model:"nolimits-fast",messages:[{role:"system",content:$system},{role:"user",content:$input}]}')
response=$(curl --silent --show-error --fail-with-body https://api.nolimits.sh/v1/chat/completions \
  -H "Authorization: Bearer $NL_KEY" \
  -H 'Content-Type: application/json' \
  --data "$body")
answer=$(jq -er '.choices[0].message.content | strings' <<< "$response")
pattern=$(jq -er 'select((.explanation | type) == "string") | .pattern | strings | select(length > 0)' <<< "$answer")

if ! jq -en --arg pattern "$pattern" '
  (["ABC-12", "XYZ-00"] | all(.[]; test($pattern))) and
  (["", "abc-12", "ABCD-12", "ABC-123", "ABC-12\n", "xABC-12", "ABC-１２", "ÅBC-12"] | all(.[]; test($pattern) | not))
' >/dev/null; then
  printf '%s\n' 'The returned regex failed the local tests.' >&2
  exit 1
fi

printf '%s\n' "$answer"
