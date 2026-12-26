import Dice108
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G109
variable {a : ℝ} {U V W : ZP} {B : RP} {s i : ℕ}

theorem heavyOnly (c : Input a U V B) (u : U.coeff i=1) :
    V.coeff i=0 := by
  have h := (pair_le c.am c.hb i 0).trans (cap c.bin _)
  rw [realAct,u,Int.cast_one,c.b,mul_one] at h
  apply (c.hv i).resolve_right
  intro v
  rw [v,Int.cast_one] at h
  linarith [c.pos]

/-- Up to but not including 3s, every occupied row uses a heavy label. -/
theorem early (c : Input a U V B) (ind : Indep a) (root : a^3+a=1)
    (hs : First s V) (lt : i<3*s) (hit : (act a U V*B).coeff i=1) :
    0 < (liftR U*B).coeff i := by
  let F := mask (act a U V*B).support
  have eq : act a U V * B=liftR F := as_int c.bin
  have rel : a^3-((0:ℤ):ℝ)*a^2+((1:ℤ):ℝ)*a+((-1:ℤ):ℝ)=0 := by push_cast;linarith
  obtain ⟨b⟩ := mkTable rel ind (mono_of_bit c.hu (nz0 c.u)) c.dv eq
  have f0 : F.coeff 0=1 := by
    have h := congrArg (fun P : RP => P.coeff 0) eq
    simp only [coeff_mul_zero,c.a0,c.b,one_mul,lift_coeff] at h
    exact_mod_cast h.symm
  have low := (table_order b c.u c.v f0 hs.at_s hs.low).2.2.1
  have vanish := (hs.low.prod low) i (by omega)
  have val : liftR V*B=cofac a 0 1 (V*b.A) (V*b.P) (V*b.Q) := by
    conv => lhs; rw [b.b]
    simp only [cofac,liftR,Polynomial.map_mul];ring
  apply lt_of_le_of_ne (pos_conv c.hu c.hb i)
  intro zero
  rw [act,add_mul,mul_assoc (C a),coeff_add,coeff_C_mul,←zero,zero_add,val] at hit
  simp only [cofac,coeff_add,coeff_C_mul,lift_coeff,vanish,Int.cast_zero,mul_zero,add_zero] at hit
  have f := ind (-1) ((V*b.A).coeff i) (-((V*b.P).coeff i)) (by push_cast;linarith only [hit])
  exact (by norm_num : (-1:ℤ)≠0) f.1

/-- One label on the other side already rules out every heavy contribution.
    Both convolutions here use the same partner in the same order. -/
theorem void (c : Input a U V B) (bw : Bits W) (dw : W.natDegree ≤ U.natDegree)
    (opp : Bin (act a (reflect U.natDegree U) (reflect U.natDegree W)*B))
    (w : W.coeff i=1) :
    (liftR U*B).coeff i=0 := by
  let D := U.natDegree
  have di : i≤D := (le_natDegree_of_ne_zero (w.trans_ne one_ne_zero)).trans dw
  have bu := revbits c.hu D
  have bv := revbits bw D
  have only (l : ℕ) (dl : l≤D) (u : U.coeff l=1) :
      (act a (reflect D U) (reflect D W)).coeff (D-l)=1 := by
    have h := (pair_le (actNN c.pos bu bv) c.hb (D-l) 0).trans (cap opp _)
    rw [c.b,mul_one] at h
    refine le_antisymm h ?_
    rw [realAct,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self dl,u,Int.cast_one]
    exact le_add_of_nonneg_right (mul_nonneg c.pos.le (by
      rcases bv (D-l) with e|e <;> simp [e]))
  have wi : (reflect D W).coeff (D-i)=1 := by
    rw [coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self di,w]
  have pos := actPos c.pos bu bv (i:=D-i) (Or.inr (wi.trans_ne one_ne_zero))
  rw [G103.Poly.conv c.hu]
  apply Finset.sum_eq_zero
  intro l hl
  obtain ⟨n,l1⟩ := (cell i l).mp hl
  have lu := (c.hu l).resolve_left n
  have e := only l (l1.trans di) lu
  have diff : l≠i := by
    rintro rfl
    rw [realAct,wi,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self di,lu,
        Int.cast_one] at e
    linarith [c.pos]
  by_contra bad
  exact saturated (actNN c.pos bu bv) c.hb opp
    (show D-l+0=D-i+(i-l) by omega) (by omega) e c.b pos
    (lt_of_le_of_ne (c.hb _) (Ne.symm bad))

theorem cross (c : Input a U V B) (ind : Indep a) (root : a^3+a=1)
    (hs : First s V) (bw : Bits W) (dw : W.natDegree ≤ U.natDegree)
    (opp : Bin (act a (reflect U.natDegree U) (reflect U.natDegree W)*B))
    (v : V.coeff i=1) (w : W.coeff i=1) : 3*s ≤ i := by
  by_contra! lt
  have pc := pair_le c.am c.hb i 0
  rw [add_zero,c.b,mul_one] at pc
  have h := (c.bin i).resolve_left (ne_of_gt ((actPos c.pos c.hu c.hv
    (Or.inr (v.trans_ne one_ne_zero))).trans_le pc))
  exact (early c ind root hs lt h).ne (void c bw dw opp w).symm
end G109
#check G109.cross
#print axioms G109.cross
