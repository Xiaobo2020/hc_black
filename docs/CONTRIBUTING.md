# Contributing to hc_black

Thank you for your interest in contributing to hc_black! This document provides guidelines and instructions for contributing to this project.

## Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How Can I Contribute?](#how-can-i-contribute)
- [Adding New Ports](#adding-new-ports)
- [Modifying Colors](#modifying-colors)
- [Development Workflow](#development-workflow)
- [Testing](#testing)
- [Documentation](#documentation)
- [Pull Request Process](#pull-request-process)

## Code of Conduct

### Our Pledge

We are committed to providing a welcoming and inclusive environment for all contributors, regardless of:
- Experience level
- Gender identity and expression
- Sexual orientation
- Disability
- Personal appearance
- Body size
- Race
- Ethnicity
- Age
- Religion
- Nationality

### Our Standards

**Positive behavior includes:**
- Using welcoming and inclusive language
- Being respectful of differing viewpoints
- Gracefully accepting constructive criticism
- Focusing on what is best for the community
- Showing empathy towards other community members

**Unacceptable behavior includes:**
- Trolling, insulting/derogatory comments, and personal attacks
- Public or private harassment
- Publishing others' private information without permission
- Other conduct which could reasonably be considered inappropriate

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check existing issues to avoid duplicates.

**When reporting bugs, include:**
- Clear, descriptive title
- Exact steps to reproduce the problem
- Expected behavior vs actual behavior
- Screenshots or terminal output (if applicable)
- Your environment:
  - OS and version
  - Terminal emulator
  - Tool versions (Neovim, tmux, etc.)
  - `$TERM` value

**Example bug report:**

```markdown
### Bug: Blue color appears purple in Neovim

**Steps to reproduce:**
1. Open Neovim with hc_black theme
2. Open a JavaScript file
3. Observe keyword colors

**Expected:** Keywords should be blue (#569cd6)
**Actual:** Keywords appear purple

**Environment:**
- OS: macOS 13.4
- Terminal: iTerm2 3.4.19
- Neovim: 0.9.1
- TERM: xterm-256color
```

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues.

**When suggesting enhancements, include:**
- Clear, descriptive title
- Detailed description of the proposed feature
- Explain why this enhancement would be useful
- List any similar features in other themes
- Mockups or examples (if applicable)

### Your First Contribution

Unsure where to start? Look for issues labeled:
- `good first issue` - Simple issues for beginners
- `help wanted` - Issues that need assistance
- `documentation` - Documentation improvements

## Adding New Ports

### Port Requirements

All ports must:
1. Use the centralized color palette
2. Include comprehensive documentation
3. Follow the tool's best practices
4. Be tested on macOS and Linux
5. Support true color terminals

### Port Creation Steps

#### 1. Check Port Template

Review the port template:
```bash
cat templates/port_template.md
```

#### 2. Create Port Directory

```bash
mkdir -p ports/your_tool
cd ports/your_tool
```

#### 3. Implement the Port

**For Lua-based tools:**

```lua
-- Load central palette
local palette_file = vim.fn.expand("~/.config/themes/hc_black/palette/colors.lua")
local colors = dofile(palette_file)

-- Use colors
vim.api.nvim_set_hl(0, 'Comment', { fg = colors.comment })
```

**For shell-based tools:**

```bash
# Source central palette
source ~/.config/themes/hc_black/palette/colors.sh

# Use colors
echo "Blue: $HC_BLUE"
```

**For other tools:**

Parse `palette/colors.json` and generate tool-specific format.

#### 4. Test Your Port

```bash
# Validate the entire setup
./scripts/validate.sh

# Test your port specifically
# (Tool-specific testing commands)
```

#### 5. Document Your Port

Create `ports/your_tool/README.md` with:
- Installation instructions
- Configuration examples
- Customization guide
- Troubleshooting section
- Screenshots (if applicable)

Use the template at `templates/port_template.md`.

#### 6. Update Main Documentation

Add your port to:
- Main `README.md` (Supported Tools section)
- `docs/CHANGELOG.md` (under Unreleased)

### Port Checklist

Before submitting a port, ensure:

- [ ] Port uses centralized palette (colors.lua, colors.sh, or colors.json)
- [ ] All colors are correctly mapped
- [ ] Port includes README.md with installation and usage
- [ ] Port has been tested on macOS
- [ ] Port has been tested on Linux (if possible)
- [ ] Port supports true color terminals
- [ ] Port includes fallback for limited color support
- [ ] Screenshots added to port documentation
- [ ] Main README.md updated
- [ ] CHANGELOG.md updated

## Modifying Colors

### Color Modification Guidelines

When modifying colors, ensure:
1. Maintain maximum contrast (black background + white foreground)
2. Follow semantic color roles
3. Test with multiple languages (JavaScript, Python, Rust, etc.)
4. Verify WCAG AAA contrast ratios
5. Update all related documentation

### Color Modification Process

#### 1. Edit Master Palette

```bash
vim palette/colors.json
```

Modify colors in the JSON file. Each color should have:
```json
{
  "color_name": {
    "hex": "#RRGGBB",
    "rgb": [R, G, B],
    "hsl": [H, S, L],
    "role": "Semantic description"
  }
}
```

#### 2. Regenerate Exports

```bash
./scripts/generate.sh
```

This regenerates `colors.lua` and `colors.sh` from `colors.json`.

#### 3. Test Changes

Test in all supported tools:

**Neovim:**
```bash
nvim test_file.js
# Verify syntax highlighting
```

**tmux:**
```bash
tmux source-file ~/.config/tmux/tmux.conf
# Verify status bar colors
```

#### 4. Validate

```bash
./scripts/validate.sh
```

#### 5. Document Changes

Update:
- `palette/README.md` - Color table
- `docs/CHANGELOG.md` - Under Unreleased
- Main `README.md` - If color table exists

### Color Testing Checklist

- [ ] Tested with JavaScript/TypeScript
- [ ] Tested with Python
- [ ] Tested with Rust/Go
- [ ] Tested with Markdown
- [ ] Tested with JSON/YAML
- [ ] Contrast ratios verified (use online tool)
- [ ] Screenshots updated
- [ ] Documentation updated

## Development Workflow

### Setting Up Development Environment

1. **Fork and clone the repository**
   ```bash
   git clone https://github.com/your-username/hc_black.git
   cd hc_black
   ```

2. **Create a development branch**
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/your-bug-fix
   ```

3. **Install development dependencies**
   ```bash
   # macOS
   brew install jq

   # Linux
   sudo apt-get install jq
   ```

### Making Changes

1. Make your changes
2. Test thoroughly
3. Run validation:
   ```bash
   ./scripts/validate.sh
   ```
4. Commit with clear messages:
   ```bash
   git add .
   git commit -m "feat: add support for tool X"
   # or
   git commit -m "fix: correct blue color in Neovim"
   ```

### Commit Message Guidelines

Use conventional commits format:

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, etc.)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

**Examples:**
```
feat(neovim): add LSP semantic token support
fix(tmux): correct Powerline arrow colors
docs(palette): add HSL values to color table
refactor(scripts): improve generate.sh performance
```

## Testing

### Manual Testing

**Neovim:**
```bash
# Test syntax highlighting
nvim ~/.config/themes/hc_black/ports/neovim/hc_black.lua

# Test in different file types
nvim test.js test.py test.rs test.md
```

**tmux:**
```bash
# Test theme loading
tmux source-file ~/.config/themes/hc_black/ports/tmux/hc_black.tmux

# Test Powerline arrows
tmux new-session -d -s test
tmux attach -t test
```

**Scripts:**
```bash
# Test all scripts
./scripts/install.sh
./scripts/sync.sh
./scripts/validate.sh
./scripts/generate.sh
```

### Automated Testing

Run validation script:
```bash
./scripts/validate.sh
```

Expected output:
```
✓ All validation checks passed!
```

## Documentation

### Documentation Standards

All documentation must:
1. Be written in clear, concise English
2. Include code examples where appropriate
3. Provide troubleshooting sections
4. Include screenshots for visual features
5. Follow Markdown best practices

### Required Documentation

**For new ports:**
- Port-specific README.md
- Installation instructions
- Configuration examples
- Troubleshooting guide

**For color changes:**
- Update palette/README.md
- Update color table in main README.md
- Document reasoning in CHANGELOG.md

**For new features:**
- Update relevant README files
- Add usage examples
- Update CHANGELOG.md

## Pull Request Process

### Before Submitting

1. **Test your changes thoroughly**
2. **Run validation:**
   ```bash
   ./scripts/validate.sh
   ```
3. **Update documentation**
4. **Update CHANGELOG.md**
5. **Ensure commits follow guidelines**

### Submitting Pull Request

1. **Push to your fork:**
   ```bash
   git push origin feature/your-feature-name
   ```

2. **Create pull request on GitHub**

3. **Fill in PR template with:**
   - Clear description of changes
   - Related issue numbers
   - Testing performed
   - Screenshots (if applicable)

4. **Ensure PR passes:**
   - All validation checks
   - Code review
   - Documentation review

### PR Template

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Documentation update
- [ ] Performance improvement

## Related Issues
Fixes #(issue number)

## Testing
- [ ] Tested on macOS
- [ ] Tested on Linux
- [ ] Validated with validate.sh
- [ ] Documentation updated

## Screenshots
(If applicable)

## Checklist
- [ ] Code follows project style
- [ ] Self-reviewed the code
- [ ] Commented complex code
- [ ] Documentation updated
- [ ] CHANGELOG.md updated
- [ ] No breaking changes (or documented)
```

### After Submission

- Respond to review comments
- Make requested changes
- Update PR as needed
- Be patient and respectful

### PR Review Process

1. **Automated checks** - Must pass validation
2. **Code review** - Maintainer reviews code quality
3. **Testing** - Changes tested in multiple environments
4. **Documentation review** - Docs are clear and complete
5. **Approval** - Maintainer approves PR
6. **Merge** - PR is merged into main branch

## Recognition

Contributors will be:
- Listed in CHANGELOG.md
- Mentioned in release notes
- Added to CONTRIBUTORS.md (if significant contribution)

## Questions?

If you have questions:
1. Check existing documentation
2. Search existing issues
3. Create a new issue with the "question" label

## Thank You!

Your contributions make hc_black better for everyone. Thank you for taking the time to contribute!
