#!/usr/bin/env blarg
depends_on base-deps-installed

LOCAL_CONFIG="${BLARG_MODULE_DIR}/config/git"
SYSTEM_PATH="${HOME}/.gitconfig"
RENDERED_PATH="${BLARG_RUN_DIR}/gitconfig.rendered"
LAST_APPLIED_HASH_FILE="${STATE_DIR}/gitconfig.last-applied-hash"

render_gitconfig() {
  # render into BLARG_RUN_DIR rather than next to the template, since the
  # repo may live in a temp dir (e.g. applying via `blarg --ssh`).
  PUBLIC_NAME="${PUBLIC_NAME}" PUBLIC_EMAIL="${PUBLIC_EMAIL}" \
    template_render "${LOCAL_CONFIG}/.gitconfig.template" "${RENDERED_PATH}"
}

satisfied_if() {
  render_gitconfig
  files_are_same "${RENDERED_PATH}" "${SYSTEM_PATH}"
}

apply() {
  render_gitconfig

  if [ ! -f "${SYSTEM_PATH}" ]; then
    install_gitconfig
  elif test -f "${LAST_APPLIED_HASH_FILE}" \
    && test "$(cat "${LAST_APPLIED_HASH_FILE}")" == "$(get_file_hash "${SYSTEM_PATH}")"; then
    # the file on disk is the one we last applied, so the template changed
    install_gitconfig
  else
    diff --unified=3 \
      --label "config/git/.gitconfig.template (rendered)" \
      --label "${SYSTEM_PATH}" \
      "${RENDERED_PATH}" "${SYSTEM_PATH}" || true
    panic "${SYSTEM_PATH} differs from config/git/.gitconfig.template. Sync the changes above into the template, or remove ${SYSTEM_PATH} to accept the repo's version."
  fi

  rm -f "${HOME}/.gitignore"
  install --mode u=rw,g=r,o=r "${LOCAL_CONFIG}/gitignore_global" "${HOME}/.gitignore"
}

install_gitconfig() {
  install --mode u=rw,g=r,o=r "${RENDERED_PATH}" "${SYSTEM_PATH}"
  mkdir --parent "$(dirname "${LAST_APPLIED_HASH_FILE}")"
  get_file_hash "${SYSTEM_PATH}" >"${LAST_APPLIED_HASH_FILE}"
}
