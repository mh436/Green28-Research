import Grid112R
noncomputable section
open Finset G103.Label G106Audit G108 G109Audit
namespace G112Audit
variable {d : ℤ} {S T : Finset ℤ} {z a c : ℝ} {f g : ℤ → ℝ}

theorem metric_floor {D L p q : ℕ} (bd : Bounds D L p q) :
    2≤p ∧ 3≤q ∧ 17≤D ∧ 12≤L ∧ D+5+2*(q-p)≤2*L := by
  unfold Bounds at bd
  omega

theorem lattice_floor (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (test : S.card≤10 ∨ (weightSet S f (z*a)).card=4)
    (b : ℤ) (hd : 0<d) (grid : ∀ x ∈ S, d ∣ x-b) :
    ∀ l r i j, Endpoints S l r → Endpoints (weightSet S f (z*a)) i j →
      17*d ≤ r-l ∧ 12*d ≤ j-i ∧ r-l+5*d+2*|(i-l)-(r-j)| ≤ 2*(j-i) := by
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
  have u := (h _ _ _ _ (scaled_edges hd ends) y).2.2
  obtain ⟨_,_,vD,vS,vq⟩ := metric_floor u
  have li := off_cast l0
  have ij := off_cast m0
  have jr := off_cast r0
  have lr := off_cast (l0.trans (m0.trans r0))
  have h1 := mul_le_mul_of_nonneg_left (show (17:ℤ)≤r-l by omega) hd.le
  have h2 := mul_le_mul_of_nonneg_left (show (12:ℤ)≤j-i by omega) hd.le
  have h3 := mul_le_mul_of_nonneg_left
    (show r-l+5+2*((i-l)-(r-j))≤2*(j-i) by omega) hd.le
  have h4 := mul_le_mul_of_nonneg_left
    (show r-l+5-2*((i-l)-(r-j))≤2*(j-i) by omega) hd.le
  unfold line
  refine ⟨by linarith only [h1],by linarith only [h2],?_⟩
  rcases le_total 0 (b+d*i-(b+d*l)-(b+d*r-(b+d*j))) with pos|neg
  · rw [abs_of_nonneg pos]
    linarith only [h3]
  rw [abs_of_nonpos neg]
  linarith only [h4]

/-- One test of the original interface. Neither the intermediate labels nor the partner are fixed. -/
theorem endpoints64 (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (test : S.card≤10 ∨ (weightSet S f (z*a)).card=4)
    (ends : Endpoints S 0 64) (small : Endpoints (weightSet S f (z*a)) 12 49) : False := by
  have h := (lattice_span pa la hz two heavy light anyT pg uniform degree test 0
    (show (0:ℤ)<1 by decide) (by simp) 0 64 12 49 ends small).1
  norm_num at h

end G112Audit
#check G112Audit.metric_floor
#print axioms G112Audit.metric_floor
#check G112Audit.lattice_floor
#print axioms G112Audit.lattice_floor
#check G112Audit.endpoints64
#print axioms G112Audit.endpoints64
