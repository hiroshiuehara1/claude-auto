# claude-auto

Auto-resume [Claude Code](https://docs.anthropic.com/en/docs/claude-code) after rate limits.

When using Claude Code with a Pro/Max subscription, you hit usage limits that reset after a few hours. `claude-auto` wraps `claude` to automatically wait and resume your session — no babysitting required.

## How it works

1. Launches `claude` with all your arguments
2. When Claude Code exits (e.g. you press Ctrl+D after hitting a rate limit), prompts you to confirm
3. Sleeps with a visible countdown timer
4. Resumes the session with `claude --continue`
5. Repeats until the task completes or max retries are reached

## Install

```bash
git clone https://github.com/hiroshiuehara1/claude-auto.git
cd claude-auto
bash install.sh
```

Or manually:

```bash
cp claude-auto ~/.local/bin/
chmod +x ~/.local/bin/claude-auto
```

## Usage

```bash
# Basic — starts claude, auto-resumes after rate limits
claude-auto

# Pass any claude arguments
claude-auto --model opus

# Custom wait time (2 hours instead of default 5)
CLAUDE_AUTO_WAIT=120 claude-auto

# Limit retries
CLAUDE_AUTO_RETRIES=3 claude-auto

# Skip confirmation prompt (fully hands-off)
CLAUDE_AUTO_CONFIRM=0 claude-auto
```

## Configuration

All configuration is via environment variables:

| Variable | Default | Description |
|---|---|---|
| `CLAUDE_AUTO_WAIT` | `300` | Minutes to wait before resuming (default: 5 hours) |
| `CLAUDE_AUTO_RETRIES` | `5` | Maximum number of resume attempts |
| `CLAUDE_AUTO_CONFIRM` | `30` | Seconds to wait for confirmation before proceeding (0 = skip) |

## Features

- **Countdown timer** — Live `HH:MM:SS` display so you know exactly when it resumes
- **Confirmation prompt** — After exit, 30s window to press Enter (resume now) or `q` (quit)
- **Timestamps** — Every event is logged with date/time
- **Clean Ctrl+C** — Interrupt at any point to stop cleanly
- **Zero dependencies** — Pure bash, no external tools needed

## Shell alias

Add to `~/.zshrc` or `~/.bashrc`:

```bash
alias ca='claude-auto'
```

## Limitations

- **No rate-limit detection** — Claude Code doesn't expose a specific exit code for rate limits, so the script resumes on any exit. The confirmation prompt prevents unwanted resumes.
- **Fixed wait time** — Uses a fixed sleep rather than knowing the exact reset time. Tune with `CLAUDE_AUTO_WAIT`.
- **Interactive only** — For scripted/CI use, a different approach with `claude -p` and retry logic would be needed.

## License

MIT
