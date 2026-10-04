# Theme behavior

[← Back to the customization index](../my-omarchy.md)

Controls which applications follow Omarchy theme changes.

---

## Keep the VS Code theme independent from Omarchy

**Changed:** 2026-10-03

Enabled Omarchy's built-in opt-out for VS Code theme synchronization:

```bash
omarchy toggle skip-vscode-theme-changes on
```

The toggle creates this persistent flag:

```text
~/.local/state/omarchy/toggles/skip-vscode-theme-changes
```

When `omarchy theme set` runs, its VS Code theming step sees this flag and skips
both extension installation and changes to `workbench.colorTheme`. VS Code was
left on **Visual Studio Dark** when the protection was enabled.

This setting applies to VS Code (`code`) only. Omarchy has separate flags for
VS Code Insiders, VSCodium, and Cursor.

To allow Omarchy to theme VS Code again:

```bash
omarchy toggle skip-vscode-theme-changes off
```

Verified by running the Omarchy VS Code theming step directly and confirming
that `~/.config/Code/User/settings.json` remained byte-for-byte unchanged.
