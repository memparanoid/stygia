#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if [[ -n "$(git status --porcelain)" ]]; then
  echo "working tree is dirty, commit first" >&2
  exit 1
fi

cargo package
cargo publish --dry-run

read -r -p "publish stygia $(cargo pkgid | sed 's/.*[#@]//') to crates.io? [y/N] " answer
[[ "$answer" == "y" ]] || exit 1

cargo publish
