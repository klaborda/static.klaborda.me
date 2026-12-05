#!/usr/bin/env sh
set -eu

# Build the site and sync public/ to the web server.
# Usage: ./deploy.sh [rsync-options...]
#   e.g. ./deploy.sh -n   (dry run: show what would change, copy nothing)

# Run from the script's own directory so relative paths (hugo.toml, themes/, public/) hold.
cd "$(dirname "$0")"

# The theme is a git submodule. A fresh clone or `git clean` can leave its dir
# empty, and hugo exits 0 while silently building a site with no layouts.
theme_dir="themes/$(sed -n 's/^theme = "\(.*\)"/\1/p' config.toml hugo.toml 2>/dev/null | head -n 1)"
if [ ! -e "$theme_dir/layouts" ]; then
    echo "ERROR: theme not found at '$theme_dir/layouts' — empty submodule?" >&2
    echo "       Fix: git submodule update --init --recursive" >&2
    exit 1
fi

echo "Building..."
hugo --gc --cleanDestinationDir

echo "Deploying to klaborda.me:/var/www/klaborda.me/html ..."
# We don't own the dirs on the server, so preserving their perms/group/times fails.
# Use -rltv (no perms, owner, group, or devices) instead of -a.
rsync -rltv --omit-dir-times --delete "$@" public/ klaborda.me:/var/www/klaborda.me/html/

echo "Done. https://klaborda.me"
