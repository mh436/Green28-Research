import SingleFive

noncomputable section
open Finset Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R16
namespace Green28R17.Single
variable {A B : Poly} {t : Nat} (H : Single A B t)
include H

/-- The first and last fractional columns cannot contribute through a unit row to a fractional column's contact. -/
theorem inactive_ends :
    ∃ l∈fracs B, t≠l ∧ B.coeff l=1-A.coeff t ∧
      l+A.natDegree=t+B.natDegree ∧
      ∀ z∈fracs B, t∉fiber (units A) (fracs B) (t+z) ∧
                     l∉fiber (units A) (fracs B) (t+z) := by
  obtain ⟨hit,revw,least⟩:=H.reflected.first_weight
  rw [fracs_reverse,mem_map] at hit
  obtain ⟨l,hl,el⟩:=hit
  have lim (j) (hj : j∈fracs B) : j≤B.natDegree := le_natDegree_of_ne_zero (mem_fracs.mp hj).1
  have au : (revAt A.natDegree) (A.natDegree-t)=t := by rw [revAt_le (by omega)];have :=H.ends;omega
  rw [coeff_reverse,coeff_reverse,au,←el,revAt_invol] at revw
  rw [revAt_le (lim l hl)] at el
  have align : l+A.natDegree=t+B.natDegree := by have :=lim l hl;have :=H.ends;omega
  have lt : t≠l := by
    obtain ⟨j,hj,diff⟩:=H.unequal_weights
    have hi : (revAt B.natDegree) j∈fracs B.reverse := by rw [fracs_reverse];exact mem_map.mpr ⟨_,hj,rfl⟩
    have revle:=least _ hi
    rw [revAt_le (lim j hj)] at revle
    have lo:=H.first_weight.2.2 j hj
    have :=lim j hj;have :=lim l hl
    intro e;apply diff;rw [show j=l by omega];exact revw
  refine ⟨l,hl,lt,revw,align,?_⟩
  intro z hz
  have f:=mem_fracs.mp hz
  constructor
  · intro used
    obtain ⟨_,a,ha,e⟩:=mem_fiber.mp used
    have sat:=unit_pair_unique A B H.ha H.hb H.bits a 0 0 z (mem_units.mp ha) H.b0
      (H.a0 ▸ one_ne_zero) f.1 (by omega)
    exact f.2 ((show z=0 by omega) ▸ H.b0)
  · intro used
    obtain ⟨_,a,ha,e⟩:=mem_fiber.mp used
    have sat:=unit_pair_unique A B H.ha H.hb H.bits a B.natDegree A.natDegree z (mem_units.mp ha) H.mb.coeff_natDegree
      (H.ma.coeff_natDegree ▸ one_ne_zero) f.1 (by omega)
    exact f.2 ((show z=B.natDegree by omega) ▸ H.mb.coeff_natDegree)

theorem off_diagonal (z : Nat) : z∉fiber (units A) (fracs B) (t+z) := by
  intro hit;obtain ⟨_,a,ha,e⟩:=mem_fiber.mp hit
  exact H.fraction.2 ((show a=t by omega) ▸ mem_units.mp ha)

end Green28R17.Single
