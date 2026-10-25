#!/usr/bin/env blarg

REPO_PATH="${BLARG_MODULE_DIR}/config/TODO"
SYSTEM_PATH=~/.config/TODO

satisfied_if() {
  # exclude files the system rewrites at runtime as needed, e.g.:
  #   diff --exclude=fish_variables
  diff --recursive --brief "${REPO_PATH}" "${SYSTEM_PATH}"
}

apply() {
  rm -rf "${SYSTEM_PATH}"
  mkdir --parent "$(dirname "${SYSTEM_PATH}")"
  cp -r "${REPO_PATH}" "${SYSTEM_PATH}"
}
