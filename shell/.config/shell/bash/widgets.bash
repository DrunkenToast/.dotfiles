bind '"\e[1;3C": forward-word'
bind '"\e[1;3D": backward-word'

fzf_branch() {
    local branch
    branch=$(_pick_branch)
    READLINE_LINE="${READLINE_LINE:0:$READLINE_POINT}${branch}${READLINE_LINE:$READLINE_POINT}"
    READLINE_POINT=$((READLINE_POINT + ${#branch}))
}
bind -x '"\C-b": fzf_branch'
