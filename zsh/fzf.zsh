# fzf theme (catppuccin-mocha)
export FZF_DEFAULT_OPTS=" \
--color=fg:#cdd6f4,fg+:#f5e0dc,bg+:#45475a,bg:-1,spinner:#f5e0dc,hl:#f38ba8 \
--color=header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,prompt:#cba6f7,hl+:#f38ba8 \
--color=gutter:#bac2de,selected-bg:#45475a \
--pointer='➡︎' \
--info=default"

# fzf-tab appearance and navigation
zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:*' switch-group ',' '.'
zstyle -d ':fzf-tab:*' group-colors ''

# Completion formatting used by fzf-tab
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*' menu no

# Preview policy: disabled by default, enabled only for cd arguments.
zstyle ':fzf-tab:*' fzf-preview ''
zstyle ':fzf-tab:complete:-command-:*' fzf-preview ''
zstyle ':fzf-tab:complete:cd:*' fzf-preview '[[ -n "$realpath" && -d "$realpath" ]] && CLICOLOR_FORCE=1 ls -1G "$realpath" || print -r -- "$realpath"'

# Keep fzf native Ctrl-R/Ctrl-T/Alt-C widgets, but let fzf-tab own Tab.
source <(fzf --zsh)
bindkey '^I' fzf-tab-complete
bindkey '^X^F' fzf-completion
