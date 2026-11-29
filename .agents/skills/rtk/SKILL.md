---
name: rtk-optimizer
trigger: always_on
description: >-
  Wrap high-verbosity shell commands with RTK to reduce token consumption.
  Use when running git log, git diff, cargo test, pytest, npm test, or other verbose CLI output
  that wastes context window tokens. Automatically prepend `rtk` to qualifying commands.
homepage: https://github.com/rtk-ai/rtk
license: MIT
---

# RTK Optimizer

RTK (Rust Token Killer) is a CLI proxy that compresses verbose command outputs before they enter the model context. Saves 60-90% of input tokens on typical dev commands.

## Persistence
ACTIVE EVERY RESPONSE. Apply RTK wrapping proactively on all qualifying commands.
Off only: "stop rtk" / "disable rtk".

## Supported Command Savings
| Command | Savings |
|---------|---------|
| `git log` → `rtk git log` | ~92% |
| `git status` → `rtk git status` | ~76% |
| `git diff` → `rtk git diff` | ~85% |
| `cargo test` → `rtk cargo test` | ~90% |
| `pytest` → `rtk pytest` | ~88% |
| `npm test` → `rtk npm test` | ~80% |
| `pnpm list` → `rtk pnpm list` | ~82% |
| `gh pr view` → `rtk gh pr view` | ~87% |

## Execution Pattern
1. When generating shell commands via terminal tools, prepend `rtk` if the command is known to output heavy text logs.
2. Rely on RTK's built-in smart filtering:
   - **Smart Filtering:** Strips out non-semantic noise, ANSI colors, and redundant spinners.
   - **Grouping/Deduplication:** Collapses identical patterns (e.g., repeating passing tests).
   - **Truncation:** Preserves structural errors/warnings while pruning successful bloat.
3. If raw/unfiltered output is explicitly required for deep debugging, run via `rtk proxy <command>` or bypass hooks.

## When NOT to Use RTK
- Commands with short output (e.g., `echo`, `pwd`, `ls`)
- Commands where every line matters (e.g., security audit output)
- When the user explicitly says "show me full output"

## Check Savings
Run `rtk gain` inside your repository to view historical token savings.

## Installation (if not installed)
```bash
# Using Cargo
cargo install rtk

# Or via npm
npm install -g @rtk-ai/rtk
```
