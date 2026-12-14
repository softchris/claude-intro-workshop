#!/usr/bin/env bash
# Records every workshop demo as an .mp4 using VHS and YOUR signed-in Claude Code.
#
#   ./demos/record-all.sh          record all demos, in order
#   ./demos/record-all.sh 05       record only demos whose names start with "05"
#   ./demos/record-all.sh 1        record demos 10 to 19 (any name starting with "1")
#
# Recording happens in a throwaway copy of this repo, so your working tree is untouched.
# Finished clips are copied to demos/out/.
set -euo pipefail

command -v vhs >/dev/null || { echo "VHS isn't installed. Run: brew install vhs"; exit 1; }
command -v claude >/dev/null || { echo "Claude Code isn't installed or isn't on your PATH."; exit 1; }
if [ -z "${GITHUB_PAT:-}" ]; then
  echo "Note: GITHUB_PAT isn't set, so demos 20 and 21 (GitHub MCP) will fail. See demos/README.md."
fi
command -v nano >/dev/null || echo "Note: nano isn't installed, so demo 08 (Ctrl+G edits the plan) will stall. See demos/README.md."

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${TMPDIR:-/tmp}/brew-demo-$(date +%Y%m%d-%H%M%S)"
ONLY="${1:-}"

echo "Setting up a throwaway copy in $WORK"
git clone -q "$ROOT" "$WORK"
cd "$WORK"
git remote set-url origin https://github.com/softchris/claude-intro-workshop.git
git config user.name "Brew & Co. demo"
git config user.email "demo@example.com"
npm install --silent --no-audit --no-fund

mkdir -p .claude demo-out
cp "$ROOT/demos/assets/settings.local.json" .claude/settings.local.json
cp -R "$ROOT/demos/assets" .demo-assets
printf '.claude/settings.local.json\n.demo-assets/\ndemo-out/\n' >> .git/info/exclude

for tape in "$ROOT"/demos/tapes/*.tape; do
  name="$(basename "$tape" .tape)"
  if [ -n "$ONLY" ] && [[ "$name" != 00-* && "$name" != "$ONLY"* ]]; then
    continue
  fi
  echo "▶ Recording $name"
  vhs "$tape"
done

mkdir -p "$ROOT/demos/out"
cp demo-out/*.mp4 "$ROOT/demos/out/"
echo "✓ Done. Clips are in demos/out/"
ls -1 "$ROOT/demos/out"
