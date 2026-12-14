[ -f /usr/share/bash-completion/bash_completion ] && . /usr/share/bash-completion/bash_completion

_ts() {
    local IFS=$'\n'
    COMPREPLY=($(compgen -W "$(tmux ls -F '#{session_name}' 2>/dev/null)" -- "${COMP_WORDS[COMP_CWORD]}"))
}
complete -F _ts ts
