# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.


source $HOMEBREW_PREFIX//share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $HOMEBREW_PREFIX/opt/zsh-vi-mode/share/zsh-vi-mode/zsh-vi-mode.plugin.zsh

plugins=(git asdf zsh-autosuggestions zsh-syntax-highlighting zsh-completions fzf-tab tmux zsh-vi-mode)


ZSH_TMUX_AUTOSTART=false


ZVM_VI_SURROUND_BINDKEY=s-prefix
# Only changing the escape key to `jk` in insert mode, we still
# keep using the default keybindings `^[` in other modes
ZVM_VI_INSERT_ESCAPE_BINDKEY=jk
# Append a command directly
zvm_after_init_commands+=('[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh')

source $ZSH/oh-my-zsh.sh
source <(fzf --zsh)
eval "$(zoxide init zsh)"


source ~/.local/bin/js-pm.sh


# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
  export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

alias ls="eza -l"
alias ll="eza -l -a"
alias la="eza -a"
alias l="eza -l"
alias v='fd --type f --hidden --exclude .git | fzf-tmux -p --preview "bat -n --color=always {}" --reverse | xargs nvim'
alias n="nvim"
alias g="git"
alias gg="lazygit"
alias c="clear"
alias ni="npm install"
alias nt="npm run test"
alias ys="yarn start"
alias yt="yarn test"



bindkey -s ^f "tmux-sessionizer\n"
bindkey -s ^b "tsesh\n"

export PATH="/opt/homebrew/opt/tomcat@9/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/cargo/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"


# export NODE_EXTRA_CA_CERTS="~/certificats/CA_MAIF_ROOTCA.crt"

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

function set_kitty_title() {
    printf "\e]2;%s\a" "${PWD##*/}: $(basename "$SHELL")"
}

function ghostty_custom {
  local GHOSTTY_DIR="$HOME/.config/ghostty"
  local CMD="sed -i '' 's:\(config-file = {1}\)/.*:\1/{2}:' $GHOSTTY_DIR/config && osascript -so -e 'tell application \"Ghostty\" to activate' -e 'tell application \"System Events\" to keystroke \",\" using {command down, shift down}'"
  fd \
    --type f \
    --exclude 'config' \
    --base-directory $GHOSTTY_DIR \
  | fzf \
    --preview "cat $GHOSTTY_DIR/{}" \
    --delimiter=/ \
    --bind="enter:become:$CMD"
}

function fzfrg {
  local search=""
  if [[ $# -gt 0 ]]; then
    search="$1"
    shift
  fi
  command rg --color=always --line-number --no-heading --hidden --smart-case "$@" "$search" \
  | command fzf -d':' --ansi \
    --preview "command bat -p --color=always {1} --highlight-line {2}" \
    --preview-window ~8,+{2}-5 \
  | awk -F':' '{print $1}'
}

precmd_functions+=(set_kitty_title)


# Preview file content using bat (https://github.com/sharkdp/bat)
export FZF_CTRL_T_OPTS="
  --walker-skip .git,node_modules,target
  --preview 'bat -n --color=always {}'
  --bind 'ctrl-/:change-preview-window(down|hidden|)'"

  # CTRL-Y to copy the command into clipboard using pbcopy
export FZF_CTRL_R_OPTS="
  --bind 'ctrl-y:execute-silent(echo -n {2..} | pbcopy)+abort'
  --color header:italic
  --header 'Press CTRL-Y to copy command into clipboard'"

  # Print tree structure in the preview window
export FZF_ALT_C_OPTS="
  --walker-skip .git,node_modules,target
  --preview 'tree -C {}'"

if type brew &>/dev/null; then
  FPATH=$(brew --prefix)/share/zsh-completions:$FPATH

  autoload -Uz compinit
  compinit
fi


# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/maximiliengilet/.lmstudio/bin"
# End of LM Studio CLI section


export PATH=$PATH:/Users/maximiliengilet/.spicetify

# bun completions
[ -s "/Users/maximiliengilet/.bun/_bun" ] && source "/Users/maximiliengilet/.bun/_bun"

# opencodex claude-env hook
[ -f ~/.opencodex/claude-env.sh ] && source ~/.opencodex/claude-env.sh

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/maximiliengilet/Developer/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/maximiliengilet/Developer/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/maximiliengilet/Developer/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/maximiliengilet/Developer/google-cloud-sdk/completion.zsh.inc'; fi

# oMLX: CLI shim path begin
case ":$PATH:" in
  *":$HOME/.omlx/bin:"*) ;;
  *) export PATH="$HOME/.omlx/bin:$PATH" ;;
esac
# oMLX: CLI shim path end


export TENSORX_API_KEY="$(
  security find-generic-password \
    -a "$USER" \
    -s "tensorx-api-key" \
    -w 2>/dev/null
)"

omp-eu() {
  local key
  key="$(security find-generic-password \
    -a "$USER" \
    -s tensorx-api-key \
    -w)" || return 1

  omp \
    --api-key "$key" \
    --provider tensorx \
    --model z-ai/glm-5.3-flash \
    --config "$HOME/.omp/agent/overlays/tensorx.yml" \
    "$@"
}
alias omp-codex='omp --config ~/.omp/agent/overlays/codex.yml'
alias omp-local='omp --config ~/.omp/agent/overlays/local.yml'

# mise: per-project tool versions (reads .nvmrc)
command -v mise >/dev/null && eval "$(mise activate zsh)"
