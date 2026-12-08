#!/bin/sh
set -e

# Always run from the repository root
cd "$(dirname "$0")/.."

echo "> Installing default applications ..."
sh ./installation/deps.sh

if [ "$(uname)" = "Darwin" ]; then
    # macOS has no X sessions: install the `vimos` command only.
    # /usr/bin is read-only on macOS, so prefer Homebrew's bin directory.
    if command -v brew > /dev/null; then
        BIN_DIR="$(brew --prefix)/bin"
    else
        BIN_DIR=/usr/local/bin
    fi
    echo "> Copying executable file to $BIN_DIR ..."
    if [ -w "$BIN_DIR" ]; then
        cp ./usr/bin/vimos "$BIN_DIR"
        chmod +x "$BIN_DIR/vimos"
    else
        sudo mkdir -p "$BIN_DIR"
        sudo cp ./usr/bin/vimos "$BIN_DIR"
        sudo chmod +x "$BIN_DIR/vimos"
    fi
else
    echo "> Copying xsession file ..."
    sudo cp ./usr/share/xsessions/vimos.desktop /usr/share/xsessions/

    echo "> Copying executable file ..."
    sudo cp ./usr/bin/vimos /usr/bin
    sudo chmod +x /usr/bin/vimos
fi

if [ ! -d ~/.vim/bundle/vundle ]; then
    echo "> Installing Vundle ..."
    git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/vundle
fi

echo "> Making directory: ~/.vimos"
rm -rf ~/.vimos
mkdir ~/.vimos
cp ./start/main.txt ~/.vimos/welcome.txt
cp ./vimos/start.sh ~/.vimos/start.sh
chmod +x ~/.vimos/start.sh

#echo "> Setting up .vimrc file"
#
#if ls ~/.vimrc >/dev/null; then
#    while true; do
#        read -p "> Do you want to override the ~/.vimrc file?" yn
#        case $yn in
#            [Yy]* ) break;;
#            [Nn]* ) sh ./installation/postInstall.sh; exit;;
#            * ) echo "Please answer yes or no.";;
#        esac
#    done
#fi
#
#sh ./installation/setVimrc.sh;

sh ./installation/postInstall.sh
