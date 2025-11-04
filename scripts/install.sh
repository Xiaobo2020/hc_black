#!/usr/bin/env bash
# ========================================================================
# install.sh - Install hc_black theme for all supported tools
# ========================================================================
# This script installs the hc_black theme by updating configuration
# files to reference the centralized theme location.
# ========================================================================

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo "========================================"
echo "hc_black Theme Installer"
echo "========================================"
echo ""

# ========================================================================
# Helper Functions
# ========================================================================

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}!${NC} $1"
}

print_info() {
    echo -e "${BLUE}→${NC} $1"
}

backup_file() {
    local file="$1"
    if [ -f "$file" ]; then
        local backup="${file}.backup.$(date +%Y%m%d_%H%M%S)"
        cp "$file" "$backup"
        print_info "Backed up to: $backup"
    fi
}

# ========================================================================
# Check Prerequisites
# ========================================================================

echo "Checking prerequisites..."
echo ""

# Check if theme directory exists
if [ ! -d "$PROJECT_ROOT" ]; then
    print_error "Theme directory not found: $PROJECT_ROOT"
    exit 1
fi
print_success "Theme directory found"

# Check if palette files exist
if [ ! -f "$PROJECT_ROOT/palette/colors.lua" ]; then
    print_error "Lua palette not found"
    exit 1
fi
print_success "Lua palette found"

if [ ! -f "$PROJECT_ROOT/palette/colors.sh" ]; then
    print_error "Shell palette not found"
    exit 1
fi
print_success "Shell palette found"

echo ""

# ========================================================================
# Install Neovim Theme
# ========================================================================

echo "Installing Neovim theme..."
echo ""

NVIM_CONFIG="$HOME/.config/nvim"
NVIM_COLORS="$NVIM_CONFIG/colors"

if [ -d "$NVIM_CONFIG" ]; then
    # Create colors directory if it doesn't exist
    mkdir -p "$NVIM_COLORS"

    # Copy colorscheme file
    if [ -f "$PROJECT_ROOT/ports/neovim/hc_black.lua" ]; then
        backup_file "$NVIM_COLORS/hc_black.lua"
        cp "$PROJECT_ROOT/ports/neovim/hc_black.lua" "$NVIM_COLORS/hc_black.lua"
        print_success "Copied hc_black.lua to $NVIM_COLORS/"
    else
        print_error "Neovim colorscheme not found"
    fi

    # Check if using LazyVim
    LAZYVIM_COLORSCHEME="$NVIM_CONFIG/lua/plugins/colorscheme.lua"
    if [ -f "$LAZYVIM_COLORSCHEME" ]; then
        print_info "LazyVim detected"
        print_warning "Please manually update $LAZYVIM_COLORSCHEME"
        print_warning "Set: colorscheme = \"hc_black\""
    fi

    print_success "Neovim theme installed"
else
    print_warning "Neovim config directory not found, skipping"
fi

echo ""

# ========================================================================
# Install tmux Theme
# ========================================================================

echo "Installing tmux theme..."
echo ""

TMUX_CONFIG="$HOME/.config/tmux/tmux.conf"
TMUX_THEMES="$HOME/.config/tmux/themes"

if [ -f "$TMUX_CONFIG" ]; then
    # Create themes directory if it doesn't exist
    mkdir -p "$TMUX_THEMES"

    # Copy theme file
    if [ -f "$PROJECT_ROOT/ports/tmux/hc_black.tmux" ]; then
        backup_file "$TMUX_THEMES/hc_black.tmux"
        cp "$PROJECT_ROOT/ports/tmux/hc_black.tmux" "$TMUX_THEMES/hc_black.tmux"
        chmod +x "$TMUX_THEMES/hc_black.tmux"
        print_success "Copied hc_black.tmux to $TMUX_THEMES/"
    else
        print_error "tmux theme not found"
    fi

    # Check if theme is sourced in tmux.conf
    if grep -q "hc_black.tmux" "$TMUX_CONFIG"; then
        print_success "Theme already sourced in tmux.conf"
    else
        print_warning "Please add this line to $TMUX_CONFIG:"
        echo ""
        echo "    source-file ~/.config/themes/hc_black/ports/tmux/hc_black.tmux"
        echo ""
        print_info "Or use the copied version:"
        echo ""
        echo "    source-file ~/.config/tmux/themes/hc_black.tmux"
        echo ""
    fi

    print_success "tmux theme installed"
else
    print_warning "tmux config not found, skipping"
fi

echo ""

# ========================================================================
# Summary
# ========================================================================

echo "========================================"
echo "Installation Complete!"
echo "========================================"
echo ""
echo "Next steps:"
echo ""
echo "For Neovim:"
echo "  1. Restart Neovim or run :colorscheme hc_black"
echo "  2. If using LazyVim, update lua/plugins/colorscheme.lua"
echo ""
echo "For tmux:"
echo "  1. Reload tmux: tmux source-file ~/.config/tmux/tmux.conf"
echo "  2. Or restart tmux sessions"
echo ""
echo "For more information:"
echo "  - Neovim: $PROJECT_ROOT/ports/neovim/README.md"
echo "  - tmux:   $PROJECT_ROOT/ports/tmux/README.md"
echo "  - Palette: $PROJECT_ROOT/palette/README.md"
echo ""
