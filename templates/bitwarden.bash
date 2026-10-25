#!/usr/bin/env blarg

depends_on tools/pacman-tools-installed

satisfied_if() {
  false
}

apply() {
  satisfy bitwarden/synced
  load_bw_item machine.scratch
  secret_value="$(bw_value some.secret-value)"
  longer_secret_value="$(
    bw_value some.longer-value \
      | base64 --decode --ignore-garbage \
      | gunzip
  )"
}
