import TypeI103
noncomputable section
open Polynomial Finset G103.Poly
namespace G103.Label
def off (l x : ℤ) : ℕ := (x-l).toNat
def shifts (l : ℤ) (S : Finset ℤ) := S.image (off l)
def indic (l : ℤ) (S : Finset ℤ) := mask (shifts l S)
variable {l r : ℤ} {S : Finset ℤ}

theorem off_cast {x : ℤ} (hx : l ≤ x) : (off l x : ℤ) = x-l :=
  Int.toNat_of_nonneg (sub_nonneg.mpr hx)
theorem off_cancel (l : ℤ) (k : ℕ) : off l (l+k) = k := by
  simp [off]
theorem off_inj (lo : ∀ x ∈ S, l ≤ x) : Set.InjOn (off l) S := by
  intro x hx y hy h
  have f := congrArg Int.ofNat h
  change (off l x:ℤ) = (off l y:ℤ) at f
  rw [off_cast (lo x hx),off_cast (lo y hy)] at f
  omega
theorem count (lo : ∀ x ∈ S, l ≤ x) : (indic l S).support.card=S.card := by
  rw [indic,mask_support]
  exact card_image_of_injOn (off_inj lo)

theorem at_label (lo : ∀ x ∈ S, l ≤ x) (i : ℕ) :
    i ∈ shifts l S ↔ l+i ∈ S := by
  constructor
  · intro h
    obtain ⟨x,hx,rfl⟩ := mem_image.mp h
    rw [off_cast (lo x hx),show l+(x-l)=x by ring];exact hx
  · intro h;exact mem_image.mpr ⟨_,h,off_cancel l i⟩

theorem first_mask (hl : l ∈ S) : (indic l S).coeff 0=1 := by
  rw [indic,mask_at,if_pos]
  exact mem_image.mpr ⟨l,hl,by simp [off]⟩

theorem deg_mask (hr : r ∈ S) (hi : ∀ x ∈ S, x ≤ r) (l : ℤ) :
    (indic l S).natDegree=off l r := by
  apply le_antisymm
  · apply mask_le
    intro i hi'
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hi'
    exact Int.toNat_le_toNat (sub_le_sub_right (hi x hx) l)
  · apply le_natDegree_of_ne_zero
    rw [indic,mask_at,if_pos (show off l r ∈ shifts l S from mem_image_of_mem _ hr)]
    norm_num

theorem below (lo : ∀ x ∈ S, l ≤ x) (hi : ∀ x ∈ S, x < r) (lr : l < r) :
    (indic l S).natDegree < off l r := by
  have nonzero : 0 < off l r := by have := off_cast lr.le;omega
  apply lt_of_le_of_lt (mask_le (shifts l S) (off l r-1) _) (by omega)
  intro i hi'
  obtain ⟨x,hx,rfl⟩ := mem_image.mp hi'
  have := off_cast (lo x hx)
  have := off_cast lr.le
  have := hi x hx
  omega

theorem pal_mask (hr : r ∈ S)
    (lo : ∀ x ∈ S, l ≤ x) (hi : ∀ x ∈ S, x ≤ r)
    (sym : ∀ x ∈ S, l+r-x ∈ S) :
    reflect (indic l S).natDegree (indic l S)=indic l S := by
  ext i
  rw [coeff_reflect,deg_mask hr hi]
  by_cases h : i ≤ off l r
  · have e : l+((off l r-i:ℕ):ℤ)=l+r-(l+i) := by have := off_cast (lo r hr);omega
    have g : (l+r-(l+i) ∈ S) ↔ (l+i ∈ S) := by
      refine ⟨fun z => ?_,sym _⟩
      have v := sym _ z
      rw [show l+r-(l+r-(l+i))=l+i by ring] at v
      exact v
    rw [revAt_le h]
    simp only [indic,mask_at,at_label lo,e,g]
  · rw [revAt_eq_self_of_lt (lt_of_not_ge h)]
end G103.Label
