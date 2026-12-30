#!/usr/bin/env bash
# Copies skills/ and commands/ from kinotic-ai/agent-plugin, puts the files in overlay/ over
# them, and sets this plugin's version to the copied one.
#
# Usage: scripts/sync.sh [branch or tag, default main]
# AGENT_PLUGIN_REPO overrides the repository, e.g. with the path of a local checkout.
set -euo pipefail

ref="${1:-main}"
repo="${AGENT_PLUGIN_REPO:-https://github.com/kinotic-ai/agent-plugin.git}"
cd "$(dirname "$0")/.."

source_dir="$(mktemp -d)"
trap 'rm -rf "$source_dir"' EXIT
git clone --quiet --depth 1 --branch "$ref" "$repo" "$source_dir"

# An overlay file replaces one that agent-plugin has. If agent-plugin moved or removed it, the
# copied skills no longer point at ours.
while IFS= read -r file; do
  if [ ! -f "$source_dir/$file" ]; then
    echo "error: agent-plugin@$ref has no $file, which overlay/ replaces" >&2
    exit 1
  fi
done < <(cd overlay && find . -type f | sed 's#^\./##')

rm -rf skills commands
cp -R "$source_dir/skills" "$source_dir/commands" .
cp -R overlay/. .

version="$(jq -er .version "$source_dir/.claude-plugin/plugin.json")"
manifest="$(jq --arg version "$version" '.version = $version' .grok-plugin/plugin.json)"
printf '%s\n' "$manifest" > .grok-plugin/plugin.json

echo "Synced kinotic $version from agent-plugin@$(git -C "$source_dir" rev-parse --short HEAD)"

if grep -rniE 'claude|codex' skills commands; then
  echo "warning: the lines above name another coding agent; move them to coding-agent.md in agent-plugin" >&2
fi
