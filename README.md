English | [فارسی](README.FA.md)

# Windows File Explorer Settings Configurator

A lightweight, self-elevating Windows Batch script that applies a privacy-friendly and power-user-friendly File Explorer configuration in one click, using only native registry commands.

It sets File Explorer to open on **This PC**, turns off recent/frequent/cloud file suggestions, and enables item check boxes, file name extensions, and hidden items — then restarts Explorer so everything takes effect immediately.

---

## ✨ Features

- **🛠️ 100% Native:** Relies exclusively on built-in Windows tools (`reg`, `taskkill`, `PowerShell` for elevation) — zero third-party dependencies.
- **🔑 Auto-Elevation:** Automatically requests administrative privileges via UAC if not launched as Administrator.
- **🎯 Exact & Minimal Changes:** Writes only eight per-user (`HKCU`) values. No policy keys, no deletions, no binary `ShellState` / `Bags` / `BagMRU` edits.
- **🔒 Privacy-Oriented:** Disables *Recent files*, *Frequent folders*, and *Office.com files* in Quick Access.
- **⚡ Instant Effect:** Restarts `explorer.exe` automatically and verifies that it came back up.
- **🎨 Clean Terminal Output:** Formatted CLI interface with explicit status tags (`[ OK ]`, `[FAIL]`, `[WARNING]`) and an automatic 5-second close.
- **🛡️ Safe & Robust:** Per-value success tracking with a final summary and a fallback instruction if Explorer fails to restart.

---

## ⚙️ Applied Settings

| Tab | Option | State |
| --- | --- | --- |
| General | Open File Explorer to | **This PC** |
| General | Show recently used files | ❌ Off |
| General | Show frequently used folders | ❌ Off |
| General | Show files from Office.com | ❌ Off |
| View | Compact view | ❌ Off |
| View | Item check boxes | ✅ On |
| View | File name extensions | ✅ On |
| View | Hidden items | ✅ On |

> **Note:** The *Navigation pane* is intentionally **not** modified. Its state is stored inside a binary UI blob (`PageSpaceControlSizer`) that also holds the pane width, and touching it could affect unrelated settings. It is already enabled by default.

### Registry Values Written

| Key | Value | Data |
| --- | --- | --- |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` | `LaunchTo` | `1` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` | `ShowRecent` | `0` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` | `ShowFrequent` | `0` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` | `ShowCloudFilesInQuickAccess` | `0` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` | `UseCompactMode` | `0` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` | `AutoCheckSelect` | `1` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` | `HideFileExt` | `0` |
| `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` | `Hidden` | `1` |

---

## 📋 System Requirements

- **Operating System:** Windows 10 / Windows 11.
- **Permissions:** Administrator privileges (handled automatically).
- **PowerShell:** Required for automatic UAC elevation.

---

## 🚀 How to Use

1. Download **`Explorer-Settings-Tweaker.bat`**.
2. Double-click the file.
3. Accept the **UAC** prompt if prompted.
4. The script applies the settings, restarts File Explorer, and closes automatically after 5 seconds.

> **Important:** Run the script while signed in to the account you want to configure. The settings are written to `HKCU`, which belongs to the account that elevates the script. If you approve the UAC prompt with a *different* administrator account, the settings are applied to that account instead.

---

## ↩️ Reverting Changes

To restore Windows defaults, change the options manually in **File Explorer → ⋯ → Options** (*General* and *View* tabs), or set the values listed above back to their Windows defaults.
