# UPSAM initial verification and claim register

Scope: the discrete finite arithmetic and logical reductions in formal/UPSAM.lean. The full trace and instrument results in the paper are analytic arguments under standard finite-dimensional quantum assumptions. No empirical observations are claimed.

## Lean
- Toolchain pin: leanprover/lean4:v4.19.0.
- Local Lean executable unavailable when preparing the source; no local kernel acceptance or axiom result may be claimed.
- Public CI is configured to check the exact source, print the source SHA-256, Lean version and axiom dependencies. Private workflow deliberately skipped.
- The proof candidates do not use declared axioms, sorry, admit or native_decide. Actual axiom audit must come from Lean.

## Status and mapping
- R1: phase indistinguishability / separation / impossibility of phase-blind decoder: analytic proof; Lean candidate.
- R2: regeneration in ideal two-mode model; projective repeatability: analytic proof; finite Lean candidates.
- R3: general local quantum no-signalling: analytic proof only; finite branch mass arithmetic and coordinate updates are restricted analogues, not the quantum result.
- R4: deterministic CHSH: analytic proof and finite Lean candidate; averaged bound analytic.
- Observer-record coordinate injectivity and identity non-identifiability: analytic proofs, Lean candidates.
- C1–C8: research hypotheses or scoped targets, not verified new physical laws.
- Exact arithmetic checks: see experiments/results.json, reproducible by running experiments/checks.py.
