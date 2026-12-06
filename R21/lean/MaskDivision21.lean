import NormForm21
import FactorIntegers21
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed
import Mathlib.RingTheory.Polynomial.RationalRoot

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R21

theorem mixed_eval {S : Type*} [CommRing S] (h : ℤ[X] →+* S) (m P V : ℤ[X])
    (z : S) (rel : z*h V=h P) (n : ℕ) :
    h (mix m P V n)=(h V)^n*(∑i∈range (n+1),(m.coeff i:S)*z^i) := by
  induction n with
  | zero => simp [mix,show ∀a:ℤ,h (C a)=(a:S) from fun a=>by simp]
  | succ n ih =>
    simp only [mix,map_add,map_mul,map_pow,ih,sum_range_succ,pow_succ]
    rw [show h (C (m.coeff (n+1)))=(m.coeff (n+1):S) by simp,←rel,mul_pow]
    ring

theorem integer_root_injective {u : ℝ} (hu : IsIntegral ℤ u) :
    Function.Injective (AdjoinRoot.lift (Int.castRingHom ℝ) u
      (minpoly.aeval ℤ u : (minpoly ℤ u).eval₂ (Int.castRingHom ℝ) u=0)) := by
  apply (injective_iff_map_eq_zero _).2
  intro a
  refine AdjoinRoot.induction_on (minpoly ℤ u) a ?_
  intro p hp
  rw [AdjoinRoot.lift_mk] at hp
  exact AdjoinRoot.mk_eq_zero.mpr (minpoly.isIntegrallyClosed_dvd hu hp)

/-- The homogenized minimal polynomial divides every integer polynomial having
    the indicated monic divisor. All computations take place over the integers. -/
theorem mask_divides {P F : ℤ[X]} {u : ℝ} {t : ℕ} (hu : IsIntegral ℤ u)
    (gt : 0<t) (p0 : P.coeff 0=1) (am : (asReal P+C u*X^t).Monic)
    (div : asReal P+C u*X^t ∣ asReal F) : maskNorm (minpoly ℤ u) P t ∣ F := by
  let m:=minpoly ℤ u
  let H:=maskNorm m P t
  let ev : AdjoinRoot m →+* ℝ:=AdjoinRoot.lift (Int.castRingHom ℝ) u (minpoly.aeval ℤ u)
  have ei : Function.Injective ev:=integer_root_injective hu
  let I : ℤ →+* AdjoinRoot m:=AdjoinRoot.of m
  let L:=P.map I+C (AdjoinRoot.root m)*X^t
  have comp : ev.comp I=Int.castRingHom ℝ:=AdjoinRoot.lift_comp_of _
  have leq : L.map ev=asReal P+C u*X^t:=by
    simp only [L,Polynomial.map_add,Polynomial.map_mul,Polynomial.map_C,Polynomial.map_pow,Polynomial.map_X,Polynomial.map_map,comp,asReal];rw [show ev (AdjoinRoot.root m)=u from AdjoinRoot.lift_root _]
  have md : L.Monic:=monic_of_injective ei (leq ▸ am)
  have du : L ∣ F.map I:=by
    apply (Polynomial.map_dvd_map ev ei md).mp
    simpa only [leq,Polynomial.map_map,comp] using div
  let h:=AdjoinRoot.mk H
  let V : ℤ[X] := -(X^t)
  let a:=h X
  let b:= -h H.divX
  have h0 : H.coeff 0=1:=(mix_at_zero _ _ gt p0 _).trans (minpoly.monic hu).coeff_natDegree
  have ab : a*b=1:=by
    have E:=congrArg h (X_mul_divX_add H)
    rw [map_add,map_mul,h0,C_1,map_one,show h H=0 from AdjoinRoot.mk_self] at E
    dsimp [a,b];linear_combination -E
  let w:= -b^t
  have vw : h V*w=1:=by simp [V,w,←mul_pow,←show a=h X from rfl,ab]
  let z:=h P*w
  have rel : z*h V=h P:=by dsimp [z];rw [mul_assoc,mul_comm w _,vw,mul_one]
  have mz : m.eval₂ (Int.castRingHom (AdjoinRoot H)) z=0:=by
    have zero:=mixed_eval h m P V z rel m.natDegree
    rw [show h (mix m P V m.natDegree)=0 from AdjoinRoot.mk_self] at zero
    rw [eval₂_eq_sum_range]
    have e:=congrArg (fun x:AdjoinRoot H=>w^m.natDegree*x) zero
    dsimp only at e
    rw [mul_zero,←mul_assoc,←mul_pow,mul_comm w _,vw,one_pow,one_mul] at e
    exact e.symm
  let φ:=AdjoinRoot.lift (Int.castRingHom (AdjoinRoot H)) z mz
  let ψ:=eval₂RingHom φ a
  have image (f : ℤ[X]) : ψ (f.map I)=h f:=by
    change (f.map I).eval₂ φ a=h f
    rw [eval₂_map,show φ.comp I=Int.castRingHom _ from AdjoinRoot.lift_comp_of _]
    exact AdjoinRoot.aeval_eq (f:=H) f
  have vanish : ψ L=0:=by
    change ψ (P.map I+C (AdjoinRoot.root m)*X^t)=0
    rw [map_add,map_mul,map_pow,image]
    change h P+(C (AdjoinRoot.root m)).eval₂ φ a*((X:(AdjoinRoot m)[X]).eval₂ φ a)^t=0
    rw [eval₂_C,eval₂_X]
    rw [show φ (AdjoinRoot.root m)=z from AdjoinRoot.lift_root _]
    have vv : h V= -a^t:=by simp [V,a]
    rw [←rel,vv,mul_neg,neg_add_cancel]
  obtain ⟨D,e⟩:=du
  exact AdjoinRoot.mk_eq_zero.mp (show h F=0 by rw [←image,e,map_mul,vanish,zero_mul])

end Green28R21
