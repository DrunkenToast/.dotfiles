for f in env aliases functions sessions; do
    . ~/.config/shell/$f.sh
done

for rc in ~/.config/shell/bash/*.bash; do
    . "$rc"
done

[ -f ~/.config/shell/local.sh ] && . ~/.config/shell/local.sh

. ~/.config/shell/init.sh
