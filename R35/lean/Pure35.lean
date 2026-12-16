import Rays35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {P A B U V : Poly} {p t h k : ℕ} {φ : Form}

def Z (p : ℕ) : Poly := -X^p

theorem powZ (p k : ℕ) : Z p ^ k = C ((-1:ℝ)^k) * X^(k*p) := by
  rw [map_pow,map_neg,map_one,Nat.mul_comm k p,pow_mul,←mul_pow]
  simp [Z]

theorem signSq (k : ℕ) : (-1:ℝ)^k * (-1:ℝ)^k = 1 := by
  rw [←mul_pow];simp

theorem pureLast (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (eq : h*(p+t)=B.natDegree) :
    track B (A.coeff p) h φ h = Z p ^ h := by
  have r := rays H L top le_rfl
  have d := r.endEq
  rw [mul_add] at eq
  ext i
  rw [powZ,coeff_C_mul,coeff_X_pow]
  split
  · next e => rw [e,r.start,mul_one]
  rw [mul_zero]
  rcases lt_or_ge i (h*p) with l|l
  · exact r.low i l
  exact coeff_eq_zero_of_natDegree_lt (by omega)

theorem stripZ (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (le : k≤h) :
    ∃ P : Poly, track B (A.coeff p) h φ k = Z p ^ k * P ∧
      P.coeff 0=1 ∧ ∀ i, ∃ q : ℚ, P.coeff i=(q:ℝ) := by
  have r := rays H L top le
  obtain ⟨W,e⟩ := (X_pow_dvd_iff.mpr r.low)
  have co (i : ℕ) : W.coeff i = (track B (A.coeff p) h φ k).coeff (i+k*p) := by
    rw [e,coeff_X_pow_mul]
  refine ⟨C ((-1:ℝ)^k)*W,?_,?_,?_⟩
  · have f : C ((-1:ℝ)^k) * C ((-1:ℝ)^k) = (1:Poly) := by
      rw [←map_mul,signSq,map_one]
    rw [powZ,e]
    calc
      _ = C ((-1:ℝ)^k) * C ((-1:ℝ)^k) * (X^(k*p)*W) := by rw [f,one_mul]
      _ = _ := by ac_rfl
  · rw [coeff_C_mul,co,zero_add,r.start,signSq]
  intro i
  refine ⟨(-1:ℚ)^k * φ (A.coeff p^(h-k)*B.coeff (i+k*p)),?_⟩
  rw [coeff_C_mul,co,readTrack,label]
  push_cast
  rfl

theorem tightDivision (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (eq : h*(p+t)=B.natDegree) (pos : 0<h) :
    ∃ g P : Poly, V=X^p*g ∧ U=g*P ∧ g≠0 ∧ P.coeff 0=1 ∧
      (∀ i, ∃ q : ℚ, P.coeff i=(q:ℝ)) ∧ P.natDegree=p+t := by
  obtain ⟨g,vg⟩ := X_pow_dvd_iff.mpr L.early
  obtain ⟨P,pre,p0,rat⟩ := stripZ H L top (k:=h-1) (by omega)
  have recu := project H L.toLine top (k:=h-1) (by omega)
  rw [Nat.sub_add_cancel pos,pureLast H L top eq,pre,vg] at recu
  have zn : Z p ≠ 0 := neg_ne_zero.mpr (pow_ne_zero _ X_ne_zero)
  have split : U = g*P := by
    apply mul_right_cancel₀ (pow_ne_zero h zn)
    rw [recu]
    have last : Z p ^ h = Z p ^ (h-1) * (-X^p) := by
      change _ = Z p ^ (h-1)*Z p
      rw [←pow_succ,Nat.sub_add_cancel pos]
    rw [last]
    ring
  have ng : g≠0 := by intro h; apply L.nz;rw [vg,h,mul_zero]
  have np : P≠0 := by intro h;rw [h,coeff_zero] at p0;exact zero_ne_one p0
  have d := L.deg
  have f := L.tail
  rw [split,natDegree_mul ng np] at d
  rw [vg,natDegree_mul (pow_ne_zero _ X_ne_zero) ng,natDegree_X_pow] at f
  exact ⟨g,P,vg,split,ng,p0,rat,by omega⟩

theorem purePowers (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (eq : h*(p+t)=B.natDegree)
    {g : Poly} (vg : V=X^p*g) (split : U=g*P) (ng : g≠0) (le : k≤h) :
    track B (A.coeff p) h φ k = Z p ^ k * P^(h-k) := by
  induction le using Nat.decreasingInduction with
  | self => rw [pureLast H L top eq,Nat.sub_self,pow_zero,mul_one]
  | of_succ k lt ih =>
    have e := project H L.toLine top (k:=k) lt
    rw [ih,vg,split,pow_succ] at e
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero p (X_ne_zero (R:=ℝ))) ng)
    rw [neg_eq_iff_eq_neg.mp e.symm,show h-k=h-(k+1)+1 by omega,pow_succ P]
    unfold Z
    ring

end Green28R35
