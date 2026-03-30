
test -f /etc/bash_completion && . /etc/bash_completion
test -f /etc/bash.bashrc && . /etc/bash.bashrc
test -f ~/.bash_completions && . ~/.bash_completions

export EDITOR=vi

export PS1='[\u@\h \w]\$ '

export PATH="${HOME}/code/scripts:${HOME}/.local/bin:${PATH}"

export HISTCONTROL=ignoredups
export HISTIGNORE="clear:history"



# use ls colors
alias ls='ls --color=auto'


# DEFINE FUNCTIONS
function set-terminal-title() {
   if [ -z "${1}" ]; then
      echo "no title specified."
   else
      echo -ne "\033]0;$1\007"
   fi
}

#if [[ $- =~ "i" ]]; then
#   # shell is interactive
#   set-terminal-title "bash"
#fi

function czdate() {
   LC_ALL=cs_CZ.UTF-8 date +"%A %d %B %Y %H:%M:%S %Z"
}


set -o vi
alias la='ls -a'
alias ll='ls -lh'
alias l='ls'
alias sl=ls
alias mv='mv -v'
alias cp='cp -v'
alias rm='rm -v'
alias rmdir='rmdir -v'

alias lock='lock_screen'
alias logout='logout_session'
