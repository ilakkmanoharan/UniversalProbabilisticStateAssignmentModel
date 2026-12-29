# UPSAM verification and claim register

Scope: discrete finite arithmetic and logical reductions in formal/UPSAM.lean. The general trace and quantum instrument results in the paper are analytic arguments under standard finite-dimensional quantum assumptions. No empirical observations are claimed.

## Original Lean verification receipt
- Outcome: SUCCESS; all 13 theorem declarations compiled on Lean 4.19.0 (Lean commit 6caaee842e94).
- Repository: https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel
- Verified commit: c36060b79a80eae1e8979f0fb9dd784bcb11581b
- Run: https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/actions/runs/52435825107
- Job ID: 162206540025 (conclusion success).
- Checker timestamp: 2026-12-29T02:48:00.0810013Z through 2026-12-29T02:48:00.0823128Z (28 Dec 2026, 8:48 PM CST).
- Source SHA-256, printed by runner and independently checked locally: 293e5a147862b5a5b179cd5d78a9ca58a29fa490c7bff72b9573e57d80e9d4ee
- No custom axiom declarations, sorry, admit or native_decide found in source. Workflow checked the source and completed successfully.
- Private backup workflow deliberately skips paid/private compute; it carries the byte-identical verified source.
- No local Lean executable was available; verification evidence is the public GitHub Actions job, not a local run.

## Exact axiom output from the original GitHub Actions job
```text
'UPSAM.same_basis_mass' does not depend on any axioms
'UPSAM.opposite_interference' does not depend on any axioms
'UPSAM.phase_blind_decoder_impossible' does not depend on any axioms
'UPSAM.basis_zero_mixes' does not depend on any axioms
'UPSAM.basis_one_mixes' does not depend on any axioms
'UPSAM.projection_idempotent' does not depend on any axioms
'UPSAM.basis_repeatable' does not depend on any axioms
'UPSAM.independent_writes_commute' does not depend on any axioms
'UPSAM.pair_records_injective' does not depend on any axioms
'UPSAM.identity_not_recoverable' does not depend on any axioms
'UPSAM.chsh_deterministic' does not depend on any axioms
'UPSAM.two_branch_mass_preserved' depends on axioms: [propext, Quot.sound]
```

Twelve explicitly audited declarations. The remaining declaration, phase_separated,
compiled and is used directly by the axiom-free phase_blind_decoder_impossible proof.
Its dependency list was not printed separately.

## Reduction mapping
- R1: phase indistinguishability / separation / impossibility of phase-blind decoder: analytic proof and checked finite Lean reductions.
- R2: regenerated basis superposition; projective repeatability: analytic proof and checked finite Lean reductions.
- R3: general local quantum no-signalling: analytic proof only; finite branch mass arithmetic and coordinate updates are restricted analogues, not that quantum result.
- R4: deterministic CHSH: checked finite Lean theorem; averaged bound analytic.
- Observer-record coordinate injectivity and identity non-identifiability: checked Lean theorems.
- C1–C8: research hypotheses or scoped targets, not verified new physical laws.
- Exact Python synthetic arithmetic: PASS, 1,594 cases, independently repeated in CI. See experiments/results.json.
