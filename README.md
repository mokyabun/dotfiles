# dotfiles

Personal configuration files for macOS shells, terminals, and window management.

Managed and symlinked via [`dotori-config`](https://github.com/mokyabun/dotori-config).

## Contents

| Directory | Description | Target |
| --- | --- | --- |
| `borders` | JankyBorders active window border config | `~/.config/borders` |
| `fish` | Fish shell config, aliases, and tool integrations (`fzf`, `starship`, `zoxide`, `zellij`) | `~/.config/fish` |
| `ghostty` | Ghostty terminal config | `~/.config/ghostty` |
| `mise` | Global mise tools and environment variables | `~/.config/mise` |
| `shell` | Plain Zsh config (`shell.zsh`) and Starship prompt (`starship.toml`) | `~/.config/shell`, `~/.config/starship.toml` |
| `skhd` | Hotkey bindings for `yabai` | `~/.config/skhd` |
| `yabai` | Tiling window manager config and helper scripts | `~/.config/yabai` |
| `zellij` | Zellij terminal multiplexer config | `~/.config/zellij` |

## Setup

This repository is intended to be used as a submodule of [`dotori-config`](https://github.com/mokyabun/dotori-config), or symlinked manually into `~/.config`:

```bash
git clone https://github.com/mokyabun/dotfiles
```

`yabai/` scripts emit workspace and layout events over localhost UDP (`127.0.0.1:9001`) for [`mokyabun/hammerspoon`](https://github.com/mokyabun/hammerspoon).

## License

[MIT](./LICENSE)
