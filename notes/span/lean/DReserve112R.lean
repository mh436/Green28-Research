import DClip112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem no_unit_at (f : Side U V U W) (hs : First p V)
    (u : U.coeff k=1) (bd : t<p+k) (lt : f.money t<1) : real_read t k f.B=0 := by
  rcases le_or_gt k t with l|l
  · rw [real_at _ l]
    exact (f.below hs (show t-k<p by omega)).1.resolve_right (fun y =>
      zero_ne_one ((f.noFull lt y l).symm.trans u))
  rw [real_before _ l]

theorem pair_total (f : Side U V U W) (hs : First p V) (hc : Heavy U c m)
    (bd : t<p+m) (lt : f.money t<1) :
    f.money t=f.B.coeff t+real_read t c f.B := by
  have cm := hc.2.1
  rw [real_full f hc,
    no_unit_at f hs ((hc.2.2.2 m).mpr (by omega)) bd lt,
    no_unit_at f hs ((hc.2.2.2 (2*m-c)).mpr (by omega)) (by omega) lt,
    no_unit_at f hs ((hc.2.2.2 (2*m)).mpr (by omega)) (by omega) lt]
  ring

theorem solo_total (f : Side U V U W) (hs : First p V) (hc : Heavy U c m)
    (bd : t<p+c) (lt : f.money t<1) :
    f.money t=f.B.coeff t := by
  have cm := hc.2.1
  rw [pair_total f hs hc (by omega) lt,
    no_unit_at f hs ((hc.2.2.2 c).mpr (by omega)) bd lt,add_zero]

theorem light_at (f : Side U V U W) (hs : First p V) (lt : t<2*p) :
    (liftR V*f.B).coeff t=0 ∨ (liftR V*f.B).coeff t≥1 := by
  by_cases u : (liftR V*f.B).coeff t=0
  · exact .inl u
  right
  by_contra! small
  apply u
  rw [G103.Poly.conv f.raw.hv]
  apply sum_eq_zero
  intro i a
  have y := (cell _ _).mp a
  have ip := le_of_not_gt (fun h => y.1 (hs.low _ h))
  apply (f.below hs (show t-i<p by omega)).1.resolve_right
  intro e
  have z := pair_le (bitNN f.raw.hv) f.raw.hb i (t-i)
  rw [lift_coeff,(f.raw.hv _).resolve_left y.1,Int.cast_one,one_mul,e,Nat.add_sub_of_le y.2] at z
  linarith only [z,small]

set_option maxHeartbeats 580000 in
theorem early_cost (f : Side U V U W) (hs : First p V) (hc : Heavy U c m)
    (bd : t<p+c) (lt : t<2*p) : f.B.coeff t≤1-f.a ∨ f.B.coeff t=1 := by
  have a := f.mass t
  have b := f.cost t
  have z := f.part f.raw.u (Nat.zero_le t)
  rw [Nat.sub_zero] at z
  rcases light_at f hs lt with u|u
  · rw [u,mul_zero,add_zero] at a
    have cm := hc.2.1
    by_cases e : f.B.coeff t=0
    · left;linarith only [e,f.raw.lt]
    have y := positiveB f f.raw.u (lt_of_le_of_ne (f.raw.hb _) (Ne.symm e))
    rw [Nat.add_zero] at y
    have w (j : ℕ) (hj : U.coeff j=1) (jc : c≤j) : real_read t j f.B=0 := by
      rcases le_or_gt j t with v|v
      · rw [real_at _ v]
        apply (f.below hs (show t-j<p by omega)).1.resolve_right
        intro nu
        have r := real_full f hc t
        have hit := (hc.2.2.2 j).mp hj
        have pos := lt_of_le_of_ne (f.raw.hb t) (Ne.symm e)
        have z1 := real_nonneg f t c
        have z2 := real_nonneg f t m
        have z3 := real_nonneg f t (2*m-c)
        have z4 := real_nonneg f t (2*m)
        have full : real_read t j f.B=1 := by rw [real_at _ v,nu]
        have pc := hc.1
        have top := b.2.1.trans b.2.2
        rcases hit with h|h|h|h|h
        · omega
        all_goals rw [h] at full;linarith only [z1,z2,z3,z4,pos,full,r,top]
      exact real_before _ v
    rw [real_full f hc t,y,Int.cast_one,
      w c ((hc.2.2.2 _).mpr (by omega)) le_rfl,
      w m ((hc.2.2.2 _).mpr (by omega)) (by omega),
      w (2*m-c) ((hc.2.2.2 _).mpr (by omega)) (by omega),
      w (2*m) ((hc.2.2.2 _).mpr (by omega)) (by omega)] at a
    right;linarith only [a]
  left
  linarith only [a,z,b.2.2,mul_le_mul_of_nonneg_left u f.raw.pos.le]
end G112Audit
#check G112Audit.no_unit_at
#print axioms G112Audit.no_unit_at
#check G112Audit.pair_total
#print axioms G112Audit.pair_total
#check G112Audit.solo_total
#print axioms G112Audit.solo_total
#check G112Audit.light_at
#print axioms G112Audit.light_at
#check G112Audit.early_cost
#print axioms G112Audit.early_cost
