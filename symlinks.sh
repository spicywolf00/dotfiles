#!/bin/bash

# load submodules
git submodule init
git submodule update

dir=$(pwd)
files="$(find -maxdepth 1 -type f -not -name symlinks.sh -not -name .gitmodules -nor -name LICENSE -not -name README.md -not -name shellrc.common | sed -e"s/^.\///" | grep -v -e "~$)"
config="$(ls config | grep -v -e "~$")"
vim="$(ls vim | grep -v -e "~$")"

echo "home"
for file in $files; do
    rm -rf ~/.$file
    ln -s $dir/$file ~/.$file
done
rm ~/..gitignore

echo "config"
for file in $config; do
    mkdir -p ~/.config
      echo "  $file"
    rm -rf ~/.config/$file
    ln -s $dir/config/$file ~/.config/$file
done

echo "vim"
mkdir -p ~/.vim
for x in $(ls $dir/vim); do
    echo "  $x"
    if [[ -d $dir/vim/$x ]]; then
        mkdir -p ~/.vim/${x}
        for y in $(ls $dir/vim/${x}); do
            echo "    $y"
            ln -sf $dir/vim/$x/$y ~/.vim/$x/$y
        done
    else
        ln -sf $dir/vim/$x ~/.vim/$x
    fi
done

exit 0
