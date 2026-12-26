import Center106R

/- Work at arbitrary integer labels. The conversion only uses the existence
   of a common mass for the attainable sums. Individual normalization of the
   dice is optional because the scale is absorbed into the second factor. -/
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104

namespace G106Audit
variable {H L : Finset ℤ} {z a : ℝ} {p : ℤ → ℝ}

theorem mask_nonzero {l : ℤ} {S : Finset ℤ} (lo : ∀ x ∈ S, l ≤ x)
    (occupied : S.Nonempty) : indic l S ≠ 0 := by
  intro h
  have v := G103.Label.count lo
  rw [h,support_zero,card_empty] at v
  exact (card_pos.mpr occupied).ne v

theorem apart_shifts {l : ℤ} (hu : ∀ x ∈ H, l ≤ x) (hv : ∀ x ∈ L, l ≤ x)
    (sep : Disjoint H L) : Apart (indic l H) (indic l L) := by
  intro i
  simp only [indic,mask_at,at_label hu,at_label hv]
  intro first
  by_cases h : l + (i:ℤ) ∈ H
  · exact if_neg (Finset.disjoint_left.mp sep h)
  · rw [if_neg h] at first
    exact (zero_ne_one first).elim

/-- Uniform convolution gives an instance with heavy endpoints and partner
    constant term one. Both masks keep their original number of labels. -/
theorem from_integer_labels (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (major : H.Nonempty) (minor : L.Nonempty) (sep : Disjoint H L)
    (nonneg : ∀ x, 0 ≤ p x) (positive : ∃ x, 0 < p x)
    (finite : ∃ b e : ℤ, ∀ x, p x ≠ 0 → b ≤ x ∧ x ≤ e)
    {c : ℝ} (hc : 0 < c)
    (uni : ∀ n : ℤ, G103.sumWeight H L z a p n = 0 ∨ G103.sumWeight H L z a p n = c) :
    ∃ U V : ZP, ∃ B : RP, Input a U V B ∧ U.support.card = H.card ∧
      V.support.card = L.card ∧ (SymmetricLabels L → SymmetricMask V) := by
  have ne : (H ∪ L).Nonempty := by
    obtain ⟨h,mem⟩ := major
    exact ⟨h,mem_union.mpr (Or.inl mem)⟩
  let l := (H ∪ L).min' ne
  have hu : ∀ x ∈ H, l ≤ x := fun x h => min'_le _ _ (mem_union.mpr (Or.inl h))
  have hv : ∀ x ∈ L, l ≤ x := fun x h => min'_le _ _ (mem_union.mpr (Or.inr h))
  obtain ⟨b,e,bds⟩ := finite
  obtain ⟨j,hj⟩ := positive
  let q := fun x => z/c*p x
  have scale := div_pos hz hc
  have supp : ∀ x, q x ≠ 0 → b ≤ x ∧ x ≤ e := by
    intro x hq
    exact bds _ (fun h => hq (by dsimp [q]; rw [h,mul_zero]))
  have nz : encoding q b e ≠ 0 := by
    intro h
    have t := read_q supp (off b j)
    rw [h,coeff_zero,off_cast (bds j hj.ne').1,show b+(j-b)=j by ring] at t
    exact (mul_pos scale hj).ne t
  have pos : NN (encoding q b e) := by
    intro i
    rw [read_q supp]
    exact mul_nonneg scale.le (nonneg _)
  have prod : Bin (act a (indic l H) (indic l L) * encoding q b e) := by
    intro i
    let n := l+b+(i:ℤ)
    rw [act,add_mul,mul_assoc (C a),coeff_add,coeff_C_mul,sum_conv hu supp,sum_conv hv supp]
    have g : readAt H q n + a*readAt L q n = G103.sumWeight H L z a p n / c := by
      simp only [readAt,q,G103.sumWeight,←Finset.mul_sum]
      ring
    change readAt H q n + a*readAt L q n = 0 ∨ readAt H q n + a*readAt L q n = 1
    rw [g]
    rcases uni n with h|h
    · exact Or.inl (by rw [h,zero_div])
    · exact Or.inr (by rw [h,div_self hc.ne'])
  have model := normalise pa la (mask_bits _) (mask_bits _) (mask_nonzero hu major)
    (mask_nonzero hv minor) (apart_shifts hu hv sep) pos nz prod
  refine ⟨_,_,_,model,(reflected_count _ _).trans (G103.Label.count hu),
    (reflected_count _ _).trans (G103.Label.count hv),?_⟩
  intro sym
  have wd := light_width pa la (mask_bits _) (mask_bits _) (mask_nonzero hv minor)
    (apart_shifts hu hv sep)
  exact transport_center wd (centred_shift hv sym)

/-- The cubic ratio is forced with no bound on either level multiplicity. -/
theorem ratio_of_uniform (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (major : H.Nonempty) (minor : L.Nonempty) (sep : Disjoint H L)
    (nonneg : ∀ x, 0 ≤ p x) (positive : ∃ x, 0 < p x)
    (finite : ∃ b e : ℤ, ∀ x, p x ≠ 0 → b ≤ x ∧ x ≤ e)
    (degree : (minpoly ℚ a).natDegree = 3) {c : ℝ} (hc : 0 < c)
    (uni : ∀ n : ℤ, G103.sumWeight H L z a p n = 0 ∨ G103.sumWeight H L z a p n = c) :
    a^3+a=1 := by
  obtain ⟨_,_,_,model,_,_,_⟩ := from_integer_labels pa la hz major minor sep
    nonneg positive finite hc uni
  exact G104.ratio model degree
end G106Audit
