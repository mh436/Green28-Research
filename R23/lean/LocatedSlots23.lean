import UnitBand23
import DoubleRead23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

/-- Comparing with an arbitrary seventh cubic letter only requires four prescribed positions. -/
theorem located_coefficients {A B : Poly} {r s a} {m P D : ℤ[X]} (H : Side A B r s 0 m P D)
    (pal : unitMask A=(unitMask A).reverse) (long : 2*a<r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) {K : ℤ} (ge : 3≤K) :
    ((P*D).coeff (2*a)=3 ∨ (P*D).coeff (2*a)=4) ∨
    (∃ j,j∈({2*a,3*a}:Finset ℕ) ∧ D.coeff j≠0 ∧ D.coeff j≠1 ∧ D.coeff j≠ -3 ∧ D.coeff j≠K) ∨
    (shifted D r (3*a)=0 ∧ (P*D).coeff (3*a)=3) := by
  let M:=P^3*D
  let Z:=P-1
  have S:=H.real_factor
  have dbl:=double_read H long au ap least tr sec
  change 0≤M.coeff (2*a) ∧ 0≤(Z*M).coeff (2*a) ∧ M.coeff (2*a)+(Z*M).coeff (2*a)≤1 ∧
    D.coeff (2*a)=M.coeff (2*a)-3*(Z*M).coeff (2*a)+6 ∧
    (P*D).coeff (2*a)=M.coeff (2*a)-2*(Z*M).coeff (2*a)+3 at dbl
  by_cases first : (P*D).coeff (2*a)=3 ∨ (P*D).coeff (2*a)=4
  · exact Or.inl first
  right
  have z2 : (Z*M).coeff (2*a)=1:=by omega
  have d2 : D.coeff (2*a)=3:=by omega
  by_cases k3 : K=3
  · subst K
    by_cases outside : D.coeff (3*a)≠0 ∧ D.coeff (3*a)≠1 ∧ D.coeff (3*a)≠ -3 ∧ D.coeff (3*a)≠3
    · exact Or.inl ⟨3*a,by simp,outside⟩
    right
    have m0 : M.coeff 0=1:=part_zero H.p0 H.d0 3
    have ma : M.coeff a=0:=by
      have e:=(H.low a (by omega)).1
      rw [opposite_unit_hole S (Nat.pos_of_ne_zero ap) (mem_units.mp au)] at e;exact_mod_cast e.symm
    have za : Z.coeff a=1:=by simp [Z,H.mask,unitMask_coeff,mem_units.mp au,coeff_sub,coeff_one,ap,Ne.symm ap]
    have van (i) (low : i<2*a) (ne : i≠a) : Z.coeff i=0:=by
      by_cases early : i<a
      · dsimp [Z];rw [H.mask,coeff_sub,mask_prefix_one S.a0 least early i le_rfl,sub_self]
      · have miss:=no_unit_between S pal au ap least (by omega : a<i) low
        have nu : A.coeff i≠1:=fun o=>miss (mem_units.mpr o)
        simp [Z,H.mask,unitMask_coeff,nu,coeff_sub,coeff_one,show i≠0 by omega,show 0≠i by omega]
    obtain ⟨L,sh⟩:=second_mask_band za van
    have sq:=second_mask_powers (Nat.pos_of_ne_zero ap) sh m0 ma z2
    obtain ⟨L',form,l0⟩:=first_mask_factor S.a0 au ap least
    rw [←H.mask] at form
    have fz : Z=X^a*L':=by dsimp [Z];rw [form];ring
    have cube:=(tail_powers fz l0 m0 3).1
    have e:=inverse_band (D:=D) form (by omega : 3*a<4*a)
    change D.coeff (3*a)=M.coeff (3*a)-3*(Z*M).coeff (3*a)+6*(Z^2*M).coeff (3*a)-10*(Z^3*M).coeff (3*a) ∧
      (P*D).coeff (3*a)=M.coeff (3*a)-2*(Z*M).coeff (3*a)+3*(Z^2*M).coeff (3*a)-4*(Z^3*M).coeff (3*a) at e
    have row:=long_mass_row H long least tr sec (le_refl (3*a))
    change 0≤M.coeff (3*a) ∧ 0≤(Z*M).coeff (3*a) ∧ 0≤shifted M r (3*a) ∧
      M.coeff (3*a)+(Z*M).coeff (3*a)+shifted M r (3*a)≤1 at row
    have unused : shifted M r (3*a)=0:=by omega
    refine ⟨?_,by omega⟩
    by_cases fit : r≤3*a
    · rw [shifted,if_pos fit] at unused ⊢
      have small : 3*a-r<a:=by omega
      have eq:=equal_prefix_powers H.p0 H.d0 (t:=3*a-r) (by rw [H.mask];exact mask_prefix_one S.a0 least small)
      exact (eq _ 3 le_rfl).symm.trans unused
    · simp [shifted,fit]
  · refine Or.inl ⟨2*a,by simp,?_⟩
    rw [d2];omega

theorem four_actual_slots {A B : Poly} {r a : ℕ} (S : Single A B r)
    (pal : unitMask A=(unitMask A).reverse) (long : 2*a<r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (dg : (minpoly ℤ (A.coeff r)).natDegree=4) {K : ℤ} (ge : 3≤K) :
    (∃ L : ℤ,(L=3 ∨ L=4) ∧ Rep (A.coeff r) 2 L (B.coeff (2*r+2*a))) ∨
    (∃ j∈({2*a,3*a}:Finset ℕ),∃ c : ℤ,c≠0 ∧ c≠ -1 ∧ c≠3 ∧ c≠ -K ∧
      Rep (A.coeff r) 3 c (B.coeff (3*r+j))) ∨ Rep (A.coeff r) 2 3 (B.coeff (2*r+3*a)) := by
  have hi:=factor_integral S.ma S.mb S.bits r
  obtain ⟨tr,sec⟩:=quartic_trace_and_second S.ma S.mb S.ha S.hb S.bits S.sole ((rational_min_degree hi).trans dg)
  obtain ⟨D,H⟩:=side_exists (k:=0) S dg
  rcases located_coefficients H pal long au ap least (by omega) sec ge with first|second|third
  · have v:=quartic_square_read S dg H.actual (2*r+2*a) (by simp [shifted,show ¬3*r≤2*r+2*a by omega])
    rw [shift_at] at v
    exact Or.inl ⟨_,first,v⟩
  · obtain ⟨j,mem,z,o,n,k⟩:=second
    have v:=quartic_cofactor S dg H.actual (3*r+j)
    rw [shift_at] at v
    exact Or.inr (Or.inl ⟨j,mem,_,by omega,by omega,by omega,by omega,v⟩)
  · have zero : shifted D (3*r) (2*r+3*a)=0:=by
      by_cases fit : r≤3*a
      · simpa only [shifted,if_pos fit,if_pos (show 3*r≤2*r+3*a by omega),show 2*r+3*a-3*r=3*a-r by omega] using third.1
      · simp [shifted,show ¬3*r≤2*r+3*a by omega]
    have v:=quartic_square_read S dg H.actual _ zero
    rw [shift_at,third.2] at v
    exact Or.inr (Or.inr v)

end Green28R23
