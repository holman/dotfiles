# fzf shell integration: Ctrl-R fuzzy history, Ctrl-T insert a file path,
# Alt-C cd into a subdirectory, and `**<Tab>` fuzzy completion.
# Named completion.zsh so it loads after compinit.
if (( $+commands[fzf] )); then
  source <(fzf --zsh)
fi
