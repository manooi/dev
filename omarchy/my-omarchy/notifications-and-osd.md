# Notifications, OSD, and copy feedback

[← Back to the customization index](../my-omarchy.md)

Omarchy OSD customization and optional clipboard-copy feedback.

---

## Restored built-in OSD; custom clone and helper retained

**Changed:** 2026-10-03

Disabled `wit.osd` and restored the stock `omarchy.osd` plugin. The custom
plugin code remains at `~/.config/omarchy/plugins/wit.osd/` so it can be
re-enabled later.

Clipboard copy feedback is also disabled: the
`o.exec_on_start("clipboard-copy-osd")` line in
`~/.config/hypr/autostart.lua` is commented out and the running watcher was
stopped. The helper remains at `~/.local/bin/clipboard-copy-osd`.

To restore the customized feedback later:

```bash
omarchy plugin enable wit.osd
# uncomment o.exec_on_start("clipboard-copy-osd") in autostart.lua
~/.local/bin/clipboard-copy-osd &
```

Verified: `wit.osd` disabled, `omarchy.osd` enabled, custom clipboard watcher
stopped, Hyprland config errors clean, and the built-in OSD displayed and
closed successfully after restarting the shell.

**Backup:** `~/.config/hypr/autostart.lua.bak.1791019175`

---

## Compact, bottom-attached “Copied” OSD (currently disabled)

**Changed:** 2026-10-03

**Files:**
- `~/.config/omarchy/plugins/wit.osd/` (new user-owned clone)
- `~/.config/omarchy/shell.json` (updated automatically by the clone command)

Cloned the stock `omarchy.osd` plugin with `omarchy plugin clone omarchy.osd`,
which activated `wit.osd` and disabled the built-in copy without modifying
`/usr/share/omarchy/`.

The custom `Osd.qml` detects the clipboard watcher’s exact no-progress
`"Copied"` message and renders only that OSD in a compact form:

- padding: **4 px** instead of 16
- icon: **14 px** instead of 28
- text: **10 px** instead of 14
- icon/text gap: **4 px**
- bottom margin: **0**, attaching it to the bottom-center screen edge
- display time remains **500 ms**

Volume, brightness, media, and all other OSDs retain the stock size and
67 px bottom margin. The plugin’s first hot reload left the previous OSD IPC
handler active, so the shell was fully restarted once to load the customized
instance. Runtime geometry then reported a 60×25 card at `y=875` on a 900 px
panel, confirming a **0 px bottom gap**. The plugin also passes
`omarchy plugin validate`.

**Backup:** `~/.local/state/omarchy/config-backups/wit.osd-Osd.qml.1791018699`

---

## "Copied" OSD feedback for clipboard changes (currently disabled)

**Changed:** 2026-10-02

**Files:** `~/.local/bin/clipboard-copy-osd` (new),
`~/.config/hypr/autostart.lua`

foot has no copy feedback of its own, so a small watcher was added to flash the
Omarchy OSD whenever the clipboard changes. It is retained but disabled as of
2026-10-03.

```lua
-- ~/.config/hypr/autostart.lua
-- o.exec_on_start("clipboard-copy-osd")
```

The script runs `wl-paste --type text --watch`, drains the payload, skips
password-manager entries (`x-kde-passwordManagerHint`, like Omarchy's own
clipboard capture), then calls:

```bash
omarchy osd -i $'\U000F018F' -m "Copied" -d 500
```

- `$'\U000F018F'` is the Nerd Font `content_copy` glyph. Use the 8-digit
  `\U` form — `$'\uF018F'` only reads 4 digits and mangles the glyph.
- The OSD duration was shortened from **800 ms** to **500 ms**.
- `flock` on `$XDG_RUNTIME_DIR/clipboard-copy-osd.lock` keeps a single watcher
  per session.
- **Global, not terminal-only:** Wayland doesn't expose the selection's source
  app, so every text copy (browsers, pi `Ctrl+X`, …) shows the OSD.
- Tweak: duration `-d`, message `-m`, or the icon codepoint in the script.
  Disable: comment out the `o.exec_on_start(...)` line and
  `pkill -f "wl-paste --type text --watch bash -c flash"`.
- Initially verified with a live watcher and copy test. It is now stopped and
  will not start at login while its autostart line remains commented.
- Note: Omarchy's shell already runs its own `wl-paste` watchers for clipboard
  history; multiple watchers coexist fine.
