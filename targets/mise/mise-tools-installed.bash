#!/usr/bin/env blarg

depends_on core/mise-configured

satisfied_if() {
  # mise exits with code 1 when there is anything left to install
  mise_global install --dry-run --dry-run-code
}

apply() {
  mise_global install
}
