import Weights42

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40 Green28R41
namespace Green28R42

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem weight_at (ha : Nonneg A) {j : ℕ} (h : A.coeff j≠0) :
    A.coeff j∈positiveWeights A :=
  mem_image.mpr ⟨j,mem_filter.mpr
    ⟨mem_support_iff.mpr h,lt_of_le_of_ne (ha j) h.symm⟩,rfl⟩

theorem top_positive (ha : Nonneg A) (ne : A≠0) : 0<A.leadingCoeff :=
  lt_of_le_of_ne (ha A.natDegree) (leadingCoeff_ne_zero.mpr ne).symm

theorem scale_card (ha : Nonneg A) (x : ℝ) :
    (positiveWeights (C x*A)).card≤(positiveWeights A).card := by
  have s : positiveWeights (C x*A) ⊆ (positiveWeights A).image (fun y => x*y) := by
    intro v hv
    obtain ⟨i,h,rfl⟩ := mem_image.mp hv
    have nz := mem_support_iff.mp (mem_filter.mp h).1
    rw [coeff_C_mul] at nz
    exact mem_image.mpr ⟨A.coeff i,weight_at ha (right_ne_zero_of_mul nz),by rw [coeff_C_mul]⟩
  exact (card_le_card s).trans card_image_le

def scaled (P : Poly) := C P.leadingCoeff⁻¹ * P

theorem scaled_monic (ne : A≠0) : (scaled A).Monic := by
  rw [scaled,Monic,leadingCoeff_mul,leadingCoeff_C]
  exact inv_mul_cancel₀ (leadingCoeff_ne_zero.mpr ne)

theorem scaled_nonneg (ha : Nonneg A) (ne : A≠0) : Nonneg (scaled A) := by
  intro i
  rw [scaled,coeff_C_mul]
  exact mul_nonneg (inv_pos.mpr (top_positive ha ne)).le (ha i)

theorem scaled_binary (ha : Nonneg A) (ne : A≠0) (one : (positiveWeights A).card=1) :
    Binary (scaled A) := by
  intro i
  rw [scaled,coeff_C_mul]
  by_cases h : A.coeff i=0
  · exact .inl (by rw [h,mul_zero])
  have top : A.coeff A.natDegree≠0 := leadingCoeff_ne_zero.mpr ne
  have eq : A.coeff i=A.leadingCoeff :=
    card_le_one_iff.mp one.le (weight_at ha h) (weight_at ha top)
  exact .inr (by rw [eq,inv_mul_cancel₀ (leadingCoeff_ne_zero.mpr ne)])

theorem one_of_scaled (ha : Nonneg A) (ne : A≠0) (bits : Binary (scaled A)) :
    (positiveWeights A).card=1 := by
  have top : A.leadingCoeff∈positiveWeights A :=
    weight_at ha (j:=A.natDegree) (leadingCoeff_ne_zero.mpr ne)
  have uniq : positiveWeights A = {A.leadingCoeff} := by
    apply Finset.ext
    intro x
    rw [mem_singleton]
    refine ⟨?_,fun h => h.symm ▸ top⟩
    intro h
    obtain ⟨i,hi,rfl⟩ := mem_image.mp h
    have hp := (mem_filter.mp hi).2
    have e := bits i
    rw [scaled,coeff_C_mul] at e
    have k := e.resolve_left (mul_pos (inv_pos.mpr (top_positive ha ne)) hp).ne'
    apply mul_left_cancel₀ (inv_ne_zero (leadingCoeff_ne_zero.mpr ne))
    rw [k,inv_mul_cancel₀ (leadingCoeff_ne_zero.mpr ne)]
  rw [uniq,card_singleton]

/-- Polynomial form of the finite uniform-sum statement, without monicity
    or a choice of scale for either nonzero measure. -/
theorem uniform_two_four (ha : Nonneg A) (hb : Nonneg B) (na : A≠0) (nb : B≠0)
    (single : (positiveWeights (A*B)).card=1)
    (two : (positiveWeights A).card≤2) (four : (positiveWeights B).card≤4) :
    (positiveWeights A).card=1 ∧ (positiveWeights B).card=1 := by
  have hp : Nonneg (A*B) := by
    intro i
    rw [coeff_mul]
    exact sum_nonneg (fun z _ => mul_nonneg (ha z.1) (hb z.2))
  have e : scaled A * scaled B = scaled (A*B) := by
    rw [scaled,scaled,scaled,leadingCoeff_mul,mul_inv,map_mul]
    ring
  have bn : Binary (scaled A*scaled B) := by
    rw [e]
    exact scaled_binary hp (mul_ne_zero na nb) single
  obtain ⟨l,r⟩ := binary_two_four (scaled_monic na) (scaled_monic nb)
    (scaled_nonneg ha na) (scaled_nonneg hb nb) bn ((scale_card ha _).trans two)
    ((scale_card hb _).trans four)
  exact ⟨one_of_scaled ha na l,one_of_scaled hb nb r⟩

end Green28R42
