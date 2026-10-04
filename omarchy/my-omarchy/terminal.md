# Terminal settings

[← Back to the customization index](../my-omarchy.md)

Foot font, zoom controls, and terminal selection/clipboard behavior.

---

## Default terminal (foot) — larger font + live zoom keys

**Changed:** 2026-10-02

**File:** `~/.config/foot/foot.ini`

The Omarchy default terminal on this machine is **foot** (`xdg-terminal-exec
--print-id` → `foot.desktop`; it is the only terminal installed).

```ini
font=Nimbus Mono PS:size=12
...
font-increase=Control+plus Control+equal
font-decrease=Control+minus
font-reset=Control+0
```

- Raised the font size from the Omarchy default `size=9` to `size=12`.
- Added live zoom: `Ctrl +` / `Ctrl =` bigger, `Ctrl -` smaller, `Ctrl 0`
  resets to the configured baseline (12).
- Applies to new foot windows; restart foot / `omarchy-restart-terminal`.
- Caveat: `omarchy font set <name>` rewrites this line as `font=<name>:size=9`,
  resetting the size — re-edit `size=` afterward if you change the font family.
- Other terminals (not installed here) keep their own size setting:
  alacritty `[font] size`, ghostty `font-size`, kitty `font_size`.

---

## foot — copy mouse selections to the clipboard (`selection-target`)

**Changed:** 2026-10-02

**File:** `~/.config/foot/foot.ini` (backup: `foot.ini.bak.1790939636`)

By default foot only sends mouse selections to the **primary selection**, not
the Wayland **clipboard** (`selection-target` defaults to `primary`), and
Omarchy's foot config sets `primary-paste=none`. So dragging over text (e.g.
while running pi) left `Ctrl+V` / `Ctrl+Shift+V` with nothing.

```ini
[main]
...
selection-target=both
```

- `both` keeps the primary selection and also writes to the clipboard.
  Use `clipboard` instead if you only want the clipboard.
- Applies to new foot windows. `omarchy restart terminal` does **not** reload
  foot (it only handles alacritty/kitty/ghostty) — open a new window.
- Caveat: in pi's `fullscreen` TUI mode the terminal doesn't own the mouse, so
  pi does its own copy via OSC 52 (`fullscreenCopyOnSelect`, default `true`).
  This fix matters in pi's default `regular` mode and for plain shell selection.

---

## foot — Thai rendering fix (Thai fallback + grapheme shaping + SF Mono)

**Changed:** 2026-10-04

**Files:**
- `~/.config/foot/foot.ini` (backup: `foot.ini.bak.1791086265`)
- `~/.config/fontconfig/fonts.conf` (backup: `fonts.conf.bak.1791086265`)

Thai text rendered poorly in foot: the configured font `Nimbus Mono PS` has no
Thai glyphs, so Thai silently fell back to a proportional `Noto Sans Thai`
face, and vowel/tone marks and column widths looked broken.

```ini
# foot.ini
font=monospace:size=12, Noto Sans Thai Looped:size=12
...
[tweak]
grapheme-shaping=yes
```

```xml
<!-- ~/.config/fontconfig/fonts.conf -->
<match target="pattern">
  <test name="family" qual="any"><string>monospace</string></test>
  <edit name="family" mode="prepend_first" binding="strong">
    <string>SF Mono</string>
  </edit>
</match>
```

- `font` is now a primary font plus an explicit Thai fallback. The primary is
  the `monospace` alias (resolved through fontconfig) so Latin text follows the
  system monospace font; Thai glyphs always come from `Noto Sans Thai Looped`
  (already installed with `noto-fonts`).
- `grapheme-shaping` makes foot shape grapheme clusters with HarfBuzz (fcft),
  so Thai combining marks (่ ้ ๊ ๋ and above/below vowels) sit on the correct
  consonant. It is enabled by default in foot ≥1.28 and written here only for
  clarity. It is a `[tweak]` option — foot errors on `[main].grapheme-shaping`.
- Systemwide: `omarchy font set "SF Mono"` maps the system `monospace` →
  **SF Mono** (writes `~/.config/fontconfig/fonts.conf`, the canonical source
  of truth) and updates the Omarchy shell/bar/OSD plus the alacritty/kitty/
  ghostty/foot configs. SF Mono itself has no Thai glyphs — the Thai fallback
  covers it. It rewrites foot's `font=` line to `SF Mono:size=9`, so re-apply
  that line afterward (see caveat below).
- SF Mono is Apple-proprietary and not in the repos, so it was installed to
  the user font dir `~/.local/share/fonts/apple/` (12 OTFs extracted from
  Apple's official SF Mono DMG; no sudo needed). This survives `omarchy update`
  but not a home-directory wipe. License:
  `~/.local/share/licenses/sf-mono/License.rtf`.
- Reload foot with `pkill -HUP foot` (`omarchy restart terminal` does **not**
  reload foot). Validate config with `foot -C`.
- Caveat: `Noto Sans Thai Looped` is proportional, so Thai text is not
  perfectly grid-aligned in column TUIs (macOS Terminal behaves the same). For
  strict monospace Thai, swap the fallback to a Thai mono font such as
  `TlwgMono` (fonts-tlwg).
- Caveat: `omarchy font set <font>` rewrites foot's `font=` line as
  `font=<font>:size=9`, dropping both the size and the Thai fallback list —
  re-apply the `font=` line afterward if you change the system font.
