fkill() {
    local pid
    pid=$(ps -ef | sed 1d | fzf -m | awk '{print $2}')
    [ -n "$pid" ] && printf '%s\n' "$pid" | xargs kill "-${1:-9}"
}

search-kill() {
    local pid
    pid=$(lsof -i -P | grep -E 'TCP.*LISTEN|UDP' | awk '{print $2 " " $1 " " $8 " " $9 " " $NF}' | sort -n | fzf -m | awk '{print $1}')
    [ -n "$pid" ] || return
    printf 'Killing %s\n' "$pid"
    printf '%s\n' "$pid" | xargs kill "-${1:-9}"
}

npmr() {
    local script cmd
    script=$(jq -r '.scripts | to_entries[] | "\(.key)\t\(.value)"' package.json 2>/dev/null |
        fzf --with-nth=1 --delimiter='\t' --preview='echo {2}' | cut -f1)
    [ -n "$script" ] || return
    if [ "$CURRENT_SHELL" = zsh ]; then
        print -z "npm run $script"
    else
        read -r -e -i "npm run $script" -p '$ ' cmd && history -s "$cmd" && eval "$cmd"
    fi
}

pick-profile() {
    local profile
    profile=$(aws configure list-profiles 2>/dev/null | fzf --header 'Select AWS profile')
    [ -n "$profile" ] || return 1
    export AWS_PROFILE="$profile"
    printf 'AWS_PROFILE=%s\n' "$profile"
}

_pick_branch() {
    git branch --all --sort=-committerdate 2>/dev/null |
        grep -v HEAD |
        sed -e 's/^[ *]*//' -e 's|remotes/origin/||' |
        fzf --preview 'git log --oneline --color=always {} | head && echo && git lc --color=always' \
            --bind 'ctrl-y:execute-silent(printf %s {} | clip)'
}
