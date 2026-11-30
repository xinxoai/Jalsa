#!/usr/bin/env bash
# Starts the Playwright MCP server. In Claude Code cloud sessions it uses the
# preinstalled Chromium; elsewhere Playwright picks its own browser.
args=(--headless --isolated --browser chromium)
if [ -x /opt/pw-browsers/chromium ]; then
  args+=(--executable-path /opt/pw-browsers/chromium --no-sandbox)
fi
exec npx -y @playwright/mcp@0.0.86 "${args[@]}" "$@"
