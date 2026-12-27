#!/usr/bin/env blarg

REPO_PATH="${BLARG_MODULE_DIR}/config/opencode-server/opencode-server.service"
SYSTEM_PATH=~/.config/systemd/user/opencode-server.service

satisfied_if() {
  files_are_same "${REPO_PATH}" "${SYSTEM_PATH}"
}

apply() {
  mkdir --parent "$(dirname "${SYSTEM_PATH}")"
  install --mode u=rw,g=r,o=r -D "${REPO_PATH}" "${SYSTEM_PATH}"
}
