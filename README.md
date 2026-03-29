# Dotfiles

Personal dotfiles for macOS configuration management. Includes configurations for:
- **zsh** - Shell configuration
- **alacritty** - GPU-accelerated terminal emulator
- **aerospace** - Lightweight tiling window manager
- **nvim** - Neovim editor

## Quick Installation

```bash
cd ~/dotfiles
bash install.sh
```

The script will:
- Backup any existing configs to `.dotfiles_backup_[timestamp]`
- Create symlinks to all configuration files
- Preserve your current setup

## Directory Structure

```
dotfiles/
├── zsh/
│   └── zshrc              # Main zsh configuration
├── alacritty/
│   ├── alacritty.toml     # Terminal emulator config
│   └── ...
├── aerospace/
│   ├── aerospace.toml     # Window manager config
│   └── ...
├── nvim/
│   ├── init.lua           # Neovim entry point
│   ├── lazy-lock.json     # Plugin lock file
│   ├── lua/               # Lua configuration modules
│   └── ...
├── install.sh             # Installation script
└── README.md              # This file
```

## Managing Dotfiles

### Update Dotfiles
After modifying any config:
```bash
cd ~/dotfiles
git add .
git commit -m "Update: describe your changes"
git push
```

### Restore from Backup
If something goes wrong:
```bash
# Find your backup directory
ls -la ~/.dotfiles_backup_*

# Restore (adjust path to your backup)
cp -r ~/.dotfiles_backup_20260329_124000/* ~
```

## Individual Configuration Files

### Zsh (~/.zshrc)
- Located at: `dotfiles/zsh/zshrc`
- Symlinked to: `~/.zshrc`

### Alacritty (~/.config/alacritty/)
- Located at: `dotfiles/alacritty/`
- Symlinked to: `~/.config/alacritty`

### Aerospace (~/.config/aerospace/)
- Located at: `dotfiles/aerospace/`
- Symlinked to: `~/.config/aerospace`

### Neovim (~/.config/nvim/)
- Located at: `dotfiles/nvim/`
- Symlinked to: `~/.config/nvim`

## Tips

- **Keep it in version control**: Initialize a git repo and push to GitHub for easy restoration
  ```bash
  cd ~/dotfiles
  git init
  git add .
  git commit -m "Initial commit: dotfiles setup"
  ```

- **Share safely**: Add sensitive files (API keys, tokens) to `.gitignore`

- **Backup first**: Run `install.sh` on new machines to safely migrate configs

## Troubleshooting

**Symlink conflicts**: The installer backs up existing files. Check `~/.dotfiles_backup_*` if needed.

**Permission issues**: Ensure script is executable:
```bash
chmod +x ~/dotfiles/install.sh
```

**Zsh not picking up changes**: Reload your shell:
```bash
source ~/.zshrc
```

---

*Last updated: $(date)*
