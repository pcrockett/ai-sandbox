#!/usr/bin/env blarg

REPO_DIR="${BLARG_MODULE_DIR}/config/opencode"
SYSTEM_DIR=~/.config/opencode

satisfied_if() {
  # only repo-tracked files are compared; anything removed from the repo
  # stays deployed until deleted by hand.
  local repo_file
  while IFS= read -r repo_file; do
    files_are_same "${repo_file}" "${SYSTEM_DIR}/${repo_file#"${REPO_DIR}"/}" || return 1
  done < <(find "${REPO_DIR}" -type f)
}

apply() {
  local repo_file
  while IFS= read -r repo_file; do
    install --mode u=rw,g=r,o=r -D "${repo_file}" \
      "${SYSTEM_DIR}/${repo_file#"${REPO_DIR}"/}"
  done < <(find "${REPO_DIR}" -type f)
}
