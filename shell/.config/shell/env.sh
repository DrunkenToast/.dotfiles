if [ -n "$ZSH_VERSION" ]; then
    CURRENT_SHELL=zsh
else
    CURRENT_SHELL=bash
fi

path_prepend() {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="$1:$PATH" ;;
    esac
}

path_append() {
    case ":$PATH:" in
        *":$1:"*) ;;
        *) PATH="$PATH:$1" ;;
    esac
}

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
path_prepend "$HOME/.local/bin"
export PATH

DOTFILES=$(cd "$(dirname "$(realpath "$HOME/.config/shell/env.sh")")/../../.." && pwd)
export DOTFILES

export EDITOR='nvim'
export VISUAL='nvim'
export PROJECTS="$HOME/projects"
export DIRENV_LOG_FORMAT=

export FZF_CTRL_R_OPTS="
  --preview 'echo {2..}'
  --bind 'ctrl-y:execute-silent(printf %s {2..} | clip)+abort'
  --color header:italic
  --header 'Press CTRL-Y to copy command into clipboard'"
