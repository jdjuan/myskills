#!/bin/sh
# MySkills is now SuperSkills: run the current installer.
set -eu
SCRIPT=$(mktemp)
trap 'rm -f "$SCRIPT"' EXIT
curl --fail --location --silent --show-error https://raw.githubusercontent.com/jdjuan/superskills/main/install.sh -o "$SCRIPT"
sh "$SCRIPT" "$@"
