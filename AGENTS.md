# Agent Policies

## Repository Purpose
- This repository is for managing configuration files and bootstrapping a coding agent
  sandbox
- All configuration is stored in this repository
- You have free reign to modify any configuration files in this repository

## Agent Workflow
- Always assume changes are made in this repo — never edit deployed files (e.g.
  under `~/.config/`) directly.
- Changes are only applied to the current sandbox via `make`.

## Dev Tools
- Dev tools (e.g. linters for `make lint`) are declared in `mise.toml` and installed
  user-locally via mise, not system-wide.
- **Missing tool?** Run `mise install` in the repo. If it is still missing, add it to
  `mise.toml` and run `mise install` again.

## Global Tools
- **No global installs at dev time**: Global dependencies are only ever installed via
  targets, never manually (e.g. `sudo pacman -S`).
- **Prefer pacman**: Targets should always install packages from Arch official
  repositories first.
- **Mise fallback**: Targets should use mise only for tools not available in pacman.
  Global tools (e.g. `bitwarden`, `herdr`) are declared in `config/mise/config.toml`
  and installed by the `mise/mise-tools-installed` target. Invoke them via
  `mise exec <tool> --` (see the `bw` wrapper in `lib.d/50_bitwarden.sh`); use
  `mise_global` for other mise commands scoped to the global config.

## Development
- **Lint command**: `make lint`
- **No bare config files**: All config files must be in subdirectories under `config/`
  (e.g., `config/fish/`, not `config/somefile.conf`).
- **New targets**: Use the `bin/newtarget` script and `templates` directory. Example
  usage:
  ```
  # newtarget <TARGET_NAME> <TEMPLATE_NAME>
  ./bin/newtarget core/git-configured plain
  ./bin/newtarget networking/etc-hosts-rendered render-template
  ```

## Linting
- **lib.d scripts**: Must NOT be executable. They are sourced by blarg, not executed
  directly.
- **Shellcheck SC2034**: Variables used by snippets (e.g., `PACKAGES`) appear unused to
  shellcheck. Add `# shellcheck disable=SC2034` above the variable declaration.

## Templating
- Requires `gettext` package for `envsubst`

## External Modules
- Some targets assume PATH includes `~/.local/bin` (e.g., helix's `command -v hx`).
  `lib.d/10_vars.sh` exports it into PATH for the whole target tree; ensure the
  directory exists before such targets run (`@pcrockett:core/local-bin-dir-created`).
- Dependency order matters: `local-bin-dir-created` → `fish-configured` → `helix/main`

## Dependency Tree
- Let the dependency tree figure itself out. Only specify direct dependencies in
  main.bash.

## Configuration Management
- All configuration should be tracked in this repo, not done manually. This includes
  shell environment variables, tool configurations, etc.

## SSH Compatibility
This repo can be applied remotely via `blarg --ssh` (`make apply-ssh`). blarg bundles
the repo to a temp dir on the remote machine and deletes it afterwards, so:
- **Copy configs out of the repo; never symlink** from the repo to system paths —
  the repo may live in a temp dir.
- **Don't assume an interactive shell.** `lib.d/10_vars.sh` sources `.envrc` and
  puts the repo's `bin/` and `~/.local/bin` on PATH for the whole target tree.
- **Invoke mise-managed tools through `mise exec <tool> --`** (or the `bw` wrapper /
  `mise_global` helper in `lib.d/`) — `mise activate` won't have run.
- **Remote access is via Tailscale SSH** — no full sshd needed on the target.

## Repository Structure
- Targets are organized under `targets/` and use [blarg](https://github.com/pcrockett/blarg).
- External targets (e.g., `@pcrockett:helix/main`) are sourced from
  [blarg-targets](https://github.com/pcrockett/blarg-targets).
