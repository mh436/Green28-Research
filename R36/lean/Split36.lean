import Descent36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {g P S U V A B : Poly} {p t h d k : ℕ} {φ : Form}

structure Split (A B U V : Poly) (p t h d : ℕ) (φ : Form) (g P S : Poly) : Prop where
  vg : V=X^p*g
  ug : U=g*P
  g0 : g.coeff 0=1
  p0 : P.coeff 0=1
  s0 : S.coeff 0=1
  gr : RationalPoly g
  pr : RationalPoly P
  sr : RationalPoly S
  dp : P.natDegree=p+t
  ds : S.natDegree=d
  gl : g.leadingCoeff=V.leadingCoeff
  sl : S.leadingCoeff=V.leadingCoeff^h
  rows : ∀ k≤h, track B (A.coeff p) h φ k = Z p^k*P^(h-k)*S

theorem constantNZ (one : P.coeff 0=1) : P≠0 := by
  intro e; rw [e,coeff_zero] at one; exact zero_ne_one one

theorem wholeRow (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (vg : V=X^p*g) (ug : U=g*P) (ng : g≠0)
    (e : track B (A.coeff p) h φ h=Z p^h*S) (le : k≤h) :
    track B (A.coeff p) h φ k = Z p^k*P^(h-k)*S := by
  induction le using Nat.decreasingInduction with
  | self => rw [e,Nat.sub_self,pow_zero,mul_one]
  | of_succ k lt ih =>
    have eq := project H L.toLine top (k:=k) lt
    rw [ih,vg,ug,pow_succ] at eq
    apply mul_left_cancel₀ (mul_ne_zero (pow_ne_zero p (X_ne_zero (R:=ℝ))) ng)
    rw [neg_eq_iff_eq_neg.mp eq.symm,show h-k=h-(k+1)+1 by omega,pow_succ P]
    unfold Z
    ring

theorem smallSplit (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (eq : B.natDegree=h*(p+t)+d) (low : d<h) :
    ∃ g P S, Split A B U V p t h d φ g P S := by
  obtain ⟨g,vg,g0,ng,gr,gl⟩ := lowStrip L
  obtain ⟨S,e,s0,ns,sr,ds,sl⟩ := highStrip H L top eq
  have rel := divStep H L top vg e
  obtain ⟨P,ug⟩ := cancelSmall ng ns (by omega) rel
  have one := L.u0
  rw [ug,mul_coeff_zero,g0,one_mul] at one
  have pr : RationalPoly P := by
    apply ratQuotient gr g0
    rw [←ug]
    intro i
    obtain ⟨x,_,u,_⟩ := L.split i
    exact ⟨x,u⟩
  have de := L.deg
  have f := L.tail
  rw [ug,natDegree_mul ng (constantNZ one)] at de
  rw [vg,natDegree_mul (pow_ne_zero _ X_ne_zero) ng,natDegree_X_pow] at f
  exact ⟨g,P,S,vg,ug,g0,one,s0,gr,pr,sr,by omega,ds,gl,sl,fun _ kh => wholeRow H L top vg ug ng e kh⟩

theorem Split.factorA (s : Split A B U V p t h d φ g P S) (L : Ends A U V p t) :
    A=g*(P+C (A.coeff p)*X^p) := by
  have f : A=U+C (A.coeff p)*V := by
    ext i
    rw [coeff_add,coeff_C_mul,lineRead L.toLine i,mul_comm]
  apply f.trans
  rw [s.vg,s.ug]
  ring

theorem Split.intPart (s : Split A B U V p t h d φ g P S) (H : Normalized A B)
    (L : Ends A U V p t) {i : ℕ} (ne : i≠p) : ∃ z : ℤ, P.coeff i=(z:ℝ) :=
  integralPart H L s.vg s.ug s.p0 s.pr ne

end Green28R36
