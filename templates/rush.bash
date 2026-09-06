#!/usr/bin/env blarg

PACKAGE_NAME="TODO"
panic "don't forget to double-check satisfied_if"

satisfied_if() {
  command -v "${PACKAGE_NAME}"
}

apply() {
  satisfy rush/repo-pulled
  rush get "${PACKAGE_NAME}"
}
