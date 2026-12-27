#!/usr/bin/env blarg

depends_on \
  server-env-provisioned \
  server-unit-installed \
  linger-enabled

UNIT="opencode-server.service"

server_is_running() {
  XDG_RUNTIME_DIR="/run/user/$(id -u)" systemctl --user is-active --quiet "${UNIT}" \
    || pgrep -f 'opencode serve' >/dev/null
}

satisfied_if() {
  test "$(XDG_RUNTIME_DIR=/run/user/$(id -u) systemctl --user is-enabled "${UNIT}")" == "enabled" \
    && server_is_running
}

apply() {
  XDG_RUNTIME_DIR="/run/user/$(id -u)"
  export XDG_RUNTIME_DIR
  systemctl --user daemon-reload
  if server_is_running; then
    # a server is already running; enable without starting it
    systemctl --user enable "${UNIT}"
  else
    systemctl --user enable --now "${UNIT}"
  fi
}
