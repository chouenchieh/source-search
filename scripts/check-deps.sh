#!/usr/bin/env bash
# source-search dependency check
# Verifies that the web-access skill and its CDP proxy are available.

set -e

WEB_ACCESS_DIR="${HOME}/.claude/skills/web-access"

if [ ! -d "$WEB_ACCESS_DIR" ]; then
    echo "❌ web-access skill not found at $WEB_ACCESS_DIR"
    echo ""
    echo "source-search depends on web-access for CDP browser verification."
    echo "Install it from: https://github.com/eze-is/web-access"
    exit 1
fi

echo "✅ web-access skill found"

if [ -f "${WEB_ACCESS_DIR}/scripts/check-deps.mjs" ]; then
    node "${WEB_ACCESS_DIR}/scripts/check-deps.mjs"
else
    echo "⚠️  web-access check-deps.mjs not found. CDP proxy may not be available."
    echo "    Make sure Chrome remote debugging is enabled and the proxy is running."
fi
