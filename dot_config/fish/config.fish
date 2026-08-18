# ===============================
# INTERACTIVE ONLY
# ===============================
if not status --is-interactive
    return
end

# ===============================
# ENV + PATH (Modern Way)
# ===============================
set -gx EDITOR nvim
set -gx LANG en_US.UTF-8
set -gx BUN_INSTALL "$HOME/.bun"
set -gx PNPM_HOME "$HOME/.local/share/pnpm"

fish_add_path $HOME/bin $HOME/.local/bin $BUN_INSTALL/bin $PNPM_HOME

# ===============================
# PROMPT MINIMAL + GIT INDICATOR
# ===============================
set -g __fish_git_prompt_show_informative_status 1
set -g __fish_git_prompt_showdirtystate 1
set -g __fish_git_prompt_showuntrackedfiles 1
set -g __fish_git_prompt_showupstream informative
set -g __fish_git_prompt_char_stateseparator ' '
set -g __fish_git_prompt_color_branch yellow
set -g __fish_git_prompt_color_cleanstate green
set -g __fish_git_prompt_color_invalidstate red

function fish_prompt
    set -l last_status $status

    set_color cyan
    echo -n (prompt_pwd)

    set_color normal
    fish_vcs_prompt

    set_color normal
    echo -n ' > '
end

# ===============================
# FZF INIT (Optimized)
# ===============================
if type -q fzf
    set -l fzf_binding "/usr/share/fzf/key-bindings.fish"
    if test -f $fzf_binding
        source $fzf_binding
    end
end

# ===============================
# ALIAS (Shorted & Clean)
# ===============================
alias e="nvim"
alias q="exit"
alias c="clear"
alias ls="ls --color=auto"
alias l="ls -lh"
alias la="ls -lha"
alias ..="cd .."
alias ...="cd ../.."
alias h="cd ~"
alias cls="clear; ls"

# Git Alias (The Essentials)
alias gs="git status"
alias ga="git add ."
alias gc="git commit -m"
alias gp="git push"

alias reload="exec fish"
alias conf="nvim ~/.config/fish/config.fish"

set -g fish_greeting ""
