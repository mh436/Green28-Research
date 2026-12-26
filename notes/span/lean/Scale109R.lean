import Lattice109R
noncomputable section
open Finset G103.Label G106Audit G108 G103.Algebra.Zones109
namespace G109Audit
variable {d : ℤ} {S T : Finset ℤ} {z a c : ℝ} {f g : ℤ → ℝ}

theorem line_order (hd : 0<d) {b i j : ℤ} (h : line b d i≤line b d j) : i≤j :=
  le_of_mul_le_mul_left (le_of_add_le_add_left h) hd

theorem scaled_edges {b i j : ℤ} (hd : 0<d)
    (h : Endpoints S (line b d i) (line b d j)) :
    Endpoints (fibre S b hd) i j := by
  refine ⟨(in_fibre _ _ _ hd).mpr h.1,(in_fibre _ _ _ hd).mpr h.2.1,?_⟩
  intro x hx
  have z0 := h.2.2 _ ((in_fibre _ _ _ hd).mp hx)
  exact ⟨line_order hd z0.1,line_order hd z0.2⟩

theorem scale_values (hd : 0<d) (b : ℤ) {l r i j : ℤ}
    (low : l≤i) (mid : i≤j) (hi : j≤r)
    (h : Bounds (off l r) (off i j) (min (off l i) (off j r)) (max (off l i) (off j r))) :
    4*max (line b d i-line b d l) (line b d r-line b d j)+5*d ≤ line b d r-line b d l ∧
    line b d r-line b d l+7*d ≤ 2*(line b d j-line b d i) := by
  have hl := off_cast low
  have hj := off_cast mid
  have hr := off_cast hi
  have full := off_cast (low.trans (mid.trans hi))
  obtain ⟨_,_,_,_,a1,a2⟩ := h
  have x := mul_le_mul_of_nonneg_left (show 4*(i-l)+5≤r-l by omega) hd.le
  have y := mul_le_mul_of_nonneg_left (show 4*(r-j)+5≤r-l by omega) hd.le
  have z0 := mul_le_mul_of_nonneg_left (show r-l+7≤2*(j-i) by omega) hd.le
  unfold line
  constructor
  · rcases le_total (b+d*i-(b+d*l)) (b+d*r-(b+d*j)) with u|u
    · rw [max_eq_right u];linarith only [y]
    rw [max_eq_left u];linarith only [x]
  linarith only [z0]

theorem lattice_bounds (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (test : Counts (weightSet S f z).card (weightSet S f (z*a)).card)
    (b : ℤ) (hd : 0<d) (grid : ∀ x ∈ S, d ∣ x-b) :
    ∀ l r i j, Endpoints S l r → Endpoints (weightSet S f (z*a)) i j →
      4*max (i-l) (r-j)+5*d ≤ r-l ∧ r-l+7*d ≤ 2*(j-i) := by
  have h := residue_dice pa la hz two heavy light anyT pg uniform degree test b hd grid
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
end G109Audit
#check G109Audit.lattice_bounds
#print axioms G109Audit.lattice_bounds
