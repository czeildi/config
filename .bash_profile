eval "$(rbenv init -)"

# added by Anaconda 2.3.0 installer
export PATH="//anaconda/bin:$PATH"
eval "$(rbenv init -)"
export PATH="$HOME/.rbenv/shims:$PATH"

# added by Anaconda2 4.0.0 installer
export PATH="/Users/iczeller/anaconda/bin:$PATH"
export ANDROID_HOME=~/Library/Android/sdk
export PATH=${PATH}:${ANDROID_HOME}/tools
export PATH=${PATH}:${ANDROID_HOME}/platform-tools
source $HOME/.aliases


# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/iczeller/work/google-cloud-sdk/path.bash.inc' ]; then source '/Users/iczeller/work/google-cloud-sdk/path.bash.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/iczeller/work/google-cloud-sdk/completion.bash.inc' ]; then source '/Users/iczeller/work/google-cloud-sdk/completion.bash.inc'; fi
