#!/usr/bin/env blarg

targets=(
  core/main
  tools/main
  mise/main
  shell/main
  editors/main
)

depends_on "${targets[@]}"
