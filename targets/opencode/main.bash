#!/usr/bin/env blarg

targets=(
  opencode-configured
  mistral-authenticated
  server-enabled
)

depends_on "${targets[@]}"
