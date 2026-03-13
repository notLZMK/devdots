# source global shell alias & variables files
[ -f "$XDG_CONFIG_HOME/shell/alias" ] && source "$XDG_CONFIG_HOME/shell/alias"
[ -f "$XDG_CONFIG_HOME/shell/funcs" ] && source "$XDG_CONFIG_HOME/shell/funcs"

# history opts
HISTSIZE=1000000
SAVEHIST=1000000
HISTFILE="$XDG_CACHE_HOME/zsh_history"

setopt share_history append_history inc_append_history
setopt hist_ignore_all_dups hist_save_no_dups hist_reduce_blanks
setopt hist_ignore_space hist_verify extended_history hist_expire_dups_first

# opts
setopt auto_menu menu_complete
setopt autocd cd_silent auto_param_slash
setopt no_case_glob no_case_match
setopt globdots extended_glob
setopt interactive_comments no_beep
setopt prompt_subst
unsetopt prompt_sp
stty stop undef

# completions
zmodload zsh/complist
autoload -Uz compinit add-zsh-hook
autoload -U colors && colors

## autosuggestions and syntax_highlighting
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_USE_ASYNC=1
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20

ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets)
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=green,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=cyan,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=blue,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=magenta,bold'
ZSH_HIGHLIGHT_STYLES[path]='fg=white,underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=yellow'

## regenerate completion cache
if [[ -n ${ZDOTDIR}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

zstyle ':completion:*' menu select
zstyle ':completion:*' special-dirs true
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS} ma=0\;33
zstyle ':completion:*' squeeze-slashes false
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' rehash true
zstyle ':completion:*:rm:*' ignore-line yes
zstyle ':completion:*:mv:*' ignore-line yes
# zstyle ':completion:*' file-list true # more detailed list

# binds
bindkey -e
bindkey "^[[1;5C" forward-word         
bindkey "^[[1;5D" backward-word         
bindkey "^[[3~"   delete-char           

bindkey "^[[3^"   kill-word             
bindkey "^K"      kill-whole-line
bindkey "^[[Z"    reverse-menu-complete

# set up prompt
autoload -Uz vcs_info
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats ' %K{#3c3836}%F{#d5c4a1} %b %f%k'

_prompt_venv() { [[ -n $VIRTUAL_ENV ]] && echo " $(basename $VIRTUAL_ENV) " }

precmd() { vcs_info }

NEWLINE=$'\n'
PROMPT='${NEWLINE}%K{#32302f}%F{#d5c4a1}$(_prompt_venv)%K{#504945}%F{#d5c4a1} %~ ${vcs_info_msg_0_}%f%k ❯ '

# plugins & tools

function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
    rm -f -- "$tmp"
}

if command -v labctl >/dev/null 2>&1; then
  source <(labctl completion zsh) 2>/dev/null
fi

source <(fzf --zsh)
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
eval "$(zoxide init zsh)"
