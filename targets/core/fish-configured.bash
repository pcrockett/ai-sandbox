#!/usr/bin/env blarg
depends_on base-deps-installed @pcrockett:core/local-bin-dir-created

REPO_PATH="${BLARG_MODULE_DIR}/config/fish"
SYSTEM_PATH=~/.config/fish

satisfied_if() {
  # fish rewrites fish_variables at runtime, so it is excluded from the
  # comparison.
  #
  # the symlink check migrates machines configured before this target copied
  # instead of symlinked.
  test ! -L "${SYSTEM_PATH}" \
    && test -d "${SYSTEM_PATH}" \
    && diff --recursive --brief --exclude=fish_variables "${REPO_PATH}" "${SYSTEM_PATH}"
}

apply() {
  rm -rf "${SYSTEM_PATH}"
  mkdir --parent "$(dirname "${SYSTEM_PATH}")"
  cp -r "${REPO_PATH}" "${SYSTEM_PATH}"
}
