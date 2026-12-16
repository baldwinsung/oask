#!/bin/sh
# install.sh: put oask in ~/bin.
# curl -fsSL https://raw.githubusercontent.com/baldwinsung/oask/main/install.sh | sh
set -eu

URL=https://raw.githubusercontent.com/baldwinsung/oask/main/oask

main() {  # the whole script is read before anything runs (curl | sh)
  command -v python3 >/dev/null || die "python3 is required (on a Mac: xcode-select --install)"
  mkdir -p "$HOME/bin"
  curl -fsSL -o "$HOME/bin/oask.new" "$URL" || die "download failed"
  chmod 0755 "$HOME/bin/oask.new"
  mv "$HOME/bin/oask.new" "$HOME/bin/oask"
  echo "installed $HOME/bin/oask"
  case ":$PATH:" in *":$HOME/bin:"*) ;; *) echo "Add ~/bin to your PATH, or run it as ~/bin/oask" ;; esac
}

die() { echo "install.sh: $1" >&2; exit 1; }

main
