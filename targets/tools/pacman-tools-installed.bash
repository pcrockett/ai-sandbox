#!/usr/bin/env blarg
depends_on core/base-deps-installed

# shellcheck disable=SC2034
PACKAGES=(
  bat
  bats
  btop
  docker
  fd
  fzf
  git-delta
  github-cli
  go
  gzip
  helix
  jq
  just
  kitty-terminfo
  net-tools
  nodejs
  npm
  nushell
  opencode
  openssh
  pnpm
  poetry
  pre-commit
  pyright
  python
  python-pip
  repgrep
  ripgrep
  rust
  shfmt
  starship
  task
  tailscale
  terraform
  tree
  unzip
  uv
  yamlfmt
  yamllint
  yazi
  zizmor
  zoxide
)

snippet "packages-installed"
