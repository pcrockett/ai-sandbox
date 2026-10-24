#!/usr/bin/env blarg

depends_on bitwarden/logged-in

satisfied_if() {
  bw unlock --check
}

apply() {
  bw_unlock
}
