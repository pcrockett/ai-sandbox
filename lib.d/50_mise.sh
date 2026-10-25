# shellcheck shell=bash

mise_global() {
  # Run mise with only the global config (~/.config/mise/config.toml) in scope.
  #
  # Bare `mise install` picks up every config in scope, including this repo's
  # mise.toml dev tools, which should not be installed on every machine.
  # Running from an empty temp dir leaves only the global config in scope.
  #
  # !!!! Assumes running with `set -Eeuo pipefail` !!!!
  local temp_dir
  temp_dir="$(mktemp -d)"
  local status=0
  (
    cd "${temp_dir}"
    mise "$@"
  ) || status=$?
  rm -rf "${temp_dir}"
  return "${status}"
}
