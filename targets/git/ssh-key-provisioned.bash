#!/usr/bin/env blarg

depends_on tools/pacman-tools-installed

PRIVATE_KEY_FILE=~/.ssh/id_ed25519
PUBLIC_KEY_FILE="${PRIVATE_KEY_FILE}.pub"

satisfied_if() {
  test -f "${PRIVATE_KEY_FILE}" \
    && test -f "${PUBLIC_KEY_FILE}"
}

apply() {
  satisfy bitwarden/synced
  load_bw_item machine.scratch
  private_key_contents="$(
    bw_value ssh.private-key \
      | base64 --decode --ignore-garbage \
      | gunzip
  )"

  ssh_dir="$(dirname "${PRIVATE_KEY_FILE}")"
  # --parents is used for safety, but only ~/.ssh itself is ever created here
  # shellcheck disable=SC2174
  mkdir --parents --mode u=rwx,g=,o= "${ssh_dir}"
  printf '%s\n' "${private_key_contents}" \
    | with-umask u=rw,g=,o= dd of="${PRIVATE_KEY_FILE}" status=none
  ssh-keygen -y -f "${PRIVATE_KEY_FILE}" >"${PUBLIC_KEY_FILE}"
}
