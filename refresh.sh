#!/usr/bin/env bash
set -euo pipefail

GPG_KEY_EMAIL="ikercasillas.sry@gmail.com"

# Always run from the script's directory
cd "$(dirname "$0")"

# Temporary workspace for metadata generation
workspace=$(mktemp -d)
trap 'rm -rf "$workspace"' EXIT

# Packages & Packages.gz
dpkg-scanpackages --multiversion . > "$workspace/Packages"
gzip -c "$workspace/Packages" > "$workspace/Packages.gz"

mv "$workspace/Packages" Packages
mv "$workspace/Packages.gz" Packages.gz

# Release, Release.gpg & InRelease
apt-ftparchive release . > "$workspace/Release"

gpg --default-key "$GPG_KEY_EMAIL" \
    --armor \
    --detach-sign \
    --output "$workspace/Release.gpg" \
    "$workspace/Release"

gpg --default-key "$GPG_KEY_EMAIL" \
    --clearsign \
    --output "$workspace/InRelease" \
    "$workspace/Release"

mv "$workspace/Release" Release
mv "$workspace/Release.gpg" Release.gpg
mv "$workspace/InRelease" InRelease

# Commit & push
git add -A

if git diff --cached --quiet; then
    echo "No changes to publish."
    exit 0
fi

git commit -m "Update packages"
git push origin master

echo "Repository published successfully."
