[ -d ~/Library/Android/sdk ] && export ANDROID_HOME=~/Library/Android/sdk

export PATH="$ZSH/bin:/opt/local/bin:/opt/local/sbin:${ANDROID_HOME:+$ANDROID_HOME/platform-tools:}$PATH"

# Not in ~/.zprofile: all shells need the same fpath, or compinit rebuilds its dump.
[ -f ~/.orbstack/shell/init.zsh ] && source ~/.orbstack/shell/init.zsh
