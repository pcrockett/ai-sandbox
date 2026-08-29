#!/usr/bin/env blarg

targets=(
  base-deps-installed
  mise-installed
  mise-configured
  fish-installed
  fish-configured
  direnv-installed
  direnv-configured
  git-configured
)

depends_on "${targets[@]}"
