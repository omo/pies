#!/usr/bin/env bash
#
# setup.sh — Symlink pies configs into pi's agent directory.
#
# Links:
#   bwpi                      → ~/.local/bin/bwpi
#   extensions/*              → ~/.pi/agent/extensions/
#   prompts/*                 → ~/.pi/agent/prompts/
#   skills/*                  → ~/.pi/agent/skills/

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOCAL_BIN="$HOME/.local/bin"
PI_AGENT="$HOME/.pi/agent"

# --- helpers ---
link_item() {
    local src="$1" dst="$2"
    local name="${3:-$(basename "$src")}"

    mkdir -p "$(dirname "$dst")"

    if [[ -L "$dst" ]]; then
        local existing
        existing="$(readlink "$dst")"
        if [[ "$existing" == "$src" ]]; then
            echo "  ✓ already linked: $dst -> $src"
            return
        fi
        echo "  ✗ $dst points to $existing — replacing"
        rm "$dst"
    elif [[ -e "$dst" ]]; then
        echo "  ✗ $dst exists and is not a symlink — backing up to ${dst}.bak"
        mv "$dst" "${dst}.bak"
    fi

    ln -s "$src" "$dst"
    echo "  → linked $dst -> $src"
}

# --- bwpi ---
echo "==> bwpi"
link_item "$SCRIPT_DIR/bwpi" "$LOCAL_BIN/bwpi"
chmod +x "$SCRIPT_DIR/bwpi"

# --- extensions ---
echo "==> extensions"
for ext in "$SCRIPT_DIR/extensions/"*/; do
    [[ -d "$ext" ]] || continue
    name="$(basename "$ext")"
    link_item "$ext" "$PI_AGENT/extensions/$name"
done

# --- prompts ---
echo "==> prompts"
for prompt in "$SCRIPT_DIR/prompts/"*.md; do
    [[ -f "$prompt" ]] || continue
    name="$(basename "$prompt")"
    link_item "$prompt" "$PI_AGENT/prompts/$name"
done

# --- skills ---
echo "==> skills"
for skill in "$SCRIPT_DIR/skills/"*/SKILL.md; do
    [[ -f "$skill" ]] || continue
    name="$(basename "$(dirname "$skill")")"
    link_item "$(dirname "$skill")" "$PI_AGENT/skills/$name"
done

echo ""
echo "Done. Run 'pi config' to enable/disable extensions and skills interactively."
echo "Verify with: ls -la ~/.pi/agent/"
