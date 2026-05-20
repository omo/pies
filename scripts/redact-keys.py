#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.9"
# ///

import os
import sys


def load_keys(env_path: str) -> list[str]:
    """Load all API key values from a .env file."""
    keys = []
    with open(env_path) as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            _, val = line.split("=", 1)
            val = val.strip().strip("'\"")
            if val:
                keys.append(val)
    return keys


def redact(text: str, keys: list[str]) -> str:
    """Replace every occurrence of each key with [REDACTED]."""
    # Process longer keys first to avoid partial-substring false negatives.
    for k in sorted(keys, key=len, reverse=True):
        text = text.replace(k, "[REDACTED]")
    return text


def main() -> None:
    env = os.path.expanduser("~/.env")
    if not os.path.exists(env):
        sys.exit(f"Error: {env} not found")

    keys = load_keys(env)

    if len(sys.argv) > 1:
        path = sys.argv[1]
        with open(path) as f:
            html = f.read()
        scrubbed = redact(html, keys)
        with open(path, "w") as f:
            f.write(scrubbed)
    else:
        html = sys.stdin.read()
        print(redact(html, keys), end="")


if __name__ == "__main__":
    main()
