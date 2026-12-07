# dotfiles

My Arch Linux + Hyprland setup on an ASUS ROG Zephyrus G16.

## Overview

A monochrome desktop: black surfaces, white accents, thin borders and a
translucent terminal, built to match the wallpaper and stay out of the way.
Everything is managed with GNU Stow, so each folder mirrors where its files
live in `$HOME`.

![Desktop with Neovim, btop and fastfetch](assets/screenshot.png)

<!-- To add a desktop / Neovim showcase row, drop the images in assets/ and uncomment:
| Desktop | Neovim |
| --- | --- |
| ![Empty desktop with Waybar](assets/desktop.png) | ![Neovim dashboard](assets/nvim.png) |
-->

What's here:

- `hypr/` - Hyprland session (Lua config), keybinds, monitor scaling, animations, hyprpaper and the wallpaper.
- `waybar/` - top bar: workspaces, brightness, clock, tray, Bluetooth, network, volume and battery.
- `kitty/` - terminal font, padding, opacity and a grayscale color palette.
- `nvim/` - LazyVim-based Neovim config with a custom dashboard.
- `rofi/` - app launcher config and the `minimal-dark` theme.
- `satty/` - screenshot annotation.
- `bash/` - shell config.
- `pkglist*.txt` - package lists for reinstalling (see [Setup](#setup)).

## Desktop Notes

Hyprland uses the dwindle layout with small inner gaps and no outer gaps, a
2px white border on the focused window only, slight rounding, blur and
shadows. Windows pop in, and workspaces fade between each other. The
display runs at 1.33x scaling, with matching hints for XWayland and Qt apps.

`SUPER` is the main modifier and `ALT` the second, with vim-style movement:

| Keys | Action |
| --- | --- |
| `SUPER + T` | Terminal (kitty) |
| `SUPER + Space` | App launcher (rofi) |
| `ALT + Space` | Command runner (rofi) |
| `SUPER + F` / `B` / `M` | File manager (nemo) / browser (Firefox) / Spotify |
| `SUPER + H/J/K/L` | Move focus |
| `ALT + H/J/K/L` | Move window |
| `SUPER + 1-0` / `SUPER + SHIFT + 1-0` | Switch to / send window to a workspace |
| `SUPER + S` | Toggle scratchpad workspace |
| `ALT + T` / `ALT + F` | Toggle floating / maximize |
| `SUPER + Q` / `ALT + Q` | Close window / exit Hyprland |
| `CTRL + SHIFT + S` | Region screenshot, annotated in Satty |
| `SUPER + F12` | Full-screen screenshot |

Waybar is a plain black bar in JetBrainsMono Nerd Font: workspaces 1-5 are
always shown (empty ones dimmed) with brightness on the left, the clock in the
center, and system state on the right.

Kitty uses JetBrainsMono Nerd Font at 11pt, generous padding, 85% background
opacity and a custom grayscale palette instead of colored ANSI output.

Wallpaper: Aphex Twin logo.

## Neovim

Built on [LazyVim](https://www.lazyvim.org/), keeping its defaults and adding
small changes on top rather than starting from scratch.

<!-- ![Neovim dashboard](assets/nvim.png) -->

- **Dashboard:** alpha-nvim with a custom braille-art header, loaded from
  `lua/rc/files/dashboard_custom_header.txt`, so you can swap the art without
  touching code.
- **Theme:** tokyonight with transparent backgrounds, so kitty's opacity shows
  through.
- **Languages:** C/C++ (clangd), CMake, Java, JSON, Markdown and TOML, via
  LazyVim extras.
- **Editing:** DAP debugging, harpoon2, dial, mini-surround, a tuned
  mini.pairs, mini-hipatterns and smear-cursor.
- **Options:** 4-space indentation.

Extras are listed in `lazyvim.json` and can be toggled with `:LazyExtras`.

## Setup

This repo lives at `~/dotfiles` and is linked into place with
[GNU Stow](https://www.gnu.org/software/stow/). It is my personal setup, not
a universal installer: some values are specific to my laptop.

**1. Install packages**

```bash
sudo pacman -S --needed - < pkglist.txt   # desktop, tools and fonts
yay -S --needed - < pkglist-aur.txt       # AUR: cursor theme, Spotify
```

`pkglist-hardware.txt` has drivers for an **ASUS ROG Zephyrus G16 (Intel CPU +
NVIDIA RTX 4070)**: Intel microcode, NVIDIA drivers and the ASUS tools
(`asusctl`, `supergfxctl`). Install it only on matching hardware:

```bash
yay -S --needed - < pkglist-hardware.txt
```

**2. Link the configs**

```bash
git clone https://github.com/charlesviestenz/dotfiles ~/dotfiles
cd ~/dotfiles
stow bash hypr kitty nvim rofi satty waybar
```

**3. Review machine-specific values**

- `hypr/.config/hypr/hyprland.lua` - monitor name (`eDP-1`) and scale, keyboard
  layout, the backlight device (`intel_backlight`) and the apps bound to keys.
- `hypr/.config/hypr/hyprpaper.conf` - monitor name for the wallpaper.
- `waybar/.config/waybar/config.jsonc` - battery and adapter names (`BAT1`, `ACAD`).
- `kitty/.config/kitty/kitty.conf` - font family and size.
