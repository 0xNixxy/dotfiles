# 0xNixxy personal dotfiles

This repository contains my preferred VSCode settings and extensions for
development work on Windows 11 and WSL2. The scripts facilitate installation of
commonly used development tools on Ubuntu Linux LTS versions.

## Quick development setup on new Ubuntu Linux

The general workflow to setup development environment on a new Linux is

1. Install build tools for Ubuntu.

   ```bash
   ./install_build_tools_ubuntu.sh
   ```

1. Configure git, GitHub login and gpg signing for commits.

   ```bash
   ./config_github_gpg.sh
   ```

## Optional scripts

If necessary, the following scripts can be used

- `install_azure_cli.sh` to install Azure CLI from official Microsoft repository.
- `install_caddy.sh` to install Caddy from official Cloudsmith repository.
- `remove_rustup.sh` to uninstall rust version manager rustup.
- `remove_uv.sh` to uninstall Python version manager uv.
