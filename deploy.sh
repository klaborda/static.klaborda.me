#!/usr/bin/env sh
set -eu

# Build the site and sync public/ to the web server.
# Usage: ./deploy.sh [rsync-options...]
#   e.g. ./deploy.sh -n   (dry run: show what would change, copy nothing)

echo "Building..."
hugo --gc --cleanDestinationDir

echo "Deploying to klaborda.me:/var/www/klaborda.me/html ..."
# We don't own the dirs on the server, so preserving their perms/group/times fails.
# Use -rltv (no perms, owner, group, or devices) instead of -a.
rsync -rltv --omit-dir-times --delete "$@" public/ klaborda.me:/var/www/klaborda.me/html/

echo "Done. https://klaborda.me"
sleep 2
curl https://klaborda.me
