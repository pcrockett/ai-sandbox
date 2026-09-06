#!/usr/bin/env blarg
depends_on base-deps-installed

satisfied_if() {
  test -f ~/.config/mise/config.toml \
    && grep -q "lockfile = true" ~/.config/mise/config.toml
}

apply() {
  mkdir -p ~/.config/mise
  cat >~/.config/mise/config.toml <<'EOF'
[settings]
lockfile = true
minimum_release_age = "1wk"

[settings.oci]
default_from = "debian:trixie-slim"
EOF
}
