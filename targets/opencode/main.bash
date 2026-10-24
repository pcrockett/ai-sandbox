#!/usr/bin/env blarg

targets=(
  opencode-configured
  mistral-authenticated
)

depends_on "${targets[@]}"
