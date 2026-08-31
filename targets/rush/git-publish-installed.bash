#!/usr/bin/env blarg

depends_on rush-repo-pulled

satisfied_if() {
  command -v git-publish
}

apply() {
  rush get git-publish
}
