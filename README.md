# WezTerm config

My cross-platform [WezTerm](https://wezterm.org) configuration — one `wezterm.lua`
that adapts itself to Windows, macOS, and Linux so it can be cloned and used on
any device.

Theme: **rose-pine-moon** · Font: **Hack Nerd Font** · translucent **Acrylic**
background on Windows · tmux-style leader keybindings.

---

## Use on another device

```sh
# Windows (PowerShell)
git clone https://github.com/gianluclerici/Config.git "$env:USERPROFILE\.config\wezterm"

# macOS / Linux
git clone https://github.com/gianluclerici/Config.git ~/.config/wezterm
```

Then install the font (see below) and restart WezTerm.

### Install Hack Nerd Font

The font isn't stored in git (fonts are binary, not config). Install it from
[Nerd Fonts](https://www.nerdfonts.com):

```powershell
# Windows: download + install per-user (no admin)
$tmp = "$env:TEMP\HackNF"; New-Item -ItemType Directory -Force $tmp | Out-Null
Invoke-WebRequest "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/Hack.zip" -OutFile "$tmp\Hack.zip"
Expand-Archive "$tmp\Hack.zip" $tmp -Force
$fonts = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts"; New-Item -ItemType Directory -Force $fonts | Out-Null
Get-ChildItem $tmp -Filter *.ttf | ForEach-Object {
  Copy-Item $_.FullName "$fonts\$($_.Name)" -Force
  Set-ItemProperty "HKCU:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts" "$($_.BaseName) (TrueType)" "$fonts\$($_.Name)" -Force
}
```

On macOS: `brew install --cask font-hack-nerd-font`.

---

## What the config does

### Appearance
| Setting | Effect |
|---|---|
| `color_scheme = "rose-pine-moon"` | the purple/blue theme |
| `font = Hack Nerd Font`, size 12 | icon-capable monospace font |
| `window_decorations = "RESIZE"` | no title bar, keeps a resize border (clean look) |
| `hide_tab_bar_if_only_one_tab` | tab bar hidden until you have 2+ tabs |
| `window_padding` (8px) | breathing room inside the window |
| `inactive_pane_hsb` | dims unfocused panes so the active one stands out |
| `max_fps = 120` | smoother scrolling on high-refresh displays |

### Windows-specific (`if is_windows`)
- `win32_system_backdrop = "Acrylic"` + `window_background_opacity = 0.85` —
  the frosted-glass translucent background. Lower the opacity for more
  transparency.

### macOS-specific (`if is_macos`)
- Background blur + slightly larger fonts. Present so the **same file works on a
  Mac** — the `is_windows` / `is_macos` checks make the config adapt per OS.

### Shell
- `default_prog = powershell.exe` — opens PowerShell on Windows.

### Keybindings — leader = `Ctrl+Space`
Press the leader, release, then the action key (tmux-style). WezTerm's default
copy/paste shortcuts (`Ctrl+Shift+C` / `Ctrl+Shift+V`) stay enabled.

| Keys | Action |
|---|---|
| `Ctrl+Space` `c` | new tab |
| `Ctrl+Space` `x` | close tab |
| `Ctrl+Space` `n` / `p` | next / previous tab |
| `Ctrl+Space` `\` | split left/right |
| `Ctrl+Space` `-` | split top/bottom |
| `Ctrl+Space` `h` `j` `k` `l` | move between panes (vim-style) |
| `Ctrl+Space` `z` | zoom / unzoom a pane |
| `Ctrl+Space` `w` | close pane |
| `Ctrl+Space` `f` | search scrollback |
| `Ctrl+Space` `L` | launcher — pick PowerShell / WSL / cmd |

### Misc
- `scrollback_lines = 10000` — more history
- `default_cursor_style = "BlinkingBar"`
- `audible_bell = "Disabled"` — no beep
