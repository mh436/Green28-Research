import Read105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

theorem gap (h : Low k (U-V)) : Low k (V-U) := by
  intro i hi
  have e := h i hi
  rw [coeff_sub] at e ⊢
  omega

namespace Side
variable (d : Side U V R W)
theorem mass (n : ℕ) : d.money n + d.a*(liftR V*d.B).coeff n=d.F.coeff n := by
  have h := congrArg (fun P : RP => P.coeff n) d.eq
  simpa only [money,act,add_mul,mul_assoc (C _),coeff_add,coeff_C_mul,lift_coeff] using h

theorem cost (n : ℕ) : 0≤d.money n ∧ d.money n≤d.F.coeff n ∧ (d.F.coeff n:ℝ)≤1 := by
  have e := d.mass n
  have z := mul_nonneg d.raw.pos.le (pos_conv d.raw.hv d.raw.hb n)
  exact ⟨pos_conv d.raw.hu d.raw.hb n,by linarith,by rcases d.bf n with b|b <;> simp [b]⟩

theorem notInt (n : ℕ) (z : (U*d.b.Q).coeff n≠0) (m : ℤ) : d.money n≠m := by
  intro e
  unfold money at e
  rw [d.b.b] at e
  have eq : liftR U*cofac d.a 0 1 d.b.A d.b.P d.b.Q=
    cofac d.a 0 1 (U*d.b.A) (U*d.b.P) (U*d.b.Q) := by
      simp only [cofac,liftR,Polynomial.map_mul];ring
  rw [eq] at e
  simp only [cofac,coeff_add,coeff_C_mul,lift_coeff,Int.cast_zero,Int.cast_one] at e
  exact z (d.ind ((U*d.b.A).coeff n+(U*d.b.Q).coeff n-m) (-(U*d.b.P).coeff n)
    ((U*d.b.Q).coeff n) (by push_cast; linarith only [e])).2.2

theorem hit (z : (U*d.b.Q).coeff n≠0) :
    d.F.coeff n=1 ∧ 0<d.money n ∧ d.money n<1 := by
  obtain ⟨nn,le,one⟩ := d.cost n
  have hi : 0<d.money n := lt_of_le_of_ne nn (by simpa [ne_comm] using d.notInt n z 0)
  refine ⟨(d.bf n).resolve_left ?_,hi,lt_of_le_of_ne (le.trans one) (by simpa using d.notInt n z 1)⟩
  intro f;rw [f,Int.cast_zero] at le;linarith

theorem part (h : U.coeff i=1) (le : i≤n) : d.B.coeff (n-i)≤d.money n := by
  have e := pair_le (bitNN d.raw.hu) d.raw.hb i (n-i)
  rwa [lift_coeff,h,Int.cast_one,one_mul,Nat.add_sub_of_le le] at e

theorem noFull (z : d.money n<1) (h : d.B.coeff (n-i)=1) (le : i≤n) : U.coeff i=0 := by
  apply (d.raw.hu i).resolve_right
  intro e
  have t := d.part e le
  rw [h] at t;linarith

theorem witness (pos : 0<d.money n) : ∃ j, j≤n ∧ U.coeff j=1 ∧ 0<d.B.coeff (n-j) := by
  by_contra! ne
  rw [money,G103.Poly.conv d.raw.hu] at pos
  refine (not_le.mpr pos) (sum_nonpos ?_)
  intro j hj
  obtain ⟨h,g⟩ := (cell _ _).mp hj
  exact ne j g ((d.raw.hu j).resolve_left h)

theorem below (hs : First s V) (lt : j<s) :
    (d.B.coeff j=0 ∨ d.B.coeff j=1) ∧ (d.b.A.coeff j:ℝ)=d.B.coeff j := by
  have e := (d.b0 hs).1 _ lt
  rw [coeff_sub,sub_eq_zero,lift_coeff] at e
  have hh := d.raw.bound j
  have nn := d.raw.hb j
  rw [e] at hh nn ⊢
  norm_cast at *
  omega

theorem cross (c : Side R W U V) (deg : R.natDegree=U.natDegree)
    (h : R.coeff j=1) (pp : 0<d.B.coeff (n-j)) (g : j<n) (bn : d.B.coeff (n-j)≠1)
    (eq : d.B.coeff (n-i)=1) (ih : i≤n) : R.coeff i=0 := by
  apply (c.raw.hu i).resolve_right
  intro r
  have nn : i≤U.natDegree := (le_natDegree_of_ne_zero (r.trans_ne one_ne_zero)).trans deg.le
  have jj : j≤U.natDegree := (le_natDegree_of_ne_zero (h.trans_ne one_ne_zero)).trans deg.le
  have get (x : ℕ) (l : x≤U.natDegree) (u : R.coeff x=1) :
      (act d.a (reflect U.natDegree R) (reflect U.natDegree W)).coeff (U.natDegree-x)=1 := by
    rw [realAct,coeff_reflect,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self l,u]
    have hh := (pair_le c.raw.am c.raw.hb x 0).trans (cap c.raw.bin _)
    rw [c.raw.b,mul_one,realAct,u] at hh
    rcases c.raw.hv x with v|v <;> simp [v] at hh ⊢ <;> linarith [c.raw.pos]
  have ii : i≠j := by
    intro a
    subst i
    exact bn eq
  exact saturated (actNN d.raw.pos (revbits c.raw.hu _) (revbits c.raw.hv _)) d.raw.hb d.flip
    (show U.natDegree-j+(n-i)=U.natDegree-i+(n-j) by omega)
    (by omega) (get _ jj h) eq (by rw [get _ nn r];norm_num) pp
end Side
end G105
