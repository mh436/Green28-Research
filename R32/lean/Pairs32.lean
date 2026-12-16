import Affine32
import TwoPositions30

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29 Green28R30
open FiniteDimensional
namespace Green28R32

theorem two_of_le {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (bad : ¬Binary A)
    (upper : finrank ℚ (coeffSpan A)≤2) : finrank ℚ (coeffSpan A)=2 := by
  by_contra ne
  have low:=power_eq_field ma mb bits 0 (by omega)
  have small : finrank ℚ (coeffField A)≤2:=by
    change finrank ℚ (asSpace (coeffField A))≤2
    rw [←low,pow_zero,Submodule.one_eq_span,finrank_span_singleton (one_ne_zero : (1:ℝ)≠0)]
    omega
  let K:=coeffField A
  letI : FiniteDimensional ℚ K:=finite_field ma mb bits
  letI : NumberField K:={}
  let v : K →+* ℝ:=K.val.toRingHom
  have real:=small_real K v small
  exact bad (binary_factors_of_totally_real v real ma mb ha hb bits
    (fun i=>⟨⟨A.coeff i,coeff_in_field A i⟩,rfl⟩)).1

theorem one_value {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (count : (strictValues A).card=1) :
    finrank ℚ (coeffField A)≤(strictValues B).card := by
  rw [strictValues,strict_eq mb ha hb bits] at count
  change (weightValues A).card=1 at count
  apply degree_le_values ma mb ha hb bits
  apply two_of_le ma mb ha hb bits
  · intro bin
    obtain ⟨x,hx⟩:=card_pos.mp (show 0<(weightValues A).card by omega)
    obtain ⟨i,hi,_⟩:=mem_image.mp hx
    exact (bin i).elim (mem_fracs.mp hi).1 (mem_fracs.mp hi).2
  have :=rank_le_weights A
  omega

/-- The lighter positions need not be adjacent, and the affine slope may have either sign. -/
theorem affine_pair {A B : Poly} {p r : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (two : strictPositions A={p,r}) (x y : ℚ)
    (eq : A.coeff r=(x:ℝ)+(y:ℝ)*A.coeff p) :
    finrank ℚ (coeffField A)≤(strictValues B).card := by
  rw [strict_eq mb ha hb bits] at two
  apply degree_le_values ma mb ha hb bits
  apply two_of_le ma mb ha hb bits
  · intro bin
    have h:=mem_fracs.mp (show p∈fracs A by rw [two];simp)
    exact (bin p).elim h.1 h.2
  let S : Finset ℝ:={1,A.coeff p}
  let W:=Submodule.span ℚ (S:Set ℝ)
  have first : (1:ℝ)∈W:=Submodule.subset_span (show (1:ℝ)∈S by simp [S])
  have second : A.coeff p∈W:=Submodule.subset_span (show A.coeff p∈S by simp [S])
  have sub : coeffSpan A≤W:=by
    apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    by_cases z : A.coeff i=0
    · rw [z];exact W.zero_mem
    by_cases o : A.coeff i=1
    · rw [o];exact first
    have hi:=mem_fracs.mpr ⟨z,o⟩
    rw [two,mem_insert,mem_singleton] at hi
    rcases hi with h|h
    · rw [h];exact second
    rw [h,eq]
    simpa only [Rat.smul_def,mul_one] using W.add_mem (W.smul_mem x first) (W.smul_mem y second)
  exact (rank_le_card (S:=S) sub).trans card_le_two

theorem equal_pair_sharp {A B : Poly} {p r : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (lt : p<r)
    (two : strictPositions A={p,r}) (eq : A.coeff p=A.coeff r) :
    coeffField A=coeffField B ∧ coeffField A=pairField (A.coeff p) (A.coeff r) ∧
    coeffSpan B=asSpace (coeffField A) ∧ finrank ℚ (coeffField A)≤(strictValues B).card := by
  obtain ⟨_,common,field,_,_,same⟩:=two_positions ma mb ha hb bits lt two
  exact ⟨common,field,(same eq).1,affine_pair ma mb ha hb bits two 0 1 (by simpa using eq.symm)⟩

end Green28R32
