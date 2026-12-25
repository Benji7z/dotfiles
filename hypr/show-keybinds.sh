#!/usr/bin/env bash
# Pretty-print all active Hyprland keybinds from the current config.
# Requires: hyprland (hyprctl), bash

set -euo pipefail

if ! command -v hyprctl >/dev/null 2>&1; then
    echo "hyprctl not found. Are you running this from inside Hyprland?" >&2
    exit 1
fi

echo "=== Hyprland Keybinds ==="
echo

while IFS= read -r line; do
    key=$(echo "$line" | awk -F: '{print $1}' | sed 's/[[:space:]]*$//')
    desc=$(echo "$line" | cut -d: -f2- | sed 's/^[[:space:]]*//')
    printf '%-32s %s\n' "$key" "$desc"
done < <(hyprctl binds -j | \
    jq -r '.[] | "\(.keyboard // .key) + \(.modmask): \(.description // .dispatcher)"' 2>/dev/null || true)

echo
echo "(Use: hyprctl binds -j for raw JSON)"
