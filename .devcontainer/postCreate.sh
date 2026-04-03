#!/bin/bash
set -e

# ── 1. Install Bun ────────────────────────────────────────────────────────────
curl -fsSL https://bun.sh/install | bash

export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# ── 2. Install GitHub Copilot CLI ─────────────────────────────────────────────
npm install -g @githubnext/github-copilot-cli

# ── 3. Install ralph-wiggum globally via Bun ─────────────────────────────────
bun add -g @th0rgal/ralph-wiggum

# ── 4. Persist Bun PATH + ralphc alias in shell configs ──────────────────────
BUN_PATH_LINE='export BUN_INSTALL="$HOME/.bun"'$'\n''export PATH="$BUN_INSTALL/bin:$PATH"'
ALIAS_LINE='alias ralphc="ralph --agent copilot"'

for RC in "$HOME/.bashrc" "$HOME/.zshrc"; do
  [ -f "$RC" ] || continue

  if ! grep -q 'BUN_INSTALL' "$RC"; then
    printf '\n# Bun\n%s\n' "$BUN_PATH_LINE" >> "$RC"
  fi

  if ! grep -q 'alias ralphc' "$RC"; then
    printf '\n# ralph-wiggum\n%s\n' "$ALIAS_LINE" >> "$RC"
  fi
done

# ── 5. Prompt Copilot CLI authentication ──────────────────────────────────────
echo ""
echo "============================================================"
echo " GitHub Copilot CLI — please authenticate to continue."
echo "============================================================"
github-copilot-cli auth
