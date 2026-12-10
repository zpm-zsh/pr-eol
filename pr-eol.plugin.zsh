#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

: ${PR_EOL_SYMBOL:='⏎'}

typeset -g pr_eol=''

function _pr_eol() {
  pr_eol="%{${c[reset]}${c[blue]}${c[bold]}%}${PR_EOL_SYMBOL//\%/%%}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_eol
_pr_eol
