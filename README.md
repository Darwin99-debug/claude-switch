# claude-switch 🔄

> Switch between multiple Claude Code accounts instantly — no more manual login/logout.

Works with **Claude Pro, Max, Team** subscriptions and **API keys**. Compatible with VS Code, Cursor, Windsurf, and the terminal.

---

## Why?

If you use Claude Code with multiple accounts (personal, work, lab, client), switching between them requires running `claude auth logout` then `claude auth login` every time — and losing your session context in the process.

`claude-switch` saves each account as a named profile and swaps credentials in one command. VS Code picks up the change after a restart.

---

## Installation

### 1. Download the script

```bash
curl -o ~/claude-switch.sh https://raw.githubusercontent.com/Darwin99-debug/claude-switch/main/claude-switch.sh
chmod +x ~/claude-switch.sh
```

### 2. Add a permanent alias (survives reboots)

```bash
echo 'alias claude-switch="~/claude-switch.sh"' >> ~/.zshrc
source ~/.zshrc
```

> **Using bash instead of zsh?** Replace `~/.zshrc` with `~/.bashrc`.

---

## Quick Start

```bash
# Step 1 — Save your currently logged-in account
claude-switch save perso

# Step 2 — Log into another account and save it
claude-switch login labo

# Step 3 — Switch anytime
claude-switch use perso
claude-switch use labo
```

After switching, **restart VS Code** to apply the new credentials.

---

## All Commands

| Command | Description |
|---|---|
| `claude-switch save <name>` | Save the current account as a named profile |
| `claude-switch use <name>` | Switch to a saved profile |
| `claude-switch login <name>` | Log into a new account and save it as a profile |
| `claude-switch logout` | Save current profile and log out |
| `claude-switch list` | List all saved profiles |
| `claude-switch current` | Show the active profile |

---

## How It Works

Claude Code stores credentials in two files:

- `~/.claude/.credentials.json` — OAuth token
- `~/.claude.json` — account identity

`claude-switch` saves a full copy of `~/.claude/` per profile in `~/.claude-profiles/`. When you switch, it:

1. Auto-saves your current profile before swapping
2. Replaces `~/.claude/` with the target profile
3. Updates the active profile tracker

Nothing gets lost — every switch is backed up automatically.

---

## VS Code Support

Yes, it works with the Claude Code VS Code extension. The extension reads the same `~/.claude/` files as the CLI, so switching profiles applies to both.

**After switching, restart VS Code** for the new credentials to take effect.

---

## Requirements

- macOS or Linux
- `zsh` or `bash`
- [Claude Code CLI](https://claude.ai/code) installed (`claude` command available)

---

## Platform Support

| Platform | Status |
|---|---|
| macOS | ✅ |
| Linux | ✅ |
| Windows (WSL) | ✅ |
| Windows (native) | ❌ (bash script) |

---

## License

MIT — free to use, modify, and distribute.

---

## Contributing

PRs welcome! If you run into issues or have feature ideas, open an issue.
