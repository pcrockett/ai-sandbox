#!/usr/bin/env blarg
depends_on core/mise-configured

satisfied_if() {
  mise which herdr &>/dev/null
}

apply() {
  mise use -g herdr@latest
}
