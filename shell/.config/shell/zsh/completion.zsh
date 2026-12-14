autoload -Uz compinit
compinit

_ts() {
    compadd -- ${(f)"$(tmux ls -F '#{session_name}' 2>/dev/null)"}
}
compdef _ts ts
