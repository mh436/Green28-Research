import Approx105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

structure First (s : ℕ) (V : ZP) : Prop where
  pos : 0<s
  at_s : V.coeff s=1
  low : Low s V

namespace Side
variable (d : Side U V R W)
def K := U*d.b.A
def money (n : ℕ) := (liftR U*d.B).coeff n
theorem head : d.F.coeff 0=1 := by
  have h := congrArg (fun P : RP => P.coeff 0) d.eq
  simp only [coeff_mul_zero,d.raw.a0,d.raw.b,lift_coeff,one_mul] at h
  exact_mod_cast h.symm
theorem a0 : d.b.A.coeff 0=1 := by
  have h := congrArg (fun P : ZP => P.coeff 0) d.b.aa
  simp only [coeff_mul_zero,n0 _ _ _ d.raw.u d.raw.v,one_mul,d.head,sq,d.raw.u] at h
  exact h
theorem k0 : d.K.coeff 0=1 := by rw [K,coeff_mul_zero,d.a0,d.raw.u,one_mul]
theorem b0 (hs : First s V) :
    Low s (d.B-liftR d.b.A) ∧ d.b.A.coeff s=1 ∧ d.B.coeff s=1-d.a := by
  simpa using np d.b d.raw d.head hs.at_s hs.low hs.pos
theorem swap' : d.H*U^2=norm R W*d.b.A := by
  apply mul_left_cancel₀ (nz0 (n0 0 1 (-1) d.raw.u d.raw.v))
  linear_combination U^2*d.swap - norm R W*d.b.aa
theorem qeq : U*(U*d.b.Q)=V^2*d.b.A := by
  apply mul_left_cancel₀ (nz0 (n0 0 1 (-1) d.raw.u d.raw.v))
  linear_combination U^2*d.b.qq-V^2*d.b.aa

theorem qrow (h : Low j (dev s U V)) (e : n<j+j) :
    (U*d.b.Q).coeff n=read n (2*s) d.K + 2*(err s U V*d.b.A).coeff n := by
  have k : Low (n+1) (U*d.b.Q - (X^(2*s)*d.K+C 2*(err s U V*d.b.A))) := by
    apply Low.strip _ d.raw.u
    rw [show (U*d.b.Q - (X^(2*s)*d.K+C 2*(err s U V*d.b.A)))*U=
      dev s U V*dev s U V*d.b.A by
        simp only [K,err,dev,show X^(2*s)=(X^s:ZP)^2 by rw [Nat.mul_comm,pow_mul]]
        norm_num
        linear_combination d.qeq]
    exact ((h.prod h).mono e).right _
  have z := k n (by omega)
  rw [coeff_sub,sub_eq_zero,coeff_add,coeff_C_mul] at z
  exact z

theorem frow (hs : First s V) (h : Low j (dev s U V)) (e : n<j+j) (jn : j≤s+n+1) :
    d.F.coeff n=d.K.coeff n+read n (2*s) d.K+read n (3*s) d.K+
      2*(err s U V*d.b.A).coeff n+3*read n s (err s U V*d.b.A) := by
  have r := approx (n:=n) (k:=n+1) d.b.aa.symm d.raw.u h
    (show Low (n+1) (U-U) from fun i _ => by simp) hs.low (by omega) e (by omega) (by omega)
  have z := r n (by omega)
  simpa only [coeff_sub,sub_eq_zero,ans,coeff_add,coeff_C_mul,K,read,
    sub_self,zero_mul,coeff_zero,mul_zero,add_zero] using z

theorem hrow (ht : First t W) (h : Low j (dev t R W)) (a : Low k (R-U))
    (jk : j≤t+k) (dd : n<j+j) (ee : n<k+k) (es : n<k+2*t) :
    d.H.coeff n=d.K.coeff n+read n (2*t) d.K+read n (3*t) d.K+
      2*(err t R W*d.b.A).coeff n+3*read n t (err t R W*d.b.A)+3*((R-U)*d.b.A).coeff n := by
  have r := approx d.swap' d.raw.u h a ht.low jk dd ee es
  have z := r n (by omega)
  simpa only [coeff_sub,sub_eq_zero,ans,coeff_add,coeff_C_mul,K,read] using z
end Side
end G105
