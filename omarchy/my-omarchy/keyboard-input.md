# Keyboard and input layout

[← Back to the customization index](../my-omarchy.md)

Keyboard layouts, Caps Lock behavior, dead keys, and AltGr configuration.

---

## Switch input layout with Caps Lock (instead of Alt+Alt)

**Changed:** 2026-10-01

**File:** `~/.config/hypr/input.lua`

Before: `kb_options = "compose:caps,shift:both_capslock_cancel,grp:alts_toggle"`
- Caps Lock was the Compose key.
- Layout switching was Left Alt + Right Alt (`grp:alts_toggle`).

After:

```lua
kb_layout = "us,th",
kb_options = "shift:both_capslock_cancel,grp:caps_toggle",
```

- `grp:caps_toggle` → **Caps Lock now switches between US and Thai.**
- Removed `grp:alts_toggle` (the unwanted Alt+Alt switch).
- Removed `compose:caps` (frees Caps Lock; note: no Compose key bound anymore).
- Kept `shift:both_capslock_cancel` → both Shifts together still toggle a real
  Caps Lock.

Layouts: index 0 = English (US, intl., with dead keys), index 1 = Thai.

- Verified: `hyprctl configerrors` clean; `hyprctl getoption input:kb_options`
  reports `shift:both_capslock_cancel,grp:caps_toggle`; both layouts switch
  correctly via `hyprctl switchxkblayout`.

---

## US layout variant `intl` → `altgr-intl` (fixes `` ` `` for zsh autosuggest-accept)

**Changed:** 2026-10-01

**File:** `~/.config/hypr/input.lua`

```lua
kb_variant = "altgr-intl",
```

Problem: with the `intl` variant the `` ` `` key is `dead_grave`, so pressing it
emits nothing to the terminal and `bindkey '`' autosuggest-execute` in
`~/.zshrc` never fired (same dead-key cause as the clipboard binding above).

`altgr-intl` = "English (intl., with AltGr dead keys)":

```
key <TLDE> { [ grave, asciitilde, dead_grave, dead_tilde ] };
```

- `` ` `` is now a normal `grave` key, so zsh autosuggest-accept works.
- Accented / dead-key characters moved to **AltGr** (right Alt):
  e.g. AltGr+`` ` `` then `e` = è; AltGr+`'` then `e` = é.
- Trade-off: no longer plain dead keys on the base layer (use AltGr).
- Verified: `hyprctl configerrors` clean; active keymap now
  "English (intl., with AltGr dead keys)".
