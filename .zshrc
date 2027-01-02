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
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

###############################################################################
# 文件列表与补全配色（与 Kitty 的 Gruvbox 调色板协调）
###############################################################################

# 普通文件浅色；目录蓝色加粗；可执行文件绿色；链接青色；失效链接红色。
# 数字为 ANSI 样式：01 加粗，9x 使用终端主题中的亮色。
export LS_COLORS='rs=0:fi=00;37:di=01;94:ln=96:ex=92:or=01;91:mi=01;91:pi=93:so=95:bd=01;93:cd=01;93:su=01;91:sg=01;93:tw=01;94:ow=01;94:st=01;94'
# 常见压缩包黄色，图片紫色，音视频青色。
LS_COLORS+=':*.tar=93:*.gz=93:*.bz2=93:*.xz=93:*.zst=93:*.zip=93:*.7z=93:*.rar=93'
LS_COLORS+=':*.png=95:*.jpg=95:*.jpeg=95:*.gif=95:*.webp=95:*.svg=95:*.mp3=96:*.flac=96:*.mp4=96:*.mkv=96:*.webm=96'

# 仅在终端输出时着色；目录优先排列，管道和重定向不附带颜色控制码。
alias ls='ls --color=auto --group-directories-first'
alias ll='ls -lh'
alias la='ls -A'
alias l='ls -lah'

# Tab 补全沿用相同的文件类型颜色。
zstyle ':completion:*' list-colors "${(@s.:.)LS_COLORS}"

###############################################################################
# dotfiles (bare git repo)
###############################################################################

alias dotfiles='git -C "$HOME" --git-dir="$HOME/.dotfiles" --work-tree="$HOME"'
