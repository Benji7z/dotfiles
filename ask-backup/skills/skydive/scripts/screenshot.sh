#!/usr/bin/env bash
# skydive-screenshot — Capture a screenshot using ffmpeg x11grab
# Usage: ./screenshot.sh [output_path]
# Default output: /tmp/skydive_screenshot_<timestamp>.png

set -euo pipefail

OUTPUT="${1:-/tmp/skydive_screenshot_$(date +%s).png}"

ffmpeg -f x11grab -i :0 -frames:v 1 -update 1 -y "$OUTPUT" 2>/dev/null

if [[ -f "$OUTPUT" ]]; then
    echo "$OUTPUT"
else
    echo "ERROR: screenshot failed" >&2
    exit 1
fi