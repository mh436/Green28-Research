import InverseBands23
import ActualMass24
import FifthInterior24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23
namespace Green28R24

theorem inverse_agree {P I T : ℤ[X]} {N M : ℕ} (v : InverseAt P I N) (w : InverseAt P T M)
    (B : Poly) {i : ℤ} (n : i<N) (m : i<M) :
    atZ (asReal I*B) i=atZ (asReal T*B) i := by
  have e : asReal I*B*asReal (P*T)=asReal T*B*asReal (P*I):=by simp [asReal];ring
  rw [←atZ_inv w (asReal I*B) m,e,atZ_inv v _ n]

theorem mask_second {A B : Poly} {r a : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (pal : unitMask A=(unitMask A).reverse) :
    ∃L:ℤ[X],unitMask A-1=X^a+X^(2*a)*L := by
  apply second_mask_band
  · simp [coeff_sub,unitMask_coeff,mem_units.mp au,coeff_one,ap]
  intro j small ne
  by_cases z : j=0
  · subst j;simp [coeff_sub,(mask_data S).2.2.1]
  have gone : j∉units A:=by
    intro ju
    have lo:=least j ju z
    exact no_unit_between S pal au ap least (by omega) small ju
  simp [coeff_sub,unitMask_coeff,coeff_one,show A.coeff j≠1 by simpa only [mem_units] using gone,z]

theorem two_band_inverse {A B : Poly} {r a N : ℕ} {I L : ℤ[X]} (S : Single A B r) (v : InverseAt (unitMask A) I N)
    (band : unitMask A-1=X^a+X^(2*a)*L) {i : ℤ} (fit : i<N) :
    (i<3*(a:ℤ) → atZ (asReal I*B) i=atZ B i-tailRead A B i+atZ B (i-2*a)) ∧
    (i<4*(a:ℤ) → atZ (asReal I*B) i=atZ B i-tailRead A B i+2*tailRead A B (i-a)-atZ B (i-2*a)-atZ B (i-3*a)) := by
  let P:=unitMask A
  let Z:=P-1
  let x:ℤ[X]:=X^a
  have form : P=1+(x+x^2*L):=by
    have h:=band
    rw [show 2*a=a*2 by omega,pow_mul] at h
    dsimp [P,x];rw [←h];ring
  have rel : Z=x+x^2*L:=by dsimp [Z];rw [form];ring
  have powers (k:ℕ) : x^k=X^(k*a):=by dsimp [x];rw [←pow_mul,Nat.mul_comm]
  constructor
  · intro lt
    let T:=1-Z+x^2
    have inv : InverseAt P T (3*a):=by
      refine ⟨1-C 2*L+x*(L-L^2),?_⟩
      dsimp only [T];rw [←powers,rel,form];norm_num;ring
    have eq : asReal T*B=B-asReal Z*B+X^(2*a)*B:=by
      dsimp [T];rw [powers];simp [asReal];ring
    rw [inverse_agree v inv B fit (by exact_mod_cast lt),eq,atZ_add,atZ_sub,atZ_shift,tail_as_polynomial S]
    push_cast;ring
  · intro lt
    let T:=1-Z+C 2*x*Z-x^2-x^3
    have inv : InverseAt P T (4*a):=by
      refine ⟨-1+C 3*L-L^2+x*(L*(-1+C 2*L)),?_⟩
      dsimp only [T];rw [←powers,rel,form];norm_num;ring
    have eq : asReal T*B=B-asReal Z*B+C (2:ℝ)*(X^a*(asReal Z*B))-X^(2*a)*B-X^(3*a)*B:=by
      dsimp only [T];rw [powers,powers];dsimp [x];simp [asReal];rw [show C (2:ℝ)=(2:Poly) by exact map_ofNat _ _];ring
    rw [inverse_agree v inv B fit (by exact_mod_cast lt),eq,atZ_sub,atZ_sub,atZ_add,atZ_sub,
      atZ_scalar,atZ_shift,atZ_shift,atZ_shift,tail_as_polynomial S,tail_as_polynomial S]
    push_cast;ring

theorem quotient_one_shift {x u : ℝ} {q : ℤ} (bound : 0≤x ∧ x≤1) (pos : 0<u) (small : u<1) :
    ((q:ℝ)=x+u → x=1-u) ∧ ((q:ℝ)=x-u → x=u) := by
  constructor <;> intro e
  · have lo : (0:ℝ)<q:=by linarith only [e,bound.1,pos]
    have hi : (q:ℝ)<2:=by linarith only [e,bound.2,small]
    have low : 0<q:=by exact_mod_cast lo
    have high : q<2:=by exact_mod_cast hi
    have zz : q=1:=by omega
    rw [zz] at e;push_cast at e;linarith only [e]
  · have lo : (-1:ℝ)<q:=by linarith only [e,bound.1,small]
    have hi : (q:ℝ)<1:=by linarith only [e,bound.2,pos]
    have low : -1<q:=by exact_mod_cast lo
    have high : q<1:=by exact_mod_cast hi
    have zz : q=0:=by omega
    rw [zz] at e;push_cast at e;linarith only [e]

end Green28R24
