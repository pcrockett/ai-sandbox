#!/usr/bin/env blarg

PACKAGE_NAME="git-main"

satisfied_if() {
  command -v "${PACKAGE_NAME}"
}

apply() {
  satisfy rush/repo-pulled
  rush get "${PACKAGE_NAME}"
}
