<div align="center">

# Explorer-Settings-Tweaker

**One double-click to a power-user File Explorer: This PC on open, extensions and hidden items shown, recents off.**

Applies a fixed, opinionated set of eight per-user Explorer settings on Windows 10 and 11 — the exact options from the Folder Options dialog, written as plain HKCU registry values, nothing else. Then it restarts Explorer so the changes land immediately.

[![offline 100%](https://img.shields.io/badge/offline-100%25-0b7d72)](#privacy)
[![zero dependencies](https://img.shields.io/badge/dependencies-0-2ea44f)](#requirements)
[![no telemetry](https://img.shields.io/badge/telemetry-none-0b7d72)](#privacy)
[![Persian and English](https://img.shields.io/badge/i18n-fa%20%C2%B7%20en-d4a72c)](#requirements)
[![Apache 2.0 license](https://img.shields.io/badge/license-Apache--2.0-blue)](#license)

**Direct download (V6):** [FileExplorer-Settings.bat](https://github.com/Polaris-Void/Explorer-Settings-Tweaker/releases/download/V6/FileExplorer-Settings.bat)

English | [فارسی](README.FA.md)

</div>

---


## The eight settings

<table width="100%">
<thead><tr><th align="left">Setting (Folder Options)</th><th align="left">Applied value</th><th align="left">Registry value</th></tr></thead>
<tbody>
<tr><td align="left">Open File Explorer to</td><td align="left"><strong>This PC</strong></td><td align="left"><code>LaunchTo = 1</code></td></tr>
<tr><td align="left">Show recently used files</td><td align="left">Off</td><td align="left"><code>ShowRecent = 0</code></td></tr>
<tr><td align="left">Show frequently used folders</td><td align="left">Off</td><td align="left"><code>ShowFrequent = 0</code></td></tr>
<tr><td align="left">Show files from Office.com</td><td align="left">Off</td><td align="left"><code>ShowCloudFilesInQuickAccess = 0</code></td></tr>
<tr><td align="left">Compact view</td><td align="left">Off</td><td align="left"><code>UseCompactMode = 0</code></td></tr>
<tr><td align="left">Item check boxes</td><td align="left"><strong>On</strong></td><td align="left"><code>AutoCheckSelect = 1</code></td></tr>
<tr><td align="left">File name extensions</td><td align="left"><strong>On</strong></td><td align="left"><code>HideFileExt = 0</code></td></tr>
<tr><td align="left">Hidden items</td><td align="left"><strong>On</strong></td><td align="left"><code>Hidden = 1</code></td></tr>
</tbody></table>

All values live under
`HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer`
(five of them — `LaunchTo`, `UseCompactMode`, `AutoCheckSelect`,
`HideFileExt`, `Hidden` — under its `Advanced` subkey, the other three
under `Explorer` itself). The navigation pane is
intentionally **not** touched — its state hides inside a binary UI blob
that also stores the pane width. No policy keys, no deleted values, no
ShellState/Bags binaries: eight DWORDs, written and reported one by one,
then Explorer is restarted (and relaunched if it does not come back).

## Features

- Windows 10 **and** 11, one script (Compact view and Show files from
  Office.com are Windows 11 options; on Windows 10 their values are
  written but have no visible effect)
- Per-value `[ OK ]` / `[FAIL]` reporting with a final verdict
- **No administrator rights** — all eight values are per-user (HKCU)
- Confirmation before anything changes, with a warning that restarting
  Explorer closes its windows and interrupts file operations
- Previous values saved to `Explorer-Settings-Previous.reg` in your user
  profile (never overwriting an earlier backup) — double-click it to undo
- Explorer auto-restart with verification and a manual fallback hint — only **this session's** Explorer is restarted (never another user's or session's, even as administrator), and the restart is skipped entirely if no value could be written
- Batch + `reg.exe`, plus built-in PowerShell only to identify this session and to tell a missing previous value from an unreadable one; fully offline, nothing to install

<a name="requirements"></a>
## Requirements

Windows 10/11 with PowerShell (built in). No administrator rights are needed or requested. The
script restarts File Explorer at the end — save your work in open
Explorer windows first (they will close, and file copy/move operations
in progress will be interrupted). It asks for confirmation before
applying anything.

> ⚠️ **Run it while signed in to the account you want to configure.**
> These are per-user (HKCU) settings, written for the account that runs
> the script.

## Usage

1. Double-click `Explorer-Settings-Tweaker.bat` (the V6 release asset is
   the same script named `FileExplorer-Settings.bat`).
2. Read the warning and confirm with `Y` (or `N` to cancel with zero changes).
3. Watch the eight values being written; Explorer restarts by itself.
   Your previous values are saved to `Explorer-Settings-Previous.reg`
   in your user profile.
4. Open Explorer — it lands on This PC, with extensions, check boxes and
   hidden items visible, and no recents/frequent/Office clutter.

## Undo

Double-click the `Explorer-Settings-Previous.reg` file the script saved
in your user profile to restore the previous values (values that did not
exist before are removed again; string values are saved as strings). If
a previous value had another registry type or could not be read, the
script says so before changing anything and asks whether to continue
without an exact undo for that value — the backup file carries a `;`
note naming it. Or flip any toggle back in
Explorer → ⋯ → Options. Nothing is locked by policy, so Windows will
happily keep whatever you choose afterwards.

## FAQ

**Does it need admin rights?** No. The values are HKCU-only, so the
script runs as your account and never asks for elevation. (Older
versions elevated unnecessarily, which could write the settings to a
different admin account.)

**Will it break my folder views?** No — per-folder view data
(ShellState/Bags) is never touched.

**Does it phone home?** No network code at all.

<a name="privacy"></a>
## Exit codes

`0` — all eight values written and verified by reading them back, and Explorer restarted. `1` — finished with warnings (a value could not be written/verified, or Explorer could not be restarted automatically). `2` — cancelled at a confirmation prompt; no settings were changed.

## Privacy

Fully offline, zero telemetry. It writes eight registry DWORDs for your
user account, saves their previous values to a `.reg` file in your
profile, and restarts Explorer — that is the entire footprint. The
recents/frequent/Office toggles it turns **off** are themselves a small
privacy win on shared machines.

## License

Released under the [Apache License 2.0](LICENSE). See [SECURITY.md](SECURITY.md)
for the security policy and legal disclaimer; report issues through the
repository's Issues tab.
