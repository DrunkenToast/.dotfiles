add() {
    yay -Slq | fzf --multi --preview 'yay -Si {1}' | xargs -ro yay -S
}

pkg-install() {
    sudo pacman -S --needed - < "$DOTFILES/pacman.txt"
    yay -S --needed - < "$DOTFILES/aur.txt"
}

pkg-extra() {
    comm -23 <(pacman -Qqe | sort) <(sort "$DOTFILES/pacman.txt" "$DOTFILES/aur.txt")
}
