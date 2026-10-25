#!/usr/bin/env blarg
depends_on base-deps-installed

REPO_PATH="${BLARG_MODULE_DIR}/config/mise/config.toml"
SYSTEM_PATH=~/.config/mise/config.toml

satisfied_if() {
  files_are_same "${REPO_PATH}" "${SYSTEM_PATH}"
}

apply() {
  mkdir --parent "$(dirname "${SYSTEM_PATH}")"
  install --mode u=rw,g=r,o=r "${REPO_PATH}" "${SYSTEM_PATH}"
}
