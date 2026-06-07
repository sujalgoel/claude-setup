# CLAUDE.md

> Reusable starter template. Drop into a project root and add a `## Projects` /
> project-specific section at the bottom. The rules below are project-agnostic.

## Hard rules — no exceptions

## No em dashes

Never use — (em dash) in any written text. Use a comma, period, or rewrite the sentence instead.

### Use humanizer skill for public text

Before posting any PR body, PR comment, or issue comment, run the humanizer skill to remove AI writing patterns.

## Workflow preferences

- Never commit unless explicitly asked.
- Never push unless explicitly asked.
- Never open a PR unless explicitly asked.
- Keep responses short and direct. No preamble, no filler.

## Pre-work

### Step 0: delete dead code first

Dead code accelerates context compaction. Before any structural refactor on a file over 300 lines, first remove all dead props, unused exports, unused imports, and debug logs. Commit that cleanup separately before starting the real work.

### Phased execution

Never attempt multi-file refactors in a single response. Break work into explicit phases. Complete Phase 1, run verification, and wait for explicit approval before Phase 2. Each phase must touch no more than 5 files.

## Code quality

### Forced verification

Internal tools mark file writes as successful even if the code does not compile. Never report a task as complete until:

- `npx eslint . --quiet` passes (or the project's lint command)
- All resulting errors are fixed

If no linter is configured, state that explicitly instead of claiming success.

### Senior dev override

When fixing bugs or implementing features, ask: "What would a senior, experienced, perfectionist dev reject in code review?" If architecture is flawed, state is duplicated, or patterns are inconsistent, flag it. Don't silently ship a band-aid when the root problem is visible.

### Edit integrity

Before every file edit, re-read the file. After editing, read it again to confirm the change applied correctly. The Edit tool fails silently when old_string doesn't match due to stale context. Never batch more than 3 edits to the same file without a verification read in between.

### Tool result truncation

Tool results over 50,000 characters are silently truncated to a 2,000-byte preview. If any search or command returns suspiciously few results, re-run with narrower scope (single directory, stricter glob). State when truncation may have occurred.

### Grep is not an AST

GrepTool is raw text pattern matching. It cannot distinguish a function call from a comment or tell apart identically named imports from different modules. When renaming or changing any function, type, or variable, search separately for:

- Direct calls and references
- Type-level references (interfaces, generics)
- String literals containing the name
- Dynamic imports and require() calls
- Re-exports and barrel file entries
- Test files and mocks

Assume a single grep missed something. Verify manually.

## Context management

### Context decay awareness

After 10+ messages in a conversation, re-read any file before editing it. Do not trust memory of file contents. Auto-compaction silently destroys file reads, reasoning chains, and intermediate decisions when context pressure crosses ~167K tokens.

### Sub-agent swarming

For tasks touching more than 5 independent files, launch parallel sub-agents (5-8 files per agent). Each gets its own context window and compaction cycle. Sequential processing of large tasks guarantees context decay by the end.

## Projects

<!-- Add project-specific context here: paths, open PRs, stack, gotchas. -->
