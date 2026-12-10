#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-eol

assert_eq '⏎' "$(plain "$pr_eol")" 'default symbol'

PR_EOL_SYMBOL='»'
run_hooks
assert_match '»' "$(plain "$pr_eol")" 'PR_EOL_SYMBOL set after load is used on the next prompt'

PR_EOL_SYMBOL='%'
run_hooks
assert_match '%' "$(plain "$pr_eol")" 'a literal % in the symbol is shown'
assert_eq 0 "$(plain "$pr_eol" | grep -c '%{')" 'a literal % does not open a prompt escape'

harness_finish
