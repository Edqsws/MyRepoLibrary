#!/bin/sh
set -eu

cd "$(dirname "$0")"
dpkg-scanpackages -m debs /dev/null > Packages
bzip2 -kf Packages
gzip -kf Packages

git add -A
if ! git diff --cached --quiet; then
    git commit -m "Update APT repository"
fi
git push -u origin main
