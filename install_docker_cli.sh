#!/bin/bash

# Script to install Docker Engine from official Docker repository
# Reference: https://docs.docker.com/engine/install/ubuntu/#install-using-the-repository

# Include helper functions
source helper.sh

# Install pre-requisites for Docker Engine
$SUDO apt update
install_packages ca-certificates curl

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

# Verify Docker works without $SUDO
# Alternatively, user can log out and log in again before running "hello-world"
newgrp docker
docker run hello-world
