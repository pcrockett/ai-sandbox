# Secrets

All secrets are assumed to be in a Bitwarden vault, which you will log into when you
provision the machine. This login happens _inside_ the sandbox, so if you have reasons
to believe your sandbox may be compromised, I suggest you just nuke it from orbit and
reprovision from scratch.

The Bitwarden entry must be called `machine.scratch`. Each secret will be contained in a
field under `machine.scratch`.

## SSH private key

- **Field name:** `ssh.private-key`
- **Description:** An EC25519 private key file, gzipped and base64'd. Used mainly for
  pushing and pulling Git repositories.

To generate a new key:

```bash
temp_dir="$(mktemp -d)"
cd "${temp_dir}"
ssh-keygen -t ed25519 -f ./privkey
echo ""
echo "================================="
echo "COPY / PASTE THIS INTO BITWARDEN:"
echo ""
gzip <./privkey | base64 --wrap 0
echo ""
echo ""
echo "================================="
cd - &>/dev/null
rm -rf "${temp_dir}"
```

The sandbox will regenerate the public key for you, which you can paste into
[GitHub SSH key settings](https://github.com/settings/keys) to authenticate Git with
GitHub.

## Mistral API key

- **Field name:** `opencode.mistral-api-key`
- **Description:** Connects OpenCode to the Mistral API for access to AI models.

To generate a new API key, <https://console.mistral.ai/api-keys>

## OpenCode server password

- **Field name:** `opencode.server-password`
- **Description:** Password for the always-on OpenCode server, which runs as a
  systemd user service. Provisioned to `~/.config/opencode/server.env`
  (mode 0600) as `OPENCODE_PASSWORD`. Clients authenticate with basic auth,
  username `opencode`.
