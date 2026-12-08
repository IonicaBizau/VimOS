#!/bin/sh

# In the Linux session VimOS owns the whole screen, so restart any running VIM.
# On macOS VimOS runs next to other apps, so leave other VIM instances alone.
if [ "$(uname)" != "Darwin" ]; then
    pkill -x vim
fi

# Open the welcome screen with a shell in a split below, using
# Vim's built-in terminal (Vim 8.1+). Run the shell inside screen
# when it is available, so the session survives closing the window.
if command -v screen > /dev/null; then
    SHELL_CMD="below terminal ++rows=10 screen"
else
    SHELL_CMD="below terminal ++rows=10"
fi

exec vim "$HOME/.vimos/welcome.txt" -c "$SHELL_CMD"
