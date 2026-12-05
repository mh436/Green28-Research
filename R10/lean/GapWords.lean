import RealEncoding

noncomputable section
open Polynomial Green28 Green28R03 Green28R06

namespace Green28R10

/-- Real normalized factors are listed shorter first in the R02 type words. -/
def GapSolves (m n : ℕ) (holes : List ℕ) : Prop :=
  ∀ A B : Poly, Normalized A B → A.natDegree = m → B.natDegree = n →
    (∀ j ∈ holes, (A*B).coeff j = 0) → Binary A ∧ Binary B

def occupied (w : Word) (i : ℕ) : Bool :=
  match w[i]? with
  | some .one | some .frac => true
  | _ => false

private theorem matched_nonzero {A : Poly} {w : Word} {i : ℕ}
    (h : Matches A w) (occ : occupied w i = true) : A.coeff i ≠ 0 := by
  cases e : w[i]? with
  | none => simp [occupied, e] at occ
  | some t =>
    have val := h (i,t) (List.mk_mem_enum_iff_getElem?.2 e)
    cases t with
    | zero => simp [occupied, e] at occ
    | one => rw [show A.coeff i = 1 from val]; exact one_ne_zero
    | frac => exact val.1

/-- Check the two actual letters and their common forbidden product index. -/
def gapHit (holes : List ℕ) (w : Profile) (ij : ℕ × ℕ) : Bool :=
  decide (ij.1 + ij.2 ∈ holes) && occupied w.1 ij.1 && occupied w.2 ij.2

def allHits (holes : List ℕ) : List Profile → List (ℕ × ℕ) → Bool
  | [], [] => true
  | w :: ws, v :: vs => gapHit holes w v && allHits holes ws vs
  | _, _ => false

theorem reject_hits {A B : Poly} (c : Normalized A B) {holes : List ℕ}
    (zero : ∀ j ∈ holes, (A*B).coeff j = 0) {ws : List Profile} {vs : List (ℕ × ℕ)}
    (hits : allHits holes ws vs = true) :
    ∀ w ∈ ws, ¬(Matches A w.1 ∧ Matches B w.2) := by
  induction ws generalizing vs with
  | nil => simp
  | cons w ws ih =>
    cases vs with
    | nil => simp [allHits] at hits
    | cons v vs =>
      simp only [allHits, Bool.and_eq_true] at hits
      obtain ⟨here, tail⟩ := hits
      simp only [gapHit, Bool.and_eq_true, decide_eq_true_eq] at here
      intro w' member matched
      rcases List.mem_cons.mp member with eq | mem
      · subst w'
        exact nonzero_sum A B c.ha c.hb (matched_nonzero matched.1 here.1.2)
          (matched_nonzero matched.2 here.2) (zero _ here.1.1)
      · exact ih tail w' mem matched

end Green28R10
