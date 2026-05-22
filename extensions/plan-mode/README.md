# Plan Mode Extension

Read-only exploration mode for safe code analysis.

## Features

- **Read-only tools** — restricts available tools to `read`, `bash`, `grep`, `find`, `ls`, `questionnaire`
- **Bash allowlist** — only read-only bash commands are allowed
- **Plan extraction** — extracts numbered steps from `Plan:` sections
- **Progress tracking** — widget shows completion status during execution
- **`[DONE:n]` markers** — explicit step completion tracking
- **Session persistence** — state survives session resume

## Commands

- `/plan` — Toggle plan mode
- `/todos` — Show current plan progress
- `Ctrl+Alt+P` — Toggle plan mode (shortcut)

## Usage

1. Enable plan mode with `/plan` or `--plan` flag
2. Ask the agent to analyze code and create a plan
3. The agent should output a numbered plan under a `Plan:` header:

```
Plan:
1. First step description
2. Second step description
3. Third step description
```

4. Choose "Execute the plan" when prompted
5. During execution, the agent marks steps complete with `[DONE:n]` tags
6. Progress widget shows completion status

## Typecheck

```bash
npm install
npm run typecheck
```
