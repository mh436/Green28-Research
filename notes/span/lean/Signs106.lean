import Fork106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}

namespace Bridge
variable (d : Bridge U V R W)
include d
theorem bound_t (hs : First s V) (ht : First t W) (st : s<t)
    (f : Low (3*s+1) (err s U V)) (g : Low (3*s+1) (err t R W)) : 2*t≤3*s := by
  have p := hs.pos
  have a := (d.f.act_hit hs.at_s).1
  have v := (d.f.pre hs f (show 3*s<3*s+1 by omega)).2
  rw [read_at _ (by omega),read_at _ le_rfl,Nat.sub_self,show 3*s-2*s=s by omega,
    d.f.k2 (n:=s) hs f (by omega) (by omega),a,d.f.k0] at v
  have w := d.before hs ht f g (by omega) (by omega)
  have e := w (3*s) (by omega)
  rw [coeff_sub,sub_eq_zero] at e
  have eq := d.f.changeRow d.h ht (g.mono (show 3*s≤3*s+1 by omega)) (w.mono (by omega)) (by omega)
  by_contra! h
  rw [e,g _ (by omega),read_lt _ h,read_lt _ (show 3*s<3*t by omega)] at eq
  have := d.f.bh (3*s)
  have := d.f.bf (3*s)
  omega

theorem long_pos (f : Far s t k l U V R W) (v : V=triple s l (k+l)) :
    3*s≤2*t+k := by
  have ⟨hs,ht,st,lo,ro,le,_⟩ := f.c
  have p := hs.pos
  have r := f.long
  have kl := f.pos
  have a : U.coeff k=0 := by
    rw [far_pre f k (by omega),v,triple_at];split_ifs <;> omega
  have b := f.agree k (by omega)
  rw [coeff_sub] at b
  have z := d.arrives f.c
  rw [value] at z
  have e := d.h.raw.hv (t+k)
  have pos : (err t R W).coeff (2*t+k)=1 := by rw [value];omega
  have y := errat (n:=2*t+k) (s:=s) (by omega) U V
  have zero : (err s U V).coeff (2*t+k)≤0 := by
    rw [v];rw [v,show 2*t+k-s=s+(2*t+k-2*s) by omega,triple_at] at y
    have u := d.f.raw.hu (2*t+k-2*s)
    split_ifs at y <;> omega
  have h : (err s U V).coeff (2*t+k)=0 := by
    by_contra ne
    have w := d.f.crest hs lo le (.inr ne) zero
    have row := d.f.changeRow d.h ht ro (f.agree.mono (show 2*t+k≤2*t+k+1 by omega)) (by omega)
    have eq := f.agree (2*t+k) (by omega)
    rw [coeff_sub] at eq
    have r2 := d.f.rd hs lo (k:=2*t) (by omega) (by omega)
    have r3 := d.f.rd hs lo (k:=3*t) (by omega) (by omega)
    have := d.f.bh (2*t+k)
    omega
  by_contra! neg
  have row := d.f.changeRow d.h ht ro (f.agree.mono (show 2*t+k≤2*t+k+1 by omega)) (by omega)
  have eq := f.agree (2*t+k) (by omega)
  rw [coeff_sub] at eq
  have r2 := d.f.rd hs lo (k:=2*t) (by omega) (by omega)
  have r3 := d.f.rd hs lo (k:=3*t) (by omega) (by omega)
  have y := d.f.k3 hs (lo.ext h) (show 2*t+k<2*t+k+1 by omega) neg
  have := d.f.bh (2*t+k)
  omega

theorem negatives (f : Far s t k l U V R W) (v : V=triple s k (k+l))
    (w : W=triple t l (k+l)) :
    2*t+k<3*s ∧ U.coeff (2*t+k-2*s)=1 ∧
    d.f.B.coeff (2*t+k-s)=d.f.a ∧ d.h.B.coeff (t+k)=d.h.a := by
  have ⟨hs,ht,st,lo,ro,le,_⟩ := f.c
  have p := hs.pos
  have r := f.long
  have kl := f.pos
  have a : U.coeff k=1 := by
    rw [far_pre f k (by omega),v,triple_at];split_ifs <;> omega
  have b := f.agree k (by omega)
  rw [coeff_sub] at b
  have y : (dev t R W).coeff (t+k)= -1 := by
    rw [devat,w,triple_at];split_ifs <;> omega
  have ht' := d.h.lost ht (i:=t+k) (by rw [show t+k=2*t+k-t by omega];exact lows ro) (by omega) y
  have le' : 2*t+k<5*s := by
    by_contra! bad
    have := d.bound_t hs ht st (lo.mono (by omega)) (ro.mono (by omega))
    omega
  have l' : (err t R W).coeff (2*t+k)= -1 := by rw [value,←devat,y]
  have z := d.h.crest ht ro (by omega) (.inr (by omega)) (by omega)
  have row := d.h.changeRow d.f hs lo (gap (f.agree.mono (show 2*t+k≤2*t+k+1 by omega))) (by omega)
  have eq := f.agree (2*t+k) (by omega)
  rw [coeff_sub] at eq
  have r2 := d.h.rd ht ro (k:=2*s) (by omega) (by omega)
  have r3 := d.h.rd ht ro (k:=3*s) (by omega) (by omega)
  have := d.h.bh (2*t+k)
  have m : (err s U V).coeff (2*t+k)<0 := by omega
  have l0 := errSign hs d.f.raw.hu d.f.raw.hv d.f.raw.u m.ne
  have t1 := d.f.lost hs (lows lo) (by omega)
    (by have h1 := errat (by omega : 2*s≤2*t+k) U V; rw [dev,coeff_sub,mul_comm (X^s),coeff_mul_X_pow',if_pos (by omega),show 2*t+k-s-s=2*t+k-2*s by omega];omega)
  exact ⟨by omega,by omega,t1.2.1,ht'.2.1⟩
end Bridge
end G105
