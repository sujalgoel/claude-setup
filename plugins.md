# Plugins & marketplaces

The plugins I run in Claude Code, as configured in [`settings.json`](settings.json). Add a marketplace with `/plugin marketplace add <repo>`, then install with `/plugin install <name>@<marketplace>`.

## Marketplaces

| Marketplace | Source |
|-------------|--------|
| `claude-plugins-official` | Built in to Claude Code |
| `knowledge-work-plugins` | [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) |
| `claude-obsidian-marketplace` | [AgriciDaniel/claude-obsidian](https://github.com/AgriciDaniel/claude-obsidian) |
| `fallow-skills` | [fallow-rs/fallow-skills](https://github.com/fallow-rs/fallow-skills) |

## Enabled plugins

| Plugin | What I use it for |
|--------|-------------------|
| `superpowers` | Brainstorming, planning, TDD, and verification workflows as skills |
| `code-review` | Multi-agent diff and PR review |
| `claude-md-management` | Auditing and improving CLAUDE.md files |
| `frontend-design` | Distinctive, production-grade UI generation |
| `vercel` | Deploys, env management, Next.js and AI SDK guidance |
| `stripe` | Payments integration help and test cards |
| `github` | Repos, PRs, issues, and code search from the agent |
| `context7` | Up-to-date library and framework docs on demand |
| `firecrawl` | Web search, scraping, and structured extraction |
| `playwright` | Browser automation and end-to-end checks |
| `typescript-lsp` | Language-server intelligence for TypeScript |
| `ralph-loop` | Recurring and self-paced task loops |
| `claude-obsidian` | A persistent Obsidian-backed knowledge wiki |
| `fallow` | Dead-code, duplication, and complexity analysis for TS/JS (see [Companion tools](README.md#companion-tools)) |

`figma` is installed but kept disabled.
