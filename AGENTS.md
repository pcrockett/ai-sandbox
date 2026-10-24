# Agent Policies

## Repository Purpose
- This repository is for managing configuration files and bootstrapping a coding agent
  sandbox
- All configuration is stored in this repository
- You have free reign to modify any configuration files in this repository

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
- **Mise fallback**: Targets should use mise only for tools not available in pacman
  (e.g., `herdr`, installed globally via `mise use -g`).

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
  Ensure `~/.local/bin` exists and is in PATH before such targets run.
- Dependency order matters: `local-bin-dir-created` → `fish-configured` → `helix/main`

## Dependency Tree
- Let the dependency tree figure itself out. Only specify direct dependencies in
  main.bash.

## Configuration Management
- All configuration should be tracked in this repo, not done manually. This includes
  shell environment variables, tool configurations, etc.

## Repository Structure
- Targets are organized under `targets/` and use [blarg](https://github.com/pcrockett/blarg).
- External targets (e.g., `@pcrockett:helix/main`) are sourced from
  [blarg-targets](https://github.com/pcrockett/blarg-targets).
