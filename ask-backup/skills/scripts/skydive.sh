#!/usr/bin/env bash
# skydive.sh — Entry point for the Skydive autonomous computer-use skill
# Usage: ./skydive.sh <command> [args...]
#
# Commands:
#   screenshot [output_path]   Capture screen via ffmpeg x11grab
#   browser <cmd> [args...]    Delegate to scripts/browser.py
#   input <cmd> [args...]      Delegate to scripts/input.sh
#   capabilities               List available capabilities
#   test                       Run a quick end-to-end test

set -euo pipefail

SKYDIVE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPTS_DIR="$SKYDIVE_DIR/skydive/scripts"

CMD="${1:-}"
shift || true

case "$CMD" in
    screenshot)
        "$SCRIPTS_DIR/screenshot.sh" "${@:-/tmp/skydive_screenshot.png}"
        ;;
    browser)
        python3 "$SCRIPTS_DIR/browser.py" "$@"
        ;;
    input)
        "$SCRIPTS_DIR/input.sh" "$@"
        ;;
    capabilities)
        echo "Available capabilities:"
        echo "  - screenshot (ffmpeg x11grab)"
        echo "  - browser automation (Playwright + Firefox)"
        echo "  - filesystem (native tools)"
        echo "  - terminal (local_command)"
        echo "  - web search (web_search)"
        echo "  - memory (set_memory/get_memories)"
        echo "  - mouse/keyboard (ydotool + ydotoold)"
        echo ""
        echo "Limited/unavailable:"
        echo "  - window management (no wmctrl/xdotool)"
        ;;
    test)
        echo "Running Skydive self-test..."
        echo ""
        echo "1. Screenshot test:"
        SCREENSHOT=$("$SCRIPTS_DIR/screenshot.sh" /tmp/skydive_selftest.png)
        if [[ -f "$SCREENSHOT" ]]; then
            echo "   PASS: Screenshot saved to $SCREENSHOT"
        else
            echo "   FAIL: Screenshot not created"
        fi
        echo ""
        echo "2. Browser launch test:"
        python3 "$SCRIPTS_DIR/browser.py" launch true 2>&1 | head -1
        python3 "$SCRIPTS_DIR/browser.py" close 2>&1 | head -1
        echo ""
        echo "3. Filesystem test:"
        if touch /tmp/skydive_fs_test 2>/dev/null && rm /tmp/skydive_fs_test 2>/dev/null; then
            echo "   PASS: Filesystem read/write works"
        else
            echo "   FAIL: Filesystem test failed"
        fi
        echo ""
        echo "Self-test complete."
        ;;
    *)
        echo "Usage: $0 {screenshot|browser|input|capabilities|test} [args...]"
        echo ""
        echo "Examples:"
        echo "  $0 screenshot /tmp/myscreen.png"
        echo "  $0 browser open_url https://example.com"
        echo "  $0 browser click 'button.submit'"
        echo "  $0 capabilities"
        echo "  $0 test"
        ;;
esac