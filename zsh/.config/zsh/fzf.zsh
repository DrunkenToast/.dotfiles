# #!/usr/bin/env bash

# FZF
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
#source /usr/share/fzf/completion.bash
#
export FZF_CTRL_R_OPTS="
  --preview 'echo -n {2..}'
  --bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort'
  --color header:italic
  --header 'Press CTRL-Y to copy command into clipboard'"

# ctrl+B to pick a branch and insert at cursor
fzf_branch() {
    local branch
    branch=$(git branch --all --sort=-committerdate 2>/dev/null \
        | grep -v HEAD \
        | sed 's/^[ *]*//' \
        | sed 's|remotes/origin/||' \
        | fzf --preview 'git log --oneline --color=always {} | head && echo && git lc --color=always' \
              --bind 'ctrl-y:execute-silent(echo -n {} | pbcopy)')
    [[ -n "$branch" ]] && LBUFFER+="$branch"
    zle redisplay
}
zle -N fzf_branch
bindkey '^B' fzf_branch

# Pick AWS profile
pick-profile() {
    local profile
    profile=$(aws configure list-profiles 2>/dev/null | fzf --header 'Select AWS profile')
    [[ -z "$profile" ]] && return 1

    if [[ -n "$WIDGET" ]]; then
        LBUFFER+="export AWS_PROFILE=$profile"
        zle redisplay
    else
        export AWS_PROFILE="$profile"
        echo "AWS_PROFILE=$profile"
    fi
}

