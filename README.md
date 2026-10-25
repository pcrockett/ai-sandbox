# Ephemeral Coding Agent Sandbox

A reproducible dev environment for ephemeral Incus VMs, configured using
[blarg](https://github.com/pcrockett/blarg) and external modules from
[blarg-targets](https://github.com/pcrockett/blarg-targets).

## Getting Started
1. Create an Arch Linux VM with Incus:
   ```bash
   incus launch images:archlinux sandbox
   ```
2. Enter the VM:
   ```bash
   incus exec sandbox -- bash
   ```
3. Install prerequisites:
   ```bash
   pacman -S --noconfirm git make
   ```
4. Clone this repo and run `make`:
   ```bash
   git clone <your-repo-url> ~/sandbox
   cd ~/sandbox
   ```
5. Configure environment variables:
   ```bash
   cp .envrc.template .envrc
   # Edit .envrc to set PUBLIC_EMAIL and PUBLIC_NAME
   ```
6. Run the setup:
   ```bash
   make
   ```

## Applying over SSH

The same setup can be applied to a remote machine without cloning the repo
there. The remote box should be reachable via
[Tailscale SSH](https://tailscale.com/kb/1193/tailscale-ssh) — no sshd
required — with a non-root sudo user.

From a local checkout:

```bash
make apply-ssh SSH_TARGET=user@box
```

blarg bundles the repo (including `.envrc` and the cached external modules)
to a temp dir on the remote, runs the targets there, then deletes the temp
dir. Interactive prompts (sudo password, bitwarden master password, gh auth)
run over the SSH pty as usual.
