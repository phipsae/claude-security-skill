#!/usr/bin/env bash
set -euo pipefail

# Setup Slither MCP server for Claude Code
# Registers the slither-mcp server so Claude can use Slither's static analysis tools.

if ! command -v uvx &>/dev/null; then
  echo "Error: uvx is not installed."
  echo "Install it with: curl -LsSf https://astral.sh/uv/install.sh | sh"
  exit 1
fi

echo "Registering Slither MCP server with Claude Code..."
claude mcp add --transport stdio slither -- uvx --from "git+https://github.com/trailofbits/slither-mcp" slither-mcp

echo ""
echo "Slither MCP server registered successfully."
echo "Please restart Claude Code for the new tools to become available."
