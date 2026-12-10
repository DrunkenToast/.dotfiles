# #!/usr/bin/env zsh
source "${0:h}/layout-manager.zsh"

local PROJECTS=/Users/peter/projects
local COLLECTIONS="/work/haystack\n/work/biontech"

_pp_select() {
    local FOLDERS=$(
        fd -H --max-depth 5 --type d --glob '.git' --exec dirname {} \; "$PROJECTS" | sort -r | sed "s|^$PROJECTS||"
    )

    echo "/\n${FOLDERS}\n${COLLECTIONS}" | fzf "$@" --preview "
        onefetch '${PROJECTS}{}' 2>/dev/null;
        eza -l '${PROJECTS}{}';
        bat --color always '${PROJECTS}{}/README.md' 2>/dev/null
    "
}

pp() {
    local FOLDER=$(_pp_select)
    [ -n "$FOLDER" ] && cd "${PROJECTS}/${FOLDER}"
}

pps() {
    local FOLDERS=$(_pp_select -m)
    [ -n "$FOLDERS" ] || return

    local FOLDER SESSION_NAME PARENT BASE PROJECT_DIR FIRST_SESSION
    while IFS= read -r FOLDER; do
        if [ "$FOLDER" = "/" ]; then
            SESSION_NAME=projects
        else
            BASE=$(basename "$FOLDER")
            PARENT=$(basename "$(dirname "$FOLDER")")
            if [ "$PARENT" = "/" ] || [ -z "$PARENT" ]; then
                SESSION_NAME="$BASE"
            else
                SESSION_NAME="${PARENT}/${BASE}"
            fi
        fi
        # tmux forbids '.' and ':' in session names (it silently rewrites them),
        # which breaks has-session/switch lookups — normalise them ourselves.
        SESSION_NAME="${SESSION_NAME//[.:]/_}"
        PROJECT_DIR="${PROJECTS}${FOLDER}"

        if ! tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
            layout_load "$SESSION_NAME" "$PROJECT_DIR" "$FOLDER" ||
                tmux new-session -ds "$SESSION_NAME" -c "$PROJECT_DIR"
        fi
        : ${FIRST_SESSION:=$SESSION_NAME}
    done <<< "$FOLDERS"

    if [ -z "$TMUX" ]; then
        tmux attach -t "$FIRST_SESSION"
    else
        tmux switch-client -t "$FIRST_SESSION"
    fi
}

ts() {
    if [ -z $1 ]; then
        tmux switch-client -l
    else
        if [ -z "$TMUX" ]; then
            tmux new -As $1
        else
            if ! tmux has-session -t $1 2>/dev/null; then
                TMUX=tmux new-session -ds $1
            fi
            tmux switch-client -t $1
        fi
    fi


    if ! tmux has-session -t $1 2>/dev/null; then
        TMUX= tmux new-session -ds $1
    fi
    tmux switch-client -t $1
}

# tmux session tab complete function
_tmux_complete_session() {
    local IFS=$'\n'
    local cur=${COMP_WORDS[COMP_CWORD]}
    COMPREPLY=( ${COMPREPLY[@]:-} $(compgen -W "$(tmux ls -F "#{session_name}")" -- "${cur}") )
}
complete -F _tmux_complete_session ts

