#!/usr/bin/env blarg

depends_on tools/pacman-tools-installed

mistral_credential_is_active() {
  # output is silenced: the credential list contains the plaintext API key
  opencode api get /api/credential \
    | jq --exit-status '.data | any(.integrationID == "mistral" and .active)' >/dev/null
}

satisfied_if() {
  checkpoint_is_current
  # the credential may have been deleted manually; re-apply if so
  mistral_credential_is_active
}

apply() {
  satisfy bitwarden/synced
  load_bw_item machine.scratch

  local api_key
  api_key="$(bw_value opencode.mistral-api-key)"
  if [ -z "${api_key}" ]; then
    panic "No opencode.mistral-api-key field found on the machine.scratch bitwarden item."
  fi

  # connect the bitwarden key to opencode. the newest account becomes the
  # active one. the opencode CLI logs its arguments, so raise the log level
  # for this call to keep the API key out of the log file.
  local payload
  payload="$(jq --null-input --arg key "${api_key}" '{key: $key, label: "bitwarden"}')"

  # the opencode service may be transiently unable to resolve the integration
  # (e.g. while cold-starting), so retry. per-attempt output is captured rather
  # than printed, so a transient failure doesn't look alarming when the apply
  # succeeds overall. the credential list is the source of truth for whether
  # the connect worked, not the CLI's exit code.
  local connected=false
  local last_response=""
  for _ in 1 2 3 4 5; do
    last_response="$(
      OPENCODE_LOG_LEVEL=error opencode api post /api/integration/mistral/connect/key --data "${payload}" 2>&1
    )" || true
    if mistral_credential_is_active; then
      connected=true
      break
    fi
    sleep 1
  done
  if [ "${connected}" != "true" ]; then
    panic "Failed to connect the mistral API key to opencode. Last response: ${last_response}"
  fi

  # remove any other mistral credentials (e.g. ones created before this
  # target existed), keeping only the active bitwarden one
  opencode api get /api/credential \
    | jq --raw-output '.data[] | select(.integrationID == "mistral" and .active == false) | .id' \
    | while IFS= read -r credential_id; do
      opencode api delete "/api/credential/${credential_id}"
    done

  checkpoint_success
}
