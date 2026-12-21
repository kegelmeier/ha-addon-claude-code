# ==============================================================================
# Puts the T3 Code CLI on the PATH. The app's T3 Code service installs it into
# /data/.t3 and keeps it up to date.
# ==============================================================================
if [ -d /data/.t3/bin ]; then
    export PATH="${PATH}:/data/.t3/bin"
fi
