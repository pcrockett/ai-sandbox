#!/usr/bin/env blarg

depends_on tools/pacman-tools-installed

satisfied_if() {
  false
}

apply() {
  satisfy bitwarden/synced
  load_bw_item machine.scratch
  # shellcheck disable=SC2034  # example placeholder variables
  secret_value="$(bw_value some.secret-value)"
  # shellcheck disable=SC2034  # example placeholder variables
  longer_secret_value="$(
    bw_value some.longer-value \
      | base64 --decode --ignore-garbage \
      | gunzip
  )"
}
