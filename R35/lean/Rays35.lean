import Project35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

structure Ray (P : Poly) (p t E : ℕ) (v : ℝ) (k : ℕ) : Prop where
  low : Below P (k*p)
  start : P.coeff (k*p) = (-1:ℝ)^k
  endEq : P.natDegree + k*t = E
  high : P.leadingCoeff = (-v)^k

variable {P A B U V : Poly} {p t E h k : ℕ} {v : ℝ} {φ : Form}

theorem Ray.nz (r : Ray P p t E v k) : P ≠ 0 := by
  intro e
  have f := r.start
  rw [e,coeff_zero] at f
  exact (pow_ne_zero k (neg_ne_zero.mpr one_ne_zero)) f.symm

theorem Ray.length (r : Ray P p t E v k) : k*(p+t) ≤ E := by
  have g : k*p ≤ P.natDegree := le_natDegree_of_ne_zero (p:=P) (by
    rw [r.start]; exact pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero))
  rw [mul_add, ←r.endEq]
  exact Nat.add_le_add_right g _

theorem Ray.next (r : Ray P p t E V.leadingCoeff k) (L : Ends A U V p t)
    {N : Poly} (relation : U*N = -(V*P)) :
    Ray N p t E V.leadingCoeff (k+1) := by
  have lo : Below N (p+k*p) := by
    apply below_cancel (below_zero U) (by rw [L.u0]; exact one_ne_zero)
    rw [zero_add,relation]
    intro i hi
    rw [coeff_neg,below_mul L.early r.low i hi,neg_zero]
  have nn : N≠0 := by
    intro z
    rw [z,mul_zero] at relation
    exact neg_ne_zero.mpr (mul_ne_zero L.nz r.nz) relation.symm
  have de := congrArg natDegree relation
  rw [natDegree_mul L.mon.ne_zero nn,natDegree_neg,natDegree_mul L.nz r.nz,L.deg] at de
  have lc := congrArg leadingCoeff relation
  rw [leadingCoeff_mul,L.mon.leadingCoeff,one_mul,leadingCoeff_neg,leadingCoeff_mul,r.high] at lc
  refine ⟨?_,?_,?_,?_⟩
  · rwa [Nat.succ_mul,add_comm]
  · rw [Nat.succ_mul,add_comm (k*p) p,← at_unit L.u0 lo,relation,coeff_neg,
      first_mul L.early r.low,L.vp,r.start,pow_succ]
    ring
  · rw [Nat.succ_mul]
    have := L.tail
    have := r.endEq
    omega
  rw [lc,pow_succ']
  ring

theorem rays (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (hk : k≤h) :
    Ray (track B (A.coeff p) h φ k) p t B.natDegree V.leadingCoeff k := by
  induction k with
  | zero =>
    obtain ⟨z,d,w⟩ := projected_origin H top
    refine ⟨by rw [zero_mul];exact below_zero _,?_,?_,?_⟩
    · rwa [zero_mul,pow_zero]
    · rwa [zero_mul,add_zero]
    rwa [pow_zero]
  | succ k ih =>
    exact (ih (by omega)).next L (project H L.toLine top hk)

theorem weakDegree (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) : h*(p+t) ≤ B.natDegree :=
  (rays H L top le_rfl).length

end Green28R35
