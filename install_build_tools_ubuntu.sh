#!/bin/bash

# Install build tools I commonly use for development in Ubuntu LTS versions.
# Supports development for bash, C99, C++17, and rust.

# Include helper functions
source helper.sh

# Update to latest patches
$SUDO apt update &&
	$SUDO apt upgrade -y

# Install git and gh for working with GitHub repos
# Install wget to install official gh
# Install ca-certificates and curl to install official docker
install_packages git-all gpg wget ca-certificates curl

# Install and configure pinentry-gtk2 for signing git commits
install_packages pinentry-gtk2
printf 'Choose "pinentry-gtk2" in the selection below:\n'
$SUDO update-alternatives --config pinentry

# Install GitHub CLI from official GitHub repository
# Reference: https://github.com/cli/cli/blob/trunk/docs/install_linux.md
if command -v gh >/dev/null 2>&1; then
	printf 'gh is already installed.\n'
else
  # Download and install GitHub signing key
  $SUDO mkdir -p -m 755 /etc/apt/keyrings &&
    wget -qO- https://cli.github.com/packages/githubcli-archive-keyring.gpg |
    $SUDO tee /etc/apt/keyrings/githubcli-archive-keyring.gpg >/dev/null &&
    $SUDO chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg

  # Add the GitHub CLI repository
  echo "deb [arch=$(dpkg --print-architecture) \
  signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] \
  https://cli.github.com/packages stable main" |
    $SUDO tee /etc/apt/sources.list.d/github-cli.list >/dev/null

  # Install gh package
  $SUDO apt update
  install_packages gh
fi

# Install Docker Engine from official Docker repository
# Reference: https://docs.docker.com/engine/install/ubuntu/#install-using-the-repository
if command -v docker >/dev/null 2>&1; then
	printf 'docker is already installed.\n'
else
  # Download and install Docker signing key
  $SUDO install -m 0755 -d /etc/apt/keyrings
  $SUDO curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
  $SUDO chmod a+r /etc/apt/keyrings/docker.asc

  # Add the Docker software repository
  echo \
    "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
    $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" |
    $SUDO tee /etc/apt/sources.list.d/docker.list >/dev/null

  # Install Docker packages
  $SUDO apt update
  install_packages docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

  # Manage Docker as a non-root user
  if ! getent group docker >/dev/null; then
    $SUDO groupadd docker
  fi
  if ! groups "${USER}" | grep -q "\bdocker\b"; then
    $SUDO usermod -aG docker "${USER}"
  fi
fi

# Install gcc, make
install_packages build-essential

# Install shell script syntax formatter and linters
# Use `shfmt -w -s script.sh` for syntax formatting
# Use `shellcheck script.sh` for linting
install_packages shfmt shellcheck

# Install official rust version manager
# Use 'rustup update' to install latest rust version
if command -v rustup >/dev/null 2>&1; then
	printf 'rustup is already installed.\n'
else
	curl --proto '=https' --tlsv1.3 -sSf https://sh.rustup.rs | sh
fi

# Install official python uv version manager
# Use 'uv python install 3.xx' to install specific Python version
# Use 'uv tool install ruff@latest' to install ruff formatter and linter
if command -v uv >/dev/null 2>&1; then
  printf 'uv is already installed.\n'
else
  curl -LsSf --tlsv1.3 https://astral.sh/uv/install.sh | sh
fi