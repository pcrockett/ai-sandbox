# Ephemeral Coding Agent Sandbox

Provision an existing Arch machine with everything it needs for building software
with the help of an AI. When you get tired of the machine, you can wipe it and easily
reprovision everything in just a few minutes.

All code is idempotent, so you can make minor tweaks and reconfigure without worrying
about duplicating things.

Requirements:

- You have an account on an Archlinux machine
- That account is a non-root account with `sudo` access

## Technology choices

- [OpenCode](https://opencode.ai/) with the [Mistral](https://mistral.ai/) API
- [Helix editor](https://helix-editor.com/)
- [Bitwarden](https://bitwarden.com/help/cli/) for secrets
- [Fish shell](https://fishshell.com/)
- An assortment of [Arch packages](./targets/tools/pacman-tools-installed.bash)
- An assortment of [tools installed via Mise](./config/mise/config.toml)

## Getting started

### Choose one: SSH or local

If you have a terminal open on the machine already, you can clone this repository, fill
out your settings (see below), and run `make apply`.

If you have SSH access, then you also have the option to clone this repository to your
**local** machine and apply the configuration remotely via
`make apply-ssh SSH_TARGET=user@box`.

### Configuration

```bash
cp .envrc.template .envrc
```

Then edit `.envrc` with your information.

**Secrets:**

See [SECRETS](./SECRETS.md) for details on required secrets and how to configure them.

## Developing

The repository is built around [blarg](https://github.com/pcrockett/blarg), a simple
configuration management tool that makes it easy to write idempotent "targets" using
Bash.

If you have [Mise](https://mise.jdx.dev/), run `mise trust && mise install` and you'll
have everything you need in your local environment to run all the quality checks:

```bash
make lint
```
