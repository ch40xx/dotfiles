#!/usr/bin/env bash
# Link this laptop's configs into $HOME. Safe to run again.
# Anything already there that is not our link is kept as NAME.before-dotfiles.
set -euo pipefail
here=$(cd "$(dirname "$(readlink -f "$0")")" && pwd)
while read -r f; do
  src="$here/home/$f"; dst="$HOME/$f"
  [ "$(readlink -f "$dst")" = "$src" ] && continue
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then mv -T --backup=numbered "$dst" "$dst.before-dotfiles"; fi
  ln -s "$src" "$dst"; echo "linked $f"
done < "$here/files.txt"
