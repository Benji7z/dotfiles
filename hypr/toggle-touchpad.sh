#!/usr/bin/env bash
set -euo pipefail

DEVICE="elan06fa:00-04f3:327e-touchpad"
STATE_FILE="${XDG_RUNTIME_DIR:-/tmp}/touchpad.state"

if [[ -f "$STATE_FILE" ]] && [[ "$(cat "$STATE_FILE")" == "disabled" ]]; then
    hyprctl eval "hl.device({ name = '$DEVICE', enabled = true })" >/dev/null
    echo "enabled" > "$STATE_FILE"
else
    hyprctl eval "hl.device({ name = '$DEVICE', enabled = false })" >/dev/null
    echo "disabled" > "$STATE_FILE"
fi
