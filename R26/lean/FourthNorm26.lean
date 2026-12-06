import FourthInverse26
import GridTable24
import ThirdUnit23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

theorem inverse_cube_collect (x L Z M K R₂ R₃ R₄ V:ℤ[X]) :
    M-3*(Z*M)+6*((x^2+2*x^3+x^4*(1+2*L)+x^5*R₂)*M)-
      10*((x^3+3*x^4+x^5*R₃)*M)+15*((x^4+x^5*R₄)*M)-x^5*V^5*K =
    M-C 3*(Z*M)+C 6*(x^2*M)+C 2*(x^3*M)+x^4*((C 12*L-C 9)*M)+
      x^5*((6*R₂-10*R₃+15*R₄)*M-V^5*K) :=by simp only [map_ofNat];ring

/-- The fourth multiple of a long-side unit in the norm quotient, including the 3a slot. -/
theorem inverse_cube_fourth {P D L:ℤ[X]} {a:ℕ} (ap:0<a)
    (shape:P-1=X^a+X^(2*a)+X^(3*a)*L) :
    let M:=P^3*D
    D.coeff (4*a)=M.coeff (4*a)-3*((P-1)*M).coeff (4*a)+
      6*M.coeff (2*a)+2*M.coeff a+(12*L.coeff 0-9)*M.coeff 0 :=by
  let x:ℤ[X]:=X^a
  let Z:=P-1
  let U:=1+x*L
  let V:=1+x*U
  let M:=P^3*D
  have pw (k:ℕ):x^k=X^(k*a):=by dsimp [x];rw [←pow_mul,Nat.mul_comm]
  have zx:Z=x*V:=by dsimp only [Z,V,U];rw [shape,←pw 2,←pw 3];dsimp [x];ring
  let R₂:=2*L+x*L^2
  let R₃:=3*L+3*U^2+x*U^3
  let R₄:=4*U+6*x*U^2+4*x^2*U^3+x^3*U^4
  have q2:Z^2=x^2+2*x^3+x^4*(1+2*L)+x^5*R₂:=by rw [zx];dsimp [V,U,R₂];ring
  have q3:Z^3=x^3+3*x^4+x^5*R₃:=by rw [zx];dsimp [V,U,R₃];ring
  have q4:Z^4=x^4+x^5*R₄:=by rw [zx];dsimp only [V,R₄];ring
  have q5:Z^5=x^5*V^5:=by rw [zx,mul_pow]
  have p:P=1+Z:=by dsimp [Z];ring
  let K:=(21+35*Z+15*Z^2)*D
  have full:D=M-3*(Z*M)+6*(Z^2*M)-10*(Z^3*M)+15*(Z^4*M)-Z^5*K:=by
    dsimp only [M,K];rw [p];ring
  let tail:=(6*R₂-10*R₃+15*R₄)*M-V^5*K
  have sparse:D=M-C 3*(Z*M)+C 6*(x^2*M)+C 2*(x^3*M)+x^4*((C 12*L-C 9)*M)+x^5*tail:=by
    calc
      _ = _ := full
      _ = _ := by rw [q2,q3,q4,q5];exact inverse_cube_collect x L Z M K R₂ R₃ R₄ V
  have eq:=congrArg (fun S:ℤ[X]=>S.coeff (4*a)) sparse
  simp only [pw,coeff_add,coeff_sub,coeff_C_mul,coeff_X_pow_mul',if_pos (show 2*a≤4*a by omega),
    if_pos (show 3*a≤4*a by omega),if_pos le_rfl,if_neg (show ¬5*a≤4*a by omega),
    Nat.sub_self,show 4*a-2*a=2*a by omega,show 4*a-3*a=a by omega,
    mul_coeff_zero,coeff_C,if_true,add_zero] at eq
  exact eq

theorem long_mask {A B:Poly} {r a:ℕ} (S:Single A B r) (dg:(minpoly ℤ (A.coeff r)).natDegree=4)
    (pal:unitMask A=(unitMask A).reverse) (au:a∈units A) (ap:a≠0) (least:∀p∈units A,p≠0 → a≤p)
    (long:3*a<r) (occ:(unitMask A).coeff (2*a)=1) :
    ∃L:ℤ[X],unitMask A-1=X^a+X^(2*a)+X^(3*a)*L ∧ L.coeff 0=(unitMask A).coeff (3*a) :=by
  obtain ⟨H⟩:=reads_exist S au ap least pal (by omega)
  have un:2*a∈units A:=by
    apply mem_units.mpr
    by_contra ne;rw [unitMask_coeff,if_neg ne] at occ;omega
  have gap (p:ℕ) (pu:p∈units A) (above:2*a<p):2*a+(a-1)<p:=by
    by_contra! low
    have eq:=third_band_unique S pal au ap least (by omega) dg un le_rfl (by omega) pu above.le (by omega)
    omega
  obtain ⟨L,v⟩:=mask_tail_gap H gap
  rw [occ,C_1,show a-1+1=a by omega,mul_add,mul_one,←mul_assoc,←pow_add,show 2*a+a=3*a by omega,←add_assoc] at v
  have cp:=congrArg (fun T:ℤ[X]=>T.coeff (3*a)) v
  refine ⟨L,v,?_⟩
  simpa only [coeff_sub,coeff_one,if_neg (show 3*a≠0 by omega),sub_zero,coeff_add,coeff_X_pow,
    if_neg (show a≠3*a by omega),if_neg (show 2*a≠3*a by omega),if_neg (show 3*a≠a by omega),
    if_neg (show 3*a≠2*a by omega),coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,zero_add] using cp.symm

end Green28R26
