#!/usr/bin/env blarg

depends_on bitwarden/unlocked

apply() {
  bw_session
  bw sync
}
