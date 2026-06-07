# claude-dotfiles

> My personal macOS development environment — shell, git, Homebrew, Prettier, CLI tools, and Claude Code config — all in one place.

![platform](https://img.shields.io/badge/platform-macOS-blue)
![shell](https://img.shields.io/badge/shell-zsh-green)
![license](https://img.shields.io/badge/license-MIT-lightgrey)

These are the config files I sync across machines. They're managed with plain symlinks and a small install script — no extra tools required.

## Install

```bash
git clone https://github.com/sujalgoel/claude-dotfiles.git ~/claude-dotfiles
cd ~/claude-dotfiles
./install.sh
```

`install.sh` symlinks each file into your home directory. It's **idempotent** — safe to run again any time. Anything it would overwrite is first backed up to `~/.dotfiles-backup/<timestamp>/`.

Restore your Homebrew packages with:

```bash
brew bundle --file=Brewfile
```

## What's inside

| Path | Links to | What it is |
|------|----------|------------|
| `zsh/.zshrc`, `zsh/.zprofile` | `~/.zshrc`, `~/.zprofile` | Shell config — PATH, aliases, autosuggestions |
| `git/.gitconfig`, `git/.gitignore_global` | `~/.gitconfig`, `~/.gitignore_global` | Git identity, settings, global ignore rules |
| `prettier/.prettierrc` | `~/.prettierrc` | Default Prettier formatting rules |
| `claude/CLAUDE.md` | `~/.claude/CLAUDE.md` | Global instructions for Claude Code |
| `config/gh/config.yml` | `~/.config/gh/config.yml` | GitHub CLI settings |
| `Brewfile` | — | Snapshot of installed Homebrew formulae, casks & VS Code extensions |

## Secrets & machine-specific config

No tokens or credentials live in this repo. Anything sensitive stays in local files that are **gitignored** and loaded automatically if present:

- **`~/.zshrc.local`** — secret env vars (API tokens, etc.). Sourced at the end of `.zshrc`. Seeded from [`zsh/.zshrc.local.example`](zsh/.zshrc.local.example) on first install.
- **`~/.gitconfig.local`** — per-machine git overrides (signing keys, work email). Pulled in via `[include]`.
- **`config/gh/hosts.yml`** — gitignored; see [`hosts.example.yml`](config/gh/hosts.example.yml).

## Disclaimer

These are *my* settings, tuned for *my* machine. Don't blindly run this — fork it, read through the files, and keep only what makes sense for you.

## License

[MIT](LICENSE)
