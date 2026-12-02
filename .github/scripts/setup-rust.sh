#!/usr/bin/env bash
# Installs the Rust toolchain rust-toolchain.toml names (with its components)
# and leaves it the only one on the runner.
#
# Swatinem/rust-cache puts the version of every installed toolchain in its
# cache key. GitHub's runner images come with their own stable Rust, which
# moves with each image update (1.100.0 on one runner, 1.100.1 on the next),
# so with it installed the key changed from run to run and the cache missed.
set -euo pipefail

rustup toolchain install
toolchain="$(rustup show active-toolchain | cut -d' ' -f1)"
rustup default "$toolchain"
for other in $(rustup toolchain list --quiet | tr -d '\r'); do
  if [ "$other" != "$toolchain" ]; then
    rustup toolchain uninstall "$other"
  fi
done
rustup toolchain list
