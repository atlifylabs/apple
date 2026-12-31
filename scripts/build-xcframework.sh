#!/usr/bin/env bash
# Reusable BoltFFI -> iOS XCFramework build template for Atlify Labs iOS apps.
# Usage: ./scripts/build-xcframework.sh <ffi-crate-dir>
set -euo pipefail

FFI_DIR="${1:?Usage: $0 <ffi-crate-dir>}"
export RUSTFLAGS="--remap-path-prefix=$HOME=/build"

cd "$FFI_DIR"
boltffi pack apple --release
