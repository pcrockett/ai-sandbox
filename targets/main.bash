#!/usr/bin/env blarg

targets=(
  core/main
  git/main
  tools/main
  mise/main
  shell/main
  editors/main
  gh/main
  docker/main
  opencode/main
)

depends_on "${targets[@]}"
