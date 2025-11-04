#!/usr/bin/env bash
# ========================================================================
# hc_black.tmux - High Contrast Black tmux Theme
# Version: 1.0.0
# Repository: https://github.com/yourusername/hc_black
# ========================================================================
# This theme uses centralized colors from:
# ~/.config/themes/hc_black/palette/colors.sh
# ========================================================================

# ========================================================================
# Color Palette
# ========================================================================
# Colors are defined inline for tmux compatibility
# To modify colors, edit: ~/.config/themes/hc_black/palette/colors.json
# Then run: ~/.config/themes/hc_black/scripts/generate.sh

# Core colors
bg_black="#000000"
fg_white="#FFFFFF"

# Accent colors
blue="#569cd6"              # Keywords, active elements
cyan="#4EC9B0"              # Types, classes
green="#7ca668"             # Comments, success
yellow="#DCDCAA"            # Functions
purple="#C586C0"            # Control flow
orange="#ce9178"            # Strings
light_blue="#9cdcfe"        # Variables
light_green="#b5cea8"       # Numbers

# UI colors
gray="#7c7c7c"              # Inactive elements
dark_gray="#808080"         # Borders
light_gray="#d4d4d4"        # Dim text
red="#f44747"               # Errors, alerts

# Selection colors
selection="#264F78"         # Visual selection
visual="#008000"            # Highlight green

# ========================================================================
# Powerline Symbols
# ========================================================================

# Powerline arrow separators (Unicode characters)
# Requires a Nerd Font or Powerline-patched font
right_arrow=""           #
left_arrow=""            #
right_arrow_thin=""      #
left_arrow_thin=""       #

# Alternative ASCII fallbacks (uncomment if Powerline glyphs don't display)
# right_arrow=">"
# left_arrow="<"
# right_arrow_thin="|"
# left_arrow_thin="|"

# ========================================================================
# General Settings
# ========================================================================

# True color support
set -g default-terminal "tmux-256color"
set -ga terminal-overrides ",*256col*:Tc"

# Status bar position
set -g status-position bottom

# Status bar update interval
set -g status-interval 1

# Status bar justify (left, centre, right)
set -g status-justify left

# ========================================================================
# Status Bar Style
# ========================================================================

# Overall status bar style
set -g status-style "fg=${fg_white},bg=${bg_black}"

# Status bar length
set -g status-left-length 50
set -g status-right-length 100

# ========================================================================
# Status Left (Session Info)
# ========================================================================

# Format: [Session: session_name] with blue background and powerline arrow
set -g status-left "\
#[fg=${bg_black},bg=${blue},bold] \
#[fg=${bg_black},bg=${blue},bold]󰍹 #S \
#[fg=${blue},bg=${bg_black},nobold]${right_arrow} "

# ========================================================================
# Window Status (Tab-like Interface)
# ========================================================================

# Window separator
set -g window-status-separator ""

# Inactive window format
# Format: window_index:window_name with gray text
set -g window-status-format "\
#[fg=${gray},bg=${bg_black}] \
#I:#W#{?window_flags,#{window_flags}, } \
#[fg=${bg_black},bg=${bg_black},nobold]"

# Active window format
# Format: window_index:window_name with blue background and powerline arrows
set -g window-status-current-format "\
#[fg=${bg_black},bg=${blue}]${right_arrow}\
#[fg=${bg_black},bg=${blue},bold] \
#I:#W#{?window_flags,#{window_flags}, } \
#[fg=${blue},bg=${bg_black},nobold]${right_arrow}"

# Window status style (fallback)
set -g window-status-style "fg=${gray},bg=${bg_black}"
set -g window-status-current-style "fg=${bg_black},bg=${blue},bold"

# Window with activity
set -g window-status-activity-style "fg=${orange},bg=${bg_black}"

# Window with bell
set -g window-status-bell-style "fg=${red},bg=${bg_black},bold"

# ========================================================================
# Status Right (System Info)
# ========================================================================

# Format: [CPU/Mem] | Date | Time with powerline arrows
# Customize this section based on your needs

# Simple version (date and time only)
set -g status-right "\
#[fg=${gray},bg=${bg_black}] \
#[fg=${cyan},bg=${bg_black}]${left_arrow_thin}\
#[fg=${fg_white},bg=${bg_black}] %Y-%m-%d \
#[fg=${blue},bg=${bg_black}]${left_arrow_thin}\
#[fg=${fg_white},bg=${bg_black}] %H:%M:%S \
#[fg=${blue},bg=${bg_black}]${left_arrow}\
#[fg=${bg_black},bg=${blue},bold] #H "

# Alternative with hostname emphasis
# set -g status-right "\
# #[fg=${blue},bg=${bg_black}]${left_arrow}\
# #[fg=${bg_black},bg=${blue},bold] #H \
# #[fg=${blue},bg=${bg_black}]${left_arrow_thin}\
# #[fg=${fg_white},bg=${bg_black}] %H:%M "

# ========================================================================
# Pane Borders
# ========================================================================

# Inactive pane border (gray for subtlety)
set -g pane-border-style "fg=${gray}"

# Active pane border (white for maximum contrast)
set -g pane-active-border-style "fg=${fg_white},bold"

# Pane number display (prefix + q)
set -g display-panes-colour "${gray}"
set -g display-panes-active-colour "${fg_white}"

# ========================================================================
# Message Styles (Command Mode)
# ========================================================================

# Message style (used for command prompt)
set -g message-style "fg=${yellow},bg=${bg_black},bold"

# Command message style (used in command mode)
set -g message-command-style "fg=${yellow},bg=${bg_black},bold"

# ========================================================================
# Copy Mode / Visual Mode
# ========================================================================

# Copy mode highlighting style
set -g mode-style "fg=${bg_black},bg=${blue},bold"

# ========================================================================
# Clock Mode (prefix + t)
# ========================================================================

set -g clock-mode-colour "${blue}"
set -g clock-mode-style 24  # 24-hour format

# ========================================================================
# Additional Visual Enhancements
# ========================================================================

# Window list colors when using choose-window (prefix + w)
set -g mode-style "fg=${bg_black},bg=${blue}"

# Highlight current window in window list
setw -g mode-style "fg=${bg_black},bg=${blue},bold"

# ========================================================================
# Optional: Activity & Monitoring
# ========================================================================

# Monitor window activity (uncomment if needed)
# setw -g monitor-activity on
# set -g visual-activity on

# ========================================================================
# Optional: Pane Border Format (tmux 3.2+)
# ========================================================================

# Show pane titles in borders (requires tmux 3.2+)
# Uncomment the following lines if you want pane titles
# set -g pane-border-status top
# set -g pane-border-format "\
# #[fg=${gray}]#[bg=${bg_black}] \
# #[fg=${light_blue}]#{pane_index} \
# #[fg=${gray}]│ \
# #[fg=${fg_white}]#{pane_current_command} \
# #[fg=${gray}]"

# ========================================================================
# Notes
# ========================================================================

# This theme implements the VSCode Dark High Contrast color scheme:
# - Pure black background (#000000) for maximum contrast
# - Pure white foreground (#FFFFFF) for text
# - Blue accent (#569cd6) for active elements and emphasis
# - White (#FFFFFF) for active pane borders - highly visible
# - Gray (#7c7c7c) for inactive elements - reduced visual noise
# - Powerline arrows for modern, clean separation
#
# Font Requirements:
# - Requires a Nerd Font or Powerline-patched font for arrow symbols
# - If arrows don't display correctly, use ASCII fallbacks (see top)
#
# Color Support:
# - Requires true color (24-bit) terminal support
# - Set terminal to support 256 colors or true color
#
# To reload this theme:
#   tmux source-file ~/.config/themes/hc_black/ports/tmux/hc_black.tmux
# Or reload entire config:
#   tmux source-file ~/.config/tmux/tmux.conf
#
# ========================================================================

