# dotfiles

Personal dotfiles — synced across Mac, VS Code, and GitHub Codespaces.

## What's included

| File | Installs to | Purpose |
|------|-------------|---------|
| `claude-settings.json` | `~/.claude/settings.json` | Claude Code settings (theme, permissions, statusline) |
| `claude-statusline.sh` | `~/.claude/statusline.sh` | Custom statusline: git branch · model · context · rate limits |

## Install (new Mac or manual refresh)

```bash
git clone git@github.com:markbobkov/dotfiles.git ~/dotfiles
bash ~/dotfiles/install.sh
```

## Codespaces

Set your dotfiles repo in **GitHub → Settings → Codespaces → Dotfiles**.
GitHub will clone this repo and run `install.sh` automatically on every new Codespace.

## Updating settings

Edit `~/.claude/settings.json` or `~/.claude/statusline.sh` locally, then sync back:

```bash
cp ~/.claude/settings.json ~/dotfiles/claude-settings.json
cp ~/.claude/statusline.sh ~/dotfiles/claude-statusline.sh
cd ~/dotfiles && git add -A && git commit -m "Update Claude settings" && git push
```
