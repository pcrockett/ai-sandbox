#!/usr/bin/env blarg

targets=(
  git-publish-installed
  git-main-installed
  ssh-key-provisioned
)

depends_on "${targets[@]}"
