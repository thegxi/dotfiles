# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi


### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit
### End of Zinit's installer chunk
#
# Add in zsh plugins
# Load powerlevel10k theme
zinit ice depth "1" # git clone depth
zinit light romkatv/powerlevel10k

# 禁用 zsh-vi-mode 的光标样式更新
# zinit light jeffreytse/zsh-vi-mode
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions

# Add in snippets
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::command-not-found

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# bindkey -v # Enable Vi key bindings
bindkey '^P' up-line-or-search # Use Ctrl+P for command history search 
bindkey '^N' down-line-or-search # Use Ctrl+N for command history search

###############################################################################
# ZSH Basic Options
###############################################################################

setopt autocd                              # change directory just by typing its name
setopt correct                             # auto correct mistakes
setopt interactivecomments                 # allow comments in interactive mode
setopt magicequalsubst                     # enable filename expansion for arguments of the form 'anything=expron'
setopt nonomatch                           # hide error message if there is no match for the pattern
setopt notify                              # report the status of background jobs immediately
setopt numericglobsort                     # sort filenames numerically when it makes sense
setopt promptsubst                         # enable command substitution in prompt

###############################################################################
# Environment Variables
###############################################################################

export EDITOR=nvim visudo                  # Set nvim as the default editor for sudo visudo 
export VISUAL=nvim visudo                  # Set nvim as the default visual editor
export SUDO_EDITOR=nvim                    # Sudo-specific editor
export FCEDIT=nvim                         # Fix file change editor
export TERMINAL=kitty                      # Set the default terminal emulator
export BROWSER=                            # Set the default web browser

###############################################################################
# vfox Environment
###############################################################################

# Initialize vfox first
eval "$(vfox activate zsh)"

# Use the currently active Java
if command -v java >/dev/null 2>&1; then
    export JAVA_HOME="${$(command -v java):h:h}"
fi

###############################################################################
# History Configuration
###############################################################################

HISTSIZE=10000                            # Max number of history entries
HISTFILE=~/.zsh_history                   # Location of the history file
SAVEHIST=$HISTSIZE                        # Number of comands to save
HISTDUP=erase                             # Avoid duplicate entries
setopt appendhistory                      # Append history instead of overwritting
setopt sharehistory                       # Share history across terminals
setopt hist_ignore_space                  # Ignore commands starting with a space
setopt hist_ignore_all_dups               # Ignore duplicate entries across sessions 
setopt hist_save_no_dups                   # Avoid saving duplicates in history
setopt hist_ignore_dups                   # Ignore duplicate commands
setopt hist_find_no_dups                  # Prevent duplicates in history searches
export PATH="$HOME/.local/bin:$PATH"

###############################################################################
# dotfiles (bare git repo)
###############################################################################

alias dotfiles='git --git-dir="$HOME/.dotfiles" --work-tree="$HOME"'
