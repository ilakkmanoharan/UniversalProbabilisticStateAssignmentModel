import Mathlib

open scoped Matrix BigOperators ComplexOrder Kronecker
namespace UPSAMKraus

variable {n k : Type*} [Fintype n] [Fintype k]

noncomputable def krausMap (K : k → Matrix n n ℂ) (ρ : Matrix n n ℂ) : Matrix n n ℂ :=
  ∑ i, K i * ρ * (K i)ᴴ

theorem kraus_positive (K : k → Matrix n n ℂ) (ρ : Matrix n n ℂ)
    (hρ : ρ.PosSemidef) : (krausMap K ρ).PosSemidef := by
  classical
  have h (s : Finset k) : (∑ i ∈ s, K i * ρ * (K i)ᴴ).PosSemidef := by
    induction s using Finset.induction_on with
    | empty => simpa using (Matrix.PosSemidef.zero : (0 : Matrix n n ℂ).PosSemidef)
    | @insert i s hi ih =>
      rw [Finset.sum_insert hi]
      exact (hρ.mul_mul_conjTranspose_same (K i)).add ih
  exact h Finset.univ

theorem kraus_trace_formula (K : k → Matrix n n ℂ) (ρ : Matrix n n ℂ) :
    Matrix.trace (krausMap K ρ) = Matrix.trace ((∑ i, (K i)ᴴ * K i) * ρ) := by
  classical
  calc
    Matrix.trace (krausMap K ρ) = ∑ i, Matrix.trace (K i * ρ * (K i)ᴴ) := by
      simp [krausMap]
    _ = ∑ i, Matrix.trace ((K i)ᴴ * K i * ρ) := by
      apply Finset.sum_congr rfl
      intro i hi
      exact Matrix.trace_mul_cycle (K i) ρ ((K i)ᴴ)
    _ = Matrix.trace ((∑ i, (K i)ᴴ * K i) * ρ) := by
      rw [Finset.sum_mul, Matrix.trace_sum]

theorem kraus_trace_preserving [DecidableEq n] (K : k → Matrix n n ℂ)
    (hK : (∑ i, (K i)ᴴ * K i) = 1) (ρ : Matrix n n ℂ) :
    Matrix.trace (krausMap K ρ) = Matrix.trace ρ := by
  rw [kraus_trace_formula, hK, one_mul]

theorem kraus_density_preserving [DecidableEq n] (K : k → Matrix n n ℂ)
    (hK : (∑ i, (K i)ᴴ * K i) = 1) (ρ : Matrix n n ℂ)
    (hρ : ρ.PosSemidef) (htr : Matrix.trace ρ = 1) :
    (krausMap K ρ).PosSemidef ∧ Matrix.trace (krausMap K ρ) = 1 :=
  ⟨kraus_positive K ρ hρ, (kraus_trace_preserving K hK ρ).trans htr⟩

#print axioms kraus_positive
#print axioms kraus_trace_formula
#print axioms kraus_trace_preserving
#print axioms kraus_density_preserving
end UPSAMKraus
