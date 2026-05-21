# dotfiles

Personal Claude Code skills and config. Clone this repo to get my custom slash commands in any Claude Code session.

## What's inside

```
claude/
  commands/
    promptcraft.md   — Universal prompt engineer (/promptcraft)
```

## Install

### Windows (PowerShell)
```powershell
.\install.ps1
```

### Mac / Linux
```bash
chmod +x install.sh && ./install.sh
```

The install script copies everything from `claude/commands/` into `~/.claude/commands/`. Safe to run multiple times — overwrites existing files with the latest version.

## Usage after install

```
/promptcraft build a signup form in React with Zod validation
/promptcraft rate my prompt: [paste draft]
/promptcraft write a Midjourney prompt for a product hero image
```

## Add a new skill

1. Create a `.md` file in `claude/commands/`
2. Run install script to deploy
3. Restart Claude Code

## Update

```powershell
git pull && .\install.ps1   # Windows
git pull && ./install.sh    # Mac/Linux
```
