#!/usr/bin/env blarg

depends_on rush-installed gh/main core/fish-configured

satisfied_if() {
  rush config | grep -q "pcrockett/rush-repo"
}

apply() {
  if [ -z "${RUSH_ROOT}" ] || [ -z "${RUSH_CONFIG}" ]; then
    panic "RUSH_ROOT and RUSH_CONFIG environment variables must be set. Fish config may need to be reloaded."
  fi
  mkdir --parents "${RUSH_ROOT}" "$(dirname "${RUSH_CONFIG}")"
  rush clone pcrockett --default
}
