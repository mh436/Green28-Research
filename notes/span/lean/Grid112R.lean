import Counts112R
import Scale109R
noncomputable section
open Finset G103.Label G106Audit G108 G109Audit
namespace G112Audit
variable {d : ℤ} {S T : Finset ℤ} {z a c : ℝ} {f g : ℤ → ℝ}

theorem either_size (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (test : S.card≤10 ∨ (weightSet S f (z*a)).card=4) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) := by
  rcases test with st|sl
  · exact span_ten pa la hz two heavy light anyT pg uniform degree st
  exact span_four_light pa la hz two heavy light anyT pg uniform degree sl

theorem ten_residue (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (test : S.card≤10 ∨ (weightSet S f (z*a)).card=4)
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
  have nsize : S.card=(fibre S b hd).card := by
    exact (congrArg Finset.card cover).symm.trans (card_image_of_injOn (one_one hd b).injOn)
  rw [nsize,counts (z*a)] at test
  obtain ⟨i,hi⟩ := major
  apply either_size (f:=f ∘ line b d) (T:=fibre T r hd) (g:=g ∘ line r d) (c:=c) pa la hz
    (fun x hx => two _ ((in_fibre _ _ x hd).mp hx)) ⟨i,mem_filter.mp hi⟩ light _
    (fun y hy => pg _ ((in_fibre _ _ y hd).mp hy)) _ degree test
  · exact ⟨0,(in_fibre _ _ 0 hd).mpr (by simpa [line] using hr)⟩
  intro x hx y hy
  rw [←residue_sum (fibre S b hd) T f g b r (x+y) hd,cover,show line (b+r) d (x+y)=line b d x + line r d y by unfold line;ring]
  exact uniform _ ((in_fibre _ _ _ hd).mp hx) _ ((in_fibre _ _ _ hd).mp hy)

theorem lattice_span (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (test : S.card≤10 ∨ (weightSet S f (z*a)).card=4)
    (b : ℤ) (hd : 0<d) (grid : ∀ x ∈ S, d ∣ x-b) :
    ∀ l r i j, Endpoints S l r → Endpoints (weightSet S f (z*a)) i j →
      4*max (i-l) (r-j)+5*d ≤ r-l ∧ r-l+7*d ≤ 2*(j-i) := by
  have h := ten_residue pa la hz two heavy light anyT pg uniform degree test b hd grid
  have rep (x : ℤ) (hx : x ∈ S) : ∃ n, line b d n=x := by
    obtain ⟨n,hn⟩ := grid x hx
    exact ⟨n,by unfold line;omega⟩
  intro l r i j ends little
  obtain ⟨l,rfl⟩ := rep l ends.1
  obtain ⟨r,rfl⟩ := rep r ends.2.1
  obtain ⟨i,rfl⟩ := rep i (mem_filter.mp little.1).1
  obtain ⟨j,rfl⟩ := rep j (mem_filter.mp little.2.1).1
  have l0 : l≤i := line_order hd (ends.2.2 _ (mem_filter.mp little.1).1).1
  have m0 : i≤j := line_order hd (little.2.2 _ little.1).2
  have r0 : j≤r := line_order hd (ends.2.2 _ (mem_filter.mp little.2.1).1).2
  have e : fibre (weightSet S f (z*a)) b hd = weightSet (fibre S b hd) (f ∘ line b d) (z*a) := by
    ext n
    simp only [in_fibre,weightSet,mem_filter,Function.comp_apply]
  have y := scaled_edges hd little
  rw [e] at y
  exact scale_values hd b l0 m0 r0 (h _ _ _ _ (scaled_edges hd ends) y).2.2
end G112Audit
#check G112Audit.either_size
#print axioms G112Audit.either_size
#check G112Audit.ten_residue
#print axioms G112Audit.ten_residue
#check G112Audit.lattice_span
#print axioms G112Audit.lattice_span
