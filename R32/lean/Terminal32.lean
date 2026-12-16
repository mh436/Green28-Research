import Rigidity32
import Line32

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29 Green28R30
open FiniteDimensional
namespace Green28R32

theorem eliminate {U V F G H : Poly} {u v w : ℝ} (ne : V≠0)
    (a : U*F=V*(G+C u*F)) (b : U*G=V*(H+C v*G+C w*F)) :
    G^2-F*H= -C (u-v)*(F*G)+C w*F^2 := by
  apply mul_left_cancel₀ ne
  rw [map_sub]
  linear_combination -G*a+F*b

theorem down_rows {U V f g h : Poly} {u v w : ℝ} {l j k p : ℕ}
    (ne : V≠0) (jl : l+p=j) (kj : j+p=k)
    (a : U*(X^k*f)=V*(X^j*g+C u*(X^k*f)))
    (b : U*(X^j*g)=V*(X^l*h+C v*(X^j*g)+C w*(X^k*f))) :
    g^2-f*h=X^p*(-C (u-v)*(f*g)+C w*(X^p*f^2)) := by
  have eq:=eliminate ne a b
  apply mul_left_cancel₀ (show (X:Poly)^l*X^l*X^p*X^p≠0 by simp [X_ne_zero])
  rw [←kj,←jl,pow_add,pow_add] at eq
  linear_combination eq

theorem close_up {U V f g : Poly} {u e r : ℝ} {j k p : ℕ}
    (f0 : f.coeff 0=1) (kj : j+p=k)
    (a : U*(X^k*f)=V*(X^j*g+C u*(X^k*f)))
    (lock : g=f-C e*(X^p*f)+C r*(X^(p+p)*f)) :
    X^p*U=V+C (u-e)*(X^p*V)+C r*(X^(p+p)*V) := by
  have fn : f≠0:=by
    intro z
    rw [z,coeff_zero] at f0
    exact zero_ne_one f0
  apply mul_right_cancel₀ (show (X:Poly)^j*f≠0 from mul_ne_zero (pow_ne_zero _ X_ne_zero) fn)
  rw [←kj,pow_add,lock] at a
  rw [map_sub]
  linear_combination a

theorem endpoint {A B U V : Poly} {p : ℕ} (H : Normalized A B)
    (L : Line A U V p) (nz : B.coeff p≠0) (e r : ℝ)
    (eq : X^p*U=V+C e*(X^p*V)+C r*(X^(p+p)*V)) : False := by
  let D:=A.natDegree
  have pos:=L.pos
  have endA : A.coeff D=1:=H.ma.coeff_natDegree
  obtain ⟨vd,ud⟩:=L.unit D (Or.inr endA)
  have high (i : ℕ) (lt : D<i) : V.coeff i=0:=
    (L.unit i (Or.inl (coeff_eq_zero_of_natDegree_lt lt))).1
  have le : p≤D:=by
    by_contra! lt
    exact one_ne_zero (L.vp.symm.trans (high _ lt))
  have gap : A.coeff (D-p)=0:=by
    by_contra n
    have :=Green28R03.unit_pair_unique A B H.ha H.hb H.bits D 0 (D-p) p
      endA H.b0 n nz (by omega)
    omega
  have z:=(L.unit (D-p) (Or.inl gap)).1
  have tail : (X^(p+p)*V).coeff (p+D)=0:=by
    rw [coeff_X_pow_mul',if_pos (by omega),show p+D-(p+p)=D-p by omega,z]
  have row:=congrArg (fun T : Poly=>T.coeff (p+D)) eq
  dsimp only at row
  rw [shift_read,ud,endA,coeff_add,coeff_add,coeff_C_mul,coeff_C_mul,
    high _ (by omega),shift_read,vd,tail] at row
  norm_num at row

end Green28R32
