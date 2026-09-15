#!/bin/bash

# Helper functions for installing apt packages on Ubuntu Linux

# Check if current user is root
if [[ ${EUID} -eq 0 ]]; then
	SUDO=""
else
	SUDO="sudo"
fi

# Install each of the listed packages that are not installed in system
install_packages() {
	for PACKAGE in "$@"; do
		if apt list --installed "${PACKAGE}" 2>/dev/null | grep -q "\[installed\]"; then
			printf "%s is already installed.\n" "${PACKAGE}"
		else
			printf "Installing %s...\n" "${PACKAGE}"
			${SUDO} apt install -y "${PACKAGE}"
		fi
	done
}
