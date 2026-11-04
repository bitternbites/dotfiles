if test "$TERM" = linux
    set -gx LANG C
end

fish_add_path "$HOME/.config/fish/scripts"

alias gdb           "gdb -nh -x $XDG_CONFIG_HOME/gdb/init"
alias gdb-multiarch "gdb-multiarch -nh -x $XDG_CONFIG_HOME/gdb/init"
alias tmux          "tmux -2 -f $XDG_CONFIG_HOME/tmux/tmux.conf"
alias xsel          "xsel -l $XDG_CACHE_HOME/xsel/xsel.log"

abbr -a tmux "tmux new-session -A -s 0"
abbr -a grep "rg"
abbr -a rm "trash"
abbr -a size "ls -QA --color=no | xargs du -shc | sort -h"
abbr -a usb0 "sudo picocom /dev/ttyUSB0 -b 115200"
abbr -a usb1 "sudo picocom /dev/ttyUSB1 -b 115200"
abbr -a vim "nvim"
abbr -a weather "curl http://v2.wttr.in/"
abbr -a yank "xsel --clipboard"

set -gx VOLTA_HOME "$HOME/.volta"
set -gx PATH "$VOLTA_HOME/bin" $PATH
