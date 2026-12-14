typeset -U path

ulimit -n 10240

export TERMINFO_DIRS="$TERMINFO_DIRS:$HOME/.local/share/terminfo"

export ANDROID_HOME="$HOME/Library/Android/sdk"
export NDK_HOME="$ANDROID_HOME/ndk/27.0.12077973"
export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"

path+=(
    "$ANDROID_HOME/tools"
    "$ANDROID_HOME/tools/bin"
    "$ANDROID_HOME/platform-tools"
    "$HOME/.pub-cache/bin"
    "$HOME/.dotnet/tools"
    "$HOME/fvm/default/bin"
)

alias reset-audio='sudo pkill coreaudiod'

add() {
    local pkgs
    pkgs=$(brew formulae | fzf --multi --preview 'HOMEBREW_NO_AUTO_UPDATE=1 brew info {1}')
    [[ -n "$pkgs" ]] && brew install ${(f)pkgs}
}

pkg-install() {
    brew bundle install --file="$DOTFILES/Brewfile"
}

pkg-extra() {
    brew bundle cleanup --file="$DOTFILES/Brewfile"
}
