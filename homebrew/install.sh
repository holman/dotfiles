#!/bin/sh

if ! command -v brew >/dev/null 2>&1; then
  printf 'Homebrew is required. Install it using your approved setup process, then retry.\n' >&2
  exit 1
fi
