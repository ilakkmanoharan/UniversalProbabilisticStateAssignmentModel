import Std

/-!
UPSAM finite reductions. The integer Hadamard is unnormalised:
the common positive scale does not affect the phase counterexample.
These proofs do not formalise general quantum instruments or biological claims.
-/
namespace UPSAM

abbrev Amp := Int × Int
def plusState : Amp := (1, 1)
def minusState : Amp := (1, -1)
def basisMass (v : Amp) : Int × Int := (v.1 * v.1, v.2 * v.2)
def mix (v : Amp) : Amp := (v.1 + v.2, v.1 - v.2)

theorem same_basis_mass : basisMass plusState = basisMass minusState := by
  decide

theorem opposite_interference :
    basisMass (mix plusState) = (4, 0) ∧
    basisMass (mix minusState) = (0, 4) := by
  decide

theorem phase_separated : basisMass (mix plusState) ≠ basisMass (mix minusState) := by
  decide

theorem phase_blind_decoder_impossible :
    ¬ ∃ f : (Int × Int) → (Int × Int),
        ∀ v : Amp, f (basisMass v) = basisMass (mix v) := by
  intro ⟨f, hf⟩
  have h := congrArg f same_basis_mass
  rw [hf plusState, hf minusState] at h
  exact phase_separated h

theorem basis_zero_mixes : basisMass (mix (1, 0)) = (1, 1) := by
  decide

theorem basis_one_mixes : basisMass (mix (0, 1)) = (1, 1) := by
  decide

def selectBasis (b : Bool) : Amp := if b then (0, 1) else (1, 0)
def project (b : Bool) (v : Amp) : Amp :=
  if b then (0, v.2) else (v.1, 0)

theorem projection_idempotent (b : Bool) (v : Amp) :
    project b (project b v) = project b v := by
  cases b <;> rfl

theorem basis_repeatable (b : Bool) : project b (selectBasis b) = selectBasis b := by
  cases b <;> rfl

def writeA {A B : Type} (a : A) (p : A × B) : A × B := (a, p.2)
def writeB {A B : Type} (b : B) (p : A × B) : A × B := (p.1, b)

theorem independent_writes_commute {A B : Type} (a : A) (b : B) (p : A × B) :
    writeA a (writeB b p) = writeB b (writeA a p) := by
  rfl

theorem pair_records_injective {A B : Type} (p q : A × B)
    (h1 : p.1 = q.1) (h2 : p.2 = q.2) : p = q := by
  exact Prod.ext h1 h2

theorem identity_not_recoverable {P R I : Type}
    (observe : P → R) (identity : P → I) (p q : P)
    (hrecord : observe p = observe q) (hid : identity p ≠ identity q) :
    ¬ ∃ d : R → I, ∀ x, d (observe x) = identity x := by
  intro ⟨d, hd⟩
  have h := congrArg d hrecord
  rw [hd p, hd q] at h
  exact hid h

def sign (b : Bool) : Int := if b then 1 else -1

def chsh (a0 a1 b0 b1 : Bool) : Int :=
  sign a0 * (sign b0 + sign b1) + sign a1 * (sign b0 - sign b1)

theorem chsh_deterministic (a0 a1 b0 b1 : Bool) :
    chsh a0 a1 b0 b1 = 2 ∨ chsh a0 a1 b0 b1 = -2 := by
  cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;> decide

theorem two_branch_mass_preserved (a b c d m n : Nat)
    (h1 : a + b = m) (h2 : c + d = n) :
    (a + c) + (b + d) = m + n := by
  omega

#print axioms same_basis_mass
#print axioms opposite_interference
#print axioms phase_blind_decoder_impossible
#print axioms basis_zero_mixes
#print axioms basis_one_mixes
#print axioms projection_idempotent
#print axioms basis_repeatable
#print axioms independent_writes_commute
#print axioms pair_records_injective
#print axioms identity_not_recoverable
#print axioms chsh_deterministic
#print axioms two_branch_mass_preserved

end UPSAM
