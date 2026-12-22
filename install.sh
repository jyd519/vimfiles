#!/bin/bash

# install packer.nvim
#   git clone --depth=1 https://github.com/wbthomason/packer.nvim ~/.local/share/nvim/site/pack/packer/opt/packer.nvim
#
# install plug.vim
#   curl  -fLo ./vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
#
# download tree-sitter cli
#   curl -fLo tree-sitter-linux-x64.gz https://github.com/tree-sitter/tree-sitter/releases/download/v0.25.10/tree-sitter-linux-x64.gz

SCRIPT_PATH="$( cd "$(dirname $0)" ; pwd -P )"

VIMCONFIG=$(cat <<-END
let g:test#javascript#runner = 'jest'
set background="light"
let g:colorscheme='PaperColor'
source $SCRIPT_PATH/vim/init.vim
END
)

NVIMCONFIG=$(cat <<-END
let g:loaded_perl_provider = 0
let g:loaded_ruby_provider = 0

let g:loaded_python3_provider = 0
"let g:python3_host_prog = 'python3'
let g:loaded_node_provider = 1
let g:node_host_prog = '/usr/local/bin/neovim-node-host'

let g:test#javascript#runner = 'jest'

set background="light"
let g:colorscheme='vscode'
let g:offline=1
let g:enabled_plugins = { }
source $SCRIPT_PATH/vim/lazy.lua
END
)

#----------------------------------------
# vim
#----------------------------------------
if ! [[ -f ~/.vimrc ]]; then
  echo "Creating ~/.vimrc for vim ..."
  printf "%s\n" "$VIMCONFIG" > ~/.vimrc
else
  printf "\n==========================================================\n"
  printf "Vim configuration already exists: ~/.vimrc"
  printf "\n==========================================================\n"
  printf "\n%s\n" "$VIMCONFIG"
fi

#----------------------------------------
# neovim
#----------------------------------------
# On Linux and macOS, the directory to store configuration is ~/.config/nvim
NEOVIM_CONFIG_DIR=~/.config/nvim
if ! [[ -f $NEOVIM_CONFIG_DIR/init.vim ]]; then
  echo "Creating nvim configuration ..."
  if ! [[ -d $NEOVIM_CONFIG_DIR ]]; then
    mkdir -p $NEOVIM_CONFIG_DIR
  fi

  printf "%s\n" "$NVIMCONFIG" > $NEOVIM_CONFIG_DIR/init.vim
else
  printf "\n==========================================================\n"
  printf "Nvim configuration already exists: ~/.config/nvim/init.vim"
  printf "\n==========================================================\n"

  printf "\n%s\n" "$NVIMCONFIG"
fi
