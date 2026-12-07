# dotfiles

My Arch Linux + Hyprland setup.

![desktop](assets/screenshot.png)

| Component | Program |
| --- | --- |
| WM | Hyprland |
| Bar | Waybar |
| Terminal | Kitty |
| Editor | Neovim (LazyVim) |
| Launcher | Rofi |
| Screenshots | Satty |
| Wallpaper | Aphex Twin logo |

## Install

### 1. Packages

```bash
sudo pacman -S --needed - < pkglist.txt   # desktop, tools and fonts
yay -S --needed - < pkglist-aur.txt       # AUR: cursor theme, Spotify
```

`pkglist-hardware.txt` holds drivers for my laptop, an **ASUS ROG Zephyrus G16
(Intel CPU + NVIDIA RTX 4070)**: Intel microcode, NVIDIA drivers and the ASUS
tools (`asusctl`, `supergfxctl`). Install it only on matching hardware:

```bash
yay -S --needed - < pkglist-hardware.txt
```

### 2. Configs

Requires `git` and `stow`.

```bash
git clone https://github.com/charlesviestenz/dotfiles ~/dotfiles
cd ~/dotfiles
stow bash hypr kitty nvim rofi satty waybar
```
