#!/usr/bin/env blarg

depends_on tools/pacman-tools-installed opencode-configured tailscale/running

UNIT="opencode-server.service"
ENV_FILE=~/.config/opencode/server.env

load_credentials() {
  load_bw_item machine.scratch
  OPENCODE_PASSWORD="$(bw_value opencode.server-password)"
  if [ -z "${OPENCODE_PASSWORD}" ]; then
    panic "No opencode.server-password field found on the machine.scratch bitwarden item."
  fi
  TAILSCALE_IP="$(tailscale ip -4)"
  if [ -z "${TAILSCALE_IP}" ]; then
    panic "tailscale ip -4 returned no address; is tailscaled running?"
  fi
}

restart_if_necessary() {
  if systemctl --user is-active --quiet "${UNIT}"; then
    systemctl --user restart "${UNIT}"
  fi
}

satisfied_if() {
  test -f "${ENV_FILE}" \
    && test "$(stat --format %a "${ENV_FILE}")" == 600 \
    && test ! -z "$(cat "${ENV_FILE}")"
}

apply() {
  satisfy bitwarden/synced
  load_credentials
  mkdir --parent "$(dirname "${ENV_FILE}")"
  printf 'OPENCODE_PASSWORD=%s\nTAILSCALE_IP=%s\n' "${OPENCODE_PASSWORD}" "${TAILSCALE_IP}" \
    | with-umask u=rw,g=,o= tee "${ENV_FILE}" >/dev/null

  XDG_RUNTIME_DIR="/run/user/$(id -u)" restart_if_necessary
}
