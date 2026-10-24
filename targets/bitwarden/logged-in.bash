#!/usr/bin/env blarg

depends_on mise/bitwarden-installed

satisfied_if() {
  bw login --check
}

apply() {
  bw login </dev/tty
}
