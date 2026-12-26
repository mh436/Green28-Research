import HBooks112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem h_cover (f : Side U V U W) (hs : First p V)
    (hc : Heavy U c m) (bd : t<2*p+c) (st : t<3*p)
    (k : read t (2*p) f.K≠0) : read t (p+c) f.b.A=0 := by
  have cm := hc.2.1
  have tt : 2*p≤t := le_of_not_gt fun u => k (read_lt _ u)
  rw [read_at _ tt,Side.K,inner_k hc f.raw.hu _ (by omega),
    read_lt _ (show t-2*p<c by omega),add_zero] at k
  have w := ((f.lowBit hs (show t-2*p<p by omega)).resolve_left k).2
  rcases every_read f hs (show t<p+c+p by omega) with none|⟨_,y,r1,u⟩
  · exact none
  have uk := (hc.2.2.2 c).mpr (by omega)
  have z := f_ban f uk hs.at_s u (show c+y=p+(t-2*p) by omega)
  exact False.elim (one_ne_zero (w.symm.trans z))

theorem h_asset (f : Side U V U W) (hs : First p V)
    (lo : Low n (err p U V)) (low : Low (2*p) (dev p U V))
    (hc : Heavy U c m) (lim : t<p+m) (bd : t<2*p+c)
    (lt : t<n) (st : t<3*p) : 0≤f.b.A.coeff t := by
  have z := h_money f hs low hc lim bd
  have a := f.raw.hb t
  obtain ⟨k,w⟩ := f.pre hs lo lt
  rw [read_lt _ st,add_zero] at w
  have cash := (f.cost t).2.1
  have lt1 : (-1:ℝ)<(f.b.A.coeff t:ℝ) := by
    by_cases off : read t (2*p) f.K=0
    · rw [off,add_zero] at w
      rw [w] at cash
      have s := (small_mark f hs (show t<p+c+p by omega)).2
      have s1 : (read t (p+c) f.b.A:ℝ)≤1 := by exact_mod_cast s
      linarith only [z,cash,a,f.raw.lt,mul_le_mul_of_nonneg_left s1 f.raw.pos.le]
    rw [h_cover f hs hc bd st off,Int.cast_zero,mul_zero] at z
    have h0 := (f.hit (k.trans_ne off)).2.2
    have v : (0:ℝ)≤f.K.coeff t := by
      rcases f.k3 hs lo lt st with q|q <;> simp [q]
    linarith only [z,v,a,h0]
  have t1 : -1<f.b.A.coeff t := by exact_mod_cast lt1
  omega
end G112Audit
#check G112Audit.h_cover
#print axioms G112Audit.h_cover
#check G112Audit.h_asset
#print axioms G112Audit.h_asset
