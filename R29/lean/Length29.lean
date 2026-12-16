import Contacts27
import SingleResults22

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

theorem unit_reverse (P : Poly) : units P.reverse=(units P).map (revAt P.natDegree) := by
  ext i
  rw [mem_units,coeff_reverse,mem_map]
  constructor
  · intro h;exact ⟨_,mem_units.mpr h,revAt_invol⟩
  · rintro ⟨j,hj,rfl⟩;rw [revAt_invol];exact mem_units.mp hj

theorem unit_back {P : Poly} {i : ℕ} (hi : i∈units P) : P.natDegree-i∈units P.reverse := by
  have le := le_natDegree_of_ne_zero (show P.coeff i≠0 from mem_units.mp hi ▸ one_ne_zero)
  rw [unit_reverse,mem_map]
  exact ⟨i,hi,revAt_le le⟩

theorem norm_degree {A B : Poly} {p : ℕ} (S : Single A B p) :
    (minpoly ℤ (A.coeff p)).natDegree * A.natDegree ≤ A.natDegree+B.natDegree := by
  obtain ⟨P,deg,_,_⟩:=mask_data S
  obtain ⟨D,eq,d0,_,_⟩:=normalized_masks S
  have mm:=minpoly.monic (factor_integral S.ma S.mb S.bits p)
  obtain ⟨mn,dn⟩:=mix_top _ _ P deg S.ends.2 _ mm.coeff_natDegree
  have nz : D≠0:=by intro z;rw [z] at d0;simp at d0
  have e:=congrArg Polynomial.natDegree (binary_lift S.bits)
  rw [natDegree_map_eq_of_injective (f:=Int.castRingHom ℝ) Int.cast_injective,
      eq,maskNorm,natDegree_mul mn.ne_zero nz,dn,natDegree_mul S.ma.ne_zero S.mb.ne_zero] at e
  omega

theorem quartic_many {A B : Poly} {p : ℕ} (S : Single A B p) (shape : ShortQuarticGeometry A p) :
    4 ≤ (units A).card := by
  obtain ⟨short,pal,a,au,ap,_,deep,_⟩:=shape
  have en:=S.ends
  have e:=congrArg (fun Q : ℤ[X] => Q.coeff a) pal
  change (unitMask A).coeff a=(unitMask A).reverse.coeff a at e
  rw [coeff_reverse,(mask_data S).2.1,revAt_le (by omega),unitMask_coeff,unitMask_coeff,if_pos (mem_units.mp au)] at e
  have pair : A.natDegree-a∈units A:=by
    apply mem_units.mpr;by_contra h;rw [if_neg h] at e;contradiction
  have sub : ({0,a,A.natDegree-a,A.natDegree} : Finset ℕ)⊆units A:=by
    simp [insert_subset_iff,au,pair,mem_units.mpr S.a0,mem_units.mpr S.ma.coeff_natDegree]
  have h:=card_le_card sub
  rw [card_insert_of_not_mem (by simp;omega),card_insert_of_not_mem (by simp;omega),
    card_insert_of_not_mem (by simp;omega),card_singleton] at h
  exact h

theorem length_bounds {A B : Poly} {p : ℕ} (S : Single A B p) :
    3*A.natDegree ≤ B.natDegree ∧ ((units A).card≤3 → 4*A.natDegree ≤ B.natDegree) := by
  have base:=norm_degree S
  have floor:=normalized_degree_ge_four S
  have h:=Nat.mul_le_mul_right A.natDegree floor
  refine ⟨by omega,fun small=>?_⟩
  have five : 5≤(minpoly ℤ (A.coeff p)).natDegree:=by
    by_contra! bad
    rcases normalized_quartic_geometry S (by omega) with mask|mask
    · have :=quartic_many S mask;omega
    · have hh:=quartic_many S.reflected mask
      rw [unit_reverse,card_map] at hh
      omega
  have :=Nat.mul_le_mul_right A.natDegree five
  omega

end Green28R29
