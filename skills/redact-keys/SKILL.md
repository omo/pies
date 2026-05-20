---
name: redact-keys
description: Scrubs API keys from HTML files using values in ~/.env. Use when exporting pi session HTML or sharing any HTML that may contain secrets. Replaces key values with [REDACTED] in-place and renames to pi-session-{timestamp}-{slug}.html. The agent should provide a short meaningful slug (e.g. redact-key-skill) as the second argument.
---

## Scrub API Keys from HTML

Takes an HTML file and replaces every occurrence of API key values (loaded from `~/.env`) with `[REDACTED]`.

### Usage

The agent should provide a short, meaningful slug summarizing the session:

```bash
./redact-keys.py path/to/file.html <slug>
```

Scrubs the file **in-place**, then moves it to `sessions/pi-session-{current-utc-timestamp}-{slug}.html`.

### Pipe mode

```bash
cat file.html | ./redact-keys.py
```

Reads from stdin and prints scrubbed output to stdout.
