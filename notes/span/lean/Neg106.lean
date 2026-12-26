import Signs106
import Peak106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}


def core (k e : ℕ) : ZP := 1+X^k+X^e
theorem coreAt (k e i : ℕ) : (core k e).coeff i=
    (if i=0 then 1 else 0)+(if k=i then 1 else 0)+(if e=i then 1 else 0) := by
  rw [core,coeff_add,coeff_add,coeff_one,coeff_X_pow,coeff_X_pow]
  split_ifs <;> omega

structure Neg (d : Bridge U V R W) (s t k l b e : ℕ) : Prop where
  f : Far s t k l U V R W
  v : V=triple s k (k+l)
  w : W=triple t l (k+l)
  beq : 2*t=2*s+b
  eq : e=k+b
  es : e<s
  he : U.coeff e=1
  bs : d.f.B.coeff (s+e)=d.f.a
  bt : d.h.B.coeff (t+k)=d.h.a

namespace Bridge
variable (d : Bridge U V R W)
include d
theorem chooseNeg (f : Far s t k l U V R W) (v : V=triple s k (k+l)) (w : W=triple t l (k+l)) :
    ∃ b e, Neg d s t k l b e := by
  obtain ⟨p,q,u,v'⟩ := d.negatives f v w
  have h := f.c.st
  refine ⟨2*t-2*s,2*t+k-2*s,f,v,w,by omega,by omega,by omega,q,?_,v'⟩
  rwa [show s+(2*t+k-2*s)=2*t+k-s by omega]
end Bridge

namespace Neg
variable {d : Bridge U V R W} (c : Neg d s t k l b e)
include c
theorem facts :
    0<s ∧ s<t ∧ 0<k ∧ 0<b ∧ e=k+b ∧ 2*t=2*s+b ∧ e<s ∧ 2*t+k<l :=
  ⟨c.f.c.hs.pos,c.f.c.st,c.f.pos,by have := c.f.c.st;have := c.beq;omega,c.eq,c.beq,c.es,c.f.long⟩

theorem front : Low (e+1) (U-core k e) := by
  intro j hj
  have h := c.facts
  rw [coeff_sub,coreAt]
  rcases (Nat.lt_succ_iff.mp hj).eq_or_lt with z|z
  · rw [z,c.he];split_ifs <;> omega
  rw [far_pre c.f _ (by omega),c.v,triple_at]
  split_ifs <;> omega

theorem base : U.coeff k=1 ∧ R.coeff k=1 ∧ R.coeff e=1 := by
  have h := c.facts
  have l := c.front k (by omega)
  have n := c.f.agree k (by omega)
  have m := c.f.agree e (by omega)
  rw [coeff_sub,coreAt] at l
  rw [coeff_sub] at n m
  have := c.he
  split_ifs at l <;> omega

theorem before (j : ℕ) (hi : j<e) (jp : 0<j) (uj : U.coeff j=1) : j=k := by
  have a := c.front j (by omega)
  rw [coeff_sub,coreAt] at a;split_ifs at a <;> omega

theorem noB (j : ℕ) (hi : j≤s) (jp : 0<j) (uj : U.coeff j=1) : d.f.B.coeff (s-j)=0 := by
  have h := c.f.c.hs
  have pos := (d.f.b0 h).2.2
  have lt : 0<d.f.B.coeff s := by rw [pos];exact sub_pos.mpr d.f.raw.lt
  apply (d.f.below h (by omega : s-j<s)).1.resolve_right
  exact fun z => one_ne_zero (uj.symm.trans (d.f.raw.block lt hi jp z))

theorem lightSum (hi : k≤i) (il : i≤s) :
    (liftR V*d.f.B).coeff (s+i)=d.f.B.coeff i+d.f.B.coeff (i-k) := by
  have h := c.facts
  rw [congrArg liftR c.v,triple]
  simp only [liftR,Polynomial.map_add,Polynomial.map_pow,Polynomial.map_X,add_mul,coeff_add]
  rw [mul_comm (X^s),coeff_mul_X_pow', if_pos (by omega), Nat.add_sub_cancel_left,
    mul_comm (X^(s+k)),coeff_mul_X_pow', if_pos (by omega),show s+i-(s+k)=i-k by omega,
    mul_comm (X^(s+(k+l))),coeff_mul_X_pow',if_neg (by omega),add_zero]

theorem ordinary (le : s≤i) (lt : i<s+e) (eq : d.f.B.coeff (i-s)=0) :
    d.f.B.coeff i=0 ∨ d.f.B.coeff i=1 := by
  have f : Low (s+e) (dev s U V) := by
    rw [show s+e=2*t+k-s by have := c.facts;omega]
    exact lows c.f.c.f
  exact d.f.sameDigit f le lt eq

theorem distance : e+k≤s := by
  by_contra! lt
  have h := c.facts
  have hs := c.f.c.hs
  have p := two_pos d.f.b d.f.raw d.f.ind d.f.head hs.at_s hs.low
  have eq := d.f.only d.f.raw.u (show 0≤s+s by omega) (by simpa using p) (by
    intro j jle uj nz
    by_cases a : s<j
    · exact (d.f.below hs (by omega : s+s-j<s)).1
    have g : k≤j := by
      by_contra! z
      have := c.before j (by omega) (by omega) uj
      omega
    apply c.ordinary (by omega) (by omega)
    rw [show s+s-j-s=s-j by omega]
    exact c.noB j (by omega) (by omega) uj)
  have f := d.f.mass (s+s)
  rw [eq,Nat.sub_zero,c.lightSum (by omega) le_rfl,c.noB k (by omega) (by omega) c.base.1,
      (d.f.b0 hs).2.2,occupied d.f.raw d.f.eq d.f.bf p,Int.cast_one] at f
  have pay := twoCells d.f.raw.am d.f.raw.hb d.f.raw.bin
    (show e+(s+s)=s+(s+e) by omega) (by omega)
  rw [d.f.unit c.he,d.f.minor hs.at_s,c.bs] at pay
  nlinarith only [pay,f,mul_pos d.f.raw.pos (sub_pos.mpr (light _ d.f.raw.pos d.f.cubic))]
end Neg
end G105
