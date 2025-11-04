#!/usr/bin/env bash
# ========================================================================
# sync.sh - Sync theme changes to all installed locations
# ========================================================================
# This script propagates palette changes to all ports and installed
# locations, ensuring consistency across all tools.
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
echo "hc_black Theme Sync"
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

# ========================================================================
# Sync Operations
# ========================================================================

sync_count=0
error_count=0

echo "Syncing theme files..."
echo ""

# Sync Neovim colorscheme
NVIM_COLORS="$HOME/.config/nvim/colors/hc_black.lua"
if [ -f "$NVIM_COLORS" ]; then
    if [ -f "$PROJECT_ROOT/ports/neovim/hc_black.lua" ]; then
        if ! cmp -s "$PROJECT_ROOT/ports/neovim/hc_black.lua" "$NVIM_COLORS"; then
            cp "$PROJECT_ROOT/ports/neovim/hc_black.lua" "$NVIM_COLORS"
            print_success "Synced Neovim colorscheme"
            ((sync_count++))
        else
            print_info "Neovim colorscheme already up to date"
        fi
    else
        print_error "Source Neovim colorscheme not found"
        ((error_count++))
    fi
else
    print_warning "Neovim colorscheme not installed, skipping"
fi

# Sync tmux theme
TMUX_THEME="$HOME/.config/tmux/themes/hc_black.tmux"
if [ -f "$TMUX_THEME" ]; then
    if [ -f "$PROJECT_ROOT/ports/tmux/hc_black.tmux" ]; then
        if ! cmp -s "$PROJECT_ROOT/ports/tmux/hc_black.tmux" "$TMUX_THEME"; then
            cp "$PROJECT_ROOT/ports/tmux/hc_black.tmux" "$TMUX_THEME"
            chmod +x "$TMUX_THEME"
            print_success "Synced tmux theme"
            ((sync_count++))
        else
            print_info "tmux theme already up to date"
        fi
    else
        print_error "Source tmux theme not found"
        ((error_count++))
    fi
else
    print_warning "tmux theme not installed, skipping"
fi

# Sync old tmux theme location (if exists)
OLD_TMUX_THEME="$HOME/.config/tmux/theme/hc_black.tmux"
if [ -f "$OLD_TMUX_THEME" ]; then
    if [ -f "$PROJECT_ROOT/ports/tmux/hc_black.tmux" ]; then
        if ! cmp -s "$PROJECT_ROOT/ports/tmux/hc_black.tmux" "$OLD_TMUX_THEME"; then
            cp "$PROJECT_ROOT/ports/tmux/hc_black.tmux" "$OLD_TMUX_THEME"
            chmod +x "$OLD_TMUX_THEME"
            print_success "Synced old tmux theme location"
            ((sync_count++))
        else
            print_info "Old tmux theme location already up to date"
        fi
    fi
fi

echo ""

# ========================================================================
# Reload Applications
# ========================================================================

echo "Reloading applications..."
echo ""

# Reload tmux if running
if command -v tmux &> /dev/null && tmux list-sessions &> /dev/null; then
    print_info "Reloading tmux configuration..."
    tmux source-file "$HOME/.config/tmux/tmux.conf" 2>/dev/null && \
        print_success "tmux reloaded" || \
        print_warning "Failed to reload tmux (may need manual reload)"
else
    print_info "tmux not running, skipping reload"
fi

# Note about Neovim
if [ $sync_count -gt 0 ]; then
    echo ""
    print_info "To apply changes in Neovim, restart or run:"
    echo "    :colorscheme hc_black"
fi

echo ""

# ========================================================================
# Summary
# ========================================================================

echo "========================================"
echo "Sync Complete!"
echo "========================================"
echo ""
echo "Summary:"
echo "  Files synced: $sync_count"
echo "  Errors: $error_count"
echo ""

if [ $error_count -gt 0 ]; then
    print_warning "Some errors occurred during sync"
    exit 1
fi

if [ $sync_count -eq 0 ]; then
    print_success "All files already up to date"
else
    print_success "Successfully synced $sync_count file(s)"
fi

echo ""
