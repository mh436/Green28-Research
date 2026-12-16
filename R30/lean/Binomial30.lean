import Power30
import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Data.Nat.Choose.Basic

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29
namespace Green28R30

open scoped Pointwise
open FiniteDimensional

/-- Split a commutative product according to whether the selected letter occurs. -/
theorem split_products (S : Finset ℝ) (a : ℝ) (m : ℕ) :
    (insert a S)^(m+1) ⊆ S^(m+1) ∪ ((insert a S)^m).image (a*·) := by
  induction m with
  | zero => simp [Finset.subset_iff,or_comm]
  | succ m ih =>
    intro z hz
    rw [pow_succ] at hz
    obtain ⟨x,hx,y,hy,rfl⟩:=Finset.mem_mul.mp hz
    rcases mem_insert.mp hy with h|h
    · subst y;exact mem_union_right _ (mem_image.mpr ⟨x,hx,mul_comm _ _⟩)
    rcases mem_union.mp (ih hx) with hx'|hx'
    · apply mem_union_left
      rw [pow_succ]
      exact Finset.mul_mem_mul hx' h
    obtain ⟨z,member,rfl⟩:=mem_image.mp hx'
    apply mem_union_right
    refine mem_image.mpr ⟨z*y,?_,(mul_assoc _ _ _).symm⟩
    rw [pow_succ];exact Finset.mul_mem_mul member hy

theorem product_count (m : ℕ) (S : Finset ℝ) :
    (S^m).card ≤ (S.card+m-1).choose m := by
  induction m generalizing S with
  | zero => simp [Finset.subset_iff,or_comm]
  | succ m ih =>
    induction S using Finset.induction_on with
    | empty => simp
    | @insert a S ha fewer =>
      have step:=(card_le_card (split_products S a m)).trans (card_union_le _ _)
      refine step.trans ((Nat.add_le_add fewer (card_image_le.trans (ih (insert a S)))).trans ?_)
      rw [card_insert_of_not_mem ha,show S.card+(m+1)-1=S.card+m by omega,
        show S.card+1+m-1=S.card+m by omega,show S.card+1+(m+1)-1=S.card+m+1 by omega,
        Nat.choose_succ_succ',add_comm]

theorem span_basis (W : Space) [FiniteDimensional ℚ W] :
    ∃ S : Finset ℝ, S.card=finrank ℚ W ∧ Submodule.span ℚ (S:Set ℝ)=W := by
  let b:=finBasis ℚ W
  let f:=fun i=>W.subtype (b i)
  have inj : Function.Injective f:=fun _ _ eq=>b.injective (Subtype.ext eq)
  refine ⟨univ.image f,?_,?_⟩
  · rw [card_image_of_injective _ inj,card_univ,Fintype.card_fin]
  have e : (↑(univ.image f):Set ℝ)=W.subtype '' Set.range b:=by
    rw [coe_image,coe_univ,Set.image_univ,←Set.range_comp]
    rfl
  rw [e,Submodule.span_image,b.span_eq,Submodule.map_subtype_top]

theorem power_rank_bound (W : Space) [FiniteDimensional ℚ W] (m : ℕ) :
    finrank ℚ ↥(W^m : Space) ≤ (finrank ℚ W+m-1).choose m := by
  obtain ⟨S,size,span⟩:=span_basis W
  rw [←size]
  refine (rank_le_card (S:=S^m) ?_).trans (product_count m S)
  rw [Finset.coe_pow,←Submodule.span_pow,span]

theorem binomial_bound {A B : Poly} (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B)) :
    finrank ℚ (coeffField A) ≤
    ((finrank ℚ (coeffSpan A)-1)+(finrank ℚ (coeffSpan B)-1)).choose (finrank ℚ (coeffSpan A)-1) := by
  letI := span_finite B
  have pos : 1≤finrank ℚ (coeffSpan B):=by
    have h:=Submodule.finrank_le_finrank_of_le (front_le mb 0)
    rw [front_zero,Submodule.one_eq_span,finrank_span_singleton (one_ne_zero : (1:ℝ)≠0)] at h
    exact h
  change finrank ℚ (asSpace (coeffField A)) ≤ _
  rw [←(common_power ma mb bits).2.2.1]
  have eq : finrank ℚ (coeffSpan B)+(finrank ℚ (coeffSpan A)-1)-1=
      finrank ℚ (coeffSpan A)-1+(finrank ℚ (coeffSpan B)-1):=by omega
  rw [←eq]
  exact power_rank_bound _ _

end Green28R30
