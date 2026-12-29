# Universal Probabilistic State Assignment Model (UPSAM)

Exploratory research by Ilakkuvaselvi Manoharan, 28 December 2026.

The model investigates quantum states and measurement records through a computational-variable analogy, with observer-relative readouts and constrained biological state spaces. It separates established quantum theory, analytic reductions and speculative hypotheses. It does not assert that observation creates existence or that personal identity survives death.

- [Research paper (Markdown)](UPSAM_Research_Paper.md)
- [Research paper (PDF)](UPSAM_Research_Paper.pdf)
- [Lean-verified finite reductions](formal/UPSAM.lean)
- [Verification audit](VERIFICATION.md)
- [Exact finite checks](experiments/checks.py)
- [Recorded synthetic results](experiments/results.json)

Run the tests with `python3 experiments/checks.py`; install the pinned Lean 4 toolchain and run `lean formal/UPSAM.lean`. Public CI verified all 13 theorem declarations in [run 52435825107](https://github.com/ilakkmanoharan/UniversalProbabilisticStateAssignmentModel/actions/runs/52435825107); the private mirror's workflow is skipped to avoid unnecessary private-run compute.

The manuscript is intended for CC BY 4.0 distribution; accompanying scripts are supplied as research reproducibility materials. No real experimental dataset is included. See the manuscript for attribution and AI-assistance disclosure.
