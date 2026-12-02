# Point every SSH client (ssh-add, git, scp, IDEs) at the 1Password agent, not
# just the ones that read ~/.ssh/config's IdentityAgent.
_op_sock="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
[[ -S $_op_sock ]] && export SSH_AUTH_SOCK=$_op_sock
unset _op_sock
