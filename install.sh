#!/bin/bash

# Dotfiles installation script
# Installs configurations for: zsh, alacritty, aerospace, nvim, tmux

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Starting dotfiles installation...${NC}"
echo "Dotfiles directory: $DOTFILES_DIR"
echo "Backup directory: $BACKUP_DIR"
echo ""

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Function to backup and link
backup_and_link() {
    local source="$1"
    local target="$2"
    local name="$3"

    if [ -e "$target" ] || [ -L "$target" ]; then
        echo -e "${YELLOW}⚠️  Backing up existing $name${NC}"
        mv "$target" "$BACKUP_DIR/"
    fi

    mkdir -p "$(dirname "$target")"
    ln -s "$source" "$target"
    echo -e "${GREEN}✅ Linked $name${NC}"
}

# Install zsh config
if [ -d "$DOTFILES_DIR/zsh" ]; then
    backup_and_link "$DOTFILES_DIR/zsh/zshrc" "$HOME/.zshrc" ".zshrc"
fi

# Install alacritty config
if [ -d "$DOTFILES_DIR/alacritty" ]; then
    backup_and_link "$DOTFILES_DIR/alacritty" "$HOME/.config/alacritty" "alacritty config"
fi

# Install aerospace config
if [ -d "$DOTFILES_DIR/aerospace" ]; then
    backup_and_link "$DOTFILES_DIR/aerospace" "$HOME/.config/aerospace" "aerospace config"
fi

# Install nvim config
if [ -d "$DOTFILES_DIR/nvim" ]; then
    backup_and_link "$DOTFILES_DIR/nvim" "$HOME/.config/nvim" "nvim config"
fi

# Install tmux config (oh-my-tmux)
if [ -d "$DOTFILES_DIR/tmux" ]; then
    backup_and_link "$DOTFILES_DIR/tmux" "$HOME/.tmux" "tmux config"
fi

echo ""
echo -e "${GREEN}✨ Installation complete!${NC}"
echo ""
echo "📋 Summary:"
echo "  • All configs have been symlinked to their original locations"
echo "  • Previous configs backed up to: $BACKUP_DIR"
echo ""
echo "🔄 To update dotfiles:"
echo "  cd $DOTFILES_DIR && git add . && git commit -m 'Update configs'"
echo ""
echo "⚡ To restore from backup:"
echo "  rm ~/.zshrc ~/.config/{alacritty,aerospace,nvim} ~/.tmux"
echo "  cp -r $BACKUP_DIR/* ~/"
