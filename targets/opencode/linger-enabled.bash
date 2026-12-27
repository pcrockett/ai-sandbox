#!/usr/bin/env blarg

satisfied_if() {
  test "$(loginctl show-user "$(id -un)" --property=Linger)" == "Linger=yes"
}

apply() {
  as_root loginctl enable-linger "$(id -un)"
}
