# erdos-unit-distance-comparator

> **Status: complete.** This is a finished verification artifact for
> [erdos-unit-distance](https://github.com/kim-em/erdos-unit-distance), pinned
> to a library commit on the same Lean toolchain and re-pinned whenever the
> library moves; see [Lean toolchain](#lean-toolchain) below.

Independent verification, via `lake comparator` (the comparator that ships
with the Lean toolchain; it superseded
[leanprover/comparator](https://github.com/leanprover/comparator)), that
the [ErdosUnitDistance](https://github.com/kim-em/erdos-unit-distance)
library really proves:

> **The uniform-constant form of Erdős's unit-distance conjecture is
> false** — for every `C > 0` there are arbitrarily large `n` admitting
> `n`-point planar sets with more than `n^(1 + C / log log n)`
> unit-distance pairs (L. Alpöge, 2026).

## What to audit

Only [`Challenge.lean`](Challenge.lean), which imports **only Mathlib**:
it defines the unit-distance count and states the theorem (with `sorry`).
If you believe `Challenge.lean` says what the theorem above says, then a
successful comparator run certifies that the library proves it using only
the axioms `propext`, `Quot.sound`, `Classical.choice` — without your
having to read or trust any of the proof code.

`Solution.lean` bridges the challenge statement to the library's theorem
by definitional equality; comparator rebuilds both modules in a sandbox,
exports them with the toolchain's `leanexport`, compares the statements,
checks the axioms, and replays the proof through the Lean kernel.

## Run it

```
./verify.sh
```

(Linux; needs [bubblewrap](https://github.com/containers/bubblewrap) (`bwrap`)
on `PATH` for the sandbox. It fetches the Mathlib cache and runs
`lake comparator --config comparator.json`, which exits 0 when the solution
is accepted. On Ubuntu 24.04, unprivileged user namespaces must be allowed:
`sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0`.)

The same script runs in CI on every push — see the badge/workflow under
`.github/workflows/comparator.yml`.

## In the Palomar registry

Registered as
[PALOMAR-2026-08-08-000001](https://palomar-registry.org/entry.html?id=PALOMAR-2026-08-08-000001),
which runs the same comparison itself and publishes a rendered, hoverable
`Challenge.lean` beside the record, so the statement above can be read without
cloning anything.

A registered render is immutable: the bytes are what the record's hash is of.
So an improvement to how Palomar draws one reaches a reader through a new
version rather than by rewriting an old record, and a new version needs a
commit that has not been registered.

## Lean toolchain

This repository follows
[erdos-unit-distance](https://github.com/kim-em/erdos-unit-distance), which tracks
stable Lean releases: each bump there is followed by one here that moves
[`lean-toolchain`](lean-toolchain) and the library pin together. It is kept current by
an AI agent, see [kim-em/toolchain-bumps](https://github.com/kim-em/toolchain-bumps).
