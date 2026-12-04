import Green28.CoefficientWindows
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

noncomputable section

open Polynomial Finset

namespace Green28

abbrev Poly := Polynomial ℝ

def Binary (F : Poly) : Prop := ∀ n, F.coeff n = 0 ∨ F.coeff n = 1
def Nonneg (F : Poly) : Prop := ∀ n, 0 ≤ F.coeff n
def Fair (F : Poly) : Prop :=
  ∀ A B : Poly, A.Monic → B.Monic → Nonneg A → Nonneg B →
    A * B = F → Binary A ∧ Binary B

/-- Keep just those monomials whose exponents satisfy the predicate. -/
def cut (F : Poly) (keep : ℕ → Prop) : Poly := by
  classical
  exact ⟨F.toFinsupp.filter keep⟩


open Classical in
@[simp] theorem coeff_cut (F : Poly) (keep : ℕ → Prop) (n : ℕ) :
    (cut F keep).coeff n = if keep n then F.coeff n else 0 := by
  classical
  simp [cut, Polynomial.coeff_ofFinsupp, Finsupp.filter_apply, Polynomial.toFinsupp_apply]

/-- Discard exponents below t, and subtract t from each remaining exponent. -/
def down (F : Poly) (t : ℕ) : Poly :=
  ⟨Finsupp.comapDomain (fun i : ℕ => i + t) F.toFinsupp
    (fun _ _ _ _ h => Nat.add_right_cancel h)⟩

@[simp] theorem coeff_down (F : Poly) (t i : ℕ) :
    (down F t).coeff i = F.coeff (i+t) := by
  simp [down, Polynomial.coeff_ofFinsupp, Finsupp.comapDomain_apply, Polynomial.toFinsupp_apply]

theorem raise_down (F : Poly) (t : ℕ) :
    X ^ t * down F t = cut F (t ≤ ·) := by
  ext n
  rw [coeff_X_pow_mul', coeff_cut]
  by_cases h : t ≤ n <;> simp [h, Nat.sub_add_cancel]

/-- Equality of selected support pairs implies an equality of real polynomials. -/
theorem cut_mul (A B : Poly) (E G H : ℕ → Prop)
    (h : ∀ i j, A.coeff i ≠ 0 → B.coeff j ≠ 0 → (E (i+j) ↔ G i ∧ H j)) :
    cut (A*B) E = cut A G * cut B H := by
  classical
  ext n
  rw [coeff_cut, coeff_mul, coeff_mul]
  by_cases he : E n
  · rw [if_pos he]
    apply Finset.sum_congr rfl
    intro ij hij
    obtain ⟨i, j⟩ := ij
    have hs : i + j = n := Finset.mem_antidiagonal.mp hij
    by_cases ha : A.coeff i = 0
    · simp [coeff_cut, ha]
    by_cases hb : B.coeff j = 0
    · simp [coeff_cut, hb]
    obtain ⟨hg, hh⟩ := (h i j ha hb).mp (hs ▸ he)
    simp [coeff_cut, hg, hh]
  · rw [if_neg he]
    symm
    apply Finset.sum_eq_zero
    intro ij hij
    obtain ⟨i,j⟩ := ij
    have hs : i + j = n := Finset.mem_antidiagonal.mp hij
    by_cases ha : A.coeff i = 0
    · simp [coeff_cut, ha]
    by_cases hb : B.coeff j = 0
    · simp [coeff_cut, hb]
    have hn : ¬ (G i ∧ H j) := fun hh => he (hs ▸ (h i j ha hb).mpr hh)
    by_cases hg : G i
    · have hh : ¬ H j := fun hh => hn ⟨hg, hh⟩
      simp [coeff_cut, hh]
    · simp [coeff_cut, hg]

theorem term_le_coeff (A B : Poly) (ha : Nonneg A) (hb : Nonneg B) (i j : ℕ) :
    A.coeff i * B.coeff j ≤ (A*B).coeff (i+j) := by
  rw [coeff_mul]
  exact Finset.single_le_sum
    (f := fun z : ℕ × ℕ => A.coeff z.1 * B.coeff z.2)
    (fun z _ => mul_nonneg (ha z.1) (hb z.2))
    (Finset.mem_antidiagonal.mpr rfl : (i,j) ∈ Finset.antidiagonal (i+j))

theorem nonzero_sum (A B : Poly) (ha : Nonneg A) (hb : Nonneg B) {i j : ℕ}
    (hi : A.coeff i ≠ 0) (hj : B.coeff j ≠ 0) : (A*B).coeff (i+j) ≠ 0 := by
  exact ne_of_gt (lt_of_lt_of_le (mul_pos (lt_of_le_of_ne (ha i) (Ne.symm hi))
    (lt_of_le_of_ne (hb j) (Ne.symm hj))) (term_le_coeff A B ha hb i j))

/-- In a crossing factorization, the two short polynomials in the paper are
    genuine products. The gap is imposed only on nonzero product coefficients. -/
theorem real_windows (A B : Poly) (d L k b s p q : ℕ)
    (hL : L+k = 2*d) (hsep : 2*k < d) (hb : b+p = d) (hs : s+q = d)
    (hcross : L ≤ s+b) (hM : A.natDegree = L+p) (hB : B.natDegree = b)
    (ha : Nonneg A) (hc : Nonneg B) (hb0 : B.coeff 0 ≠ 0)
    (hbottom : B.coeff b ≠ 0) (hspos : A.coeff s ≠ 0)
    (hmax : ∀ i, A.coeff i ≠ 0 → i ≤ d → i ≤ s)
    (hgap : ∀ n, (A*B).coeff n ≠ 0 → n ≤ d ∨ L ≤ n) :
    cut (A*B) (· ≤ k) = cut A (· ≤ p) * cut B (· ≤ q) ∧
    down (A*B) (L+d-k) = down A L * down B (L-d) := by
  have hpair (i j : ℕ) (hai : A.coeff i ≠ 0) (hbj : B.coeff j ≠ 0) :
      (i+j ≤ k ↔ i ≤ p ∧ j ≤ q) ∧ (L+d-k ≤ i+j ↔ L ≤ i ∧ L-d ≤ j) := by
    have hi := le_natDegree_of_ne_zero hai
    have hj := le_natDegree_of_ne_zero hbj
    rw [hM] at hi
    rw [hB] at hj
    have hiGap := hgap (i+0) (nonzero_sum A B ha hc hai hb0)
    have hside : i ≤ s ∨ L ≤ i := hiGap.imp (fun h => hmax i hai (by omega)) (by omega)
    have hbi := hgap (i+b) (nonzero_sum A B ha hc hai hbottom)
    have hsj := hgap (s+j) (nonzero_sum A B ha hc hspos hbj)
    have hh := isolate_windows d L k b s p q i j hL hsep hb hs hcross hi hj hside hbi hsj
    exact ⟨hh.1, by omega⟩
  have htop := cut_mul A B (L+d-k ≤ ·) (L ≤ ·) (L-d ≤ ·)
    (fun i j ai bj => (hpair i j ai bj).2)
  refine ⟨cut_mul A B (· ≤ k) (· ≤ p) (· ≤ q) (fun i j ai bj => (hpair i j ai bj).1), ?_⟩
  have ht : L+d-k = L+(L-d) := by omega
  apply (Polynomial.isRegular_X_pow (R := ℝ) (L+d-k)).1
  calc
    X ^ (L+d-k) * down (A*B) (L+d-k) = cut (A*B) (L+d-k ≤ ·) := raise_down _ _
    _ = cut A (L ≤ ·) * cut B (L-d ≤ ·) := htop
    _ = X ^ (L+d-k) * (down A L * down B (L-d)) := by
      rw [← raise_down, ← raise_down, ht, pow_add]
      ac_rfl

#print axioms real_windows

end Green28
