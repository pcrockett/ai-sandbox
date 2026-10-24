#!/usr/bin/env blarg
depends_on core/base-deps-installed

FISH_PATH="$(command -v fish)"

satisfied_if() {
  test "$(getent passwd "$(id -un)" | cut -d: -f7)" == "${FISH_PATH}"
}

apply() {
  as_root chsh --shell "${FISH_PATH}" "$(id -un)"
}
