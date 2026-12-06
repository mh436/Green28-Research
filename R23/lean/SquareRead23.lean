import SevenResults22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem square_coordinates (u : ℝ) (T Q x y z : ℤ) :
    Rep u 2 z ((x:ℝ)+((T:ℝ)-u)*y+((Q:ℝ)-u*((T:ℝ)-u))*z) := by
  let f : ℤ[X]:=C (x+T*y+Q*z)+C (-y-T*z)*X+C z*X^2
  refine ⟨f,natDegree_le_iff_coeff_eq_zero.mpr ?_,?_,?_⟩
  · intro n hn
    simp only [f,coeff_add,coeff_C_mul,coeff_C,coeff_X,coeff_X_pow]
    split_ifs <;> omega
  · simp only [f,coeff_add,coeff_C_mul,coeff_C,coeff_X,coeff_X_pow];norm_num
  · simp [f];ring

/-- The degree-two representation is valid even past the third shift when that slot vanishes. -/
theorem quartic_square_read {A B : Poly} {t : ℕ} {D : ℤ[X]} (S : Single A B t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4)
    (e : intMask (A*B).support=mix (minpoly ℤ (A.coeff t)) (unitMask A) (-X^t) 4*D)
    (i : ℕ) (zero : shifted D (3*t) i=0) :
    Rep (A.coeff t) 2 (shifted (unitMask A*D) (2*t) i) (B.coeff i) := by
  let m:=minpoly ℤ (A.coeff t)
  let P:=unitMask A
  let u:=A.coeff t
  let T:= -m.coeff 3
  let Q:=m.coeff 2
  let C':= -m.coeff 1
  let v:ℝ:=(T:ℝ)-u
  let w:ℝ:=(Q:ℝ)-u*v
  let z:ℝ:=(C':ℝ)-u*w
  have hm : m.Monic:=minpoly.monic (factor_integral S.ma S.mb S.bits t)
  have top : m.coeff 4=1:=deg ▸ hm.coeff_natDegree
  have tail : (m.coeff 0:ℝ)=u*z:=by
    have r:=quartic_constant deg hm (minpoly.aeval ℤ (A.coeff t))
    dsimp [z,w,v,C',Q,T];push_cast
    change (m.coeff 0:ℝ)=-(m.coeff 1:ℝ)*u-(m.coeff 2:ℝ)*u^2-(m.coeff 3:ℝ)*u^3-u^4 at r
    nlinarith only [r]
  let J:=asReal (P^3*D)+C v*(X^t*asReal (P^2*D))+C w*(X^(2*t)*asReal (P*D))+C z*(X^(3*t)*asReal D)
  have be : A*B=asReal (mix m P (-X^t) 4*D):=by rw [←e];exact (binary_lift S.bits).symm
  have pol : B=J:=by
    apply mul_left_cancel₀ S.ma.ne_zero
    rw [be,third_expansion (k:=0) m P D (t:=t) top,(mask_data S).2.2.2]
    dsimp only [J,mix]
    simp only [asReal,Polynomial.map_add,Polynomial.map_mul,Polynomial.map_pow,Polynomial.map_C,
      Polynomial.map_X,show ∀a:ℤ,(Int.castRingHom ℝ) a=(a:ℝ) from fun _=>rfl,
      Nat.zero_add,pow_zero,pow_one,mul_one,Int.cast_neg]
    rw [tail]
    dsimp only [z,w,v,T,Q,C',u,P]
    push_cast
    simp only [map_sub,map_mul,map_neg,show 2*t=t*2 by omega,show 3*t=t*3 by omega,
      show 4*t=t*4 by omega,pow_mul]
    ring
  rw [pol]
  dsimp only [J]
  simp only [coeff_add,coeff_C_mul,shift_coeff,as_real_coeff,coeff_X_pow_mul']
  change Rep u 2 (shifted (P*D) (2*t) i) _
  have zero' : ((if 3*t≤i then D.coeff (i-3*t) else 0 : ℤ):ℝ)=0:=by exact_mod_cast zero
  push_cast at zero'
  rw [zero',mul_zero,add_zero]
  simpa [shifted,Int.cast_ite,u,v,w] using
    (square_coordinates u T Q ((P^3*D).coeff i) (shifted (P^2*D) t i) (shifted (P*D) (2*t) i))

end Green28R23
