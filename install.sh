#!/bin/bash

# Dotfiles installation script
# Installs configurations for: zsh, alacritty, aerospace, nvim, tmux
# Usage:
#   ./install.sh              # interactive selection
#   ./install.sh zsh nvim     # install specific components
#   ./install.sh --all        # install everything

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

# Available components: name -> source:target
declare -A COMPONENT_SOURCE
declare -A COMPONENT_TARGET
declare -A COMPONENT_LABEL

COMPONENT_SOURCE[zsh]="$DOTFILES_DIR/zsh/zshrc"
COMPONENT_TARGET[zsh]="$HOME/.zshrc"
COMPONENT_LABEL[zsh]="zsh (.zshrc)"

COMPONENT_SOURCE[alacritty]="$DOTFILES_DIR/alacritty"
COMPONENT_TARGET[alacritty]="$HOME/.config/alacritty"
COMPONENT_LABEL[alacritty]="alacritty (terminal)"

COMPONENT_SOURCE[aerospace]="$DOTFILES_DIR/aerospace"
COMPONENT_TARGET[aerospace]="$HOME/.config/aerospace"
COMPONENT_LABEL[aerospace]="aerospace (window manager)"

COMPONENT_SOURCE[nvim]="$DOTFILES_DIR/nvim"
COMPONENT_TARGET[nvim]="$HOME/.config/nvim"
COMPONENT_LABEL[nvim]="nvim (neovim)"

COMPONENT_LABEL[tmux]="tmux"

COMPONENTS=(zsh alacritty aerospace nvim tmux)

backup_and_link() {
    local source="$1"
    local target="$2"
    local label="$3"

    if [ ! -e "$source" ]; then
        echo -e "${YELLOW}⚠️  Skipping $label — source not found${NC}"
        return
    fi

    if [ -e "$target" ] || [ -L "$target" ]; then
        echo -e "${YELLOW}⚠️  Backing up existing $label${NC}"
        mv "$target" "$BACKUP_DIR/"
    fi

    mkdir -p "$(dirname "$target")"
    ln -s "$source" "$target"
    echo -e "${GREEN}✅ Linked $label${NC}"
}

interactive_select() {
    local selected=()
    local choices=()

    for c in "${COMPONENTS[@]}"; do
        choices+=("off")
    done

    echo -e "${BOLD}Select components to install:${NC}"
    echo -e "${CYAN}  [space] toggle  |  [a] all  |  [n] none  |  [enter] confirm${NC}"
    echo ""

    local cursor=0
    local num=${#COMPONENTS[@]}

    # Hide cursor, enable raw input
    tput civis
    old_tty=$(stty -g)
    stty raw -echo

    print_menu() {
        for i in "${!COMPONENTS[@]}"; do
            local c="${COMPONENTS[$i]}"
            local mark="[ ]"
            [ "${choices[$i]}" = "on" ] && mark="[x]"
            if [ "$i" -eq "$cursor" ]; then
                echo -e "\r${CYAN}> $mark ${COMPONENT_LABEL[$c]}${NC}"
            else
                echo -e "\r  $mark ${COMPONENT_LABEL[$c]}"
            fi
        done
    }

    clear_menu() {
        for _ in "${COMPONENTS[@]}"; do
            tput cuu1
            tput el
        done
    }

    print_menu

    while true; do
        key=$(dd bs=3 count=1 2>/dev/null)
        case "$key" in
            $'\x1b[A'|$'\x1b[D')  # up arrow or left
                (( cursor > 0 )) && (( cursor-- ))
                ;;
            $'\x1b[B'|$'\x1b[C')  # down arrow or right
                (( cursor < num - 1 )) && (( cursor++ ))
                ;;
            ' ')  # space — toggle
                [ "${choices[$cursor]}" = "on" ] && choices[$cursor]="off" || choices[$cursor]="on"
                ;;
            'a'|'A')  # all
                for i in "${!choices[@]}"; do choices[$i]="on"; done
                ;;
            'n'|'N')  # none
                for i in "${!choices[@]}"; do choices[$i]="off"; done
                ;;
            $'\r'|$'\n'|'')  # enter
                break
                ;;
        esac
        clear_menu
        print_menu
    done

    stty "$old_tty"
    tput cnorm
    echo ""

    for i in "${!COMPONENTS[@]}"; do
        [ "${choices[$i]}" = "on" ] && selected+=("${COMPONENTS[$i]}")
    done

    SELECTED=("${selected[@]}")
}

# Parse arguments
SELECTED=()

if [ "$#" -eq 0 ]; then
    interactive_select
elif [ "$1" = "--all" ]; then
    SELECTED=("${COMPONENTS[@]}")
else
    for arg in "$@"; do
        valid=false
        for c in "${COMPONENTS[@]}"; do
            [ "$arg" = "$c" ] && valid=true && break
        done
        if $valid; then
            SELECTED+=("$arg")
        else
            echo -e "${RED}Unknown component: $arg${NC}"
            echo "Valid components: ${COMPONENTS[*]}"
            exit 1
        fi
    done
fi

if [ "${#SELECTED[@]}" -eq 0 ]; then
    echo "Nothing selected. Exiting."
    exit 0
fi

echo ""
echo -e "${GREEN}Starting dotfiles installation...${NC}"
echo "Dotfiles directory: $DOTFILES_DIR"
echo "Backup directory:   $BACKUP_DIR"
echo ""

mkdir -p "$BACKUP_DIR"

for c in "${SELECTED[@]}"; do
    if [ "$c" = "tmux" ]; then
        mkdir -p "$HOME/.config/tmux"
        backup_and_link "$DOTFILES_DIR/tmux/.tmux.conf" "$HOME/.config/tmux/tmux.conf" "tmux (.tmux.conf)"
        backup_and_link "$DOTFILES_DIR/tmux/.tmux.conf.local" "$HOME/.config/tmux/tmux.conf.local" "tmux (.tmux.conf.local)"
    else
        backup_and_link "${COMPONENT_SOURCE[$c]}" "${COMPONENT_TARGET[$c]}" "${COMPONENT_LABEL[$c]}"
    fi
done

echo ""
echo -e "${GREEN}✨ Installation complete!${NC}"
echo ""
echo "📋 Summary:"
echo "  • Selected configs symlinked to their target locations"
echo "  • Previous configs backed up to: $BACKUP_DIR"
echo ""
echo "🔄 To update dotfiles:"
echo "  cd $DOTFILES_DIR && git add . && git commit -m 'Update configs'"
echo ""
echo "⚡ To restore from backup:"
echo "  cp -r $BACKUP_DIR/* ~/"
