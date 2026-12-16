import Green28.RealWindows
import Mathlib.Tactic.LinearCombination

noncomputable section
open Polynomial Finset Green28
namespace Green28R32

def Below (P : Poly) (n : ℕ) : Prop := ∀ i<n, P.coeff i=0

theorem below_mul {P Q : Poly} {p q : ℕ} (a : Below P p) (b : Below Q q) :
    Below (P*Q) (p+q) := by
  intro i hi
  rw [coeff_mul]
  apply Finset.sum_eq_zero
  rintro ⟨x,y⟩ h
  have e : x+y=i:=Finset.mem_antidiagonal.mp h
  by_cases l : x<p
  · exact mul_eq_zero_of_left (a _ l) _
  exact mul_eq_zero_of_right _ (b _ (by omega))

theorem first_mul {P Q : Poly} {p q : ℕ} (a : Below P p) (b : Below Q q) :
    (P*Q).coeff (p+q)=P.coeff p*Q.coeff q := by
  rw [coeff_mul]
  apply Finset.sum_eq_single_of_mem (p,q) (Finset.mem_antidiagonal.mpr rfl)
  rintro ⟨x,y⟩ h ne
  have e : x+y=p+q:=Finset.mem_antidiagonal.mp h
  by_cases l : x<p
  · exact mul_eq_zero_of_left (a _ l) _
  have r : y<q:=by
    by_contra! bad
    exact ne (Prod.ext (show x=p by omega) (show y=q by omega))
  exact mul_eq_zero_of_right _ (b _ r)

theorem below_cancel {P Q : Poly} {p q : ℕ} (a : Below P p) (top : P.coeff p≠0)
    (h : Below (P*Q) (p+q)) : Below Q q := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro l
    have prev : Below Q i:=fun j jlt => ih _ jlt (by omega)
    exact (mul_eq_zero.mp ((first_mul a prev).symm.trans (h _ (by omega)))).resolve_left top

theorem below_zero (P : Poly) : Below P 0 := fun _ h => by omega

theorem at_unit {P Q : Poly} {n : ℕ} (u : P.coeff 0=1) (z : Below Q n) :
    (P*Q).coeff n=Q.coeff n := by
  simpa only [zero_add,u,one_mul] using first_mul (below_zero P) z

theorem shift_read (P : Poly) (m i : ℕ) :
    (X^m*P).coeff (m+i)=P.coeff i := by
  rw [coeff_X_pow_mul',if_pos (by omega),show m+i-m=i by omega]

theorem shift_low (P : Poly) (m : ℕ) : Below (X^m*P) m := by
  intro i l
  rw [coeff_X_pow_mul',if_neg (by omega)]

theorem shift_bit {P : Poly} (b : Binary P) (m : ℕ) : Binary (X^m*P) := by
  intro i
  rw [coeff_X_pow_mul']
  split
  · exact b _
  exact Or.inl rfl

theorem square_row {L M N : Poly} {k : ℕ} (l : L.coeff 0=1) (m : M.coeff 0=1)
    (same : ∀ i<k, M.coeff i=L.coeff i ∧ M.coeff i=N.coeff i) :
    (M^2-L*N).coeff k=2*M.coeff k-L.coeff k-N.coeff k := by
  have a : Below (M-L) k:=fun i h => by rw [coeff_sub,(same i h).1,sub_self]
  have b : Below (M-N) k:=fun i h => by rw [coeff_sub,(same i h).2,sub_self]
  rw [show M^2-L*N=M*(M-L)+L*(M-N) by ring,coeff_add,at_unit m a,at_unit l b,coeff_sub,coeff_sub]
  ring

theorem three_rows {L M N : Poly} {k : ℕ} (l : L.coeff 0=1) (m : M.coeff 0=1)
    (bl : Binary L) (bm : Binary M) (bn : Binary N) (low : Below (M^2-L*N) k) :
    (∀ i<k, M.coeff i=L.coeff i ∧ M.coeff i=N.coeff i) ∧
    (M^2-L*N).coeff k=2*M.coeff k-L.coeff k-N.coeff k := by
  suffices common : ∀ i<k, M.coeff i=L.coeff i ∧ M.coeff i=N.coeff i from
    ⟨common,square_row l m common⟩
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro lt
    have eq:=square_row (N:=N) (k:=i) l m (fun j jlt=>ih _ jlt (by omega))
    rw [low _ lt] at eq
    rcases bl i with x|x <;> rcases bm i with y|y <;> rcases bn i with z|z <;>
      constructor <;> linarith only [eq,x,y,z]

end Green28R32
