#!/usr/bin/env bash
# Build the zip that claude.ai and the Claude desktop app accept.
# The archive must hold naval-wealth-review/SKILL.md, not a bare SKILL.md.
set -euo pipefail
cd "$(dirname "$0")/.."

NAME=naval-wealth-review
mkdir -p dist
rm -f "dist/$NAME.zip"
(cd skills && zip -rq "../dist/$NAME.zip" "$NAME" -x '*.DS_Store')
echo "Built dist/$NAME.zip"
