import Main35
import Contacts35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B U V : Poly} {p t h j : ℕ} {δ : ℝ} {φ : Form}

theorem threeColumns (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (o : Offset U V p j δ) (diff : A.coeff p≠A.coeff (A.natDegree-t))
    (nc : A.coeff p+A.coeff (A.natDegree-t)≠1) :
    3*h-2≤(strictValues B).card := by
  obtain ⟨_,v,ev,pv,_⟩ := L.slope
  have ne : |(v:ℝ)|≠1 := by
    rw [←ev]
    intro bad
    rcases le_total 0 V.leadingCoeff with pos|neg
    · rw [abs_of_nonneg pos] at bad
      exact diff ((slopeTests H L).1 bad)
    rw [abs_of_nonpos neg] at bad
    exact nc ((slopeTests H L).2 (by linarith only [bad]))
  let J := useful h (B.coeff j) δ v
  let S := J.image (fun k => B.coeff (k*p+j))
  have count : h≤J.card+2 := usefulSize h (abs_pos.mpr (by exact_mod_cast pv : (v:ℝ)≠0))
    ne (earlyBit H L degree top o.small).2 o.changed
  have aux (k : ℕ) (hk : k∈J) :
      Tag (A.coeff p) h φ k (B.coeff (k*p+j)) ((-1:ℝ)^k*(B.coeff j+k*δ)) := by
    obtain ⟨hu,_⟩ := mem_filter.mp hk
    obtain ⟨h1,h2,_⟩ := mem_filter.mp hu
    exact offsetTag H L degree top o (mem_Icc.mp h1).1 (mem_Icc.mp h1).2 h2
  have sc : S.card=J.card := by
    refine card_image_of_injOn ?_
    intro i hi k hk e
    exact ((aux _ hi).equal (aux _ hk) e).1
  have sub : S ⊆ strictValues B := image_subset_iff.mpr (fun _ hi => (aux _ hi).value H top)
  have lc (k) (hk : k∈levels h) := leftTag H L top (k:=k) (mem_Icc.mp hk).1 (mem_Icc.mp hk).2
  have rc (k) (hk : k∈levels h) := rightTag H L top (k:=k) (mem_Icc.mp hk).1 (mem_Icc.mp hk).2
  have sign (k : ℕ) : (-V.leadingCoeff)^k = (-1:ℝ)^k*(v:ℝ)^k := by
    rw [ev,←mul_pow,neg_one_mul]
  have nz (k : ℕ) : (-1:ℝ)^k≠0 := pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)
  have left (k : ℕ) (hk : k∈levels h) : B.coeff (k*p)∈strictValues B \ S := by
    refine mem_sdiff.mpr ⟨(lc k hk).value H top,?_⟩
    intro h1
    obtain ⟨y,hy,e⟩ := mem_image.mp h1
    obtain ⟨rfl,d⟩ := (aux y hy).equal (lc _ hk) e
    exact (mem_filter.mp (mem_filter.mp hy).1).2.2
      (mul_left_cancel₀ (nz _) (d.trans (mul_one _).symm))
  have right (k : ℕ) (hk : k∈levels h) : B.coeff (B.natDegree-k*t)∈strictValues B \ S := by
    refine mem_sdiff.mpr ⟨(rc k hk).value H top,?_⟩
    intro h1
    obtain ⟨y,hy,e⟩ := mem_image.mp h1
    obtain ⟨rfl,d⟩ := (aux y hy).equal (rc _ hk) e
    exact (mem_filter.mp hy).2 (mul_left_cancel₀ (nz _) (d.trans (sign _)))
  have dis (i) (hi : i∈levels h) (k) (hk : k∈levels h) :
      B.coeff (i*p)≠B.coeff (B.natDegree-k*t) := by
    intro eq
    obtain ⟨rfl,d⟩ := (lc i hi).equal (rc k hk) eq
    have z := mul_left_cancel₀ (nz i) ((d.trans (sign _)).symm.trans (mul_one _).symm)
    rcases unitPower (mem_Icc.mp hi).1 z with e|e <;> apply ne <;> simp [e]
  have rows := twoLists (fun i => B.coeff (i*p)) (fun i => B.coeff (B.natDegree-i*t))
    (levels h) (levels h) left right
    (fun _ hi _ hk e => ((lc _ hi).equal (lc _ hk) e).1)
    (fun _ hi _ hk e => ((rc _ hi).equal (rc _ hk) e).1) dis
  rw [levels_card] at rows
  have total := card_sdiff_add_card_eq_card sub
  omega

end Green28R35
