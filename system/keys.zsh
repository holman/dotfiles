# Copy the public keys held by the 1Password SSH agent to the clipboard.
alias pubkey="ssh-add -L | pbcopy && echo '=> Public key(s) copied to pasteboard.'"
