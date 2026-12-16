import Terminal32
import LastThree32
import SmallField32

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29 Green28R30
open FiniteDimensional
namespace Green28R32

/-- The equality case forces a forbidden recurrence at the leading unit of A. -/
theorem no_tight {A B U V : Poly} {p : ℕ} (H : Normalized A B) (L : Line A U V p)
    (many : 2≤(weightValues B).card) (tight : Tight B) : False := by
  obtain ⟨bp,l,j,k,fl,fj,fk,jl,kj,u,v,w,one,two⟩:=last_three H L tight many
  obtain ⟨f,F,f0,bf⟩:=unshift fk
  obtain ⟨g,G,g0,bg⟩:=unshift fj
  obtain ⟨h,Z,_,bh⟩:=unshift fl
  have gf:=pull_apart fj fk L.pos kj G F
  have hg:=pull_apart fl fj L.pos jl Z G
  have pp:=L.pos
  have hf:=pull_apart (p:=p+p) fl fk (by omega) (by omega) Z F
  have vn : V≠0:=by
    intro e
    have h:=L.vp
    rw [e,coeff_zero] at h
    exact zero_ne_one h
  rw [F,G] at one
  rw [F,G,Z] at two
  have eq:=down_rows vn jl kj one two
  obtain ⟨r,lock⟩:=rigid_masks pp bf bg bh f0 g0 gf hg hf eq
  exact endpoint H L bp.1 _ _ (close_up f0 kj one lock)

theorem span_shift (A : Poly) (m : ℕ) : coeffSpan (X^m*A)=coeffSpan A := by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    rw [coeff_X_pow_mul']
    split
    · exact inSpan _ _
    exact (coeffSpan A).zero_mem
  apply Submodule.span_le.mpr
  rintro _ ⟨i,rfl⟩
  rw [←shift_read A m i]
  exact inSpan _ _

theorem right_rank {A B : Poly} (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B))
    (dim : finrank ℚ (coeffSpan A)=2) :
    finrank ℚ (coeffField A)=finrank ℚ (coeffSpan B) := by
  have full:=power_eq_field ma mb bits 1 dim.le
  rw [pow_one] at full
  change finrank ℚ (asSpace (coeffField A))=_
  rw [full]

theorem strict_surplus {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (dim : finrank ℚ (coeffSpan A)=2) :
    finrank ℚ (coeffSpan B)≤(weightValues B).card := by
  have n:=degree_three ma mb ha hb bits dim
  rw [right_rank ma mb bits dim] at n
  have cap:=rank_le_weights B
  obtain ⟨i,j,F,G,left,right,H⟩:=split_lowest ma mb ha hb bits
  rw [←left,span_shift] at dim
  rw [←right,span_shift,weightValues_shift] at cap ⊢
  rw [←right,span_shift] at n
  obtain ⟨U,V,p,L⟩:=affine_line H.ma H.a0 dim
  by_contra! low
  exact no_tight H L (by omega) low

/-- Arbitrary exponents, initial zeros, fractional positions and distinct weights.
    The count on the right is a set of real values. -/
theorem affine_spectrum {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (dim : finrank ℚ (coeffSpan A)=2) :
    FiniteDimensional ℚ (coeffField A) ∧ coeffField A=coeffField B ∧
    coeffSpan B=asSpace (coeffField A) ∧
    3≤finrank ℚ (coeffField A) ∧ finrank ℚ (coeffField A)≤(strictValues B).card := by
  have full:=power_eq_field ma mb bits 1 dim.le
  rw [pow_one] at full
  refine ⟨finite_field ma mb bits,common_field ma mb bits,full,degree_three ma mb ha hb bits dim,?_⟩
  rw [strictValues,strict_eq ma hb ha (by rwa [mul_comm]),right_rank ma mb bits dim]
  exact strict_surplus ma mb ha hb bits dim

theorem degree_le_values {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (dim : finrank ℚ (coeffSpan A)=2) :
    finrank ℚ (coeffField A)≤(strictValues B).card :=
  (affine_spectrum ma mb ha hb bits dim).2.2.2.2

end Green28R32
