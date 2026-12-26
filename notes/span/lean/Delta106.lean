import Jet106
import Neg106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}

def residue (i b k e : ℕ) : ℤ :=
  (if b=k then 0 else (if i=e+b then 1 else 0)-(if i=e+k then 1 else 0))
theorem delta (g : Low i (U-core k e)) (h : e=k+b) (p : 0<k) (q : 0<b)
    (le : b=k ∨ i≤e+b ∧ i≤e+k) :
    Jet i ((1+X^k)^2-X^b-U*modl k b) (residue i b k e-(U-core k e).coeff i) := by
  have one : (modl k b).coeff 0=1 := by
    rw [modl,coeff_sub,coeff_add,coeff_one_zero,coeff_X_pow,coeff_X_pow];split_ifs <;> omega
  have j : Jet i (X^(e+b)-X^(e+k)) (residue i b k e) := by
    by_cases o : b=k
    · subst b;simp only [residue,ite_true,sub_self]
      exact ⟨fun i _ => coeff_zero _,coeff_zero _⟩
    have f := le.resolve_left o
    simpa only [residue,if_neg o] using (Jet.power f.1).sub (Jet.power f.2)
  have j1 := j.sub ((Jet.ofLow g).times (modl k b))
  rw [one,mul_one] at j1
  have ident : (1+X^k)^2-X^b-U*modl k b =
      X^(e+b)-X^(e+k)-(U-core k e)*modl k b := by
    subst e
    simp only [modl,core,pow_add]
    ring
  rwa [ident]

theorem trimSq (h : Low i (U-V)) : Low i (U^2-V^2) := by
  rw [show U^2-V^2=(U-V)*(U+V) by ring]
  exact h.right _

namespace Neg
variable {d : Bridge U V R W} (c : Neg d s t k l b e)
include c
theorem square {M : ZP} (g : Low i (M-core k e)) (ii : i≤s)
    (le : b=k ∨ i≤e+b ∧ i≤e+k) :
    Jet (2*s+i) (V^2-W^2-X^(2*s)*M*modl k b)
      (residue i b k e-(M-core k e).coeff i) := by
  have h := c.facts
  have v : Low (2*s+i+1) (V-X^s*(1+X^k)) := by
    rw [c.v,triple,show X^s*(1+X^k)=((X:ZP)^s+X^(s+k)) by rw [pow_add];ring,
      add_sub_cancel_left]
    exact (lowX _).mono (by omega)
  have w : Low (2*s+i+1) (W-X^t) := by
    rw [c.w,triple,add_assoc (X^t),add_sub_cancel_left]
    exact ((lowX _).mono (by omega)).plus ((lowX _).mono (by omega))
  have z := (delta g c.eq c.f.pos (by omega) le).ofShift (2*s)
  have y := (Jet.zero ((trimSq v).minus (trimSq w)) (show 2*s+i<2*s+i+1 by omega)).add z
  rw [zero_add] at y
  have r : V^2-W^2-X^(2*s)*M*modl k b=
    V^2-(X^s*(1+X^k))^2-(W^2-(X^t)^2)+
       X^(2*s)*((1+X^k)^2-X^b-M*modl k b) := by
    rw [mul_pow,←pow_mul,←pow_mul,Nat.mul_comm s 2,Nat.mul_comm t 2,c.beq,pow_add]
    ring
  rwa [r]

theorem cube (ii : i≤s) :
    Jet (2*s+i) (V^3-W^3) (if i=s then 1 else 0) := by
  have h := c.facts
  have a := c.f.c.hs
  have b' := c.f.c.ht
  have v := (Jet.ofLow a.low)
  have j := ((v.mul v).mul v).sub (Jet.zero ((b'.low.prod b'.low).prod b'.low)
    (show s+s+s<t+t+t by omega))
  rw [a.at_s,one_mul,one_mul,sub_zero,←sq,←pow_succ,←sq,←pow_succ] at j
  split
  · rename_i e'
    rwa [show 2*s+i=s+s+s by omega]
  exact Jet.zero j.low (by omega)

theorem row (g : Low i (U-core k e)) (ii : i≤s)
    (le : b=k ∨ i≤e+b ∧ i≤e+k) (a : Low (2*s+i) (U-R)) :
    d.f.F.coeff (2*s+i)-d.f.H.coeff (2*s+i)=
    3*(U.coeff (2*s+i)-R.coeff (2*s+i))+
    (modl k b*d.f.b.A).coeff i+(residue i b k e-(U-core k e).coeff i)+(if i=s then 1 else 0) := by
  have h := c.facts
  have r := d.f.jump a c.f.c.ht.low (by omega) (by omega) (c.square g ii le) (c.cube ii)
  rwa [mul_comm (X^(2*s)),coeff_mul_X_pow',if_pos (by omega),Nat.add_sub_cancel_left] at r

theorem back (g : Low i (R-core k e)) (ii : i<s)
    (le : b=k ∨ i≤e+b ∧ i≤e+k) (a : Low (2*s+i) (R-U)) :
    d.h.H.coeff (2*s+i)-d.h.F.coeff (2*s+i)=
    3*(U.coeff (2*s+i)-R.coeff (2*s+i))+
    (modl k b*d.h.b.A).coeff i+(residue i b k e-(R-core k e).coeff i) := by
  have h := c.facts
  have cube := c.cube ii.le
  rw [if_neg ii.ne] at cube
  have r := d.h.jumpRev a c.f.c.hs.low (by omega) (by omega) (c.square g ii.le le) cube
  rwa [mul_comm (X^(2*s)),coeff_mul_X_pow',if_pos (by omega),Nat.add_sub_cancel_left] at r
end Neg
end G105
