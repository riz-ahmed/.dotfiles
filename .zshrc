# use modern zsh completion system
autoload -U colors && colors

zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' format "Completing %d"
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
if whence dircolors >/dev/null; then
  eval "$(dircolors -b)"
  zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
  alias ls='ls --color'
else
  export CLICOLOR=1
  zstyle ':completion:*:default' list-colors ''
fi
# eval "$(dircolors -b)"
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* l:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

# case insensitive path-completion 
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} l:|=* r:|=*' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} l:|=* r:|=*' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} l:|=* r:|=*' 

# initialize the completion system early so plugins/programs that call
# `compdef` (mole, reminal, zoxide, ...) work when their completions are eval'd
autoload -Uz compinit
compinit -u

setopt autocd		# automatically cd into typed direcorty

# append path
PATH=$HOME/.local/bin:$PATH
PATH=$HOME/Library/Python/3.9/bin:$PATH # to set the latest pip in path
PATH=$HOME/.cargo/bin:$PATH

# aliases
alias diff="diff --color=auto"
alias grep="grep --color=auto"
alias ezsh='nvim $HOME/.zshrc'
alias man='batman'
alias nv='nvim'
alias ls='eza --icons=always'
alias ll="eza --group-directories-first -a -l --icons=always"
alias rsync="rsync -ah --info=progress2"
alias so='source $HOME/.zshrc'
alias man="batman"
alias nw="mailsync && neomutt"

# EMACS keybindings
autoload -Uz select-word-style  # M navitagation just like in Emacs
select-word-style bash
bindkey -e

# prompt
autoload -Uz vcs_info # enable version control info
precmd_vcs_info () { vcs_info } # always load before display
precmd_functions+=( precmd_vcs_info )
setopt prompt_subst
PS1='%F{green}%n@%m%f %F{yellow}%B%~%b%f% %F{cyan} [${vcs_info_msg_0_}]%f %% '
zstyle ':vcs_info:git:*' formats '%b'

# disable ctrl-s to avoid terminal freezing
stty stop undef		
setopt interactive_comments

# colorised output
# 1. colored GCC errors and warnings
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01'

# 2. colorised gitdiff using bat
batdiff() {
	git diff --name-only --relative --diff-filter=d | xargs bat --diff
}

# 3. call dirdiff
funciton dirdiff()
{
	# shell-escape each path:
	DIR1=$(printf '%q' "$1"); shift
	DIR2=$(printf '%q' "$1"); shift
	vim $@ -c "DifDiff" $DIR1 $DIR2
}

# 4. colorised --help
alias bathelp='bat --plain --language=help'

# 5. colorsized less
LESSOPEN="|/usr/local/bin/batpipe %s";
export LESSOPEN;
unset LESSCLOSE;
LESS="$LESS -R";
BATPIPE="color";
export LESS;
export BATPIPE;

# config only for zsh
alias -g -- -h='-h 2>&1 | bat --language=help --style=plain'
alias -g -- --help='--help 2>&1 | bat --language=help --style=plain'

# tell fzf to use ripgrep
if type rg &> /dev/null; then				# if ripgrep exists
  export FZF_DEFAULT_COMMAND='rg --files'		# use ripgrep for fzf
  export FZF_DEFAULT_OPTS='-m'				# make multiple selections using <Tab> or <Shift-Tab>
fi

# apply vscode colors to fzf
export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS"'
  --color=fg:#d4d4d4,fg+:#d4d4d4,bg:#1f1f1f,bg+:#222222
  --color=hl:#608b4e,hl+:#C586C0,info:#C586C0,marker:#C586C0
  --color=prompt:#C586C0,spinner:#C586C0,pointer:#C586C0,header:#608b4e
  --color=border:#808080,label:#C586C0,query:#d4d4d4'

# setting defualt editor (nvim)
export EDITOR="$(which nvim)"
export VISUAL="$(which nvim)"
# export BROWSER="$(which firefox)"
#
# link libs installed using brew
export DYLD_LIBRARY_PATH="/opt/homebrew/lib/"

# updaet run-help to improve its functionality to work on shell built-ins and shell commands
autoload -Uz run-help
(( ${+aliases[run-help]} )) && unalias run-help
alias help=run-help

autoload -Uz run-help-git run-help-ip run-help-openssl run-help-p4 run-help-sudo run-help-svk run-help-svn

# plugins
eval "$(zoxide init zsh)" # zoxide
source <(fzf --zsh)      # fzf key bindings: Ctrl-R (history), Ctrl-T (files), Alt-C (cd)

# fkill - kill processes - list only the ones you can kill. Modified the earlier script.
fkill() {
	local pid 
	if [ "$UID" != "0" ]; then
		pid=$(ps -f -u $UID | sed 1d | fzf -m | awk '{print $2}')
	else
		pid=$(ps -ef | sed 1d | fzf -m | awk '{print $2}')
	fi  

	if [ "x$pid" != "x" ]
	then
		echo $pid | xargs kill -${1:-9}
	fi  
}

# Install (one or multiple) selected application(s)
# using "brew search" as source input
# mnemonic [B]rew [I]nstall [P]ackage
bip() {
  local inst=$(brew search "$@" | fzf -m)

  if [[ $inst ]]; then
    for prog in $(echo $inst);
    do; brew install $prog; done;
  fi
}

# Delete (one or multiple) selected application(s)
# mnemonic [B]rew [C]lean [P]ackage (e.g. uninstall)
bcp() {
  local uninst=$(brew leaves | fzf -m)

  if [[ $uninst ]]; then
    for prog in $(echo $uninst);
    do; brew uninstall $prog; done;
  fi
}

# shell wrapper for yazi file manager
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# open a file in zathura in the background, giving the prompt straight back
zt() {
	if (( $# == 0 )); then
		print -u2 "usage: zt <file> [file...]"
		return 1
	fi
	local f
	for f in "$@"; do
		[[ -e $f ]] || { print -u2 "zt: no such file: $f"; return 1; }
	done
	zathura "$@" >/dev/null 2>&1 &!
}

# browser-use: drive a dedicated Brave profile over CDP (default profile can't be used)
export BU_CDP_URL="http://127.0.0.1:9222"

bu-brave() {
	if curl -s --max-time 1 "$BU_CDP_URL/json/version" >/dev/null 2>&1; then
		print "browser-use browser already listening on :9222"
		return 0
	fi
	nohup "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
		--remote-debugging-port=9222 \
		--user-data-dir="$HOME/.local/share/brave-browser-use" \
		--no-first-run --no-default-browser-check >/tmp/brave-browser-use.log 2>&1 &!
	print "browser-use browser starting on :9222"
}

[[ $TERM == "xterm-kitty" ]] && stty icrnl  # for kitty to render <enter> properly when using pass-store

# source $HOMEBREW_PREFIX/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh
source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# export GPG_TTY=$(tty)
# gpgconf --launch gpg-agent

export OLLAMA_API_BASE=http://127.0.0.1:11434

eval "$(starship init zsh)"

# Add Mason to path
export PATH="$HOME/.local/share/nvim/mason/bin:$PATH"

# opencode
export PATH=/Users/rizwanahmed/.opencode/bin:$PATH

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/rizwanahmed/.lmstudio/bin"
# End of LM Studio CLI section

# Add lldb-dap to PATH
export PATH=$(brew --prefix)/opt/llvm/bin:$PATH

# Allow Ctrl-z to toggle between suspend and resume
function Resume {
  fg
  zle push-input
  BUFFER=""
  zle accept-line
}
zle -N Resume
bindkey "^Z" Resume


# >>> reminal >>>
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
if command -v reminal >/dev/null 2>&1; then
  (( $+functions[compdef] )) || { autoload -Uz compinit && compinit -u; }
  source <(reminal completion zsh)
fi
__reminal_osc7() {
  _p=$(printf "%s" "$PWD" | sed "s/%/%25/g; s/ /%20/g; s/#/%23/g")
  printf "\033]7;file://%s%s\007" "${HOST:-$(hostname 2>/dev/null)}" "$_p"
}
autoload -Uz add-zsh-hook 2>/dev/null && { add-zsh-hook chpwd __reminal_osc7; __reminal_osc7; }
# <<< reminal <<<

# diable google to send telemetry
export DISABLE_TELEMETRY=1 

# Mole shell completion
if output="$(mole completion zsh 2>/dev/null)"; then eval "$output"; fi
