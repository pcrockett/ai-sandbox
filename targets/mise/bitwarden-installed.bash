#!/usr/bin/env blarg
depends_on core/mise-configured

satisfied_if() {
  mise which bw &>/dev/null
}

apply() {
  mise use -g bitwarden@latest
}
