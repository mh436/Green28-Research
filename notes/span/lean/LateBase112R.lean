import FarVoid112R
import Result112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
structure LateCase (b : Bridge U V U W) (p q n d i j S : ℕ) : Prop where
  data : Data U V W p q n d i j S
  gap : Low (p+1) (U-1)
  align : n=2*p+i
  budget : d+2*j≤p
  room : q≤p+d
  low : b.f.B.coeff (p+d-q)=1
  mid : mark b.f.B p (d+2*(j-i))
  stop : mark b.f.B p (d+2*j)
  seed : mark b.f.B p (i+d)

def lag (f : Side U V U W) := (2-U)*f.b.A

theorem range_lag (f : Side U V U W) (hs : First p V)
    (lo : Low n (err p U V)) (pn : 2*p<n)
    (gap : Low (p+1) (U-1)) (l : t<2*p) :
    -1≤(lag f).coeff t ∧ (lag f).coeff t≤1 ∧
    ((lag f).coeff t=1 → f.B.coeff t=f.money t ∧ f.F.coeff t=1) ∧
    (f.money t<1 → (lag f).coeff t=f.F.coeff t) ∧
    (t≤p → 0≤(lag f).coeff t) := by
  have z := in_balance f hs (show U=1+(U-1) by ring) gap (show t<p+1+p by omega)
  rw [one_mul,show liftR 1=1 by simp [liftR],one_mul,f.k2 hs lo (by omega) l] at z
  have a : f.B.coeff t≤f.money t := by simpa using f.part f.raw.u (Nat.zero_le t)
  have cs := f.cost t
  have lower : (0:ℝ)≤f.b.A.coeff t := by linarith only [z,cs.2.1,f.raw.hb t]
  have upper : (f.b.A.coeff t:ℝ)≤f.F.coeff t := by linarith only [z,a]
  have eq : (lag f).coeff t=2*f.b.A.coeff t-f.F.coeff t := by
    rw [←f.k2 hs lo (by omega) l]
    unfold lag Side.K
    rw [sub_mul,two_mul,coeff_sub,coeff_add]
    ring
  have y := f.bf t
  have le : 0≤f.b.A.coeff t := by exact_mod_cast lower
  have hi : f.b.A.coeff t≤f.F.coeff t := by exact_mod_cast upper
  refine ⟨by omega,by omega,fun e => ?_,fun h => ?_,fun g => ?_⟩
  · rw [show f.b.A.coeff t=f.F.coeff t by omega] at z
    exact ⟨by linarith only [z],by omega⟩
  · have x : (f.F.coeff t:ℝ)<f.b.A.coeff t+1 := by linarith only [z,h,f.raw.hb t]
    have xx : f.F.coeff t<f.b.A.coeff t+1 := by exact_mod_cast x
    omega
  have k := f.k2 (n:=t) hs lo (by omega) l
  unfold Side.K at k
  rw [quiet _ gap g] at k
  omega

theorem low_lag (f : Side U V U W) (gap : Low (p+1) (U-1)) :
    Low (p+1) (lag f-f.b.A) := by
  rw [show lag f-f.b.A= -((U-1)*f.b.A) by unfold lag;ring]
  intro k h
  rw [coeff_neg,(gap.right f.b.A) k h,neg_zero]

theorem unit_payment (f : Side U V U W) (hs : First p V)
    (lo : Low n (err p U V)) (pn : 2*p<n)
    (gap : Low (p+1) (U-1)) (l : i+j<2*p)
    (v : V.coeff i=1) (w : f.B.coeff j=1) :
    (lag f).coeff (i+j)=1 ∧ f.B.coeff (i+j)=1-f.a := by
  have e := f.mass (i+j)
  have cc := f.cost (i+j)
  have v1 := pair_le (bitNN f.raw.hv) f.raw.hb i j
  rw [lift_coeff,v,Int.cast_one,w,one_mul] at v1
  have he := mul_le_mul_of_nonneg_left v1 f.raw.pos.le
  have ft := (f.bf _).resolve_left (by
    intro off
    rw [off,Int.cast_zero] at e
    linarith only [e,he,cc.1,f.raw.pos])
  have lim := range_lag f hs lo pn gap l
  have lag1 := (lim.2.2.2.1 (by linarith only [e,he,cc.2.2,f.raw.pos])).trans ft
  refine ⟨lag1,?_⟩
  have t := (lim.2.2.1 lag1).1
  have m := ((low_lift hs.low).prod (f.b0 hs).1) (i+j) (by omega)
  rw [mul_sub,coeff_sub,sub_eq_zero,←show liftR (V*f.b.A) =
     liftR V * liftR f.b.A by simp [liftR],lift_coeff] at m
  have upper : ((V*f.b.A).coeff (i+j):ℝ)<2 := by
    apply lt_of_mul_lt_mul_left _ f.raw.pos.le
    rw [←m]
    linarith only [e,cc.1,cc.2.2,light _ f.raw.pos f.cubic]
  have one : (V*f.b.A).coeff (i+j)=1 := by
    rw [m] at v1
    have le : 1≤(V*f.b.A).coeff (i+j) := by exact_mod_cast v1
    have lt : (V*f.b.A).coeff (i+j)<2 := by exact_mod_cast upper
    omega
  rw [m,one,Int.cast_one,ft,Int.cast_one] at e
  linarith only [e,t]
end G112Audit
#check G112Audit.range_lag
#print axioms G112Audit.range_lag
#check G112Audit.low_lag
#print axioms G112Audit.low_lag
#check G112Audit.unit_payment
#print axioms G112Audit.unit_payment
