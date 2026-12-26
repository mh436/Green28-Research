import Root104
noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
abbrev norm := G104.nm 0 1 (-1)

structure Side (U V R W : ZP) where
  a : ℝ
  B : RP
  F : ZP
  H : ZP
  raw : Input a U V B
  ind : Indep a
  cubic : a^3+a=1
  bf : Bits F
  bh : Bits H
  eq : act a U V*B=liftR F
  swap : norm U V * H = F*norm R W
  flip : Bin (act a (reflect U.natDegree R) (reflect U.natDegree W)*B)
  b : Table 0 1 (-1) a U V F B

structure Bridge (U V R W : ZP) where
  f : Side U V R W
  h : Side R W U V
  deg : R.natDegree=U.natDegree
  corr : W*reflect U.natDegree W=V*reflect U.natDegree V
  transfer : W=reflect U.natDegree V → R=reflect U.natDegree U

variable {a : ℝ} {U V R W F H : ZP} {B : RP}
theorem make (c : Input a U V B) (ind : Indep a) (root : a^3+a=1)
    (bf : Bits F) (bh : Bits H) (eq : act a U V*B=liftR F)
    (sw : norm U V * H = F*norm R W)
    (flip : Bin (act a (reflect U.natDegree R) (reflect U.natDegree W)*B)) :
    Nonempty (Side U V R W) := by
  have rel : a^3-((0:ℤ):ℝ)*a^2+((1:ℤ):ℝ)*a+((-1:ℤ):ℝ)=0 := by push_cast; linarith
  obtain ⟨b⟩ := mkTable rel ind (mono_of_bit c.hu (nz0 c.u)) c.dv eq
  exact ⟨⟨a,B,F,H,c,ind,root,bf,bh,eq,sw,flip,b⟩⟩

def Bridge.rev (d : Bridge U V R W) : Bridge R W U V where
  f := d.h
  h := d.f
  deg := d.deg.symm
  corr := by rw [d.deg,d.corr]
  transfer := by
    rw [d.deg]
    intro e
    have := d.transfer (by rw [e,twice])
    rw [this,twice]

def Bridge.twin (d : Bridge U V R W) : Twin 0 1 (-1) d.f.a U V d.f.F d.f.B 0 where
  R := R
  W := W
  H := d.f.H
  br := d.h.raw.hu
  bw := d.h.raw.hv
  bh := d.f.bh
  r0 := d.h.raw.u
  w0 := d.h.raw.v
  lw := fun _ h => by omega
  dr := d.deg.le
  dw := d.h.raw.dv.le.trans d.deg.le
  eq := d.f.swap
  flip := d.f.flip

theorem revbits (h : Bits F) (n : ℕ) : Bits (reflect n F) := by
  intro i;rw [coeff_reflect];apply h

theorem revin (c : Input a U V B) (br : Bits R) (bw : Bits W) (nr : R.natDegree=U.natDegree)
    (r0 : R.coeff 0=1) (w0 : W.coeff 0=0) (nw : W≠0) (dw : W.natDegree<R.natDegree)
    (flip : Bin (act a (reflect U.natDegree R) (reflect U.natDegree W)*B)) :
    Input a R W B.reverse := by
  rw [←nr] at flip
  obtain ⟨dr,or',ow,dw'⟩ := ends br r0 dw w0
  have k : Input a (reflect R.natDegree R) (reflect R.natDegree W) B :=
    ⟨c.pos,c.lt,revbits br _,revbits bw _,nonzero_reverse nw _,dw',or',ow,c.hb,c.b,flip⟩
  have h := k.reverse
  rw [dr,twice,twice] at h
  exact h

theorem underlying (c : Input a U V B) (f : act a U V*B=liftR F) :
    act a (reflect U.natDegree U) (reflect U.natDegree V)*B.reverse =
      liftR (reflect (U.natDegree+B.natDegree) F) := by
  have h := (act_degree a c.hu c.u c.dv).1
  rw [flip_act,Polynomial.reverse,←reflect_mul _ _ h.le le_rfl,f]
  ext i
  rw [coeff_reflect,lift_coeff,lift_coeff,coeff_reflect]

end G105
