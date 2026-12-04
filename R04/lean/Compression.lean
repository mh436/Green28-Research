import ProofBase

noncomputable section
open Polynomial Finset Green28 Green28R03

namespace Green28R04

abbrev Columns := Polynomial Poly

/-- Evaluate the outer polynomial at a power of the inner indeterminate. -/
def packColumns (stride : ℕ) (P : Columns) : Poly := P.eval (X^stride)

def RowWidth (P : Columns) (w : ℕ) : Prop := ∀ i, (P.coeff i).natDegree≤w

/-- Separating adjacent rows by more than their width preserves all coefficients. -/
theorem pack_coeff (P : Columns) (w g i r : ℕ) (width : RowWidth P w)
    (separate : w<g) (inside : r<g) :
    (packColumns g P).coeff (g*i+r)=(P.coeff i).coeff r := by
  classical
  let N := max (P.natDegree+1) (i+1)
  have hi : i<N := lt_of_lt_of_le (by omega : i<i+1) (le_max_right _ _)
  have hd : P.natDegree<N := lt_of_lt_of_le (by omega : P.natDegree<P.natDegree+1) (le_max_left _ _)
  rw [packColumns,eval_eq_sum_range' hd,finset_sum_coeff]
  rw [Finset.sum_eq_single i]
  · simp only [← pow_mul,coeff_mul_X_pow',if_pos (Nat.le_add_right _ _),Nat.add_sub_cancel_left]
  · intro j _ ji
    simp only [← pow_mul,coeff_mul_X_pow']
    rcases lt_or_gt_of_ne ji with before|after
    · have bound := Nat.mul_le_mul_left g (Nat.succ_le_of_lt before)
      rw [Nat.mul_succ] at bound
      rw [if_pos (by omega : g*j≤g*i+r)]
      exact coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt (width j) (by omega))
    · have bound := Nat.mul_le_mul_left g (Nat.succ_le_of_lt after)
      rw [Nat.mul_succ] at bound
      rw [if_neg (by omega : ¬ g*j≤g*i+r)]
  · intro absent
    exact False.elim (absent (Finset.mem_range.mpr hi))

theorem pack_property (P : Columns) (w g : ℕ) (width : RowWidth P w) (separate : w<g)
    (S : ℝ → Prop) (zero : S 0) :
    (∀ n,S ((packColumns g P).coeff n)) ↔ ∀ i r,S ((P.coeff i).coeff r) := by
  constructor
  · intro value i r
    by_cases inside : r<g
    · rw [← pack_coeff P w g i r width separate inside]
      exact value _
    · rw [coeff_eq_zero_of_natDegree_lt (p:=P.coeff i) (lt_of_le_of_lt (width i) (by omega))]
      exact zero
  · intro value n
    have inside := Nat.mod_lt n (by omega : 0<g)
    have id : g*(n/g)+n%g=n := by simpa only [Nat.add_comm] using Nat.mod_add_div n g
    rw [← id,pack_coeff P w g (n/g) (n%g) width separate inside]
    exact value _ _

theorem width_product (P Q : Columns) (a b : ℕ) (hp : RowWidth P a) (hq : RowWidth Q b) :
    RowWidth (P*Q) (a+b) := by
  intro i
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro r over
  rw [coeff_mul,finset_sum_coeff]
  apply Finset.sum_eq_zero
  intro p _
  apply coeff_eq_zero_of_natDegree_lt
  exact lt_of_le_of_lt (le_trans (natDegree_mul_le) (Nat.add_le_add (hp _) (hq _))) over

private theorem pack_nonzero (P : Columns) (w g : ℕ) (width : RowWidth P w) (sep : w<g)
    (nz : P≠0) : packColumns g P≠0 := by
  intro z
  have t := (pack_property P w g width sep (· = 0) rfl).1 (by simp [z])
  apply nz
  ext i r
  simpa using t i r

theorem pack_degree_bound (P : Columns) (m w g : ℕ) (width : RowWidth P w)
    (sep : w<g) (dm : P.natDegree≤m) : (packColumns g P).natDegree≤g*m+w := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro n large
  let i := n/g
  let r := n%g
  have split : g*i+r=n := by simpa only [i,r,Nat.add_comm] using Nat.mod_add_div n g
  have inside : r<g := Nat.mod_lt n (by omega)
  rw [← split,pack_coeff P w g i r width sep inside]
  by_cases beyond : m<i
  · rw [coeff_eq_zero_of_natDegree_lt (p:=P) (by omega : P.natDegree<i),coeff_zero]
  · have ord := Nat.mul_le_mul_left g (show i≤m by omega)
    exact coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt (width i) (by omega))

/-- Transfer an individual factorization with separated coefficient rows to a finite
degree test. No change to the real coefficients or the convolution weights occurs. -/
theorem compressed_factorization (P Q : Columns) (a b m l g t K : ℕ)
    (wp : RowWidth P a) (wq : RowWidth Q b) (pd : P.natDegree≤m) (qd : Q.natDegree≤l)
    (original : a+b<g) (target : a+b<t) (bound : t*(m+l)+(a+b)≤K)
    (base : Green28R02.FairThrough K) (ma : (packColumns g P).Monic) (mb : (packColumns g Q).Monic)
    (ha : Nonneg (packColumns g P)) (hb : Nonneg (packColumns g Q))
    (bf : Binary (packColumns g P*packColumns g Q)) :
    Binary (packColumns g P) ∧ Binary (packColumns g Q) := by
  have w := width_product P Q a b wp wq
  have mul (s : ℕ) : packColumns s (P*Q)=packColumns s P*packColumns s Q := by simp [packColumns]
  have transfer (C : Columns) (k : ℕ) (wk : RowWidth C k) (kg : k<g) (kt : k<t)
      (S : ℝ → Prop) (z : S 0) :
      (∀ n,S ((packColumns g C).coeff n)) ↔ ∀ n,S ((packColumns t C).coeff n) :=
    (pack_property C k g wk kg S z).trans (pack_property C k t wk kt S z).symm
  have ng := transfer P a wp (by omega) (by omega)
  have nh := transfer Q b wq (by omega) (by omega)
  have cf : Binary (packColumns t (P*Q)) := (transfer _ _ w original target Bit (Or.inl rfl)).1 (mul g ▸ bf)
  have nnA : Nonneg (packColumns t P) := (ng (0≤·) le_rfl).1 ha
  have nnB : Nonneg (packColumns t Q) := (nh (0≤·) le_rfl).1 hb
  have ua := (ng (·≤1) zero_le_one).1 (coeff_bound _ _ mb ha hb bf)
  have ub := (nh (·≤1) zero_le_one).1 (coeff_bound _ _ ma hb ha (by rwa [mul_comm]))
  have pz : P≠0 := by rintro rfl; exact ma.ne_zero (by simp [packColumns])
  have qz : Q≠0 := by rintro rfl; exact mb.ne_zero (by simp [packColumns])
  have nA := pack_nonzero P a t wp (by omega) pz
  have nB := pack_nonzero Q b t wq (by omega) qz
  have bit := cf ((packColumns t P).natDegree+(packColumns t Q).natDegree)
  rw [mul,coeff_mul_degree_add_degree] at bit
  have nonzero := mul_ne_zero (leadingCoeff_ne_zero.mpr nA) (leadingCoeff_ne_zero.mpr nB)
  have mon := one_pair (nnA _) (nnB _) (ua _) (ub _) (bit.resolve_left nonzero)
  have total := pack_degree_bound (P*Q) (m+l) (a+b) t w target ((natDegree_mul_le).trans (Nat.add_le_add pd qd))
  have bins := base _ cf (total.trans bound) _ _ mon.1 mon.2 nnA nnB (mul t).symm
  exact ⟨(ng Bit (Or.inl rfl)).2 bins.1,(nh Bit (Or.inl rfl)).2 bins.2⟩

end Green28R04
