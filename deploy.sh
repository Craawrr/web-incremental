#!/usr/bin/env bash
set -e

mkdir -p build/web

godot --headless \
  --export-release "Web" \
  build/web/index.html

cd build/web

git init -b gh-pages
git add -A
git commit -m "Deploy game"

git push -f \
  "$(git -C ../.. remote get-url origin)" \
  HEAD:gh-pages
