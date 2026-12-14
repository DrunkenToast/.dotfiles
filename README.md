# Dotfiles

hi
```
 ██████████             █████       ██████   ███  ████                  
░░███░░░░███           ░░███       ███░░███ ░░░  ░░███                  
 ░███   ░░███  ██████  ███████    ░███ ░░░  ████  ░███   ██████   █████ 
 ░███    ░███ ███░░███░░░███░    ███████   ░░███  ░███  ███░░███ ███░░  
 ░███    ░███░███ ░███  ░███    ░░░███░     ░███  ░███ ░███████ ░░█████ 
 ░███    ███ ░███ ░███  ░███ ███  ░███      ░███  ░███ ░███░░░   ░░░░███
 ██████████  ░░██████   ░░█████   █████     █████ █████░░██████  ██████ 
░░░░░░░░░░    ░░░░░░     ░░░░░   ░░░░░     ░░░░░ ░░░░░  ░░░░░░  ░░░░░░  
```

## Deploy dotfiles

### Clone repo

```
cd ~
git clone https://github.com/DrunkenToast/.dotfiles.git
```

### Stowing

- `stow -nv -R */`
    - If happy with the results, remove `n`
- `stow neovim` to stow only the neovim package

### Shell layout

- `shell/`: shared config in `~/.config/shell/`. The `*.sh` files work in bash and zsh, on macOS and Linux.
  `zsh.zsh` and `bash.bash` load them, then `zsh/*.zsh` or `bash/*.bash`.
- `macos-zsh/`: `.zshrc` and `macos.zsh` (macOS-only settings).
- `linux-bash/`: `.bashrc` and `linux.bash` (Linux-only settings).
- `~/.config/shell/local.sh`: settings for one machine only. Not in git.

### Packages

- macOS: `brew bundle install --file=Brewfile` (or `pkg-install`). `pkg-extra` lists packages that are not in the Brewfile.
- Arch: `sudo pacman -S --needed - < pacman.txt`, then `yay -S --needed - < aur.txt` (or `pkg-install`).

### Stow conflicts

This error might appear if a file from a package already exists:
```
WARNING! stowing bar would cause conflicts:
  * existing target is neither a link nor a directory: foo
```
E.g.: .bashrc from bash already exists in home dir.

A solution* to this is:

```
stow --adopt bar
git restore .
```

\*`--adopt` will **overwrite** the current file in the dotfiles as a package.  
Hence git restore is used to restore the contents.

Another solution is to just remove the conflicting files and then stowing.

