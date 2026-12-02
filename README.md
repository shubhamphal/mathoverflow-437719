# Non-Existence of Cut-Length-Minimizing Equidissections Between Equal-Area Triangles (MathOverflow 437719)

This repository contains a self-contained Lean 4 formalization (`Mathoverflow437719.lean`, 9,467 lines) and companion AMS LaTeX paper (`paper/mathoverflow_437719.tex`, `paper/mathoverflow_437719.pdf`, 19 pages) resolving [MathOverflow question 437719](https://mathoverflow.net/questions/437719) (posed by Noah Schweber on January 3, 2023; also noted as open by S. B. Gashkov, *Mat. Prosveshchenie*, Ser. 3, **27** (2021), 193--231) in the negative.

## Main Results

For two equal-area simple polygons `A` and `B` in `Plane = EuclideanSpace ℝ (Fin 2)`, a finite polygonal equidissection `D : Dissection A B` decomposes `A` into finitely many regular closed polygonal regions `D.piece i` with pairwise disjoint interiors that reassemble via Euclidean isometries `D.move i : Plane ≃ᵢ Plane` (allowing reflections as well as arbitrary non-convex or disconnected polygonal pieces) into `B`. Its total interior cut length is

```lean
noncomputable def cost {A B : Set Plane} (D : Dissection A B) : ℝ≥0∞ :=
  (Measure.hausdorffMeasure 1) ((⋃ i, frontier (D.piece i)) \ frontier A)
```

We prove:

- `Mathoverflow437719.mathoverflow_437719` (line 9292, Theorem 1.3): cut-length-minimizing finite polygonal equidissections between equal-area simple polygons in the Euclidean plane do not always exist.
- `Mathoverflow437719.exists_triangles_cost_glb_unattained` (line 9317, Theorem 1.4): the explicit rational-sided equal-area Euclidean triangles `A` of side lengths `(1, 1330133/1336533, 26600/1336533)` and `B` of side lengths `(399/401, 10001/9999, 200/9999)` satisfy `IsGLB (Set.range cost) (ENNReal.ofReal (1 / 99))`, `ENNReal.ofReal (1 / 99) < cost D` for every finite equidissection `D : Dissection A B`, and for every `ε > 0` admit a convex orientation-preserving finite equidissection `D` with `cost D < ENNReal.ofReal (1 / 99 + ε)`.

Both theorems are proved from six fine-grained `mathlib` imports with zero `sorry`, zero computational reflection (`decide` / `native_decide`), zero heartbeat overrides, and depend strictly on the standard foundational axioms `[propext, Classical.choice, Quot.sound]`.

## Repository Layout

- `Mathoverflow437719.lean` — single-module Lean 4 formalization of the disproof and quantitative rational-sided two-triangle theorem.
- `Challenge.lean`, `Solution.lean`, `comparator.json` — pure-Mathlib challenge specification and `comparator` configuration for independent kernel verification.
- `paper/mathoverflow_437719.tex`, `paper/mathoverflow_437719.pdf` — self-contained 19-page `amsart` manuscript.
- `formalization.yaml` — Palomar schema v0.4 metadata and declaration alignment.

## Building and Verification

Requires `leanprover/lean4:v4.35.0-rc2` and `mathlib4` at `v4.35.0-rc2`:

```bash
lake exe cache get
lake build
```

## Authors and License

- Shubham Milind Phal
- Gemini (Google DeepMind)

Licensed under the Apache License, Version 2.0 (see `LICENSE`).
