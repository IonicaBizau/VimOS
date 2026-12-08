#!/bin/sh

# Install a package using the available package manager
install_pkg() {
    if [ "$(uname)" = "Darwin" ] && command -v brew > /dev/null; then
        brew install "$1"
    elif command -v apt-get > /dev/null; then
        sudo apt-get install "$1" -y
    elif command -v pacman > /dev/null; then
        sudo pacman -S --needed --noconfirm "$1"
    else
        echo "> Cannot install $1: no supported package manager found (brew, apt-get, pacman). Please install it manually."
        return 1
    fi
}

# Install a package if the given command is missing: need <command> [package]
need() {
    if ! command -v "$1" > /dev/null; then
        echo "> Installing ${2:-$1} ..."
        install_pkg "${2:-$1}"
    fi
}

need git
need screen
need elinks
need vim

# On Linux, VimOS runs in a full screen gnome-terminal.
# On macOS it uses Terminal.app, which is already installed.
if [ "$(uname)" != "Darwin" ]; then
    need gnome-terminal
fi

# TODO Other apps
