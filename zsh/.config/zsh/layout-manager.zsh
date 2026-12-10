local LAYOUT_DIR="$HOME/.config/tmux-layouts"

layout_resolve() {
    local project="${LAYOUT_DIR}/projects$1/layout.yaml"
    if [ -f "$project" ]; then
        echo "$project"
    elif [ -f "${LAYOUT_DIR}/default.yaml" ]; then
        echo "${LAYOUT_DIR}/default.yaml"
    fi
}

layout_file() {
    echo "${LAYOUT_DIR}/projects$1/layout.yaml"
}

layout_load() {
    local session="$1" dir="$2" layout
    layout=$(layout_resolve "$3")
    [ -n "$layout" ] || return 1

    SESSION_NAME="$session" PROJECT_DIR="$dir" \
        tmuxp load -d -s "$session" "$layout"
}

layout_cwd_rel() {
    if [ -z "$PROJECTS" ] || [[ "$PWD/" != "$PROJECTS"/* ]]; then
        echo "layout: not inside $PROJECTS" >&2
        return 1
    fi
    echo "${PWD#$PROJECTS}"
}

layout-edit() {
    local rel target seeded=0
    rel=$(layout_cwd_rel) || return 1
    target=$(layout_file "$rel")

    if [ ! -f "$target" ]; then
        mkdir -p "${target:h}"
        cp "${LAYOUT_DIR}/default.yaml" "$target" 2>/dev/null || : > "$target"
        seeded=1
    fi

    ${EDITOR:-vi} "$target"

    if [ "$seeded" = 1 ] && cmp -s "$target" "${LAYOUT_DIR}/default.yaml"; then
        rm -f "$target"
        rmdir -p "${target:h}" 2>/dev/null
    fi
}

layout-freeze() {
    local rel target session
    rel=$(layout_cwd_rel) || return 1
    target=$(layout_file "$rel")
    session="${1:-$(tmux display-message -p '#S')}"

    mkdir -p "${target:h}"
    tmuxp freeze "$session" -o "$target" --force --yes || return 1
    ${EDITOR:-vi} "$target"
}
