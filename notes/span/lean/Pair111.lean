import Far111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {a : ℝ} {B : RP} {U V W : ZP} {p q n d i j S k : ℕ}
theorem shiftedVoid (c : Input a U V B) (bw : Bits W) (dw : W.natDegree ≤ U.natDegree)
    (opp : Bin (act a (reflect U.natDegree U) (reflect U.natDegree W)*B))
    (w : W.coeff i=1) (z : B.coeff k=1) :
    (liftR U*B).coeff (i+k)=0 := by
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
  obtain ⟨n,l1⟩ := (cell (i+k) l).mp hl
  have lu := (c.hu l).resolve_left n
  have dl : l≤D := le_natDegree_of_ne_zero n
  have e := only l dl lu
  have diff : l≠i := by
    rintro rfl
    rw [realAct,wi,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self di,lu,
        Int.cast_one] at e
    linarith [c.pos]
  by_contra bad
  exact saturated (actNN c.pos bu bv) c.hb opp
    (show D-l+k=D-i+(i+k-l) by omega) (by omega) e z pos
    (lt_of_le_of_ne (c.hb _) (Ne.symm bad))


theorem pairRead (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (le : d≤p) :
    read (n+p) (2*q) b.f.K+read (n+p) (3*q) b.f.K≤1 := by
  have st := x.cut.st
  have eq := x.at_n
  have p0 := x.cut.hs.pos
  have l := b.f.readMax (i:=n+p) (k:=2*q) x.cut.hs x.cut.f (by omega) (by omega)
  by_cases o : n+p<3*q
  · rw [read_lt _ o];omega
  let k := p+d-q
  have ek : k+q=p+d := by dsimp only [k];omega
  rw [read_at _ (show 3*q≤n+p by omega),show n+p-3*q=k by omega]
  have val : b.f.K.coeff k=b.f.b.A.coeff k := by
    have h : Low (k+1) (U-1) := by
      intro t tm
      by_cases a : t=0
      · simp [a,b.f.raw.u]
      rw [coeff_sub,coeff_one,if_neg a,x.lead b (by omega) (by omega),sub_zero]
    have j := (h.right b.f.b.A) k (by omega)
    rwa [sub_mul,one_mul,coeff_sub,sub_eq_zero] at j
  rcases b.f.lowBit x.cut.hs (show k<p by omega) with h|⟨h,bk⟩
  · omega
  have v := shiftedVoid b.f.raw b.h.raw.hv b.h.raw.dv.le b.f.flip x.cut.ht.at_s bk
  rw [show q+k=p+d by omega] at v
  have z : b.f.F.coeff (p+d)=0 := by
    apply (b.f.bf (p+d)).resolve_right
    intro one
    have h1 := G109.early b.f.raw b.f.ind b.f.cubic x.cut.hs (i:=p+d) (by omega)
      (by rw [b.f.eq,lift_coeff,one,Int.cast_one])
    exact h1.ne v.symm
  have bound : b.f.K.coeff (p+d)≤0 := by
    have pre := (b.f.pre x.cut.hs x.cut.f (show p+d<n by omega)).2
    rw [z,read_lt _ (show p+d<3*p by omega)] at pre
    rcases le.eq_or_lt with hd|hd
    · rw [read_at _ (by omega),show p+d-2*p=0 by omega,b.f.k0] at pre
      omega
    rw [read_lt _ (by omega)] at pre
    omega
  rw [read_at _ (by omega),show n+p-2*q=p+d by omega]
  omega
end G111
#check G111.pairRead
#print axioms G111.pairRead
