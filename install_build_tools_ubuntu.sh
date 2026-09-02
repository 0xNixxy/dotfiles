#!/bin/bash

# Install build tools I commonly use for development in Ubuntu LTS versions.
# Supports development for bash, C99, C++17, and rust.

# Include helper functions
source helper.sh

# Update to latest patches
$SUDO apt update &&
	$SUDO apt upgrade -y

# Install git and gh for working with GitHub repos
# Install gpg and pinentry-gtk2 for signing git commits
install_packages git-all gh gpg pinentry-gtk2


# Install gcc, make
install_packages build-essential

# Install shell script syntax formatter and linters
# Use `shfmt -w -s script.sh` for syntax formatting
# Use `shellcheck script.sh` for linting
install_packages shfmt shellcheck

# Install official rust
# Use 'rustup self uninstall' to remove rustup.
if command -v rustup >/dev/null 2>&1; then
	printf "rustup is already installed.\n"
else
	curl --proto '=https' --tlsv1.3 -sSf https://sh.rustup.rs | sh
fi
