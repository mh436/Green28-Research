import Bridge34
import Registry34

noncomputable section
open Polynomial Green28
namespace Green28R34

def joint (z : Letter) : Bool :=
  z.u == 0 && z.v == 1 && z.w == 1 && z.q == 1 && z.r == 0
def high (z : Letter) : Bool := z.q == 1 && z.r == 1
def doubled (z : Letter) : Bool := z.w == -1 && z.q == 0 && z.r == 2

/-- At the first discrepancy from X^p only the previous, current, and
    next letters matter. The Boolean parameter permits a second quiet step. -/
def jumpLaw (t : Row) (allow : Bool) : Bool :=
  (alphabet t).all fun y => (alphabet t).all fun z => (alphabet t).all fun w =>
    let δ := z.v - y.u
    if z.r == T t y && z.q - D t y == δ && w.r - T t z == δ then
      (!high y) &&
      (if joint y then allow && high z && (δ == 0) else true) &&
      (if δ == 0 then true else joint z && doubled w)
    else true

set_option maxHeartbeats 1600000 in
set_option maxRecDepth 4096 in
theorem local_laws : jumpLaw row04 false = true ∧ jumpLaw row05 true = true := by
  constructor <;> rfl

variable {t : Row} {allow : Bool}

def residual (a : Trace t) : ZP := a.b.V - X^a.p * a.b.U

theorem Trace.jump (a : Trace t) (test : jumpLaw t allow = true) {m : ℕ} (hm : 0 < m)
    (lo : Low (residual a) (m+a.p)) :
    high (a.L m) ≠ true ∧
    (a.L m = touch → allow = true ∧ high (a.L (m+a.p)) = true ∧
      (residual a).coeff (m+a.p) = 0) ∧
    ((residual a).coeff (m+a.p) ≠ 0 → joint (a.L (m+a.p)) = true ∧
      doubled (a.L (m+a.p+a.p)) = true) := by
  have hp := a.hp
  have tp : a.b.T.coeff a.p = 1 := by simp [a.tail,a.first,T,touch]
  obtain ⟨q,r,f⟩ := readings (W:=X^a.p) a.low tp (n:=m+a.p) lo
  have r0 := r (m+a.p) (by omega)
  rw [coeff_sub, a.r, coeff_X_pow_mul, a.tail,sub_eq_zero] at r0
  rw [coeff_sub,a.q,coeff_X_pow_mul,a.data,coeff_sub,a.v,coeff_X_pow_mul,a.u] at q
  rw [coeff_sub,a.r,coeff_X_pow_mul,a.tail,coeff_sub,a.v,coeff_X_pow_mul,a.u] at f
  unfold jumpLaw at test
  have b := List.all_eq_true.mp test _ (a.legal m hm)
  have c := List.all_eq_true.mp b _ (a.legal (m+a.p) (by omega))
  have h := List.all_eq_true.mp c _ (a.legal (m+a.p+a.p) (by omega))
  simp only [r0,q,f,beq_self_eq_true,Bool.true_and,if_true,Bool.and_eq_true] at h
  unfold residual
  rw [coeff_sub,a.v,coeff_X_pow_mul,a.u]
  refine ⟨?_,?_,?_⟩
  · intro hh
    have z := h.1.1
    simp [hh] at z
  · intro eq
    have j : joint (a.L m) = true := by rw [eq]; rfl
    have d := h.1.2
    rw [if_pos j] at d
    simp only [Bool.and_eq_true, beq_iff_eq] at d
    exact ⟨d.1.1,d.1.2,d.2⟩
  · intro ne
    have d := h.2
    rw [if_neg (mt (beq_iff_eq _ _).mp ne)] at d
    simpa only [Bool.and_eq_true] using d

theorem Trace.next_joint (a : Trace t) (test : jumpLaw t allow = true) :
    ∃ n, a.p < n ∧ n < 3*a.p ∧ n ≠ 2*a.p ∧ (allow = false → n < 2*a.p) ∧
      Low (residual a) n ∧ joint (a.L n) = true ∧ doubled (a.L (n+a.p)) = true := by
  have hp := a.hp
  have init : Low (residual a) (a.p+1) := by
    intro i hi
    unfold residual
    rw [coeff_sub,coeff_X_pow_mul']
    split
    · rw [show i = a.p by omega,Nat.sub_self,a.b.u,a.v,a.first]; rfl
    · rw [a.quiet i (by omega), sub_zero]
  have ex : ∃ i, i < 3*a.p ∧ (residual a).coeff i ≠ 0 := by
    by_contra h
    have lo : Low (residual a) (3*a.p) := fun i hi =>
      by by_contra ne; exact h ⟨i,hi,ne⟩
    have first := (a.jump test hp (fun i hi => lo i (by omega))).2.1 a.first
    have second := a.jump test (m:=a.p+a.p) (by omega) (fun i hi => lo i (by omega))
    exact second.1 first.2.1
  let n := Nat.find ex
  have sol : n < 3*a.p ∧ (residual a).coeff n ≠ 0 := Nat.find_spec ex
  have lo : Low (residual a) n := fun i hi => by
    by_contra ne
    exact hi.not_le (Nat.find_min' ex ⟨lt_trans hi sol.1, ne⟩)
  have gt : a.p < n := by
    by_contra h
    exact sol.2 (init n (by omega))
  have step := a.jump test (m:=n-a.p) (by omega) (by rwa [Nat.sub_add_cancel gt.le])
  rw [Nat.sub_add_cancel gt.le] at step
  have small (le : 2*a.p ≤ n) : allow = true ∧ (residual a).coeff (2*a.p) = 0 := by
    have f := (a.jump test hp (fun i hi => lo i (by omega))).2.1 a.first
    rw [two_mul]
    exact ⟨f.1,f.2.2⟩
  refine ⟨n,gt,sol.1,?_,?_,lo,step.2.2 sol.2⟩
  · intro e
    exact sol.2 (e.symm ▸ (small e.ge).2)
  · intro no
    by_contra h
    exact Bool.false_ne_true (no.symm.trans (small (not_lt.mp h)).1)

end Green28R34
