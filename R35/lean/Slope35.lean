import Columns35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B U V : Poly} {p t h k : ℕ} {a b v : ℝ} {φ : Form}

theorem unitPower (hk : 0<k) (e : v^k=1) : v=1 ∨ v= -1 := by
  have h : |v|^k=1 := by rw [←abs_pow,e,abs_one]
  have eq := (pow_eq_one_iff_of_nonneg (abs_nonneg v) hk.ne').mp h
  rcases le_total 0 v with l|l
  · exact Or.inl ((abs_of_nonneg l).symm.trans eq)
  rw [abs_of_nonpos l] at eq
  exact Or.inr (by linarith)

theorem gainHalf (h : ℕ) (ne : v ≠ 1) : (h+1)/2 ≤ (gain h v).card := by
  let f (i : ℕ) := 2*i+1
  have sub : (range ((h+1)/2)).image f ⊆ gain h v := by
    intro j hj
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hj
    have lt := mem_range.mp hi
    dsimp [f]
    refine mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega,by omega⟩,?_⟩
    intro e
    have eq := (unitPower (by omega) e).resolve_left ne
    rw [eq,pow_succ,pow_mul] at e
    norm_num at e
  have g := card_le_card sub
  rw [card_image_of_injective _ (show Function.Injective f from by
    intro x y eq; dsimp [f] at eq; omega),card_range] at g
  exact g

theorem gainAll (h : ℕ) (ne : v≠1) (neg : v≠ -1) : (gain h v).card=h := by
  have eq : gain h v = levels h := by
    apply Subset.antisymm (filter_subset _ _)
    intro i hi
    apply mem_filter.mpr
    refine ⟨hi,fun e => ?_⟩
    exact neg ((unitPower (mem_Icc.mp hi).1 e).resolve_left ne)
  rw [eq,levels_card]

theorem slopeTests (H : Normalized A B) (L : Ends A U V p t) :
    (V.leadingCoeff=1 → A.coeff p=A.coeff (A.natDegree-t)) ∧
    (V.leadingCoeff= -1 → A.coeff p + A.coeff (A.natDegree-t)=1) := by
  obtain ⟨c,w,lead,_,split⟩ := L.slope
  have x := (mem_filter.mp (L.boundary H).2.2.2.1).2
  have y := (mem_filter.mp (L.boundary H).2.2.2.2.1).2
  have ix := factor_integral H.ma H.mb H.bits p
  have iy := factor_integral H.ma H.mb H.bits (A.natDegree-t)
  constructor
  · intro one
    rw [←lead,one,one_mul] at split
    obtain ⟨z,hz⟩ := rationalIntegral (iy.sub ix) ⟨c,by linarith only [split]⟩
    have lo : (-1:ℝ)<z := by linarith
    have up : (z:ℝ)<1 := by linarith
    have low : (-1:ℤ)<z := by exact_mod_cast lo
    have high : z<(1:ℤ) := by exact_mod_cast up
    rw [show z=0 by omega,Int.cast_zero] at hz
    exact (sub_eq_zero.mp hz).symm
  intro neg
  rw [←lead,neg,neg_one_mul] at split
  obtain ⟨z,hz⟩ := rationalIntegral (ix.add iy) ⟨c,by linarith only [split]⟩
  have lo : (0:ℝ)<z := by linarith
  have up : (z:ℝ)<2 := by linarith
  norm_cast at lo up
  rwa [show z=1 by omega,Int.cast_one] at hz

theorem endValues (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (diff : A.coeff p ≠ A.coeff (A.natDegree-t)) :
    h+(h+1)/2 ≤ (strictValues B).card ∧
    (A.coeff p + A.coeff (A.natDegree-t) ≠ 1 → 2*h ≤ (strictValues B).card) := by
  have e := columnCount H L top
  have ne := mt (slopeTests H L).1 diff
  refine ⟨le_trans (Nat.add_le_add_left (gainHalf h ne) _) e,fun nc => ?_⟩
  rw [gainAll h ne (mt (slopeTests H L).2 nc),←two_mul] at e
  exact e

end Green28R35
