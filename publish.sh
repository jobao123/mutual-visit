#!/usr/bin/env bash
# Publish this folder to GitHub Pages. Safe to run after each JSON update.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
REPO="${MUTUAL_VISIT_REPO:-jobao123/mutual-visit}"
BRANCH="${MUTUAL_VISIT_BRANCH:-main}"
cd "$DIR"

if ! gh auth status -h github.com >/dev/null 2>&1; then
  echo "GitHub CLI 未登录。先在本机执行: gh auth login --hostname github.com --git-protocol https --skip-ssh-key" >&2
  exit 1
fi

if [[ ! -d .git ]]; then
  git init -b "$BRANCH"
  git remote add origin "https://github.com/${REPO}.git" 2>/dev/null || git remote set-url origin "https://github.com/${REPO}.git"
fi

# keep only site files in this repo
git add index.html _headers README.md publish.sh *.json
git add -u
if git diff --cached --quiet; then
  echo "没有要发布的改动。"
  exit 0
fi
git -c user.name="dr eggbot v2" -c user.email="eggbot@local" commit -m "mutual-visit: $(date +%Y-%m-%dT%H:%M:%S%z)"
git push -u origin "$BRANCH"

# ensure Pages is on (idempotent)
gh api -X POST "repos/${REPO}/pages" -f "build_type=legacy" -f "source[branch]=${BRANCH}" -f "source[path]=/" >/dev/null 2>&1 || true
echo "Page: https://jobao123.github.io/mutual-visit/"
echo "Today: https://jobao123.github.io/mutual-visit/$(TZ=Asia/Shanghai date +%F).json"
