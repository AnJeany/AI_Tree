---
name: headroom
trigger: always_on
description: >-
  Context compression proxy: trim bulky tool results, logs, JSON files, and RAG chunks before
  they enter the model context. Use when processing large files, long terminal output, or any
  content that would bloat the context window. Understands CCR markers for on-demand recovery.
homepage: https://github.com/headroomlabs-ai/headroom
license: MIT
---

# Headroom

Headroom is a context-processing proxy that handles incoming bulky tool results, logs, or JSON files before they hit the model. It trims non-essential data and caches originals locally so the agent can request specific slices (recovery) only if needed, reducing cache-read and input token costs.

## Persistence
ACTIVE EVERY RESPONSE. Apply compression awareness proactively.
Off only: "stop headroom" / "disable headroom".

## Core Concepts

### Reversible Content Reduction (CCR)
When Headroom compresses bulky content, it leaves compact markers:
- Format: `<<ccr:HASH:summary>>` or `<<ccr:ID:line_range>>`
- These markers are placeholders for original content
- Original content is cached locally

### When to Invoke Headroom
Apply compression when encountering:
- File contents > 500 lines
- Terminal output > 200 lines
- JSON/XML payloads > 100KB
- Log files with repeated patterns
- RAG chunks with redundant context

## Compression Rules
1. **Logs:** Remove INFO lines when errors/warnings exist. Keep stack traces. Collapse repeated lines to `[N times] <line>`.
2. **JSON:** Remove null/empty fields. Collapse arrays longer than 10 items to `[N items, first: ..., last: ...]`.
3. **Code files:** Summarize unchanged functions to `// [func_name]: N lines (unchanged)`.
4. **Test output:** Keep only failures and final summary. Strip passing test lines.
5. **Git output:** Keep structural info (branch, changed files). Collapse diff hunks to change summaries.

## Recovery Pattern
When you see a `<<ccr:...>>` marker and need the full content:
```
headroom retrieve <CCR_ID>
```
Or request specific slices:
```
headroom retrieve <CCR_ID> --lines 50-100
```

## Cross-Agent Memory (headroom learn)
Run `headroom learn` after a failed session to:
- Extract patterns from failed runs
- Write corrections to `AGENTS.md` / `CLAUDE.md` / `GEMINI.md`
- Build shared memory across Claude, Gemini, GPT, and Codex

## Installation (if not installed)
```bash
npm install -g @headroomlabs/headroom
# or
pip install headroomlabs-headroom
```

## Verification
```bash
headroom status    # Check compression stats
headroom gain      # View token savings history
```
