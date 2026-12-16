import Offset35
import Columns35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B U V : Poly} {p t h j : ℕ} {δ b : ℝ} {φ : Form}

def usable (h : ℕ) (b δ : ℝ) := (levels h).filter fun (k : ℕ) => b+k*δ≠0 ∧ b+k*δ≠1

theorem usableSize (h : ℕ) (bit : b=0 ∨ b=1) (ne : δ≠0) :
    h≤(usable h b δ).card+1 := by
  have only (k) (hk : k∈levels h \ usable h b δ) : b+k*δ=1-b := by
    obtain ⟨le,ex⟩ := mem_sdiff.mp hk
    have pos : (0:ℝ)<k := by exact_mod_cast (show 0<k from (mem_Icc.mp le).1)
    have diff : b+k*δ≠b := by
      intro e
      exact mul_ne_zero pos.ne' ne (add_left_cancel (e.trans (add_zero b).symm))
    by_contra bad
    apply ex
    apply mem_filter.mpr
    refine ⟨le,?_⟩
    rcases bit with z|z <;> rw [z] at diff bad ⊢
    · exact ⟨diff,by simpa using bad⟩
    exact ⟨by simpa using bad,diff⟩
  have small : (levels h \ usable h b δ).card ≤ 1 := by
    refine card_le_one.mpr ?_
    intro i hi k hk
    have e := add_left_cancel ((only i hi).trans (only k hk).symm)
    exact_mod_cast (mul_right_cancel₀ ne e)
  have e := card_sdiff_add_card_eq_card (show usable h b δ ⊆ levels h from filter_subset _ _)
  rw [levels_card] at e
  omega

theorem extraColumn (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (o : Offset U V p j δ) :
    2*h-1 ≤ (strictValues B).card := by
  have cnt := usableSize h (earlyBit H L degree top o.small).2 o.changed
  have size : h+(usable h (B.coeff j) δ).card ≤ (strictValues B).card := by
    apply moreValues H top (fun i=>i*p) (fun i=>i*p+j)
      (fun i=>(-1:ℝ)^i*(B.coeff j+i*δ))
    · intro i hi
      exact leftTag H L top (mem_Icc.mp hi).1 (mem_Icc.mp hi).2
    · intro i hi
      obtain ⟨h1,h2,_⟩ := mem_filter.mp hi
      exact offsetTag H L degree top o (mem_Icc.mp h1).1 (mem_Icc.mp h1).2 h2
    intro i hi e
    exact (mem_filter.mp hi).2.2 (mul_left_cancel₀ (pow_ne_zero i (neg_ne_zero.mpr one_ne_zero))
      (e.symm.trans (mul_one _).symm))
  omega

end Green28R35
