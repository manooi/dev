# Simple for Omarchy

A simple matte-black Omarchy theme with a modern macOS-inspired system palette.
It keeps the desktop restrained and dark while restoring clear blue, green,
yellow, red, purple, and cyan terminal colors.

> Simple is an independent community theme. It is not affiliated with or
> endorsed by Apple Inc.

## Install

```bash
omarchy theme install https://github.com/YOUR-GITHUB-USERNAME/omarchy-simple-theme
```

The repository name follows Omarchy's naming convention, so the installed
theme appears as **Simple**.

## Optional: macOS-style file colors

Omarchy themes define the terminal palette, while GNU `ls` independently maps
file types to that palette. The included `dircolors` preset reproduces familiar
macOS/BSD semantics with explicit true colors:

- directories are blue
- symbolic links are purple
- executable files are red
- pipes are yellow
- sockets are green
- regular files use the normal foreground

A `.sh` file is red only when it has executable permission, matching the
file-type behavior rather than coloring by filename extension.

For Zsh with Oh My Zsh, add this **after** loading Oh My Zsh in `~/.zshrc`:

```zsh
simple_dircolors="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/themes/simple/extras/macos.dircolors"
[[ -r "$simple_dircolors" ]] && eval "$(dircolors -b "$simple_dircolors")"
unset simple_dircolors
```

Then start a new shell with `exec zsh`. This preset remains active if you switch
to another Omarchy theme; remove the block to disable it.

## Palette

| Role | Color |
| --- | --- |
| Background | `#121212` |
| Foreground | `#D1D1D6` |
| Accent / blue | `#0A84FF` |
| Red | `#FF453A` |
| Green | `#30D158` |
| Yellow | `#FFD60A` |
| Orange | `#FF9F0A` |
| Purple | `#BF5AF2` |
| Cyan | `#64D2FF` |

## Contents

- `colors.toml` — source palette used by Omarchy to generate app themes
- `backgrounds/` — original 4K wallpapers
- `icons.theme` — matching Yaru blue icon selection
- `extras/macos.dircolors` — optional GNU `ls` file-type colors
- `sources/` — editable SVG sources for the wallpapers

Downloaded themes cannot supply executable Lua or terminal configuration files.
Simple intentionally relies on `colors.toml`, so it works with
Omarchy's safe theme installation model.

## Development

Clone the repository and link it into the local theme directory:

```bash
git clone https://github.com/YOUR-GITHUB-USERNAME/omarchy-simple-theme
ln -s "$PWD/omarchy-simple-theme" \
  "${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/themes/simple"
omarchy theme set simple
```

## License

The theme configuration and original wallpaper artwork are available under the
[MIT License](LICENSE).
