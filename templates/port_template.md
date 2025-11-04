# hc_black [TOOL_NAME] Port

Brief description of this port for [TOOL_NAME].

## Features

- Feature 1
- Feature 2
- Feature 3

## Installation

### Prerequisites

List requirements:
- [TOOL_NAME] version X.X+
- True color terminal support
- Any fonts or dependencies

### Installation Steps

#### Method 1: Automatic (Recommended)

```bash
# Install using the central installation script
~/.config/themes/hc_black/scripts/install.sh
```

#### Method 2: Manual Installation

```bash
# Copy theme file
cp ~/.config/themes/hc_black/ports/[tool_name]/[theme_file] ~/.config/[tool_name]/

# Add to config
echo "source ~/.config/[tool_name]/[theme_file]" >> ~/.config/[tool_name]/config
```

#### Method 3: Symlink

```bash
# Create symlink (auto-updates with theme changes)
ln -s ~/.config/themes/hc_black/ports/[tool_name]/[theme_file] ~/.config/[tool_name]/
```

## Usage

### Basic Usage

```bash
# Commands to activate/use the theme
```

### Configuration

Explain any configuration options.

## Customization

### Changing Colors

Example of how to customize specific colors for this tool.

### Advanced Configuration

Any advanced options or configurations.

## Color Reference

List the main colors used in this port:

| Element | Color | Hex | Usage |
|---------|-------|-----|-------|
| Background | ███ | #000000 | Background |
| Foreground | ███ | #FFFFFF | Text |
| Accent | ███ | #569cd6 | Active elements |

## Troubleshooting

### Issue 1: Colors Not Displaying

**Problem**: Description of the problem

**Solution**:
1. Step 1
2. Step 2

### Issue 2: Another Common Issue

**Problem**: Description

**Solution**:
1. Step 1
2. Step 2

## Screenshots

Add screenshots here showing the theme in action.

```
[Screenshot 1 description]
[Screenshot 2 description]
```

## Requirements

- [TOOL_NAME] X.X+
- True color terminal
- Other dependencies

## Palette Integration

This port uses the centralized color palette from:
- `~/.config/themes/hc_black/palette/colors.[format]`

Colors are loaded dynamically, ensuring consistency across all tools.

## Version

Current port version: 1.0.0

Compatible with hc_black theme version: 1.0.0+

## Related

- [Main Theme Documentation](../../README.md)
- [Color Palette Reference](../../palette/README.md)
- [Other Port 1](../other_port1/README.md)
- [Other Port 2](../other_port2/README.md)

## Contributing

See [Contributing Guide](../../docs/CONTRIBUTING.md) for information on:
- Reporting bugs
- Suggesting improvements
- Contributing code

## License

MIT License - See main repository for details.

## Author

Part of the hc_black theme project.

---

**Template Notes** (Remove this section when creating actual port):

1. Replace all `[TOOL_NAME]` with actual tool name
2. Replace all `[tool_name]` with lowercase tool name
3. Replace all `[theme_file]` with actual theme filename
4. Replace all `[format]` with the palette format used (lua, sh, json)
5. Add actual screenshots
6. Fill in all sections with real content
7. Test all installation methods
8. Verify all links work
9. Remove this notes section
10. Update version numbers
