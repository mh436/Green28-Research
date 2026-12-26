import Positions108
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104 G105 G106Audit
namespace G108
variable {S T : Finset ℤ} {z a c : ℝ} {f g : ℤ → ℝ}

def Conclusion (S H L : Finset ℤ) : Prop :=
  ∀ l r i j, Endpoints S l r → Endpoints L i j →
    l∈H ∧ r∈H ∧ Bounds (off l r) (off i j) (min (off l i) (off j r)) (max (off l i) (off j r))

/-- Keep both sets of endpoints in the conclusion. The scalar test remains modular.
    The scaling of the partner follows the Integer106R and Dice106R interfaces. -/
theorem conditional_bounds (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (ban : G103.Root a → Condition a (weightSet S f z).card (weightSet S f (z*a)).card) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) := by
  obtain ⟨x,hx,fx⟩ := heavy
  obtain ⟨y,hy⟩ := anyT
  have dif : z ≠ z*a := (show z*a < z by simpa using mul_lt_mul_of_pos_left la hz).ne'
  have pf : ∀ i ∈ S, 0 < f i := by
    intro i hi
    rcases two i hi with h|h
    · rw [h]; exact hz
    · rw [h]; exact mul_pos hz pa
  have hc : 0 < c := (uniform x hx y hy) ▸ at_pair_pos pf pg hx hy
  have mh : (weightSet S f z).Nonempty := ⟨x,mem_filter.mpr ⟨hx,fx⟩⟩
  have dd : Disjoint (weightSet S f z) (weightSet S f (z*a)) := by
    apply Finset.disjoint_left.mpr
    intro i h k
    exact dif ((mem_filter.mp h).2.symm.trans (mem_filter.mp k).2)
  let p := zeroOutside T g
  have nn : ∀ j, 0 ≤ p j := by
    intro j
    by_cases hj : j ∈ T
    · simpa [p,zeroOutside,hj] using (pg j hj).le
    simp [p,zeroOutside,hj]
  have pp : ∃ j, 0 < p j := ⟨y,by simpa [p,zeroOutside,hy] using pg y hy⟩
  have supp : ∃ b e : ℤ, ∀ j, p j ≠ 0 → b ≤ j ∧ j ≤ e := by
    refine ⟨T.min' ⟨y,hy⟩,T.max' ⟨y,hy⟩,?_⟩
    intro j hj
    have inside : j ∈ T := by
      by_contra nh
      exact hj (by simp [p,zeroOutside,nh])
    exact ⟨min'_le _ _ inside, le_max' _ _ inside⟩
  have uni : ∀ n : ℤ, G103.sumWeight (weightSet S f z) (weightSet S f (z*a)) z a p n=0 ∨
       G103.sumWeight (weightSet S f z) (weightSet S f (z*a)) z a p n=c := by
    intro n
    dsimp only [p]
    rw [←mass_by_weight dif two T g n]
    by_cases existsPair : ∃ i ∈ S, ∃ j ∈ T, i+j = n
    · obtain ⟨i,hi,j,hj,rfl⟩ := existsPair
      exact Or.inr (uniform i hi j hj)
    exact Or.inl (outside_zero n f g existsPair)
  have masks : S = weightSet S f z ∪ weightSet S f (z*a) := by
    ext i
    simp only [weightSet,mem_union,mem_filter]
    exact ⟨fun h => (two i h).imp (And.intro h) (And.intro h),fun h => h.elim And.left And.left⟩
  intro l r i j ends lightEnds
  rw [masks] at ends
  obtain ⟨B,pair⟩ := label_input pa la hz mh light dd nn pp supp hc uni l ends.1
    (fun i hi => (ends.2.2 _ hi).1)
  exact positions ends lightEnds pair degree (ban ⟨pa,ratio pair degree⟩)

theorem dice_span (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (slope : 4*(weightSet S f (z*a)).card≤3*(weightSet S f z).card) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) :=
  conditional_bounds pa la hz two heavy light anyT pg uniform degree
    (fun root => by_count root (card_pos.mpr light) slope)
end G108
#print G108.Bounds
#print G108.Conclusion
#check G108.dice_span
#print axioms G108.dice_span
