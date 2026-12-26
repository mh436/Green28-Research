import Reach106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}

namespace Neg
variable {d : Bridge U V R W} (c : Neg d s t k l b e)
include c
theorem gapB (r : U.coeff i=1) (z : U.coeff j=1) (lt : j<i) :
    d.f.B.coeff (i-j)=0 := by
  by_contra nz
  exact saturated d.f.raw.am d.f.raw.hb d.f.raw.bin (show i+0=j+(i-j) by omega) lt.ne'
    (d.f.unit r) d.f.raw.b (by rw [d.f.unit z];norm_num)
    (lt_of_le_of_ne (d.f.raw.hb _) (Ne.symm nz))

theorem shortNo (er : e<i) (le : i<e+k)
    (fi : R.coeff i=U.coeff i) : U.coeff i=0 := by
  have a := c.distance
  have h := c.facts
  have hs := c.f.c.hs
  have p := (d.f.b0 hs).2.2
  apply (d.f.raw.hu i).resolve_right
  intro q
  have f := d.frozen hs (by omega) c.base.2.2 c.bs (.inl (fi.trans q)) (by omega) (by omega)
  have pos : 0<d.f.B.coeff (s+i-i) := by rw [Nat.add_sub_cancel,p];exact sub_pos.mpr d.f.raw.lt
  have g := d.f.only q (show i≤s+i by omega) pos (by
    intro j jl uj ne
    by_cases z : j=0
    · subst j;rw [Nat.sub_zero,f];exact .inl rfl
    rcases lt_or_gt_of_ne ne with y|y
    · have lo : k≤j := by
        by_contra! bad
        have := c.before j (by omega) (by omega) uj
        omega
      apply c.ordinary (by omega) (by omega)
      rw [show s+i-j-s=i-j by omega];exact c.gapB q uj y
    exact (d.f.below hs (by omega : s+i-j<s)).1)
  have m := d.f.mass (s+i)
  rw [g,Nat.add_sub_cancel,p,c.lightSum (by omega) (by omega),
    d.f.free q (by omega),c.gapB q c.base.1 (by omega)] at m
  rcases d.f.bf (s+i) with u|u <;> rw [u] at m <;> push_cast at m <;>
    linarith only [m,d.f.raw.pos,d.f.raw.lt]

theorem small_b : ¬ b<k := by
  intro lt
  have h := c.facts
  have l := c.distance
  have i : e+b<s := by omega
  have opt : b=k ∨ e+b≤e+b ∧ e+b≤e+k := by omega
  obtain ⟨_,a⟩ := c.reach i.le opt
  have eq := (gap a) (e+b) (by omega)
  rw [coeff_sub,sub_eq_zero] at eq
  have u := c.shortNo (by omega) (by omega) eq
  have z := c.back (c.both i.le opt) i opt (gap a)
  have ht := c.f.c.ht
  have f := d.h.hot c.base.2.2 (show e≤2*s+(e+b) by omega)
    (by rw [show 2*s+(e+b)-e=t+t by omega]
        exact two_pos d.h.b d.h.raw d.h.ind d.h.head ht.at_s ht.low)
  have v := f.2 (by omega)
  have c0 : (core k e).coeff (e+b)=0 := by rw [coreAt];split_ifs <;> omega
  have y := (d.h.below ht (by omega : e<t)).2.trans (d.h.free c.base.2.2 (by omega))
  have zero : d.h.b.A.coeff e=0 := by exact_mod_cast y
  rw [coeff_sub,eq,u,c0,mod_at,read_at _ (show b≤e+b by omega),
    Nat.add_sub_cancel,zero,show residue (e+b) b k e=1 by unfold residue;split_ifs <;> omega] at z
  have b1 := d.h.lowBit ht (show e+b<t by omega)
  have b2 := d.h.bitStep ht (show e+b<t by omega) k
  have b3 := d.h.bh (2*s+(e+b))
  have b4 := d.f.raw.hu (2*s+(e+b))
  omega

theorem big_b (lt : k<b) : ¬e+k<s := by
  intro i
  have h := c.facts
  have opt : b=k ∨ e+k≤e+b ∧ e+k≤e+k := by omega
  obtain ⟨g,a⟩ := c.reach i.le opt
  have z := c.row g i.le opt a
  have hs := c.f.c.hs
  have vi : V.coeff (s+k)=1 := by rw [c.v,triple_at];split_ifs <;> omega
  have f := d.f.cold vi (show s+k≤2*s+(e+k) by omega)
    (by rw [show 2*s+(e+k)-(s+k)=s+e by omega,c.bs];exact d.f.raw.pos)
  have v := f.2 (by omega)
  have c0 : (core k e).coeff (e+k)=0 := by rw [coreAt];split_ifs <;> omega
  have y := (d.f.below hs (by omega : e<s)).2.trans (d.f.free c.he (by omega))
  have zero : d.f.b.A.coeff e=0 := by exact_mod_cast y
  have x0 : d.f.b.A.coeff (e+k)=0 := by
    apply (d.f.lowBit hs i).resolve_right
    intro m
    have p := twoCells d.f.raw.am d.f.raw.hb d.f.raw.bin
      (show k+(s+e)=s+(e+k) by omega) (by omega)
    rw [d.f.unit c.base.1,d.f.minor hs.at_s,c.bs,m.2] at p
    linarith only [p,light _ d.f.raw.pos d.f.cubic]
  rw [coeff_sub,c0,mod_at,read_at _ (show k≤e+k by omega), Nat.add_sub_cancel,zero,x0,
    show residue (e+k) b k e= -1 by unfold residue;split_ifs <;> omega,
    if_neg i.ne] at z
  have b1 := d.f.raw.hu (e+k)
  have b2 := d.f.bitStep hs i b
  have b3 := d.f.bh (2*s+(e+k))
  have b4 := d.h.raw.hu (2*s+(e+k))
  omega
end Neg
end G105
