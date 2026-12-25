#!/usr/bin/env python3
# skydive-browser — Minimal browser automation using Playwright
# Supports: open_url, navigate, click, fill, screenshot, extract_text, close
#
# Usage:
#   ./browser.py <command> [args...]
#
# Commands:
#   launch [headless]          Launch browser
#   open_url <url>             Open a URL
#   click <selector>           Click an element by CSS selector
#   fill <selector> <text>     Fill a text field
#   press <selector> <key>     Press a key on focused element
#   text <selector>            Extract text content of element
#   screenshot [path]          Take a page screenshot
#   title                      Get page title
#   url                        Get current URL
#   close                      Close browser

import sys
import os
import json
from playwright.sync_api import sync_playwright

_browser = None
_page = None
_playwright = None


def _ensure_browser(headless=True):
    global _browser, _page, _playwright
    if _browser is None:
        _playwright = sync_playwright().start()
        _browser = _playwright.firefox.launch(headless=headless)
        _page = _browser.new_page()


def cmd_launch(args):
    headless = True
    if args and args[0].lower() in ("false", "0", "no"):
        headless = False
    _ensure_browser(headless=headless)
    print(json.dumps({"status": "launched", "headless": headless}))


def cmd_open_url(args):
    if not args:
        print(json.dumps({"error": "url required"}), file=sys.stderr)
        sys.exit(1)
    _ensure_browser()
    _page.goto(args[0], wait_until="domcontentloaded")
    print(json.dumps({"status": "ok", "url": _page.url, "title": _page.title()}))


def cmd_click(args):
    if not args:
        print(json.dumps({"error": "selector required"}), file=sys.stderr)
        sys.exit(1)
    _ensure_browser()
    _page.click(args[0])
    print(json.dumps({"status": "ok", "clicked": args[0]}))


def cmd_fill(args):
    if len(args) < 2:
        print(json.dumps({"error": "selector and text required"}), file=sys.stderr)
        sys.exit(1)
    _ensure_browser()
    _page.fill(args[0], args[1])
    print(json.dumps({"status": "ok", "filled": args[0]}))


def cmd_press(args):
    if len(args) < 2:
        print(json.dumps({"error": "selector and key required"}), file=sys.stderr)
        sys.exit(1)
    _ensure_browser()
    _page.press(args[0], args[1])
    print(json.dumps({"status": "ok", "pressed": args[1]}))


def cmd_text(args):
    if not args:
        print(json.dumps({"error": "selector required"}), file=sys.stderr)
        sys.exit(1)
    _ensure_browser()
    content = _page.text_content(args[0])
    print(json.dumps({"status": "ok", "selector": args[0], "text": content}))


def cmd_screenshot(args):
    _ensure_browser()
    path = args[0] if args else f"/tmp/skydive_browser_{os.getpid()}.png"
    _page.screenshot(path=path, full_page=True)
    print(json.dumps({"status": "ok", "path": path}))


def cmd_title(args):
    _ensure_browser()
    print(json.dumps({"status": "ok", "title": _page.title()}))


def cmd_url(args):
    _ensure_browser()
    print(json.dumps({"status": "ok", "url": _page.url}))


def cmd_close(args):
    global _browser, _page, _playwright
    if _browser:
        _browser.close()
        _browser = None
    if _playwright:
        _playwright.stop()
        _playwright = None
    _page = None
    print(json.dumps({"status": "closed"}))


COMMANDS = {
    "launch": cmd_launch,
    "open_url": cmd_open_url,
    "click": cmd_click,
    "fill": cmd_fill,
    "press": cmd_press,
    "text": cmd_text,
    "screenshot": cmd_screenshot,
    "title": cmd_title,
    "url": cmd_url,
    "close": cmd_close,
}


def main():
    if len(sys.argv) < 2:
        print("Usage: browser.py <command> [args...]", file=sys.stderr)
        sys.exit(1)
    cmd = sys.argv[1]
    args = sys.argv[2:]
    if cmd not in COMMANDS:
        print(f"Unknown command: {cmd}", file=sys.stderr)
        print(f"Available: {', '.join(COMMANDS)}", file=sys.stderr)
        sys.exit(1)
    COMMANDS[cmd](args)


if __name__ == "__main__":
    main()