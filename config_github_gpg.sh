#!/bin/bash

# Script to setup git user account and gpg to sign commits

# Setup git account
if command -v git >/dev/null 2>&1; then
  if [[ -n "$(git config --global --get user.name  || true)" ]]; then
    printf 'Git is already configured:\n'
    printf '  '
    git config --global --get user.name
    printf '  '
    git config --global --get user.email
  else
    if [[ "$#" -ne 2 ]]; then
      printf 'Usage: %s <name> <email>\n' "$0"
      printf 'Example: %s "myname" myemail@example.com\n' "$0"
      exit 1
    else
      # Configure name and email
      git config --global user.name "$1"
      git config --global user.email "$2"

      # Configure default branch = "main"
      git config --global init.defaultBranch main

      printf 'Git configured successfully:\n'
      git config --global --list
    fi
  fi
else
	printf 'git is not installed. Please install git first.\n'
  exit 1
fi

# Setup Github account
if command -v gh >/dev/null 2>&1; then
  if gh auth status >/dev/null 2>&1; then
    printf 'GitHub CLI already authenticated.\n'
    gh auth status --show-token
  else
    printf 'Login to GitHub:\n'
    printf '1. Select "HTTPS" for preferred protocol\n'
    printf '2. Select "Y" to authenticate git with GitHub credentials\n'
    printf '3. Select "Login with a web browser" to authenticate GitHub CLI\n'
    gh auth login
  fi
else
  printf 'gh is not installed. Please install gh first.\n'
  exit 1
fi

# Setup GPG to sign commits
if command -v gpg >/dev/null 2>&1; then
  # Generate ECDSA signing key for GitHub
  printf 'Generate ECDSA signing key for GitHub:\n'
  printf '1. Select (10) ECC (sign only)\n'
  printf '2. Select (3) NIST P-256\n'
  printf '3. Select preferred key expiry\n'
  printf '4. Enter your name and email as per git config\n'
  gpg --full-generate-key --expert

  # Configure git to use signing key
  git config --global commit.gpgsign true
  git config --global tag.gpgsign true
  KEY_ID=$(gpg --list-secret-keys --keyid-format=long \
    | awk '/^sec/ { split($2, a, "/"); print a[2]; exit }')
  git config --global user.signingkey "${KEY_ID}"

  # Verify signing key and gpg entries registered
  printf 'Successfully registered gpg key for git signing:\n'
  git config --global --list

  # Configure gpg to direct prompts to user
  [ -f ~/.bashrc ] && echo -e '\nexport GPG_TTY=$(tty)' >> ~/.bashrc

  # Advise user on subsequent steps
  printf 'Subsequent config steps:\n'
  printf '1. Reload bash with "source ~/.bashrc"\n'
  printf '2. Verify gpg is working properly with\n'
  printf '   echo "test" | gpg --clearsign\n'
  printf '3. Copy gpg blob below to GitHub\n'
  gpg --armor --export "${KEY_ID}"
else
  printf 'gpg is not installed. Please install gpg first.\n'
  exit 1
fi