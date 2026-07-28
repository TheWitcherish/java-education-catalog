#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(git rev-parse --show-toplevel)"

SPEC=$(cat "$REPO_ROOT/SPEC.md")
CURRENT_HTML=$(cat "$REPO_ROOT/index.html")
PROMPT_TEMPLATE=$(cat "$SCRIPT_DIR/generate-html-prompt.md")

USER_PROMPT=$(jq -n \
  --arg spec "$SPEC" \
  --arg html "$CURRENT_HTML" \
  '"Here is the current SPEC.md:\n\n---\n\($spec)\n---\n\nHere is the current index.html:\n\n---\n\($html)\n---\n\nReturn ONLY the full updated index.html contents. No prose, no code fences."')

# jq -n produces a JSON string; unwrap it for the payload
USER_PROMPT=$(echo "$USER_PROMPT" | jq -r .)

PAYLOAD=$(jq -n \
  --arg system "$PROMPT_TEMPLATE" \
  --arg user "$USER_PROMPT" \
  '{
    "model": "openai/gpt-4o",
    "messages": [
      {"role": "system", "content": $system},
      {"role": "user", "content": $user}
    ],
    "max_tokens": 16000,
    "temperature": 0.2
  }')

RESPONSE=$(curl -sf "https://models.github.ai/inference/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $GITHUB_TOKEN" \
  -d "$PAYLOAD")

NEW_HTML=$(echo "$RESPONSE" | jq -r '.choices[0].message.content')

if [ -z "$NEW_HTML" ] || [ "$NEW_HTML" = "null" ]; then
  echo "Error: No content in model response"
  echo "$RESPONSE" | jq .
  exit 1
fi

# Strip accidental markdown code fences if the model adds them despite instructions
NEW_HTML=$(echo "$NEW_HTML" | sed -E '1{/^```(html)?$/d;}; ${/^```$/d;}')

# Sanity check: must look like an HTML document
if ! echo "$NEW_HTML" | head -5 | grep -qi '<!DOCTYPE html\|<html'; then
  echo "Error: Model output does not look like HTML"
  echo "$NEW_HTML" | head -20
  exit 1
fi

printf '%s\n' "$NEW_HTML" > "$REPO_ROOT/index.html"
