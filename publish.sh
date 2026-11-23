#!/bin/bash
# Build the site and publish it.
#   source branch : the Jekyll source (edit here)
#   master branch : the built site, served by GitHub Pages as static files
# usage: bash publish.sh             build, commit the result to master, push both branches
#        bash publish.sh --no-push   build and commit to master on this computer only
set -euo pipefail
cd "$(dirname "$0")"
export PATH="/opt/homebrew/opt/ruby/bin:$PATH" LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8

[ "$(git branch --show-current)" = "source" ] || { echo "Run this on the source branch." >&2; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "Commit your changes on source first." >&2; exit 1; }

src=$(git rev-parse --short HEAD)
tmp=$(mktemp -d)
trap 'git worktree remove --force "$tmp/master" 2>/dev/null || true; rm -rf "$tmp"' EXIT

JEKYLL_ENV=production bundle exec jekyll build --destination "$tmp/site"

# Replace the content of master with the built site.
git worktree add --quiet "$tmp/master" master
find "$tmp/master" -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +
cp -R "$tmp/site/." "$tmp/master/"
touch "$tmp/master/.nojekyll"
git -C "$tmp/master" add -A
if git -C "$tmp/master" diff --cached --quiet; then
  echo "The built site is unchanged; nothing to publish."
else
  git -C "$tmp/master" commit --quiet -m "Publish site (built from source $src)${PUBLISH_TRAILER:+

$PUBLISH_TRAILER}"
  echo "Committed the built site to master."
fi

if [ "${1:-}" != "--no-push" ]; then
  git push origin source master
fi
