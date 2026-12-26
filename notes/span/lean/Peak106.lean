import Digit106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}

theorem cutThird {P B : RP} (h : NN P) (b : NN B) (bin : Bin (P*B))
    {x y z n : ℕ} (l : x≤n) (r : y≤n) (s : z≤n) (d : x≠y) (a : z≠x) (e : z≠y)
    (m : P.coeff x*B.coeff (n-x)+P.coeff y*B.coeff (n-y)=1) (p : 0<P.coeff z) :
    B.coeff (n-z)=0 := by
  by_contra nz
  have g : ({(z,n-z),(x,n-x),(y,n-y)} : Finset (ℕ×ℕ)) ⊆ antidiagonal n := by
    intro j hj
    simp only [mem_insert,mem_singleton] at hj
    rcases hj with rfl|rfl|rfl <;> exact mem_antidiagonal.mpr (by omega)
  have u := sum_le_sum_of_subset_of_nonneg
    (f:=fun v : ℕ×ℕ => P.coeff v.1*B.coeff v.2) g (fun v _ _ => mul_nonneg (h _) (b _))
  rw [sum_insert (by simp [a,e]),sum_insert (by simp [d]),sum_singleton,m,←coeff_mul] at u
  linarith only [u,cap bin n,mul_pos p (lt_of_le_of_ne (b _) (Ne.symm nz))]

namespace Side
variable (d : Side U V R W)
theorem only (a : U.coeff i=1) (l : i≤n) (v : 0<d.B.coeff (n-i))
    (empty : ∀ j, j≤n → U.coeff j=1 → j≠i → d.B.coeff (n-j)=0 ∨ d.B.coeff (n-j)=1) :
    d.money n=d.B.coeff (n-i) := by
  rw [money,G103.Poly.conv d.raw.hu,sum_eq_single i]
  · intro j hj ne
    obtain ⟨h,q⟩ := (cell _ _).mp hj
    have uj := (d.raw.hu j).resolve_left h
    apply (empty j q uj ne).resolve_right
    intro bad
    exact saturated d.raw.am d.raw.hb d.raw.bin (show j+(n-j)=i+(n-i) by omega) ne
      (d.unit uj) bad (by rw [d.unit a];norm_num) v
  exact fun h => False.elim (h ((cell _ _).mpr ⟨a.trans_ne one_ne_zero,l⟩))

theorem belowPair (hs : First s V) (k0 : 0<k) (z : U.coeff k=1)
    (l : k≤e) (lt : e<s) : d.B.coeff e=0 ∨ d.B.coeff (e-k)=0 := by
  by_contra! w
  have b := (d.below hs lt).1.resolve_left w.1
  have tb := (d.below hs (show e-k<s by omega)).1.resolve_left w.2
  exact one_ne_zero (z.symm.trans (d.raw.block (by rw [b];norm_num) l k0 tb))

theorem fire (a : 0<(act d.a U V).coeff i) (l : i≤n) (v : 0<d.B.coeff (n-i)) :
    d.F.coeff n=1 ∧ (i≠n → U.coeff n=0) := by
  constructor
  · apply (d.bf n).resolve_left
    intro z
    have m := pair_le d.raw.am d.raw.hb i (n-i)
    rw [Nat.add_sub_of_le l,d.eq,lift_coeff,z,Int.cast_zero] at m
    exact not_le.mpr (mul_pos a v) m
  intro neq
  apply (d.raw.hu n).resolve_right
  intro g
  exact saturated d.raw.am d.raw.hb d.raw.bin (show n+0=i+(n-i) by omega) neq.symm (d.unit g) d.raw.b a v

theorem hot (a : U.coeff i=1) (l : i≤n) (v : 0<d.B.coeff (n-i)) :
    d.F.coeff n=1 ∧ (i≠n → U.coeff n=0) := d.fire (by rw [d.unit a];norm_num) l v

theorem cold (a : V.coeff i=1) (l : i≤n) (v : 0<d.B.coeff (n-i)) :
    d.F.coeff n=1 ∧ (i≠n → U.coeff n=0) := d.fire (by rw [d.minor a];exact d.raw.pos) l v
end Side

namespace Bridge
variable (d : Bridge U V R W)
include d
theorem frozen (hs : First s V) (e0 : 0<e) (mark : R.coeff e=1)
    (flip : d.f.B.coeff (s+e)=d.f.a)
    (at_i : R.coeff i=1 ∨ W.coeff i=1) (pos : 0<i) (ne : i≠e) :
    d.f.B.coeff (s+i)=0 := by
  let D := U.natDegree
  let P := act d.f.a (reflect D R) (reflect D W)
  have get (x : ℕ) (u : R.coeff x=1) : x≤D ∧ P.coeff (D-x)=1 := by
    have l := (le_natDegree_of_ne_zero (u.trans_ne one_ne_zero)).trans d.deg.le
    have m := d.h.unit u
    rw [realAct,u,Int.cast_one] at m
    have b : W.coeff x=0 := by rcases d.h.raw.hv x with b|b <;> simp [b] at m ⊢ <;> linarith [d.h.raw.pos]
    refine ⟨l,?_⟩
    dsimp only [P]
    rw [realAct,coeff_reflect,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self l,u,b]
    norm_num
  obtain ⟨eD,ep⟩ := get _ mark
  have p0 := (get _ d.h.raw.u).2
  rw [Nat.sub_zero] at p0
  have il : i≤D := by
    rcases at_i with y|y
    · exact (get _ y).1
    exact (le_natDegree_of_ne_zero (y.trans_ne one_ne_zero)).trans (d.h.raw.dv.le.trans d.deg.le)
  have g : 0<P.coeff (D-i) := by
    dsimp only [P]
    rw [realAct,coeff_reflect,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self il,←realAct]
    apply actPos d.f.raw.pos d.h.raw.hu d.h.raw.hv
    rcases at_i with y|y
    · exact .inl (y.trans_ne one_ne_zero)
    · exact .inr (y.trans_ne one_ne_zero)
  rw [show s+i=D+s-(D-i) by omega]
  have pp : NN P := actNN d.f.raw.pos (revbits d.h.raw.hu _) (revbits d.h.raw.hv _)
  apply cutThird pp d.f.raw.hb d.f.flip (x:=D) (y:=D-e) (by omega) (by omega) (by omega)
    (by omega) (by omega) (by omega) _ g
  rw [p0,ep,show D+s-D=s by omega,show D+s-(D-e)=s+e by omega,flip,(d.f.b0 hs).2.2]
  ring
end Bridge
end G105
