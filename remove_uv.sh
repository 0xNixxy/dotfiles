#!/bin/bash

# Script to uninstall uv from Linux

if command -v uv >/dev/null 2>&1; then
  # Remove stored data
  uv cache clean
  rm -r "$(uv python dir)"
  rm -r "$(uv tool dir)"

  # Remove uv binaries
  rm -f ~/.local/bin/uv ~/.local/bin/uvx

  # Advice user to update .bashrc
  printf 'uv removed. Please manually remove uv path config in .bashrc\n'
else
  printf 'uv is not installed.\n'
fi