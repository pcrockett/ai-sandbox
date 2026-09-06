# Agent Policies

## Repository Purpose
- This repository is for managing configuration files and bootstrapping a coding agent
  sandbox
- All configuration is stored in this repository
- You have free reign to modify any configuration files in this repository

## Tool Installation
- **Prefer pacman**: Always install packages from Arch official repositories first.
- **Mise fallback**: Use mise only for tools not available in pacman (e.g., `herdr`).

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
