#!/usr/bin/env bash
# Independently verify the solution with `lake comparator`, the comparator
# that ships with the Lean toolchain (since v4.35.0; it replaces the
# deprecated leanprover/comparator).
#
# Trust required: the Lean kernel, Mathlib, Challenge.lean (the statement),
# and the toolchain's comparator.  The proof in the ErdosUnitDistance library
# does NOT need to be trusted — comparator builds it inside a bubblewrap
# sandbox, exports it with the toolchain's `leanexport`, and checks it
# independently.
#
# Needs `bwrap` (bubblewrap) on PATH; Linux only.
set -euo pipefail
cd "$(dirname "$0")"

for cmd in bwrap lake; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "error: $cmd is required to run lake comparator" >&2
    exit 1
  fi
done

lake exe cache get
lake comparator --config comparator.json
