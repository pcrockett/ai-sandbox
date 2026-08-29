#!/usr/bin/env blarg
depends_on core/base-deps-installed

# shellcheck disable=SC2034
PACKAGES=(
  bat bats ca-certificates curl docker fd
  fzf go gzip github-cli helix jq just kitty-terminfo
  less net-tools nodejs npm nushell openssh
  opencode pnpm poetry pre-commit python python-pip
  ripgrep repgrep rust shfmt starship tar task terraform
  tree unzip uv wget which yamlfmt yamllint yazi
)

snippet "packages-installed"
