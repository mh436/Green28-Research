import Fork106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}

structure Jet (n : ℕ) (P : ZP) (a : ℤ) : Prop where
  low : Low n P
  val : P.coeff n=a

namespace Jet
variable {x y : ℤ} {P : ZP}
theorem zero (h : Low i U) (l : n<i) : Jet n U 0 := ⟨h.mono l.le,h n l⟩
theorem ofLow (h : Low n U) : Jet n U (U.coeff n) := ⟨h,rfl⟩
theorem add (h : Jet n U x) (g : Jet n V y) : Jet n (U+V) (x+y) :=
  ⟨h.low.plus g.low,by rw [coeff_add,h.val,g.val]⟩
theorem sub (h : Jet n U x) (g : Jet n V y) : Jet n (U-V) (x-y) :=
  ⟨h.low.minus g.low,by rw [coeff_sub,h.val,g.val]⟩
theorem mul (h : Jet i U x) (g : Jet j V y) : Jet (i+j) (U*V) (x*y) :=
  ⟨h.low.prod g.low,by rw [h.low.leading g.low,h.val,g.val]⟩
theorem times (h : Jet i U x) (P : ZP) : Jet i (U*P) (x*P.coeff 0) :=
  ⟨h.low.right _,by rw [h.low.head,h.val]⟩
theorem ofShift (h : Jet i U x) (s : ℕ) : Jet (s+i) (X^s*U) x := by
  have b := (ofLow (lowX s)).mul h
  rwa [coeff_X_pow,if_pos rfl,one_mul] at b
theorem power (l : i≤j) : Jet i (X^j) (if i=j then 1 else 0) :=
  ⟨(lowX j).mono l,by rw [coeff_X_pow]⟩
theorem strip (h : Jet i (U*P) x) (hP : P.coeff 0=1) : Jet i U x := by
  have l := h.low.strip hP
  exact ⟨l,by have e := h.val;rwa [l.head,hP,mul_one] at e⟩
end Jet

def modl (k b : ℕ) : ZP := 1+X^k-X^b

namespace Side
variable (d : Side U V R W)
set_option maxHeartbeats 600000 in
theorem jump {x y : ℤ} (a : Low n (U-R)) (w : Low t W)
    (t0 : 0<t) (h : n<2*n)
    (p0 : Jet n (V^2-W^2-X^(2*s)*U*modl k b) x)
    (p1 : Jet n (V^3-W^3) y) :
    d.F.coeff n-d.H.coeff n=3*(U.coeff n-R.coeff n)+
      (X^(2*s)*(modl k b*d.b.A)).coeff n+x+y := by
  let Xs := (X:ZP)^(2*s)
  let L := modl k b
  let m := d.F-d.H-Xs*(L*d.b.A)
  have id : m*U^2 =
    ((U-R)*(U^2+U*R+R^2) + (V^2-W^2-Xs*U*L)*U +
    (U-R)*W^2 + (V^3-W^3))*d.b.A := by
    dsimp only [m]
    rw [sub_mul,sub_mul,←d.b.aa,d.swap']
    dsimp only [norm,nm]
    norm_num
    ring
  have k0 := Jet.zero (a.prod (w.prod w)) (show n<n+(t+t) by omega)
  rw [←sq] at k0
  have z := (((((Jet.ofLow a).times (U^2+U*R+R^2)).add (p0.times U)).add k0).add p1).times d.b.A
  dsimp only [Xs,L] at id
  rw [←id] at z
  have hh := (z.strip (by rw [sq,coeff_mul_zero,d.raw.u,one_mul])).val
  have r : R.coeff 0=1 := by
    have y0 := a 0 (by omega)
    rwa [coeff_sub,d.raw.u,sub_eq_zero,eq_comm] at y0
  simp only [m,Xs,L,coeff_sub,coeff_add,sq,coeff_mul_zero,d.raw.u,r,d.a0] at hh
  omega

set_option maxHeartbeats 600000 in
theorem jumpRev {x : ℤ} (a : Low n (U-R)) (w : Low s W)
    (s0 : 0<s) (h : n<2*n)
    (p0 : Jet n (W^2-V^2-X^(2*s)*U*modl k b) x)
    (p1 : Jet n (W^3-V^3) 0) :
    d.H.coeff n-d.F.coeff n=3*(R.coeff n-U.coeff n)+
      (X^(2*s)*(modl k b*d.b.A)).coeff n+x := by
  let Xs := (X:ZP)^(2*s)
  let L := modl k b
  let m := d.H-d.F-Xs*(L*d.b.A)
  have id : m*U^2 =
    ((R-U)*(U^2+U*R+R^2) + (W^2-V^2-Xs*U*L)*U +
    (R-U)*W^2 + (W^3-V^3))*d.b.A := by
    dsimp only [m]
    rw [sub_mul,sub_mul,←d.b.aa,d.swap']
    dsimp only [norm,nm]
    norm_num
    ring
  have k0 := Jet.zero ((gap a).prod (w.prod w)) (show n<n+(s+s) by omega)
  rw [←sq] at k0
  have z := (((((Jet.ofLow (gap a)).times (U^2+U*R+R^2)).add (p0.times U)).add k0).add p1).times d.b.A
  dsimp only [Xs,L] at id
  rw [←id] at z
  have hh := (z.strip (by rw [sq,coeff_mul_zero,d.raw.u,one_mul])).val
  have r : R.coeff 0=1 := by
    have y0 := a 0 (by omega)
    rwa [coeff_sub,d.raw.u,sub_eq_zero,eq_comm] at y0
  simp only [m,Xs,L,coeff_sub,coeff_add,sq,coeff_mul_zero,d.raw.u,r,d.a0] at hh
  omega
end Side
end G105
