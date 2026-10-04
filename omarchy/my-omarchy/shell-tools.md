# Shell and command-line tools

[← Back to the customization index](../my-omarchy.md)

Starship prompt and Atuin shell-history setup.

---

## Starship config from dev repo (manooi)

**Changed:** 2026-10-01

**File:** `~/.config/starship.toml`

`runs/starship` in `~/dev` does two things: `curl | sh` install + wget a
starship.toml from `manooi/config`.

- Starship binary was already installed (Arch package, `/usr/bin/starship`
  v1.26.0), so the `curl | sh` installer was skipped (avoids a second copy).
- Installed the repo's config (cat prompt, language icons, git emojis, time).
- Current config was the stock Omarchy default
  (`/usr/share/omarchy/config/starship.toml`); backed up to
  `~/.config/starship.toml.bak.<timestamp>` before overwriting.
- Validated with `starship print-config` → valid.
- To restore the Omarchy default:
  `cp /usr/share/omarchy/config/starship.toml ~/.config/starship.toml`

---

## atuin (shell history)

**Changed:** 2026-10-01

**Package:** `atuin` 18.21.0 (Arch `extra` repo) via pacman.

- Fixes the `~/.zshrc:125: command not found: atuin` error
  (`eval "$(atuin init zsh)"`).
- Verified: `zsh -i -c 'echo ZSH_STARTED_OK'` starts with no errors;
  `atuin init zsh` outputs cleanly; data dir `~/.local/share/atuin` created.
- Optional next steps: `atuin import auto` (import existing history),
  `atuin register` / `atuin login` (sync), `Ctrl+R` now opens atuin search.
- Existing zsh sessions must reload: `exec zsh` or open a new terminal.
