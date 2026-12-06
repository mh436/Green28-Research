import SignedPrefix22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21
namespace Green28R22

theorem first_mask_factor {A : Poly} {a : ℕ} (a0 : A.coeff 0=1) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) :
    ∃ K : ℤ[X],unitMask A=1+X^a*K ∧ K.coeff 0=1 := by
  have van (i) (low : i<a) : (unitMask A-1).coeff i=0:=by
    rw [coeff_sub,mask_prefix_one a0 least low i le_rfl,sub_self]
  obtain ⟨K,eq⟩:=X_pow_dvd_iff.mpr van
  have eco:=congrArg (fun U:ℤ[X]=>U.coeff a) eq
  simp [coeff_sub,unitMask_coeff,mem_units.mp au,coeff_one,ap,Ne.symm ap,coeff_X_pow_mul'] at eco
  exact ⟨K,by rw [←eq];ring,eco.symm⟩

/-- The two nonconstant terms in the inverse of the cube suffice at the
    first doubled mask index. This equality is over the integers. -/
theorem inverse_cube_at_double {P K D : ℤ[X]} {a : ℕ} (ap : 0<a)
    (form : P=1+X^a*K) (k0 : K.coeff 0=1) (d0 : D.coeff 0=1) :
    D.coeff (2*a)=(P^3*D).coeff (2*a)-3*((P-1)*(P^3*D)).coeff (2*a)+6 := by
  let E:=(C 8*K^3+C 3*X^a*K^4)*D
  have form' : D=P^3*D-C 3*((P-1)*(P^3*D))+C 6*(X^(2*a)*(K^2*D))+X^(3*a)*E:=by
    dsimp [E];rw [form,show 2*a=a*2 by omega,show 3*a=a*3 by omega,pow_mul,pow_mul]
    norm_num;ring
  have v:=congrArg (fun U:ℤ[X]=>U.coeff (2*a)) form'
  dsimp only at v
  simp only [coeff_add,coeff_sub,coeff_C_mul,coeff_X_pow_mul',le_refl,if_true,Nat.sub_self,
    show ¬3*a≤2*a by omega,if_false,add_zero,mul_coeff_zero,zero_pow_coeff K k0,d0,mul_one] at v
  exact v

theorem deep_quotient {A B : Poly} {t a : ℕ} {D : ℤ[X]} (S : Single A B t)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (deep : 2*a≤t)
    (d0 : D.coeff 0=1)
    (lo : ∀i<t,B.coeff i=(((unitMask A)^3*D).coeff i:ℝ))
    (mt : 0≤((unitMask A)^3*D).coeff t) :
    3≤D.coeff (2*a) := by
  let P:=unitMask A
  let M:=P^3*D
  let j:=2*a
  have jt : j≤t:=deep
  obtain ⟨K,eq,k0⟩:=first_mask_factor S.a0 au ap least
  have inv:=inverse_cube_at_double (Nat.pos_of_ne_zero ap) eq k0 d0
  have each (p) (hp : p∈(units A).erase 0) : (shifted M p j:ℝ)=slot B p j:=by
    have :=(mem_erase.mp hp).1
    by_cases fit : p≤j
    · rw [shifted,if_pos fit,slot,if_pos fit,lo _ (by omega)]
    · simp [shifted,slot,fit]
  have low : 0≤M.coeff j:=by
    rcases lt_or_eq_of_le jt with l|e
    · have z:=S.hb j;rw [lo j l] at z;exact_mod_cast z
    · exact e ▸ mt
  have an : ((P-1)*M).coeff j=∑p∈(units A).erase 0,shifted M p j:=by
    simp only [sub_mul,one_mul,coeff_sub]
    rw [show (P*M).coeff j=M.coeff j+_ from mask_mul_row S.a0 M j]
    ring
  have casted : (((P-1)*M).coeff j:ℝ)=∑p∈(units A).erase 0,slot B p j:=by
    rw [an,Int.cast_sum,Finset.sum_congr rfl each]
  have ub : (A*B).coeff j≤1:=by
    rcases S.bits j with h|h
    · rw [h];norm_num
    · exact h.le
  have term : 0≤A.coeff t*slot B t j:=mul_nonneg (S.ha _) (by unfold slot;split;exact S.hb _;exact le_rfl)
  have row:=triangular_row S j
  have ub' : (((P-1)*M).coeff j:ℝ)≤1:=by linarith only [casted,row,term,ub,S.hb j]
  have ub'' : ((P-1)*M).coeff j≤1:=by exact_mod_cast ub'
  change D.coeff j=M.coeff j-3*((P-1)*M).coeff j+6 at inv
  change 3≤D.coeff j
  omega

end Green28R22
