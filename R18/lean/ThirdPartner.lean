import IntegralQuadratic
import SpanCount

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R18

private def integerPairs (u : ℝ) (T N : ℤ) (eq : u^2=(T:ℝ)*u-N) : Subring ℝ where
  carrier:={x|∃ a c:ℤ,x=(a:ℝ)+(c:ℝ)*u}
  zero_mem':=⟨0,0,by simp⟩
  one_mem':=⟨1,0,by simp⟩
  add_mem':=by rintro _ _ ⟨a,b,rfl⟩ ⟨c,d,rfl⟩;exact ⟨a+c,b+d,by push_cast;ring⟩
  neg_mem':=by rintro _ ⟨a,b,rfl⟩;exact ⟨-a,-b,by push_cast;ring⟩
  mul_mem':=by
    rintro _ _ ⟨a,b,rfl⟩ ⟨c,d,rfl⟩
    refine ⟨a*c-b*d*N,a*d+b*c+b*d*T,?_⟩
    push_cast
    calc
      _=(a:ℝ)*c+((a:ℝ)*d+(b:ℝ)*c)*u+(b:ℝ)*d*u^2 := by ring
      _=_ := by rw [eq];ring

theorem cofactor_integer_pairs {A B : Poly} {t} (P : Single A B t) {T N : ℤ}
    (eq : (A.coeff t)^2=(T:ℝ)*A.coeff t-N) (j : ℕ) :
    ∃ a c : ℤ,B.coeff j=(a:ℝ)+(c:ℝ)*A.coeff t :=
  P.cofactor_coeff_in_ring (integerPairs _ T N eq) ⟨0,1,by simp⟩ j

private theorem large_slope {u w : ℝ} (alpha : Alphabet u w) {a c : ℤ}
    (eq : w=(a:ℝ)+(c:ℝ)*u) : 2≤|c| := by
  by_contra! small
  have lim:=abs_lt.mp small
  have ap:=alpha.up;have ab:=alpha.ub;have wp:=alpha.wp;have wb:=alpha.wb
  obtain ⟨lower,upper⟩:=lim
  rcases (show c=(-1) ∨ c=0 ∨ c=1 by omega) with hc|hc|hc <;> subst c
  · norm_num at eq
    have lo : (0:ℝ)<a:=by linarith only [eq,wp,ap]
    have hi : (a:ℝ)<2:=by linarith only [eq,wb,ab]
    have l : (0:ℤ)<a:=by exact_mod_cast lo
    have h : a<(2:ℤ):=by exact_mod_cast hi
    have a1 : a=1:=by omega
    exact alpha.wv (by rw [a1] at eq;push_cast at eq;linarith only [eq])
  · norm_num at eq
    have lo : (0:ℝ)<a:=by linarith only [eq,wp]
    have hi : (a:ℝ)<1:=by linarith only [eq,wb]
    have l : (0:ℤ)<a:=by exact_mod_cast lo
    have h : a<(1:ℤ):=by exact_mod_cast hi
    omega
  · norm_num at eq
    have lo : (-1:ℝ)<a:=by linarith only [eq,wp,ab]
    have hi : (a:ℝ)<1:=by linarith only [eq,wb,ap]
    have l : (-1:ℤ)<a:=by exact_mod_cast lo
    have h : a<(1:ℤ):=by exact_mod_cast hi
    have a0 : a=0:=by omega
    exact alpha.wu (by simpa only [a0,Int.cast_zero,zero_add] using eq)

/-- Omitting the third weight from its own residual forces an integer norm strictly between -1 and 1. -/
theorem no_two_weight_residual {u w : ℝ} (alpha : Alphabet u w)
    (T N a c : ℤ) (quad : u^2=(T:ℝ)*u-N) (coord : w=(a:ℝ)+(c:ℝ)*u)
    (i j : ℕ) : u*w+(i:ℝ)*u+(j:ℝ)*(1-u)≠1 := by
  intro row
  have const : (((j:ℚ)-c*N-1):ℝ)+(((a:ℚ)+c*T+i-j):ℝ)*u=0 := by
    push_cast
    rw [coord] at row
    have scaled:=congrArg (fun x : ℝ=>(c:ℝ)*x) quad
    dsimp only at scaled
    nlinarith only [row,scaled]
  have ce := affine_unique alpha.irr (a:=(j:ℚ)-c*N-1) (b:=(a:ℚ)+c*T+i-j)
    (by push_cast;push_cast at const;exact const)
  have e : (j:ℤ)-c*N-1=0 := by exact_mod_cast ce.1
  have nj : N≠0 := by
    intro h
    have factors : u*(u-(T:ℝ))=0 := by rw [h] at quad;push_cast at quad;nlinarith only [quad]
    have ut:=sub_eq_zero.mp ((mul_eq_zero.mp factors).resolve_left alpha.up.ne')
    exact alpha.irr (T:ℚ) (by exact_mod_cast ut)
  have absN : (1:ℤ)≤|N|:=by have pos:=abs_pos.mpr nj;omega
  have slope:=large_slope alpha coord
  have bound : 2*|N|≤|(j:ℤ)-1| := by
    rw [show (j:ℤ)-1=c*N by omega,abs_mul]
    exact mul_le_mul_of_nonneg_right slope (abs_nonneg N)
  have j2 : 2≤j := by
    by_contra! h
    rcases (show j=0 ∨ j=1 by omega) with hj|hj <;> subst j <;> norm_num at bound <;> omega
  rw [abs_of_nonneg (show 0≤(j:ℤ)-1 by omega)] at bound
  have jb : 2*|(N:ℝ)|≤(j:ℝ)-1 := by exact_mod_cast bound
  have strict : (j:ℝ)*(1-u)<1 := by
    have pos:=mul_pos alpha.up alpha.wp
    have nn:=mul_nonneg (Nat.cast_nonneg (α:=ℝ) i) alpha.up.le
    linarith only [row,pos,nn]
  have vpos:=sub_pos.mpr alpha.ub
  have jreal : (2:ℝ)≤j:=by exact_mod_cast j2
  have half : (1:ℝ)/2<u := by
    have blo:=mul_le_mul_of_nonneg_right jreal vpos.le
    linarith only [blo,strict]
  let z:=(T:ℝ)-u
  have norm : u*z=(N:ℝ):=by dsimp [z];nlinarith only [quad]
  have za : u*|z|=|(N:ℝ)| := by rw [←norm,abs_mul,abs_of_pos alpha.up]
  have zp : 0 < |z| := by
    apply abs_pos.mpr
    intro h;rw [h,mul_zero] at norm
    exact nj (by exact_mod_cast norm.symm)
  have az : |z|<(j:ℝ)-1 := by
    have lo:=mul_pos (sub_pos.mpr half) zp
    nlinarith only [za,jb,lo]
  obtain ⟨lo,hi⟩:=abs_lt.mp az
  have upper:=mul_lt_mul_of_pos_left (show 1-z<(j:ℝ) by linarith only [lo]) vpos
  have lower:=mul_lt_mul_of_pos_left (show -(j:ℝ)<1-z by linarith only [hi]) vpos
  have zn : (1-u)*(1-z)=(1-T+N:ℤ) := by dsimp [z];push_cast;nlinarith only [quad]
  have pl : (-1:ℝ)<((1-T+N:ℤ):ℝ):=by rw [←zn];nlinarith only [strict,lower]
  have ph : ((1-T+N:ℤ):ℝ)<1:=by rw [←zn];nlinarith only [strict,upper]
  have il : (-1:ℤ)<1-T+N:=by exact_mod_cast pl
  have ih : 1-T+N<(1:ℤ):=by exact_mod_cast ph
  have zero : 1-T+N=0:=by omega
  rw [zero,Int.cast_zero] at zn
  have z1:=sub_eq_zero.mp ((mul_eq_zero.mp zn).resolve_left vpos.ne')
  apply alpha.irr ((T:ℚ)-1)
  push_cast
  dsimp [z] at z1
  linarith only [z1]

/-- Every true occurrence of the third weight has a different occurrence in its unit-row fiber. -/
theorem third_weight_partner {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3)
    {n : ℕ} (frac : n∈fracs B) (nu : B.coeff n≠A.coeff t) (nv : B.coeff n≠1-A.coeff t) :
    ∃ m∈fiber (units A) (fracs B) (t+n), m≠n ∧ B.coeff m=B.coeff n := by
  classical
  obtain ⟨w,alpha,_,all⟩:=alphabet_of_three P three
  have hit:=(all _ (mem_image_of_mem B.coeff frac)).resolve_left nu
  have wn:=hit.resolve_left nv
  obtain ⟨T,N,quad⟩:=three_value_quadratic P three
  obtain ⟨a,c,coord⟩:=cofactor_integer_pairs P quad n
  rw [wn] at coord
  let S:=fiber (units A) (fracs B) (t+n)
  by_contra no
  have only (j) (hj : j∈S) : B.coeff j=A.coeff t ∨ B.coeff j=1-A.coeff t ∨ B.coeff j=0 := by
    rcases all _ (mem_image_of_mem B.coeff (mem_fiber.mp hj).1) with h|h|h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    exfalso
    apply no
    refine ⟨j,hj,?_,h.trans wn.symm⟩
    intro same
    obtain ⟨_,i,ui,eq⟩:=mem_fiber.mp hj
    exact P.fraction.2 (mem_units.mp (show t∈units A by rwa [show t=i by omega]))
  obtain ⟨i,j,k,_,sum⟩:=three_counts S B.coeff _ _ 0 only
  have row:=P.equation (mem_support_iff.mpr (mem_fracs.mp frac).1)
  change (∑ z∈S,B.coeff z)+A.coeff t*B.coeff n=1 at row
  rw [sum,wn] at row
  exact no_two_weight_residual alpha T N a c quad coord i j (by linarith only [row])
end Green28R18
