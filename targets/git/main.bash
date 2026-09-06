#!/usr/bin/env blarg

targets=(
  git-publish-installed
  git-main-installed
)

depends_on "${targets[@]}"
