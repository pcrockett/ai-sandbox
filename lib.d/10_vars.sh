# shellcheck shell=bash

# Environment variables normally come from direnv in interactive shells. When
# it hasn't run (e.g. applying via `blarg --ssh`), source .envrc directly — it
# travels with the repo bundle.
if [ "${PUBLIC_EMAIL:-}" == "" ] || [ "${PUBLIC_NAME:-}" == "" ]; then
  if [ -f "${BLARG_CWD}/.envrc" ]; then
    # .envrc is written for direnv; provide a no-op stand-in for direnv's
    # stdlib so plain bash can source it too.
    # shellcheck disable=SC2329  # invoked indirectly by the sourced .envrc
    strict_env() { :; }
    # shellcheck source=/dev/null
    source "${BLARG_CWD}/.envrc"
    unset -f strict_env
  fi
fi

# Interactive shells normally get these on PATH via ~/.profile etc., but blarg
# runs non-interactively (e.g. when applying via `blarg --ssh`). These are
# exported so they propagate to every target in the tree, including external
# module targets.
case ":${PATH}:" in
  *":${BLARG_MODULE_DIR}/bin:"*) ;;
  *) export PATH="${BLARG_MODULE_DIR}/bin:${PATH}" ;;
esac
case ":${PATH}:" in
  *":${HOME}/.local/bin:"*) ;;
  *) export PATH="${HOME}/.local/bin:${PATH}" ;;
esac

if [ "${PUBLIC_EMAIL:-}" == "" ]; then
  panic "Missing \$PUBLIC_EMAIL (set it in .envrc, see .envrc.template)"
fi

if [ "${PUBLIC_NAME:-}" == "" ]; then
  panic "Missing \$PUBLIC_NAME (set it in .envrc, see .envrc.template)"
fi

export STATE_DIR="${HOME}/.local/state/sandbox"

export RUSH_ROOT="${RUSH_ROOT:-${HOME}/.local/share/rush}"
export RUSH_CONFIG="${RUSH_CONFIG:-${HOME}/.config/rush/config}"
