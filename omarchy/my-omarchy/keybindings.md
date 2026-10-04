# Keybindings and application shortcuts

[← Back to the customization index](../my-omarchy.md)

Window-management bindings, application shortcuts, and mouse focus controls.

---

## Omarchy menu shortcut — `SUPER + SPACE` → `SUPER + D`

**Changed:** 2026-10-03

**File:** `~/.config/hypr/bindings.lua`  
**Backup:** `~/.config/hypr/bindings.lua.bak.1791019647`

Moved the main Omarchy menu from `SUPER + SPACE` to `SUPER + D`:

```lua
hl.unbind("SUPER + SPACE")
o.bind("SUPER + D", "Omarchy menu", "omarchy-menu toggle")
```

`SUPER + D` was previously unbound. `SUPER + SHIFT + D` remains assigned to
Docker, and the other Space combinations remain unchanged. Verified with
`hyprctl reload`, clean `hyprctl configerrors`, the generated keybindings menu,
and the live Hyprland binding list.

---

## Keybinding remaps (window split, workspace layout, focus, monitor scaling, notifications)

**Changed:** 2026-10-03

**File:** `~/.config/hypr/bindings.lua`

All in one batch, with the final relevant block:

```lua
-- Toggle window split: move from SUPER + J to SUPER + comma
-- (SUPER + comma was "Dismiss last notification", now removed)
hl.unbind("SUPER + J")
hl.unbind("SUPER + comma")
o.bind("SUPER + comma", "Toggle window split", hl.dsp.layout("togglesplit"))

-- Toggle workspace layout: moved to SUPER + slash (forward slash)
hl.unbind("SUPER + L")
hl.unbind("SUPER + period")
hl.unbind("SUPER + SLASH")
o.bind("SUPER + SLASH", "Toggle workspace layout", "omarchy-hyprland-workspace-layout-toggle")

-- SUPER + period: dismiss last notification
-- (SUPER + period was previously unbound)
o.bind("SUPER + period", "Dismiss last notification", "omarchy-shell notifications dismissOne")

-- Keybindings menu: move from SUPER + K to SUPER + apostrophe
hl.unbind("SUPER + K")
o.bind("SUPER + apostrophe", "Keybindings", "omarchy-menu-keybindings")

-- Vim-style focus: SUPER + H/L mirror SUPER + LEFT/RIGHT
-- (SUPER + H and SUPER + L were previously unbound)
o.bind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))

-- Vim-style focus: SUPER + J/K mirror SUPER + DOWN/UP
-- (SUPER + J and SUPER + K were previously unbound)
o.bind("SUPER + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))
o.bind("SUPER + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))

-- Vim-style swap: SUPER + SHIFT + H/J/K/L mirror SUPER + SHIFT + arrows
-- (these keys were previously unbound; the arrow swaps remain active)
o.bind("SUPER + SHIFT + H", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + SHIFT + J", "Swap window down", hl.dsp.window.swap({ direction = "d" }))
o.bind("SUPER + SHIFT + K", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + SHIFT + L", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))

-- Monitor scaling: move from forward slash to backslash
-- (forward slash is the same key as "?", backslash is "\\")
o.bind("SUPER + backslash", "Monitor scaling up", "omarchy-hyprland-monitor-scaling up")
hl.unbind("SUPER + ALT + SLASH")
o.bind("SUPER + ALT + backslash", "Monitor scaling down", "omarchy-hyprland-monitor-scaling down")
```

Net effect:

| Key | Before | After |
|-----|--------|-------|
| `SUPER + J` | Toggle window split | **Focus on below window** (vim-style) |
| `SUPER + K` | Keybindings | **Focus on above window** (vim-style) |
| `SUPER + apostrophe` | unbound | **Keybindings** |
| `SUPER + comma` | Dismiss last notification | **Toggle window split** |
| `SUPER + L` | Toggle workspace layout | **Focus on right window** (vim-style) |
| `SUPER + H` | unbound | **Focus on left window** (vim-style) |
| `SUPER + period` | unbound | **Dismiss last notification** |
| `SUPER + SHIFT + H` | unbound | **Swap window left** |
| `SUPER + SHIFT + J` | unbound | **Swap window down** |
| `SUPER + SHIFT + K` | unbound | **Swap window up** |
| `SUPER + SHIFT + L` | unbound | **Swap window right** |
| `SUPER + slash` | Monitor scaling up | **Toggle workspace layout** |
| `SUPER + backslash` | unbound | **Monitor scaling up** |
| `SUPER + ALT + slash` | Monitor scaling down | unbound |
| `SUPER + ALT + backslash` | unbound | **Monitor scaling down** |

Notes:

- Keysym names must match xkbcommon: use lowercase `comma`, `period`,
  `backslash` (and `slash`). Uppercase forms don't resolve under Hyprland's
  keysym lookup, e.g. `COMMA` is not a valid keysym name (`xkb_keysym_from_name`
  with `NO_FLAGS` returns `NoSymbol`). `SLASH` happens to be used in the
  Omarchy defaults and does resolve, but the safe spelling is lowercase.
- `SUPER + SHIFT + slash` (Passwords) and `SUPER + CTRL + period` (Transcode)
  were left untouched.
- The arrow-key swaps (`SUPER + SHIFT + LEFT/RIGHT/UP/DOWN`) are still active
  alongside the new HJKL swaps — remove them only if you want HJKL-only.
- Rebinding order matters in `bindings.lua`: `hl.unbind(...)` must come before
  the new `o.bind(...)`. During the edits I initially had a later
  `hl.unbind("SUPER + SLASH")` (from the monitor-scaling move) wipe out the
  workspace-layout binding on the same key — fixed by removing the stray
  unbind and unbinding `SUPER + SLASH` only once, before its new bind.
- Verified: `hyprctl reload` + `hyprctl configerrors` clean; confirmed via
  `omarchy menu keybindings --print`.

---

## Default file manager → thunar (was nautilus)

**Changed:** 2026-10-02

**File:** `~/.config/hypr/bindings.lua`

The Omarchy default file manager is **nautilus** (see `/usr/share/omarchy/default/hypr/bindings/applications.lua`).

```lua
-- Override default file manager (nautilus) to thunar
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager", "thunar")

hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", "thunar ~/Documents")
```

- `{ omarchy = "nautilus" }` is an Omarchy-specific launcher that only recognizes predefined app names (`terminal`, `browser`, `nautilus`, etc.). Passing `{ omarchy = "thunar" }` doesn't work because `thunar` isn't a recognized app alias.
- Instead, call `thunar` directly as a command string — this bypasses the `{ omarchy = "..." }` wrapper.
- Old bindings: `SUPER + SHIFT + F` → nautilus, `SUPER + ALT + SHIFT + F` → nautilus-cwd.
- Verified: `hyprctl reload` + `hyprctl configerrors` clean; thunar opens correctly.

---

## Clipboard manager shortcut → `ALT + \``

**Changed:** 2026-10-01

**File:** `~/.config/hypr/bindings.lua`

Moved the clipboard manager from the default `SUPER + CTRL + V` to `ALT + \``.

```lua
-- Clipboard manager: move from SUPER + CTRL + V to ALT + ` (grave)
-- Use keycode 49 (the ` key) because the us-intl layout emits dead_grave for it.
hl.unbind("SUPER + CTRL + V")
o.bind("ALT + code:49", "Clipboard manager", "omarchy-shell shell toggle omarchy.clipboard")
```

Why `code:49`: the active keymap is "English (US, intl., with dead keys)", so
the `` ` `` key emits `dead_grave`, not `grave`. A keysym bind on `GRAVE`
registered but never matched. `code:49` is the physical key (XKB keycode) and is
layout/dead-key independent.

- Old binding `SUPER + CTRL + V` unbound.
- Verified: `hyprctl reload` + `hyprctl configerrors` clean; binding registered
  (modmask `0x8` ALT, `code:49`, dispatcher `__lua`).

---

## ALT + scroll wheel cycles focus through tiles

**Changed:** 2026-10-01

**File:** `~/.config/hypr/bindings.lua`

```lua
-- ALT + scroll wheel: cycle focus through the tiles (like ALT + TAB)
o.bind("ALT + mouse_down", "Focus on next window", hl.dsp.window.cycle_next())
o.bind("ALT + mouse_up", "Focus on previous window", hl.dsp.window.cycle_next({ next = false }))
```

- Scroll is `mouse_up` / `mouse_down` (not mouse buttons 272/273).
- Uses `cycle_next` (same as `ALT + TAB`) rather than directional focus,
  because the dwindle layout splits tiles horizontally and directional
  up/down only reached two of them. `cycle_next` reaches every tile.
- Verified: cycles cleanly through all tiles (π → terminal → chrome → …);
  `hyprctl configerrors` clean.
