# Displays and monitor profiles

[← Back to the customization index](../my-omarchy.md)

Monitor connectors, layouts, scaling, and automatic docked/laptop profiles.

---

## Docked: disable the built-in display

**Changed:** 2026-10-04

**File:** `~/.config/hypr/monitors.lua`

Simplest approach: when an external display is connected, disable the built-in
`eDP-1` panel entirely and use only the LG. No positioning math, no per-monitor
scale juggling.

```lua
hl.monitor({ output = "DP-9",  mode = "2560x1440@144", position = "0x0", scale = 1.6 })
hl.monitor({ output = "DP-10", mode = "2560x1440@144", position = "0x0", scale = 1.6 })

hl.monitor({ output = "eDP-1", disabled = docked, mode = "2880x1800@120", position = "0x0", scale = 2 })
```

- Docked: only the LG is active; the laptop screen turns off.
- Laptop only: `eDP-1` is the single display at scale 2.
- `SUPER + backslash` scaling is back to the stock Omarchy command — with only
  one active display there's nothing to re-order.
- The dock/undock watcher still reloads on monitor add/remove.

**Verified:** `hyprctl reload` returned `ok`; `hyprctl configerrors` clean.
Docked, `hyprctl monitors` reports only LG `DP-9` at `0x0` scale **1.6**;
`eDP-1` is no longer present. Scaling up/down changes the scale and keeps the
single display at `0x0`.

---

## LG on either connector — explicit `DP-9` and `DP-10` rules

**Changed:** 2026-10-04

> Superseded by the disable-built-in-when-docked approach above: the laptop
> monitor is now turned off when docked rather than placed beside the LG.

**File:** `~/.config/hypr/monitors.lua`
**Backup:** `~/.config/hypr/monitors.lua.bak.1791083658`

The LG monitor appears as `DP-9` on one dock/port and `DP-10` on another.
`monitors.lua` now declares the same LG rule for both connectors; Hyprland
ignores the rule for whichever connector is disconnected:

```lua
hl.monitor({ output = "DP-9",  mode = "2560x1440@144", position = "0x0", scale = 1.6 })
hl.monitor({ output = "DP-10", mode = "2560x1440@144", position = "0x0", scale = 1.6 })
```

- No runtime connector detection: the rule is always present, so a hotplug or
  config reload can't miss it (an earlier detection-based attempt left the
  laptop on the left after a replug when the connector probe raced the DRM
  state).
- The LG stays at `0x0` (left); the laptop sits to its right at `1600x0` when
  docked.
- The docked/standalone laptop profile still keys off
  `omarchy hw external monitors`.

**Verified:** Lua syntax check passed; `hyprctl reload` returned `ok`;
`hyprctl configerrors` was clean. With the monitor on `DP-9`, `hyprctl monitors`
reports LG `DP-9` at `0x0` scale **1.6** and laptop `eDP-1` at `1600x0` scale
**3** — laptop on the right of the main monitor.

---

## Monitor connector correction — LG `DP-10` → `DP-9`

**Changed:** 2026-10-03

> Superseded by the dual-connector rules above: the rule now covers both
> `DP-9` and `DP-10`, so it no longer needs manual edits.

**File:** `~/.config/hypr/monitors.lua`  
**Backup:** `~/.config/hypr/monitors.lua.bak.1791017775`

The LG monitor rule referenced `DP-10`, but Hyprland currently identifies the
monitor as `DP-9` (`LG Electronics 27GL850 002INEW6A388`). Because no connected
output matched `DP-10`, Hyprland ignored that explicit rule and automatically
placed the displays with the laptop effectively on the left.

Updated the active LG rule and the commented workspace-rule example from
`DP-10` to `DP-9`:

```lua
hl.monitor({ output = "DP-9", mode = "2560x1440@144", position = "0x0", scale = 1.6 })
```

Resulting docked layout:

| Display | Position | Scale | Logical size |
|---------|----------|-------|--------------|
| LG `DP-9` | `0x0` | 1.6 | 1600×900 |
| Samsung `eDP-1` | `1600x0` | 3 | 960×600 |

The external LG is now on the **left**, and the laptop begins at its right edge.
Verified: `hyprctl reload` returned `ok`, `hyprctl configerrors` was clean, and
`hyprctl monitors` reported the positions and scales above.

---

## Automatic monitor profiles — laptop only vs external monitor connected

**Changed:** 2026-10-03

**Files:**
- `~/.config/hypr/monitors.lua`
- `~/.config/hypr/autostart.lua`
- `~/.local/bin/laptop-monitor-profile-watch` (new, executable)

**Backups:** `monitors.lua.bak.1791004846` and
`autostart.lua.bak.1791004846`, both under `~/.config/hypr/`.

Supersedes the fixed laptop scale/position in the monitor-layout entry below.
The external monitor's mode, scale, and position are unchanged; its active
connector name was later corrected from `DP-10` to `DP-9` as documented above.

| Setup | Display | Resolution / refresh | Scale | Position |
|-------|---------|----------------------|-------|----------|
| Laptop only | Samsung `eDP-1` | 2880×1800 @ 120 Hz | **2** | `0x0` |
| External connected | LG `DP-9` | 2560×1440 @ 144 Hz | **1.6** | `0x0` |
| External connected | Samsung `eDP-1` | 2880×1800 @ 120 Hz | **3** | `1600x0` |

**Why:** `SUPER + /` appeared to change both workspace layout and monitor
scale. The active bindings were separate: `SUPER + /` toggles dwindle ↔
scrolling; `SUPER + backslash` increases scale, and
`SUPER + ALT + backslash` decreases it. There was no duplicate scaling action
on `SUPER + /`.

The laptop's live scale was **2**, but `monitors.lua` always specified **3**.
The likely cause of the jump was a config reload after the workspace-layout
command wrote its saved Lua rule, reapplying the fixed scale 3. The recent
scaling log showed reductions from 3 to 2 without corresponding scale-up
commands around those latest events.

**Implementation:** `monitors.lua` checks physical DRM connector state through
`omarchy hw external monitors` every time the config loads:

```lua
local probe = io.popen("omarchy hw external monitors && printf connected")
local docked = false
if probe then
  docked = probe:read("*a") == "connected"
  probe:close()
end

hl.monitor({
  output = "eDP-1",
  mode = "2880x1800@120",
  position = docked and "1600x0" or "0x0",
  scale = docked and 3 or 2,
})
```

- Any physically connected external display selects the docked laptop profile;
  the explicit LG rule now targets `DP-9` (corrected from the stale `DP-10`
  connector name).
- `GDK_SCALE` remains **2** in both profiles.
- The watcher listens on Hyprland's `.socket2.sock` for monitor-added/removed
  events (including v2), waits 0.5 seconds for connector state to settle, and
  calls `hyprctl reload` only when docked/standalone state changes.
- Ordinary config reload events are ignored by the watcher, avoiding a reload
  loop. A session-specific `flock` prevents duplicate watcher instances.
- The watcher is started at login through:

  ```lua
  -- ~/.config/hypr/autostart.lua
  o.exec_on_start("laptop-monitor-profile-watch")
  ```

- Manual monitor scaling remains available with the backslash shortcuts, but
  a later config reload restores the selected profile's baseline scale.
- No keybindings were changed for this fix.

**Verified:** Bash/Lua syntax checks passed; `hyprctl reload` returned `ok`;
`hyprctl configerrors` was clean; the watcher was running. The laptop-only
display previously reported scale **2**, position **0x0**. Both Lua profile
branches passed checks using a mocked connector probe. With the external
monitor connected, the live layout now reports LG `DP-9` at **0x0**, scale
**1.6**, and laptop `eDP-1` at **1600x0**, scale **3**. A full physical
unplug/replug transition still needs testing.

---

## Monitor layout — main (LG) 1.6, laptop (eDP-1) 3 on the right

**Changed:** 2026-10-03

**Historical setup:** the laptop's fixed scale/position below was later
replaced by the automatic profiles documented above.

**File:** `~/.config/hypr/monitors.lua` (backup: `monitors.lua.bak.1790995411`)

Replaced the default catch-all auto layout with explicit per-monitor rules:

```lua
local omarchy_gdk_scale = 2

hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))

-- Main monitor (LG 27GL850) on the left.
hl.monitor({ output = "DP-10", mode = "2560x1440@144", position = "0x0", scale = 1.6 })

-- Laptop monitor (Samsung eDP-1) on the right.
-- x = 2560 / 1.6 = 1600 logical px to the right of the main monitor.
hl.monitor({ output = "eDP-1", mode = "2880x1800@120", position = "1600x0", scale = 3 })
```

- Layout: main monitor `DP-10` (LG 27GL850) on the **left** at scale **1.6**;
  laptop `eDP-1` (Samsung) on the **right** at scale **3**.
- `position` is in **logical pixels** (physical ÷ scale), so the laptop starts
  at `x = 2560 / 1.6 = 1600` (right edge of the main monitor). Its own logical
  width is `2880 / 3 = 960`.
- Removed the `output = ""` catch-all rule (it would fight the explicit
  per-monitor scales).
- `GDK_SCALE` stays at `2`: it is a global **integer** (X11/GTK fallback), so
  it can't be 1.6 or 3; fractional per-monitor scaling is done by the compositor.
- Verified: `hyprctl reload` → `ok`, `hyprctl configerrors` clean;
  `hyprctl monitors` reports `DP-10` at `0x0` scale 1.6 and `eDP-1` at
  `1600x0` scale 3.

---

## Monitor layout — reverted to defaults (multi-monitor experiments rolled back)

**Changed:** 2026-10-01

**File:** `~/.config/hypr/monitors.lua`

Restored the original Omarchy default (catch-all auto layout) after trying
an explicit left→right three-monitor layout (DP-2 Dell, DP-9 LG, eDP-1
laptop). Backups are in `~/.config/hypr/monitors.lua.bak.*`.

```lua
local omarchy_gdk_scale = 2
local omarchy_monitor_scale = 2

hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = omarchy_monitor_scale })
```

- Back to Hyprland's automatic monitor placement.
- If the external monitors return, decide the desired layout and edit
  `monitors.lua` again (per-monitor `hl.monitor(...)` with explicit
  positions + hardcoded scales).
- Verified: `hyprctl reload` + `hyprctl configerrors` clean.
