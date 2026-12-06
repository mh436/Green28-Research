import ShiftHoles24
import EndValues24
import Residuals24
import NormQuot24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24.Frame
variable {A B : Poly} {t a : ℕ} (H : Frame A B t a)

theorem third_at_unit : H.Q 3 a= -2 := by
  have dep:=H.deep
  have ap:=H.ap
  have e:=H.quotient 2 (i:=(a:ℤ)) (by omega)
  rw [H.early 3 (by omega),atZ_neg _ (show (a:ℤ)-t<0 by omega),mul_zero,add_zero] at e
  have form : asReal (H.I^2)*B=B+C (2:ℝ)*(X^a*(asReal H.K*B))+X^(2*a)*(asReal H.K^2*B):=by
    rw [H.flip,show 2*a=a*2 by omega,pow_mul];simp [asReal];rw [show C (2:ℝ)=(2:Poly) by exact map_ofNat _ _];ring
  have ba:=(H.S.least_unit_contact H.au H.ap H.least).1
  simp only [U,atZ_nat,form,coeff_add,coeff_C_mul,coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,
    if_neg (show ¬2*a≤a by omega),mul_coeff_zero,as_real_coeff,H.k0,H.S.b0,ba] at e
  exact_mod_cast (show (H.Q 3 a:ℝ)= -2 by norm_num at e;exact e)

include H

theorem actual_fill {i : ℤ} (nz : 0<atZ B i) : atZ (actualWord A B) i=1 := by
  have cap:=(mass_bounds H.S i).1
  have pos:=mul_nonneg (H.S.ha t) (zread_nonneg H.S.hb (i-t))
  have fill:=(zread_binary H.S.bits i).resolve_left (by intro zz;linarith only [mass_row H.S i,zz,nz,cap,pos])
  have e:=atZ_cast (actualWord A B) i
  rw [show asReal (actualWord A B)=A*B from binary_lift H.S.bits,fill] at e
  exact_mod_cast e.symm

theorem reflected_rows {h : ℕ} {m D : ℤ[X]} (pos : 0<h) (side : Side A B t (t+h) 0 m (unitMask A) D)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) :
    let c:= -m.coeff 1
    let j:ℤ:=(t:ℤ)-h
    let k:ℤ:=(t:ℤ)-2*h
    let b:=H.Q 3 ((a:ℤ)-3*h)
    IsBit (1-c+H.W j+H.Q 2 k) ∧ IsBit ((2+b)*c-1+H.W (j+a)+H.V (k+a)) := by
  have dep:=H.deep
  have ap:=H.ap
  have qr:=H.quotient_end_values
  have nz:=H.nonzero_reads
  have row (i:ℤ) (lo : i<4*(t:ℤ)) (hi : 0≤i) :
      IsBit (atZ (actualWord A B) i+H.Q 1 (i-((t:ℤ)+h))-H.Q 1 (i-t)+H.Q 2 (i-2*((t:ℤ)+h))-H.Q 2 (i-t-((t:ℤ)+h))+
      (1-(-m.coeff 1))*H.Q 3 (i-3*t)-H.Q 3 (i-t-2*((t:ℤ)+h))+(-m.coeff 1)*H.Q 3 (i-3*((t:ℤ)+h))) := by
    have ratio:=norm_flip_row (m:=m) (D:=D) (s:=t+h) H.inv (by omega) side.top tr sec lo
    dsimp only at ratio
    rw [←side.actual] at ratio
    simp only [Nat.cast_add] at ratio
    change atZ (word m (unitMask A) D 0 (t+h)) i=_ at ratio
    dsimp only [Q,actualWord]
    rw [←ratio,H.pal]
    simpa only [atZ,if_pos hi] using side.flip i.toNat
  have q0:=H.lowQ 2 (i:=0) (by omega)
  rw [show atZ B 0=1 by simpa [atZ] using H.S.b0] at q0
  have q00 : H.Q 3 0=1:=by exact_mod_cast q0
  have qneg (i:ℤ) (lt : i<0) : H.Q 3 i=0:=atZ_neg _ lt
  dsimp only
  constructor
  · have main:=row (3*(t:ℤ)) (by omega) (by omega)
    rw [show H.Q 1 ((3*(t:ℤ))-((t:ℤ)+(h:ℤ)))=H.Q 1 ((t:ℤ)+((t:ℤ)-(h:ℤ))) from congrArg (H.Q 1) (by ring),
      show H.Q 1 ((3*(t:ℤ))-(t:ℤ))=H.Q 1 (2*(t:ℤ)) from congrArg (H.Q 1) (by ring),
      show H.Q 2 ((3*(t:ℤ))-2*((t:ℤ)+(h:ℤ)))=H.Q 2 (((t:ℤ)-2*(h:ℤ))) from congrArg (H.Q 2) (by ring),
      show H.Q 2 ((3*(t:ℤ))-(t:ℤ)-((t:ℤ)+(h:ℤ)))=H.Q 2 (((t:ℤ)-(h:ℤ))) from congrArg (H.Q 2) (by ring),
      show H.Q 3 ((3*(t:ℤ))-3*(t:ℤ))=H.Q 3 (0) from congrArg (H.Q 3) (by ring),
      show H.Q 3 ((3*(t:ℤ))-(t:ℤ)-2*((t:ℤ)+(h:ℤ)))=H.Q 3 (-(2*(h:ℤ))) from congrArg (H.Q 3) (by ring),
      show H.Q 3 ((3*(t:ℤ))-3*((t:ℤ)+(h:ℤ)))=H.Q 3 (-(3*(h:ℤ))) from congrArg (H.Q 3) (by ring),qr.1,H.actual_fill nz.1,q00,qneg _ (by omega),qneg _ (by omega)] at main
    convert main using 1;dsimp only [W];ring
  · have main:=row (3*(t:ℤ)+a) (by omega) (by omega)
    rw [show H.Q 1 ((3*(t:ℤ)+(a:ℤ))-((t:ℤ)+(h:ℤ)))=H.Q 1 ((t:ℤ)+(((t:ℤ)-(h:ℤ))+(a:ℤ))) from congrArg (H.Q 1) (by ring),
      show H.Q 1 ((3*(t:ℤ)+(a:ℤ))-(t:ℤ))=H.Q 1 (2*(t:ℤ)+(a:ℤ)) from congrArg (H.Q 1) (by ring),
      show H.Q 2 ((3*(t:ℤ)+(a:ℤ))-2*((t:ℤ)+(h:ℤ)))=H.Q 2 ((((t:ℤ)-2*(h:ℤ))+(a:ℤ))) from congrArg (H.Q 2) (by ring),
      show H.Q 2 ((3*(t:ℤ)+(a:ℤ))-(t:ℤ)-((t:ℤ)+(h:ℤ)))=H.Q 2 ((((t:ℤ)-(h:ℤ))+(a:ℤ))) from congrArg (H.Q 2) (by ring),
      show H.Q 3 ((3*(t:ℤ)+(a:ℤ))-3*(t:ℤ))=H.Q 3 ((a:ℤ)) from congrArg (H.Q 3) (by ring),
      show H.Q 3 ((3*(t:ℤ)+(a:ℤ))-(t:ℤ)-2*((t:ℤ)+(h:ℤ)))=H.Q 3 ((((t:ℤ)-2*(h:ℤ))+(a:ℤ))-(t:ℤ)) from congrArg (H.Q 3) (by ring),
      show H.Q 3 ((3*(t:ℤ)+(a:ℤ))-3*((t:ℤ)+(h:ℤ)))=H.Q 3 ((a:ℤ)-3*(h:ℤ)) from congrArg (H.Q 3) (by ring),qr.2,H.actual_fill nz.2,H.third_at_unit] at main
    convert main using 1;dsimp only [W,V];ring

end Green28R24.Frame
