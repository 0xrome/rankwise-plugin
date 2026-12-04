#!/bin/sh
# Builds the ChatGPT plugin ZIP for the OpenAI portal ("Create draft from ZIP").
# The demo video link goes in at build time, so it stays out of the public repo:
#   OPENAI_DEMO_RECORDING_URL=https://... sh scripts/build-openai-zip.sh out.zip
set -eu
out="${1:?usage: build-openai-zip.sh <out.zip>}"
: "${OPENAI_DEMO_RECORDING_URL:?set OPENAI_DEMO_RECORDING_URL}"
root="$(cd "$(dirname "$0")/.." && pwd)"
stage="$(mktemp -d)"
trap 'rm -r "$stage"' EXIT
# The ZIP takes the OpenAI MCP config (no headers): the portal refuses the root one.
cp "$root/.codex-plugin/mcp.json" "$stage/.mcp.json"
cp -R "$root/skills" "$stage/"
mkdir "$stage/.codex-plugin"
cp "$root/.codex-plugin/plugin.json" "$stage/.codex-plugin/"
mkdir "$stage/assets"
cp "$root/assets/logo.png" "$root/assets/logo-dark.png" "$root/assets/logo.svg" "$stage/assets/"
python3 - "$stage/.codex-plugin/plugin.json" <<'PY'
import json, os, sys
p = sys.argv[1]; d = json.load(open(p))
d["extensions"]["com.openai"]["review"]["demo_recording_url"] = os.environ["OPENAI_DEMO_RECORDING_URL"]
json.dump(d, open(p, "w"), indent=2, ensure_ascii=False)
PY
case "$out" in /*) ;; *) out="$PWD/$out" ;; esac
rm -f "$out"
(cd "$stage" && zip -q -X -r "$out" .mcp.json skills assets .codex-plugin)
echo "built $out"
