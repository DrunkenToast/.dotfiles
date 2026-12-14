LAYOUT_DIR="$HOME/.config/tmux-layouts"

layout_resolve() {
    local project="${LAYOUT_DIR}/projects$1/layout.yaml"
    if [ -f "$project" ]; then
        printf '%s\n' "$project"
    elif [ -f "${LAYOUT_DIR}/default.yaml" ]; then
        printf '%s\n' "${LAYOUT_DIR}/default.yaml"
    fi
}

layout_file() {
    printf '%s\n' "${LAYOUT_DIR}/projects$1/layout.yaml"
}

layout_load() {
    local session="$1" dir="$2" layout
    layout=$(layout_resolve "$3")
    [ -n "$layout" ] || return 1

    SESSION_NAME="$session" PROJECT_DIR="$dir" \
        tmuxp load -d -s "$session" "$layout"
}

layout_cwd_rel() {
    case "$PWD/" in
        "$PROJECTS"/*) printf '%s\n' "${PWD#"$PROJECTS"}" ;;
        *) printf 'layout: not inside %s\n' "$PROJECTS" >&2; return 1 ;;
    esac
}

layout-edit() {
    local rel target dir seeded=0
    rel=$(layout_cwd_rel) || return 1
    target=$(layout_file "$rel")
    dir=$(dirname "$target")

    if [ ! -f "$target" ]; then
        mkdir -p "$dir"
        cp "${LAYOUT_DIR}/default.yaml" "$target" 2>/dev/null || : > "$target"
        seeded=1
    fi

    "${EDITOR:-vi}" "$target"

    if [ "$seeded" = 1 ] && cmp -s "$target" "${LAYOUT_DIR}/default.yaml"; then
        rm -f "$target"
        rmdir -p "$dir" 2>/dev/null
    fi
    return 0
}

layout-freeze() {
    local rel target session
    rel=$(layout_cwd_rel) || return 1
    target=$(layout_file "$rel")
    session="${1:-$(tmux display-message -p '#S')}"

    mkdir -p "$(dirname "$target")"
    tmuxp freeze "$session" -o "$target" --force --yes || return 1
    "${EDITOR:-vi}" "$target"
}

_pp_select() {
    local folders
    folders=$(
        fd -H --max-depth 5 --type d --glob '.git' --exec dirname {} \; "$PROJECTS" |
            sort -r | sed "s|^$PROJECTS||"
    )

    printf '/\n%s\n%s\n' "$folders" "${PP_COLLECTIONS:-}" | sed '/^$/d' | fzf "$@" --preview "
        onefetch '${PROJECTS}{}' 2>/dev/null;
        eza -l '${PROJECTS}{}';
        bat --color always '${PROJECTS}{}/README.md' 2>/dev/null
    "
}

pp() {
    local folder
    folder=$(_pp_select)
    [ -n "$folder" ] && cd "${PROJECTS}/${folder}"
}

pps() {
    local folders folder session_name parent base project_dir first_session=
    folders=$(_pp_select -m)
    [ -n "$folders" ] || return

    while IFS= read -r folder; do
        if [ "$folder" = "/" ]; then
            session_name=projects
        else
            base=$(basename "$folder")
            parent=$(basename "$(dirname "$folder")")
            if [ "$parent" = "/" ] || [ -z "$parent" ]; then
                session_name="$base"
            else
                session_name="${parent}/${base}"
            fi
        fi
        session_name=$(printf '%s' "$session_name" | tr '.:' '__')
        project_dir="${PROJECTS}${folder}"

        if ! tmux has-session -t "=$session_name" 2>/dev/null; then
            layout_load "$session_name" "$project_dir" "$folder" ||
                tmux new-session -ds "$session_name" -c "$project_dir"
        fi
        [ -n "$first_session" ] || first_session="$session_name"
    done <<EOF
$folders
EOF

    if [ -z "$TMUX" ]; then
        tmux attach -t "=$first_session"
    else
        tmux switch-client -t "=$first_session"
    fi
}

ts() {
    if [ -z "$1" ]; then
        tmux switch-client -l
        return
    fi

    if ! tmux has-session -t "=$1" 2>/dev/null; then
        TMUX='' tmux new-session -ds "$1"
    fi

    if [ -z "$TMUX" ]; then
        tmux attach -t "=$1"
    else
        tmux switch-client -t "=$1"
    fi
}
