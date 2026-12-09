autoload -U colors && colors
autoload -Uz vcs_info
precmd() { vcs_info }

zstyle ':vcs_info:git:*' formats ' on %F{#A5D6FF}%b%f'

setopt PROMPT_SUBST

PROMPT='%F{#F0883E}%n%f at %F{#D2A8FF}%m%f in %F{#79C0FF}%~%f${vcs_info_msg_0_}
%(?.%F{#F0883E}>%f.%F{#FF7B72}>%f) '

if [[ "$(uname -s)" == "Darwin" ]]; then
    alias ls='ls -G'
else
    alias ls='ls --color=auto'
fi
alias ll='ls -la'

export GPG_TTY=$(tty)
if command -v brew >/dev/null 2>&1; then
    export CPATH="$(brew --prefix)/include${CPATH:+:$CPATH}"
    export LIBRARY_PATH="$(brew --prefix)/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
fi

bindkey -v

function zle-line-init { zle vi-cmd-mode }

zle -N zle-line-init

bindkey '^?' backward-delete-char
export KEYTIMEOUT=1

if command -v neofetch >/dev/null 2>&1; then
    neofetch
fi

if [[ -d "$HOME/.docker/completions" ]]; then
    fpath=("$HOME/.docker/completions" $fpath)
fi
autoload -Uz compinit
(( ${+_comps[docker]} )) || compinit

export PATH="$PATH:$HOME/dotfiles/.bin"
