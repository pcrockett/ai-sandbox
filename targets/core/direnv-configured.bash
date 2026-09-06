#!/usr/bin/env blarg
depends_on base-deps-installed

REPO_PATH="${BLARG_MODULE_DIR}/config/direnv"
SYSTEM_PATH=~/.config/direnv

satisfied_if() {
  test_symlink "${REPO_PATH}" "${SYSTEM_PATH}"
}

apply() {
  rm -rf "${SYSTEM_PATH}"
  mkdir --parent "$(dirname "${SYSTEM_PATH}")"
  ln --symbolic "${REPO_PATH}" "${SYSTEM_PATH}"
}
