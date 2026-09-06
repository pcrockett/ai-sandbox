#!/usr/bin/env blarg

depends_on @pcrockett:core/local-bin-dir-created tools/pacman-tools-installed

satisfied_if() {
  gh auth status >/dev/null 2>&1
}

apply() {
  gh auth login --git-protocol https
}
