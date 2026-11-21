DOTBIN="$HOME/.bin"
LOCALBIN="$HOME/.local/bin"
GOBIN="$GOPATH/bin"

# load rbenv if available
if which rbenv &>/dev/null ; then
  eval "$(rbenv init -)"
fi

# load mise if available
if [ -s "$LOCALBIN/mise" ]; then
  if [[ -o interactive ]]; then
    eval "$("$LOCALBIN/mise" activate zsh)"
  else
    eval "$("$LOCALBIN/mise" activate zsh --shims)"
  fi
fi

# add various other bin dirs
PATH="$DOTBIN:$LOCALBIN:$GOBIN:$PATH"

# mkdir .git/safe in the root of repositories you trust
PATH=".git/safe/../../bin:$PATH"

export -U PATH
