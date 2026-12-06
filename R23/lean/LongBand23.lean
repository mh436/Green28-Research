import FirstBand23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem mask_tail_nonnegative {A B : Poly} {r : ℕ} (S : Single A B r) (i : ℕ) :
    0≤(unitMask A-1).coeff i := by
  rw [coeff_sub,unitMask_coeff,coeff_one]
  by_cases z : i=0
  · subst i;simp [S.a0]
  · simp [z,Ne.symm z];split <;> decide

theorem convolution_nonnegative {R M : ℤ[X]} {i : ℕ}
    (r : ∀p≤i,0≤R.coeff p) (m : ∀p≤i,0≤M.coeff p) : 0≤(R*M).coeff i := by
  rw [coeff_mul];apply sum_nonneg
  rintro ⟨p,q⟩ h
  have n:=mem_antidiagonal.mp h
  exact mul_nonneg (r p (by omega)) (m q (by omega))

theorem long_mass_bit {A B : Poly} {r s a : ℕ} {m P D : ℤ[X]} (H : Side A B r s 0 m P D)
    (long : 2*a<r) (least : ∀i∈units A,i≠0 → a≤i) (tr : m.coeff 3= -1)
    {j : ℕ} (le : j≤3*a) : IsBit ((P^3*D).coeff j) := by
  have S:=H.real_factor
  have low (i) (lt : i<r) : IsBit ((P^3*D).coeff i):=by
    obtain ⟨e,v⟩:=H.low i lt
    rw [e] at v
    change _=0 ∨ _=1
    exact_mod_cast v
  by_cases lt : j<r
  · exact low j lt
  · have fit : r≤j:=by omega
    have small : j-r<a:=by omega
    have eq:=equal_prefix_powers H.p0 H.d0 (t:=j-r) (by rw [H.mask];exact mask_prefix_one S.a0 least small)
    have signed:=bit_bounds (low (j-r) (by omega))
    have read:=H.first_two tr j (by omega)
    change B.coeff j=_+(1-A.coeff r)*(shifted (P^2*D) r j:ℝ) at read
    rw [shifted,if_pos fit,eq _ 2 le_rfl] at read
    rw [eq _ 3 le_rfl] at signed
    exact (signed_round (S.hb _) (S.toNormalized.ub _) S.positive S.below (by omega : -1≤D.coeff (j-r) ∧ D.coeff (j-r)≤1) read).1

theorem long_mass_row {A B : Poly} {r s a} {m P D : ℤ[X]} (H : Side A B r s 0 m P D)
    (long : 2*a<r) (least : ∀i∈units A,i≠0 → a≤i) (tr : m.coeff 3= -1) (sec : m.coeff 2=1)
    {j : ℕ} (le : j≤3*a) :
    let M:=P^3*D
    let z:=((P-1)*M).coeff j
    0≤M.coeff j ∧ 0≤z ∧ 0≤shifted M r j ∧ M.coeff j+z+shifted M r j≤1 := by
  let M:=P^3*D
  have lb (i) (l : i≤3*a) : 0≤M.coeff i:=(bit_bounds (long_mass_bit H long least tr l)).1
  have eq:=third_row m P D 0 r j H.top (by omega)
  rw [tr,sec,neg_neg,one_mul,one_mul,
    show shifted (P^2*D) (2*r) j=0 by simp [shifted,show ¬2*r≤j by omega],
    show shifted (P^1*D) (3*r) j=0 by simp [shifted,show ¬3*r≤j by omega],mul_zero] at eq
  have pol : P^4*D=M+(P-1)*M:=by dsimp [M];ring
  rw [pol,coeff_add] at eq
  have z : 0≤((P-1)*M).coeff j:=convolution_nonnegative
    (fun p _=>H.mask ▸ mask_tail_nonnegative H.real_factor p) (fun p pp=>lb p (by omega))
  have cap:=(bit_bounds (H.bits j)).2
  change (word m P D 0 r).coeff j=M.coeff j+((P-1)*M).coeff j+shifted M r j+0+0 at eq
  change 0≤M.coeff j ∧ 0≤((P-1)*M).coeff j ∧ 0≤shifted M r j ∧ M.coeff j+((P-1)*M).coeff j+shifted M r j≤1
  exact ⟨lb j le,z,shifted_nonneg_if (fun _=>lb _ (by omega)),by omega⟩

end Green28R23
