#!/usr/bin/env zsh
source "${PROMPT_BUILDER:-$HOME/Projects/GitHub/zpm-zsh/prompt-builder}/ci/harness.zsh"

load_plugin colors
load_plugin pr-eol

assert_eq '⏎' "$(plain "$pr_eol")" 'default symbol'

PR_EOL_SYMBOL='»'
run_hooks
assert_match '»' "$(plain "$pr_eol")" 'PR_EOL_SYMBOL set after load is used on the next prompt'

harness_finish
