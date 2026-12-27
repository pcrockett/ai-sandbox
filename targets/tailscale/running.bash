#!/usr/bin/env blarg

depends_on tools/pacman-tools-installed

UNIT="tailscaled.service"

satisfied_if() {
  test "$(systemctl is-enabled "${UNIT}")" == "enabled" \
    && test "$(systemctl is-active "${UNIT}")" == "active"
}

apply() {
  as_root systemctl enable --now "${UNIT}"
}
