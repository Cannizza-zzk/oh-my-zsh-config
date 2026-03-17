# Custom theme settings

# Customize the agnoster theme
# Hide the username@hostname for local sessions
DEFAULT_USER=$USER

# Set the prompt character
PROMPT_CHAR="❯"

# Set the prompt to show the execution time of the last command
RPROMPT='%F{yellow}$(cmd_exec_time)%f'

# Function to display the execution time of the last command
function cmd_exec_time() {
  local stop=$(date +%s)
  local start=${cmd_timestamp:-$stop}
  let local elapsed=$stop-$start
  [ $elapsed -gt 3 ] && echo "[${elapsed}s]"
}

# Record the start time of the command
function preexec() {
  cmd_timestamp=$(date +%s)
}

# Reset the timestamp after the command completes
function precmd() {
  unset cmd_timestamp
}

# Enable command correction
setopt correct

# Enable auto cd (just type the directory name)
setopt auto_cd

# Enable extended globbing
setopt extended_glob

# History settings
setopt hist_ignore_all_dups  # Don't save duplicates
setopt hist_find_no_dups     # Don't display duplicates when searching
setopt hist_ignore_space     # Don't save commands starting with space
setopt hist_reduce_blanks    # Remove superfluous blanks
setopt hist_verify           # Don't execute immediately upon history expansion
setopt share_history         # Share history between sessions

# Increase history size
export HISTSIZE=10000
export SAVEHIST=10000

# Set the default editor
export EDITOR='vim'
export VISUAL='vim'

# Set the default pager
export PAGER='less'

# Set less options
export LESS='-R -i -g -j.5 -J -M -W -x4'

# Set the default language
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Set the default browser
export BROWSER='google-chrome'

# Enable color support for ls
export CLICOLOR=1
export LSCOLORS=ExFxCxDxBxegedabagacad

# Enable color support for grep
# export GREP_OPTIONS='--color=auto'
alias grep='grep --color=auto'

# Enable color support for less
export LESS_TERMCAP_mb=$'\E[01;31m'
export LESS_TERMCAP_md=$'\E[01;31m'
export LESS_TERMCAP_me=$'\E[0m'
export LESS_TERMCAP_se=$'\E[0m'
export LESS_TERMCAP_so=$'\E[01;44;33m'
export LESS_TERMCAP_ue=$'\E[0m'
export LESS_TERMCAP_us=$'\E[01;32m'

# Enable syntax highlighting colors
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern cursor)
ZSH_HIGHLIGHT_STYLES[default]=none
ZSH_HIGHLIGHT_STYLES[unknown-token]=fg=red,bold
ZSH_HIGHLIGHT_STYLES[reserved-word]=fg=yellow
ZSH_HIGHLIGHT_STYLES[alias]=fg=green,bold
ZSH_HIGHLIGHT_STYLES[builtin]=fg=green,bold
ZSH_HIGHLIGHT_STYLES[function]=fg=green,bold
ZSH_HIGHLIGHT_STYLES[command]=fg=green,bold
ZSH_HIGHLIGHT_STYLES[precommand]=fg=green,underline
ZSH_HIGHLIGHT_STYLES[commandseparator]=none
ZSH_HIGHLIGHT_STYLES[hashed-command]=fg=green
ZSH_HIGHLIGHT_STYLES[path]=fg=blue,underline
ZSH_HIGHLIGHT_STYLES[path_prefix]=fg=blue,underline
ZSH_HIGHLIGHT_STYLES[globbing]=fg=magenta
ZSH_HIGHLIGHT_STYLES[history-expansion]=fg=yellow
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]=fg=cyan
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]=fg=cyan
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]=fg=magenta
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]=fg=yellow
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]=fg=yellow
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]=fg=magenta
ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]=fg=magenta
ZSH_HIGHLIGHT_STYLES[assign]=none

# Enable autosuggestions configuration
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
