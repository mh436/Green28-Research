import Dice109R
noncomputable section
open Finset G103.Label G104 G105 G106Audit G108 G103.Algebra.Zones109
namespace G109Audit

def line (b d x : ℤ) := b + d*x

variable {d : ℤ}
theorem one_one (hd : 0<d) (b : ℤ) : Function.Injective (line b d) := by
  intro i j eq
  exact mul_left_cancel₀ hd.ne' (add_left_cancel (show b+d*i=b+d*j from eq))

def fibre (T : Finset ℤ) (b : ℤ) (hd : 0<d) :=
    T.preimage (line b d) (one_one hd b).injOn
theorem in_fibre (T : Finset ℤ) (b i : ℤ) (hd : 0<d) :
    i ∈ fibre T b hd ↔ line b d i ∈ T := mem_preimage
theorem covered (T : Finset ℤ) (b : ℤ) (hd : 0<d)
    (grid : ∀ x ∈ T, d ∣ x-b) : (fibre T b hd).image (line b d)=T := by
  ext x
  rw [mem_image]
  constructor
  · rintro ⟨i,hi,rfl⟩
    exact (in_fibre _ _ _ hd).mp hi
  intro hx
  obtain ⟨i,hi⟩ := grid x hx
  have eq : line b d i=x := by unfold line;omega
  exact ⟨i,(in_fibre _ _ _ hd).mpr (eq.symm ▸ hx),eq⟩

theorem residue_sum (S T : Finset ℤ) (f g : ℤ → ℝ) (b r n : ℤ) (hd : 0<d) :
    sumMass (S.image (line b d)) T f g (line (b+r) d n) =
      sumMass S (fibre T r hd) (f ∘ line b d) (g ∘ line r d) n := by
  unfold sumMass
  rw [sum_image (one_one hd b).injOn]
  refine sum_congr rfl ?_
  intro x _
  have sub : (fibre T r hd).image (line r d) ⊆ T := by
    intro y hy
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hy
    exact (in_fibre T r j hd).mp hj
  have offGrid (i : ℤ) (_ : i ∈ T) (outside : i ∉ (fibre T r hd).image (line r d)) :
      (if line b d x+i=line (b+r) d n then f (line b d x)*g i else 0)=0 := by
    rw [if_neg]
    intro eq
    have u : line r d (n-x)=i := by
      unfold line at *
      linear_combination -eq
    apply outside
    rw [←u]
    apply mem_image_of_mem
    rw [in_fibre,u]
    assumption
  rw [←sum_subset sub offGrid,sum_image (one_one hd r).injOn]
  refine sum_congr rfl (fun y _ => ?_)
  have eq : line b d x+line r d y=line (b+r) d (x+y) := by unfold line;ring
  simp only [eq,(one_one hd (b+r)).eq_iff,Function.comp_apply]

variable {S T : Finset ℤ} {z a c : ℝ} {f g : ℤ → ℝ}

theorem residue_dice (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (test : Counts (weightSet S f z).card (weightSet S f (z*a)).card)
    (b : ℤ) (hd : 0<d) (grid : ∀ x ∈ S, d ∣ x-b) :
    Conclusion (fibre S b hd) (weightSet (fibre S b hd) (f ∘ line b d) z)
      (weightSet (fibre S b hd) (f ∘ line b d) (z*a)) := by
  obtain ⟨r,hr⟩ := anyT
  have cover := covered S b hd grid
  have eq (w : ℝ) : (weightSet (fibre S b hd) (f ∘ line b d) w).image
      (line b d)=weightSet S f w := by
    ext x
    simp only [weightSet,mem_image,mem_filter,Function.comp_apply]
    constructor
    · rintro ⟨i,⟨hi,h⟩,rfl⟩
      exact ⟨(in_fibre S b _ hd).mp hi,h⟩
    rintro ⟨hx,u⟩
    obtain ⟨i,hi,rfl⟩ := mem_image.mp (show x ∈ (fibre S b hd).image (line b d) by rwa [cover])
    exact ⟨i,⟨hi,u⟩,rfl⟩
  have counts (w : ℝ) : (weightSet S f w).card =
      (weightSet (fibre S b hd) (f ∘ line b d) w).card := by
    rw [←eq w,card_image_of_injOn (one_one hd b).injOn]
  have major : (weightSet S f z).Nonempty := by
    obtain ⟨i,hi,h⟩ := heavy
    exact ⟨i,mem_filter.mpr ⟨hi,h⟩⟩
  rw [←eq z,image_nonempty] at major
  rw [←eq (z*a),image_nonempty] at light
  rw [counts z,counts (z*a)] at test
  obtain ⟨i,hi⟩ := major
  apply interval_bounds (f:=f ∘ line b d) (T:=fibre T r hd) (g:=g ∘ line r d) (c:=c) pa la hz
    (fun x hx => two _ ((in_fibre _ _ x hd).mp hx)) ⟨i,mem_filter.mp hi⟩ light _
    (fun y hy => pg _ ((in_fibre _ _ y hd).mp hy)) _ degree test
  · exact ⟨0,(in_fibre _ _ 0 hd).mpr (by simpa [line] using hr)⟩
  intro x hx y hy
  rw [←residue_sum (fibre S b hd) T f g b r (x+y) hd,cover,show line (b+r) d (x+y)=line b d x + line r d y by unfold line;ring]
  exact uniform _ ((in_fibre _ _ _ hd).mp hx) _ ((in_fibre _ _ _ hd).mp hy)
end G109Audit
#check G109Audit.residue_sum
#print axioms G109Audit.residue_sum
#check G109Audit.residue_dice
#print axioms G109Audit.residue_dice
