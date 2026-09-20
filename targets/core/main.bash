#!/usr/bin/env blarg

targets=(
  base-deps-installed
  mise-configured
  fish-configured
  git-configured
)

depends_on "${targets[@]}"
