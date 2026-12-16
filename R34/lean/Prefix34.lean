import Green28.RealWindows
import Mathlib.Tactic.Ring

noncomputable section
open Polynomial Finset
namespace Green28R34

abbrev ZP := Polynomial ℤ
def Low (A : ZP) (n : ℕ) : Prop := ∀ i < n, A.coeff i = 0

theorem firstProduct {A B : ZP} {r s : ℕ} (a : Low A r) (b : Low B s) :
    Low (A * B) (r+s) ∧ (A*B).coeff (r+s) = A.coeff r * B.coeff s := by
  constructor
  · intro i hi
    rw [coeff_mul]
    apply sum_eq_zero
    rintro ⟨x,y⟩ h
    have e : x+y=i := mem_antidiagonal.mp h
    change A.coeff x * B.coeff y = 0
    by_cases hx : x < r
    · rw [a _ hx, zero_mul]
    rw [b _ (show y < s by omega), mul_zero]
  · rw [coeff_mul, sum_eq_single (r,s)]
    · rintro ⟨x,y⟩ h ne
      have e : x+y=r+s := mem_antidiagonal.mp h
      change A.coeff x * B.coeff y = 0
      by_cases hx : x < r
      · rw [a _ hx, zero_mul]
      have hy : y < s := by
        by_contra h'
        exact ne (Prod.ext (show x = r by omega) (show y = s by omega))
      rw [b _ hy, mul_zero]
    · exact fun h => False.elim (h (mem_antidiagonal.mpr rfl))

theorem transmit {U J E D : ZP} {r s : ℕ} (u : U.coeff 0 = 1)
    (eq : U*J = E*D) (e : Low E r) (d : Low D s) :
    Low J (r+s) ∧ J.coeff (r+s) = E.coeff r * D.coeff s := by
  obtain ⟨h,g⟩ := firstProduct e d
  rw [← eq] at h g
  have atHead (i : ℕ) (w : Low J i) : (U*J).coeff i = J.coeff i := by
    simpa [u] using (firstProduct (A:=U) (r:=0) (fun n hn => by omega) w).2
  have lo : Low J (r+s) := by
    intro i
    induction i using Nat.strong_induction_on with
    | h i ih =>
      intro hi
      rw [← atHead i (fun j hj => ih j hj (lt_trans hj hi))]
      exact h _ hi
  exact ⟨lo, (atHead _ lo).symm.trans g⟩

/-- No formal division is required. W is a candidate prefix of V/U. -/
structure System34 where
  U : ZP
  V : ZP
  Q : ZP
  R : ZP
  D : ZP
  T : ZP
  u : U.coeff 0 = 1
  d : D.coeff 0 = 1
  q : U*Q = V*D
  r : U*R = V*T

def State (b : System34) (W : ZP) (n : ℕ) := Low (b.V-W*b.U) n

theorem readings {b : System34} {p n : ℕ} {W : ZP}
    (t : Low b.T p) (tp : b.T.coeff p = 1) (h : State b W n) :
    (b.Q-W*b.D).coeff n = (b.V-W*b.U).coeff n ∧
    Low (b.R-W*b.T) (n+p) ∧
    (b.R-W*b.T).coeff (n+p) = (b.V-W*b.U).coeff n := by
  have eq : b.U*(b.Q-W*b.D) = (b.V-W*b.U)*b.D := by
    rw [mul_sub, b.q]; ring
  have er : b.U*(b.R-W*b.T) = (b.V-W*b.U)*b.T := by
    rw [mul_sub, b.r]; ring
  have qr := (transmit b.u eq h (s:=0) (fun i hi => by omega)).2
  have rr := transmit b.u er h t
  rw [tp, mul_one] at rr
  rw [b.d, mul_one, Nat.add_zero] at qr
  exact ⟨qr,rr⟩

def mask (p : ℕ) : List ℤ → ZP
  | [] => 0
  | c::cs => X^p * (C c + mask p cs)

theorem maskAppend (p : ℕ) (cs : List ℤ) (z : ℤ) :
    mask p (cs ++ [z]) = mask p cs + X^((cs.length+1)*p) * C z := by
  induction cs with
  | nil => simp [mask]
  | cons c cs ih =>
    change X^p * (C c + mask p (cs ++ [z])) = _
    rw [ih, List.length_cons]
    change _ = X^p * (C c + mask p cs) + X^((cs.length+1+1)*p) * C z
    rw [Nat.succ_mul (cs.length+1), pow_add]
    ring

theorem advance {b : System34} {p n : ℕ} {cs : List ℤ}
    (h : State b (mask p cs) n) (hn : n = (cs.length+1)*p) (z : ℤ)
    (hz : z = (b.V-mask p cs*b.U).coeff n) :
    State b (mask p (cs++[z])) (n+1) := by
  intro i hi
  rw [maskAppend, ← hn, add_mul, ← sub_sub, coeff_sub, mul_assoc, coeff_X_pow_mul']
  split
  · have e : i=n := by omega
    subst i
    rw [← hz, Nat.sub_self, coeff_C_mul, b.u, mul_one, sub_self]
  · rw [sub_zero]
    exact h i (by omega)

end Green28R34
