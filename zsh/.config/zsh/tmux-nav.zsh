tws() {
    local session=$(tmux display-message -p '#S')
    local current_idx=$(tmux display-message -p '#{window_index}')
    local -a raw orig_indices
    raw=("${(@f)$(tmux list-windows -F $'#{window_index}\t#{pane_current_command}\t#{window_panes}\t#{pane_current_path}')}")

    local tmpfile=$(mktemp)
    {
        echo "# $session — reorder lines, save to apply"
        for line in $raw; do
            local idx="${line%%$'\t'*}" rest="${line#*$'\t'}"
            local cmd="${rest%%$'\t'*}" rest="${rest#*$'\t'}"
            local panes="${rest%%$'\t'*}" cwd="${${rest#*$'\t'}/#$HOME/~}"
            orig_indices+=("$idx")
            printf '%s  %-14s  [%dp]  %s\n' "$idx" "$cmd" "$panes" "$cwd"
        done
    } > "$tmpfile"

    "${EDITOR:-nvim}" "$tmpfile"

    local -a new_indices
    new_indices=("${(@f)$(awk '!/^#/ && NF {print $1}' "$tmpfile")}")
    rm "$tmpfile"

    [[ ${#new_indices[@]} -ne ${#orig_indices[@]} ]] && { echo "tws: window count changed, aborting" >&2; return 1 }

    local -A cur at
    for idx in $orig_indices; do cur[$idx]=$idx; at[$idx]=$idx; done

    for i in {1..${#new_indices[@]}}; do
        local want="${new_indices[$i]}" slot="${orig_indices[$i]}"
        local from="${cur[$want]}"
        [[ "$from" == "$slot" ]] && continue
        local displaced="${at[$slot]}"
        tmux swap-window -s "$from" -t "$slot"
        cur[$want]=$slot; cur[$displaced]=$from
        at[$slot]=$want; at[$from]=$displaced
    done

    tmux select-window -t "${cur[$current_idx]}"
}
