```lua
--~/dotfiles

local system = {
os = "CachyOS (Arch Linux)",
wayland_compositor = "niri",
}

local tools = {
shell = "fish",
terminal = "kitty",
multiplexer = "tmux",
editors = { "neovim", "zed", },
file_manager ={ "yazi", "dolphin" },
web_browser = "zen"
}

local ui = {
shell = "quickshell (noctalia)",
font ={ "satoshi" , "Meslo Nerd Font" }
}
```

## Previews

|                               |                               |
| ----------------------------- | ----------------------------- |
| ![Preview 1](./preview_1.png) | ![Preview 2](./preview_2.png) |

## Install

```fish
git clone https://codeberg.org/ridwan/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

Anything already there gets renamed to `*.bak.<timestamp>`.

## Link

```fish
mv ~/.config/myapp ~/dotfiles/
ln -s ~/dotfiles/myapp ~/.config/myapp
```

Add it to `install.sh` too:

```bash
link myapp "$HOME"/.config/myapp
```

## Unlink

```fish
rm ~/.config/myapp
```

Don't want it in the repo anymore? Move it back and delete its line in `install.sh`:

```fish
mv ~/dotfiles/myapp ~/.config/
```
