# fun: https://bugs.ruby-lang.org/issues/14009
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES

# init according to man page
if (( $+commands[rbenv] ))
then
  eval "$(rbenv init -)"
fi

# rbenv install recommends this with ruby-build
#export RUBY_CONFIGURE_OPTS="--with-openssl-dir=$(brew --prefix openssl@1.0)"
