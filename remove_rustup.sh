#!/bin/bash

# Script to uninstall rustup from Linux


if command -v rustup >/dev/null 2>&1; then
  # Remove uv binaries
  rustup self uninstall

  # Remove cargo and rustup directories
  rm -rf ~/.cargo ~/.rustup

  # Advice user to update .bashrc
  printf 'rustup removed. Please manually remove rustup path config in .bashrc\n'
else
  printf 'rustup is not installed.\n'
fi