#!/usr/bin/env blarg

REPO_PATH="${BLARG_MODULE_DIR}/config/opencode/opencode.jsonc"
SYSTEM_PATH=~/.config/opencode/opencode.jsonc

satisfied_if() {
  test_symlink "${REPO_PATH}" "${SYSTEM_PATH}"
}

apply() {
  mkdir --parent "$(dirname "${SYSTEM_PATH}")"
  ln --symbolic --force "${REPO_PATH}" "${SYSTEM_PATH}"
}
