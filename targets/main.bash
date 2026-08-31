#!/usr/bin/env blarg

targets=(
  core/main
  tools/main
  mise/main
  shell/main
  editors/main
  gh/main
  rush/main
)

depends_on "${targets[@]}"
