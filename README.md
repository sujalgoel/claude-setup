# claude-setup

> My Claude Code setup: the `CLAUDE.md` I run globally, my settings, skills, and plugins. Tuned over hundreds of real sessions shipping production work.

![Claude Code](https://img.shields.io/badge/Claude%20Code-CLAUDE.md-d97757)
![lines](https://img.shields.io/badge/CLAUDE.md-70%20lines-blue)
![license](https://img.shields.io/badge/license-MIT-lightgrey)

This is the configuration that sits behind every project I build with Claude Code. The centerpiece is [`CLAUDE.md`](CLAUDE.md): a short, behavioral operating manual that makes the agent act like a careful senior engineer instead of an eager intern.

## Philosophy

A `CLAUDE.md` is a prompt, not a config file. It competes for the model's attention every single turn, so length is a cost. Anthropic's own guidance is blunt about it: *"Bloated CLAUDE.md files cause Claude to ignore your actual instructions."* The target is under 200 lines, and the test for every line is **"would removing this cause a mistake?"**

So this file is 70 lines. It encodes a handful of principles, each with the reason behind it so the model can generalize:

- **Think before you code.** Surface assumptions, show competing interpretations, and stop to ask when confused instead of guessing silently.
- **Simplicity first.** The minimum code that solves the real problem. Nothing speculative.
- **Surgical changes.** Touch only what the task needs. No drive-by refactors.
- **Verify before you claim done.** Turn tasks into checkable goals, write the failing test first, and show the output that proves it. A file write is not a passing build.

It draws on [Anthropic's Claude Code best practices](https://code.claude.com/docs/en/best-practices), their [context-engineering guidance](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents), and [Andrej Karpathy's notes](https://x.com/karpathy/status/2015883857489522876) on where coding agents go wrong.

## What's inside

| Path | What it is |
|------|-----------|
| [`CLAUDE.md`](CLAUDE.md) | The global behavioral file. Symlinked to `~/.claude/CLAUDE.md`. |
| [`settings.json`](settings.json) | My Claude Code settings: custom statusline, enabled plugins, marketplaces, flags. |
| [`skills/`](skills/) | Custom skills: `humanizer` (strip AI tells from public text) and `code-review-skill`. |
| [`plugins.md`](plugins.md) | The plugins and marketplaces I run, with links. |
| [`templates/project-CLAUDE.md`](templates/project-CLAUDE.md) | A per-project `CLAUDE.md` starter that layers on top of the global one. |
| [`mcp-servers.example.json`](mcp-servers.example.json) | My MCP servers, with tokens scrubbed to placeholders. |

## Install

```bash
git clone https://github.com/sujalgoel/claude-setup.git ~/claude-setup
cd ~/claude-setup
./install.sh
```

`install.sh` symlinks `CLAUDE.md`, `settings.json`, and `skills/` into `~/.claude/`. It backs up anything already there before linking, so it is safe to run again.

## How the file is meant to be used

Treat it like code. Prune it when a rule stops earning its place. Add to it only when Claude makes the same mistake twice. The fastest way to make the agent worse is to keep appending rules it will eventually start ignoring.

## Companion tools

Tools I pair with Claude Code that reinforce the rules in this file rather than fight them:

- **[Fallow](https://fallow.tools)** ([fallow-rs/fallow](https://github.com/fallow-rs/fallow)): Rust-native codebase intelligence for TypeScript and JavaScript. Surfaces unused code, duplication, circular dependencies, and complexity hotspots. It gives the agent real evidence for the `Simplicity first` and `Surgical changes` principles instead of leaving them to vibes. Free static layer, MIT licensed.

  It ships an [official Claude Code skill](https://docs.fallow.tools/integrations/agent-skills#claude-code) that teaches the agent how to drive the CLI, so "find the dead code and remove it" actually runs the right commands:

  ```bash
  # the CLI runs with zero install via npx
  npx fallow dead-code      # also: dupes, health, fix --dry-run

  # the Claude Code skill (the skill drives the CLI; install both)
  /plugin marketplace add fallow-rs/fallow-skills
  /plugin install fallow@fallow-skills
  ```

## Disclaimer

These are my preferences, shaped by how I work (no AI attribution in commits, no em dashes, never ship without being asked). Fork it, read it, and keep only what fits how you build.

## License

[MIT](LICENSE)
