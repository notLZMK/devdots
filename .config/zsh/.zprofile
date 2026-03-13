# Ensure `export ZDOTDIR="$HOME/.config/zsh"` is in /etc/zsh/zshenv

typeset -U path

# XDG base dir specification
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_STATE_HOME="$HOME/.local/state"

# Zsh Config Location
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

# default programs
export EDITOR="nvim"
export TERM="foot"
export TERMINAL="foot"
export MUSPLAYER="rmpc"
export BROWSER="zen"
export BROWSER2="vivaldi"

# history files
export LESSHISTFILE="$XDG_CACHE_HOME/less_history"
export PYTHON_HISTORY="$XDG_DATA_HOME/python/history"

# Keep Home Clean
export GTK2_RC_FILES="$XDG_CONFIG_HOME/gtk-2.0/gtkrc-2.0"
export WGETRC="$XDG_CONFIG_HOME/wget/wgetrc"
# export PYTHONSTARTUP="$XDG_CONFIG_HOME/python/pythonrc"
export GNUPGHOME="$XDG_DATA_HOME/gnupg"
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export GOPATH="$XDG_DATA_HOME/go"
export GOBIN="$GOPATH/bin"
export GOMODCACHE="$XDG_CACHE_HOME/go/mod"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
export GRADLE_USER_HOME="$XDG_DATA_HOME/gradle"
export NUGET_PACKAGES="$XDG_CACHE_HOME/NuGetPackages"
export FFMPEG_DATADIR="$XDG_CONFIG_HOME/ffmpeg"

# Fix blank screens in java apps
export _JAVA_OPTIONS=-Djava.util.prefs.userRoot="$XDG_CONFIG_HOME/java"
export _JAVA_AWT_WM_NONREPARENTING=1

# Qemu
export LIBVIRT_DEFAULT_URI="qemu:///system"

# FZF
export FZF_DEFAULT_OPTS='
    --height 40%
    --tmux bottom,40%
    --border=top
    --color=fg:#d0d0d0,bg:#121212,hl:#5f87af
    --color=fg+:#d0d0d0,bg+:#262626,hl+:#5fd7ff
    --color=info:#afaf87,prompt:#d7005f,pointer:#af5fff
    --color=marker:#87ff00,spinner:#af5fff,header:#87afaf
'
export FZF_CTRL_R_OPTS="
    --bind 'ctrl-y:execute-silent(echo -n {2..} | $CLIPBOARD_COPY)+abort'
    --color header:italic
    --header 'Press CTRL-Y to copy command'
"

if command -v fd >/dev/null 2>&1; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
fi

if command -v bat >/dev/null 2>&1; then
    export FZF_CTRL_T_OPTS="
        --preview 'bat --style=numbers --color=always --line-range :500 {} 2>/dev/null || cat {}'
        --preview-window right:60%:wrap
        --bind 'ctrl-/:toggle-preview'"
else
    export FZF_CTRL_T_OPTS="
        --preview 'cat {} 2>/dev/null'
        --preview-window right:60%:wrap
        --bind 'ctrl-/:toggle-preview'"
fi

# colored less + termcap vars
export MANPAGER="less -R --use-color -Dd+r -Du+b" # colored man pages
export LESS="R --use-color -Dd+r -Du+b"
export LESS_TERMCAP_mb="$(printf '%b' '[1;31m')"
export LESS_TERMCAP_md="$(printf '%b' '[1;36m')"
export LESS_TERMCAP_me="$(printf '%b' '[0m')"
export LESS_TERMCAP_so="$(printf '%b' '[01;44;33m')"
export LESS_TERMCAP_se="$(printf '%b' '[0m')"
export LESS_TERMCAP_us="$(printf '%b' '[1;32m')"
export LESS_TERMCAP_ue="$(printf '%b' '[0m')"

# Miscs
export SCRIPT_DIR="$XDG_CONFIG_HOME/shell/scripts"
export PATH="$PATH:$GOBIN:$CARGO_HOME/bin:$HOME/.local/bin:$SCRIPT_DIR"
