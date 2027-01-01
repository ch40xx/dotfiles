# dotfiles

My Linux setup for two machines: a laptop on i3, and a PC on Hyprland with [End-4's dots](https://github.com/end-4/dots-hyprland) customised on top. Neovim, tmux and fish on both, vim keys everywhere, and Claude Code one key away.

## Contents

- [What's here](#whats-here)
- [The laptop](#the-laptop)
- [Install the laptop setup](#install-the-laptop-setup)
- [The PC](#the-pc)
- [Keys worth knowing](#keys-worth-knowing)

## What's here

| Folder | Machine | What it holds |
|---|---|---|
| [`laptop/`](laptop/) | laptop | everything: i3, polybar, rofi, dunst, picom, alacritty, tmux, fish, Neovim and my own scripts |
| `nvim/`, `fish/`, `tmux/` | PC | the same tools, set up for Hyprland |
| `i3/` | PC | an i3 config and wallpaper |

The two sets are separate on purpose. The laptop runs X11 and the PC runs Wayland, so things like the clipboard differ.

## The laptop

Red on near black, with these small scripts in [`laptop/home/.local/bin`](laptop/home/.local/bin):

| Script | What it does |
|---|---|
| `dive` | Pick a project and get a tmux session with Claude, Neovim, a shell and lazygit, one window each. Opens the same session next time. |
| `dropdown` | A Claude, terminal or notes window that drops down and keeps running when hidden. |
| `clip` | Clipboard history, kept in memory only, so it is gone after a reboot. |
| `preview` | Opens a web page or HTML file that reloads as you edit, or takes desktop, tablet and phone screenshots of it. |
| `claude-notify` | A popup when Claude finishes or needs an answer, unless you are already looking at it. |
| `i3-keys` | A searchable list of every shortcut, read from the comments in the i3 config. |
| `osd`, `lock`, `powermenu` | Volume and brightness popups, the lock screen, and the power menu. |

## Install the laptop setup

Written for Arch-based systems. These are the programs the configs call:

- **Desktop:** i3, polybar, rofi, dunst, picom, alacritty, feh, i3lock-color, redshift, xrandr, thunar, firefox
- **Terminal:** fish, starship, tmux, neovim, yazi, lazygit, fzf, fd, zoxide, jq
- **Small tools:** xclip, cliphist, clipnotify, libnotify, pamixer, brightnessctl, playerctl, maim, flameshot, dex
- **Font:** MesloLGS Nerd Font

Then:

```sh
git clone https://github.com/ch40xx/dotfiles.git ~/dotfiles
~/dotfiles/laptop/install.sh
```

The script links each file listed in [`laptop/files.txt`](laptop/files.txt) into your home folder. It is safe to run again, and anything already there is kept as `NAME.before-dotfiles`.

Five things it doesn't do:

1. **Touchpad:** copy `laptop/system/90-touchpad.conf` to `/etc/X11/xorg.conf.d/` (needs sudo).
2. **Wallpaper:** it isn't in the repo. Put your own at `~/.config/i3/wallpaper-fractal.png`.
3. **Screen:** the i3 config sets an `HDMI-1` screen to 1920x1080. Change that line to match yours.
4. **tmux plugins:** `git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm`. If tmux is already running, load it with `tmux source ~/.tmux.conf`. Then press `Ctrl+a` and `I` inside tmux.
5. **Claude popups:** add this to `~/.claude/settings.json`, next to any hooks you already have:

   ```json
   "hooks": {
     "Stop": [{ "hooks": [{ "type": "command", "command": "~/.local/bin/claude-notify" }] }],
     "Notification": [{ "hooks": [{ "type": "command", "command": "~/.local/bin/claude-notify" }] }]
   }
   ```

Neovim installs its own plugins the first time it opens.

To undo it, delete the links and rename the `.before-dotfiles` copies back.

## The PC

Install End-4's dots first. The folders here mirror the home folder, so [GNU Stow](https://www.gnu.org/software/stow/) can link them. Preview first, since Stow stops if a real file is in the way:

```sh
cd ~/dotfiles
stow -n -v nvim fish     # shows what it would link
stow nvim fish
```

For tmux, copy the config and its popup script, get the plugin manager, then press `Ctrl+a` and `I` inside tmux. The copies replace your own `~/.tmux.conf` and `~/.config/tmux/scripts/popup.sh`; `--backup` keeps the old ones with a `~` at the end:

```sh
cp --backup tmux/.tmux.conf ~/
mkdir -p ~/.config/tmux && cp -r --backup tmux/.config/tmux/scripts ~/.config/tmux/
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
tmux source ~/.tmux.conf   # only if tmux is already running
```

## Keys worth knowing

On the laptop. `Mod` is the Windows key, and `Mod+/` shows the full list.

| Keys | What happens |
|---|---|
| `Mod+d` | dive into a project |
| `Mod+c` | Claude drops down |
| `` Mod+` `` | terminal drops down |
| `Mod+n` | notes drop down |
| `Mod+Shift+v` | clipboard history |
| `Ctrl+Space` | launcher and window switcher |
| `Mod+h/j/k/l` | move between windows (add Shift to move the window) |
| `Ctrl+h/j/k/l` | move between Neovim splits and tmux panes |
| `Ctrl+a` | tmux prefix |

## Thanks

[End-4](https://github.com/end-4/dots-hyprland), [LazyVim](https://www.lazyvim.org) and [Catppuccin](https://catppuccin.com).
