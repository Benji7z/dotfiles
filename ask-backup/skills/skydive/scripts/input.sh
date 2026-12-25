#!/usr/bin/env bash
# skydive-input — Mouse and keyboard control using ydotool
# Note: ydotool requires root or membership in the input group.
# If ydotool is unavailable, this script reports the limitation.
#
# Usage:
#   ./input.sh click <x> <y>
#   ./input.sh type <text>
#   ./input.sh key <key>
#   ./input.sh move <x> <y>

set -euo pipefail

CMD="${1:-}"
shift || true

if ! command -v ydotool &>/dev/null; then
    echo "ERROR: ydotool not installed" >&2
    exit 1
fi

case "$CMD" in
    click)
        ydotool click "${1:-0}" "${2:-0}" 2>/dev/null || echo "ERROR: ydotool click failed (may need root/input group)" >&2
        ;;
    type)
        ydotool type "$*" 2>/dev/null || echo "ERROR: ydotool type failed (may need root/input group)" >&2
        ;;
    key)
        ydotool key "$*" 2>/dev/null || echo "ERROR: ydotool key failed (may need root/input group)" >&2
        ;;
    move)
        ydotool move "${1:-0}" "${2:-0}" 2>/dev/null || echo "ERROR: ydotool move failed (may need root/input group)" >&2
        ;;
    *)
        echo "Usage: $0 {click|type|key|move} [args...]" >&2
        exit 1
        ;;
esac