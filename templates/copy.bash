#!/usr/bin/env blarg

REPO_PATH="${BLARG_MODULE_DIR}/config/TODO"
SYSTEM_PATH=~/.config/TODO

satisfied_if() {
  files_are_same "${REPO_PATH}" "${SYSTEM_PATH}"
}

apply() {
  mkdir --parent "$(dirname "${SYSTEM_PATH}")"
  install --mode u=rw,g=r,o=r "${REPO_PATH}" "${SYSTEM_PATH}"
}
