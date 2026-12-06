import TraceOneRows22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

abbrev word (m P D : ℤ[X]) (k r : ℕ) := mix m P (-X^r) (k+4)*D

structure Side (A B : Poly) (r v k : ℕ) (m P D : ℤ[X]) : Prop where
  real_factor : Single A B r
  top : m.coeff (k+4)=1
  p0 : P.coeff 0=1
  r0 : P.reverse.coeff 0=1
  d0 : D.coeff 0=1
  mask : P=unitMask A
  actual : intMask (A*B).support=word m P D k r
  flip : bitZ (word m P.reverse D k v)

theorem side_exists {A B : Poly} {r k : ℕ} (S : Single A B r)
    (deg : (minpoly ℤ (A.coeff r)).natDegree=k+4) :
    ∃ D,Side A B r (A.natDegree-r) k (minpoly ℤ (A.coeff r)) (unitMask A) D := by
  obtain ⟨D,e,d0,_,g⟩:=normalized_masks S
  obtain ⟨pm,_,p0,_⟩:=mask_data S
  refine ⟨D,S,deg ▸ (minpoly.monic (factor_integral S.ma S.mb S.bits r)).coeff_natDegree,p0,
    by simpa only [coeff_zero_reverse] using pm,d0,rfl,?_,?_⟩
  · simpa only [word,maskNorm,deg] using e
  · simpa only [word,maskNorm,deg] using g

theorem reverse_degree_eq {R : Type*} [Semiring R] [Nontrivial R] {P : R[X]} (p0 : P.coeff 0=1) :
    P.reverse.natDegree=P.natDegree:=by
  apply le_antisymm (reverse_natDegree_le P)
  apply le_natDegree_of_ne_zero
  rw [coeff_reverse,revAt_le le_rfl,Nat.sub_self,p0];exact one_ne_zero

theorem reverse_again {R : Type*} [Semiring R] [Nontrivial R] {P : R[X]} (p0 : P.coeff 0=1) :
    P.reverse.reverse=P:=by
  ext i;rw [coeff_reverse,reverse_degree_eq p0,coeff_reverse,revAt_invol]

theorem back_side {A B : Poly} {t k : ℕ} (S : Single A B t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=k+4) :
    ∃ D,Side A.reverse B.reverse (A.natDegree-t) t k (minpoly ℤ (A.coeff t)) (unitMask A).reverse D := by
  have dr:=reverse_degree_eq S.a0
  have et:=S.ends
  have e : A.reverse.coeff (A.natDegree-t)=A.coeff t:=by
    rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]
  have pm : unitMask A.reverse=(unitMask A).reverse:=by
    ext i;simp only [unitMask_coeff,coeff_reverse,(mask_data S).2.1,unitMask_coeff]
  obtain ⟨D,H⟩:=side_exists S.reflected (by rwa [e])
  rw [e,pm,dr,show A.natDegree-(A.natDegree-t)=t by omega] at H
  exact ⟨D,H⟩

theorem Side.bits {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D) :
    bitZ (word m P D k r):=by
  intro i;rw [←H.actual,mask_coeff];split <;> simp

theorem Side.real_coeff {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D) (i : ℕ) :
    (A*B).coeff i=((word m P D k r).coeff i:ℝ):=by
  rw [←H.actual,←as_real_coeff];exact congrArg (fun U:Poly=>U.coeff i) (binary_lift H.real_factor.bits).symm

theorem Side.low {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D) :
    ∀i<r,B.coeff i=((P^(k+3)*D).coeff i:ℝ) ∧ (B.coeff i=0 ∨ B.coeff i=1) := by
  have be : A*B=asReal (word m P D k r):=by rw [←H.actual];exact (binary_lift H.real_factor.bits).symm
  have ae:= (mask_data H.real_factor).2.2.2
  rw [←H.mask] at ae
  exact (actual_low (k:=k+1) H.real_factor H.top H.p0 H.d0 ae be).1

theorem Side.first_two {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D)
    (tr : m.coeff (k+3)= -1) (i) (lo : i<2*r) :
    B.coeff i=((P^(k+3)*D).coeff i:ℝ)+(1-A.coeff r)*(shifted (P^(k+2)*D) r i:ℝ) := by
  have be : A*B=asReal (word m P D k r):=by rw [←H.actual];exact (binary_lift H.real_factor.bits).symm
  have ae:= (mask_data H.real_factor).2.2.2
  rw [←H.mask] at ae
  have z:=cofactor_prefix (k:=k+1) H.top H.real_factor.a0 ae be i (by omega)
  simp only [coeff_add,coeff_C_mul,coeff_X_pow_mul',as_real_coeff] at z
  simpa [shifted,tr,show ¬2*r≤i by omega,Int.cast_ite] using z

theorem Side.read_nonzero {A B : Poly} {r v k} {m P D : ℤ[X]} (H : Side A B r v k m P D)
    (tr : m.coeff (k+3)= -1) (i) (lo : i<2*r) (nz : (P^(k+3)*D).coeff i≠0) :
    B.coeff i≠0 := by
  let x:=(P^(k+3)*D).coeff i
  let y:=shifted (P^(k+2)*D) r i
  have eq:=H.first_two tr i lo
  intro zero
  rw [zero] at eq
  change 0=(x:ℝ)+(1-A.coeff r)*(y:ℝ) at eq
  by_cases by0 : y=0
  · rw [by0,Int.cast_zero,mul_zero,add_zero] at eq
    exact nz (by exact_mod_cast eq.symm)
  · apply Green28R18.fractional_irrational H.real_factor ((x+y:ℤ)/((y:ℤ):ℚ))
    have live : (y:ℝ)≠0:=by exact_mod_cast by0
    push_cast
    apply (eq_div_iff live).mpr
    linarith only [eq]

end Green28R22
