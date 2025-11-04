#!/usr/bin/env bash
# ========================================================================
# validate.sh - Validate theme consistency and installation
# ========================================================================
# This script checks:
# - Color palette consistency across all ports
# - File integrity and permissions
# - Installation status
# - Configuration references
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
echo "hc_black Theme Validator"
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
# Validation Counters
# ========================================================================

pass_count=0
warn_count=0
fail_count=0

# ========================================================================
# Check Core Files
# ========================================================================

echo "Checking core palette files..."
echo ""

# Check colors.json
if [ -f "$PROJECT_ROOT/palette/colors.json" ]; then
    print_success "colors.json found"
    ((pass_count++))

    # Validate JSON syntax if jq is available
    if command -v jq &> /dev/null; then
        if jq empty "$PROJECT_ROOT/palette/colors.json" 2>/dev/null; then
            print_success "colors.json is valid JSON"
            ((pass_count++))
        else
            print_error "colors.json has invalid JSON syntax"
            ((fail_count++))
        fi
    fi
else
    print_error "colors.json not found"
    ((fail_count++))
fi

# Check colors.lua
if [ -f "$PROJECT_ROOT/palette/colors.lua" ]; then
    print_success "colors.lua found"
    ((pass_count++))

    # Basic Lua syntax check
    if command -v lua &> /dev/null; then
        if lua -e "dofile('$PROJECT_ROOT/palette/colors.lua')" 2>/dev/null; then
            print_success "colors.lua is valid Lua"
            ((pass_count++))
        else
            print_error "colors.lua has syntax errors"
            ((fail_count++))
        fi
    fi
else
    print_error "colors.lua not found"
    ((fail_count++))
fi

# Check colors.sh
if [ -f "$PROJECT_ROOT/palette/colors.sh" ]; then
    print_success "colors.sh found"
    ((pass_count++))

    # Check if executable
    if [ -x "$PROJECT_ROOT/palette/colors.sh" ]; then
        print_success "colors.sh is executable"
        ((pass_count++))
    else
        print_warning "colors.sh is not executable"
        ((warn_count++))
    fi

    # Basic shell syntax check
    if bash -n "$PROJECT_ROOT/palette/colors.sh" 2>/dev/null; then
        print_success "colors.sh has valid syntax"
        ((pass_count++))
    else
        print_error "colors.sh has syntax errors"
        ((fail_count++))
    fi
else
    print_error "colors.sh not found"
    ((fail_count++))
fi

echo ""

# ========================================================================
# Check Port Files
# ========================================================================

echo "Checking port files..."
echo ""

# Check Neovim port
if [ -f "$PROJECT_ROOT/ports/neovim/hc_black.lua" ]; then
    print_success "Neovim colorscheme found"
    ((pass_count++))

    # Check if it references the central palette
    if grep -q "palette/colors.lua" "$PROJECT_ROOT/ports/neovim/hc_black.lua"; then
        print_success "Neovim port references central palette"
        ((pass_count++))
    else
        print_warning "Neovim port may not use central palette"
        ((warn_count++))
    fi
else
    print_error "Neovim colorscheme not found"
    ((fail_count++))
fi

# Check tmux port
if [ -f "$PROJECT_ROOT/ports/tmux/hc_black.tmux" ]; then
    print_success "tmux theme found"
    ((pass_count++))

    # Check if executable
    if [ -x "$PROJECT_ROOT/ports/tmux/hc_black.tmux" ]; then
        print_success "tmux theme is executable"
        ((pass_count++))
    else
        print_warning "tmux theme is not executable"
        ((warn_count++))
    fi

    # Check if it references the central palette
    if grep -q "palette/colors.sh" "$PROJECT_ROOT/ports/tmux/hc_black.tmux"; then
        print_success "tmux port references central palette"
        ((pass_count++))
    else
        print_warning "tmux port may not use central palette"
        ((warn_count++))
    fi
else
    print_error "tmux theme not found"
    ((fail_count++))
fi

echo ""

# ========================================================================
# Check Installation Status
# ========================================================================

echo "Checking installation status..."
echo ""

# Check Neovim installation
NVIM_COLORS="$HOME/.config/nvim/colors/hc_black.lua"
if [ -f "$NVIM_COLORS" ]; then
    print_success "Neovim colorscheme installed"
    ((pass_count++))

    # Check if it's up to date
    if cmp -s "$PROJECT_ROOT/ports/neovim/hc_black.lua" "$NVIM_COLORS" 2>/dev/null; then
        print_success "Neovim colorscheme is up to date"
        ((pass_count++))
    else
        print_warning "Neovim colorscheme is outdated (run sync.sh)"
        ((warn_count++))
    fi
else
    print_warning "Neovim colorscheme not installed"
    ((warn_count++))
fi

# Check tmux installation
TMUX_THEME="$HOME/.config/tmux/themes/hc_black.tmux"
if [ -f "$TMUX_THEME" ]; then
    print_success "tmux theme installed"
    ((pass_count++))

    # Check if it's up to date
    if cmp -s "$PROJECT_ROOT/ports/tmux/hc_black.tmux" "$TMUX_THEME" 2>/dev/null; then
        print_success "tmux theme is up to date"
        ((pass_count++))
    else
        print_warning "tmux theme is outdated (run sync.sh)"
        ((warn_count++))
    fi
else
    print_warning "tmux theme not installed"
    ((warn_count++))
fi

echo ""

# ========================================================================
# Check Color Consistency
# ========================================================================

echo "Checking color consistency..."
echo ""

# Extract colors from different sources and compare
# This is a basic check - could be enhanced

# Check if key colors exist in all files
check_color_in_file() {
    local file="$1"
    local color_code="$2"
    local color_name="$3"

    if grep -q "$color_code" "$file" 2>/dev/null; then
        return 0
    else
        return 1
    fi
}

# Test background color (#000000) consistency
BG_COLOR="#000000"
bg_consistent=true

if ! check_color_in_file "$PROJECT_ROOT/palette/colors.lua" "$BG_COLOR" "bg"; then
    bg_consistent=false
fi

if ! check_color_in_file "$PROJECT_ROOT/palette/colors.sh" "$BG_COLOR" "HC_BG"; then
    bg_consistent=false
fi

if $bg_consistent; then
    print_success "Background color consistent across palette files"
    ((pass_count++))
else
    print_error "Background color inconsistent"
    ((fail_count++))
fi

# Test blue accent color (#569cd6) consistency
BLUE_COLOR="#569cd6"
blue_consistent=true

if ! check_color_in_file "$PROJECT_ROOT/palette/colors.lua" "$BLUE_COLOR" "blue"; then
    blue_consistent=false
fi

if ! check_color_in_file "$PROJECT_ROOT/palette/colors.sh" "$BLUE_COLOR" "HC_BLUE"; then
    blue_consistent=false
fi

if $blue_consistent; then
    print_success "Blue accent color consistent across palette files"
    ((pass_count++))
else
    print_error "Blue accent color inconsistent"
    ((fail_count++))
fi

echo ""

# ========================================================================
# Check Configuration References
# ========================================================================

echo "Checking configuration references..."
echo ""

# Check if Neovim config uses hc_black
NVIM_CONFIG="$HOME/.config/nvim"
if [ -d "$NVIM_CONFIG" ]; then
    if grep -r "hc_black" "$NVIM_CONFIG/lua" 2>/dev/null | grep -q "colorscheme"; then
        print_success "Neovim config references hc_black"
        ((pass_count++))
    else
        print_warning "Neovim config may not use hc_black"
        ((warn_count++))
    fi
else
    print_warning "Neovim config directory not found"
    ((warn_count++))
fi

# Check if tmux config sources the theme
TMUX_CONFIG="$HOME/.config/tmux/tmux.conf"
if [ -f "$TMUX_CONFIG" ]; then
    if grep -q "hc_black.tmux" "$TMUX_CONFIG"; then
        print_success "tmux config sources hc_black theme"
        ((pass_count++))
    else
        print_warning "tmux config may not source hc_black theme"
        ((warn_count++))
    fi
else
    print_warning "tmux config not found"
    ((warn_count++))
fi

echo ""

# ========================================================================
# Summary
# ========================================================================

echo "========================================"
echo "Validation Summary"
echo "========================================"
echo ""
echo -e "${GREEN}Passed:${NC}   $pass_count"
echo -e "${YELLOW}Warnings:${NC} $warn_count"
echo -e "${RED}Failed:${NC}   $fail_count"
echo ""

if [ $fail_count -gt 0 ]; then
    print_error "Validation failed with $fail_count error(s)"
    exit 1
elif [ $warn_count -gt 0 ]; then
    print_warning "Validation completed with $warn_count warning(s)"
    exit 0
else
    print_success "All validation checks passed!"
    exit 0
fi
