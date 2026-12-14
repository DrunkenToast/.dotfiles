bindkey "^[[1;3C" forward-word
bindkey "^[[1;3D" backward-word

fzf_branch() {
    LBUFFER+="$(_pick_branch)"
    zle reset-prompt
}
zle -N fzf_branch
bindkey '^B' fzf_branch
