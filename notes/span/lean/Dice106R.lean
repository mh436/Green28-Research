import Integer106R

/- A direct interface for positive weights on two nonempty finite sets of
   integer labels. Independence enters only through products f x * g y.
   The uniformity hypothesis is confined to attainable sums. -/
noncomputable section
open Polynomial Finset G103.Poly G104
open scoped Classical
namespace G106Audit

def weightSet (S : Finset ℤ) (f : ℤ → ℝ) (w : ℝ) : Finset ℤ :=
  S.filter (fun x => f x = w)

def sumMass (S T : Finset ℤ) (f g : ℤ → ℝ) (n : ℤ) : ℝ :=
  ∑ x ∈ S, ∑ y ∈ T, if x+y = n then f x * g y else 0

def zeroOutside (T : Finset ℤ) (g : ℤ → ℝ) (x : ℤ) : ℝ :=
  if x ∈ T then g x else 0

variable {S T : Finset ℤ} {z a c : ℝ} {f g : ℤ → ℝ}

theorem mass_by_weight (diff : z ≠ z*a)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (T : Finset ℤ) (g : ℤ → ℝ) (n : ℤ) :
    sumMass S T f g n =
      G103.sumWeight (weightSet S f z) (weightSet S f (z*a)) z a (zeroOutside T g) n := by
  rw [sumMass,G103.sumWeight,weightSet,weightSet,Finset.sum_filter,Finset.sum_filter,
    Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro x hx
  have row : (∑ y ∈ T, if x+y=n then f x*g y else 0) =
      if n-x ∈ T then f x*g (n-x) else 0 := by
    simp only [show ∀ y : ℤ, x+y=n ↔ y=n-x from by intro y;omega]
    rw [Finset.sum_ite_eq']
  rw [row]
  rcases two x hx with h|h <;> by_cases ht : n-x ∈ T <;>
    simp [h,ht,zeroOutside,diff,diff.symm]

theorem outside_zero (n : ℤ) (f g : ℤ → ℝ)
    (absent : ¬ ∃ x ∈ S, ∃ y ∈ T, x+y = n) : sumMass S T f g n = 0 := by
  refine sum_eq_zero fun x hx => sum_eq_zero fun y hy => ?_
  exact if_neg (fun h => absent ⟨x,hx,y,hy,h⟩)

theorem at_pair_pos (pf : ∀ x ∈ S, 0 < f x) (pg : ∀ y ∈ T, 0 < g y)
    {x y : ℤ} (hx : x ∈ S) (hy : y ∈ T) :
    0 < sumMass S T f g (x+y) := by
  let r := fun i j : ℤ => if i+j=x+y then f i*g j else 0
  have nn : ∀ i ∈ S, ∀ j ∈ T, 0 ≤ r i j := by
    intro i hi j hj
    dsimp only [r]
    split
    · exact (mul_pos (pf i hi) (pg j hj)).le
    exact le_rfl
  have positive : 0 < r x y := by
    dsimp only [r]
    rw [if_pos rfl]
    exact mul_pos (pf x hx) (pg y hy)
  have left := single_le_sum (f:=r x) (nn x hx) hy
  have right := single_le_sum (f:=fun i => ∑ j ∈ T, r i j)
    (fun i hi => sum_nonneg (nn i hi)) hx
  exact positive.trans_le (left.trans right)

/-- Obtain the normalized convolution from finite, labelled actual weights.
    No assumption on a midpoint, either endpoint, or support minima. -/
theorem of_dice (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c) :
    ∃ U V : ZP, ∃ B : RP, Input a U V B ∧ U.support.card = (weightSet S f z).card ∧
        V.support.card = (weightSet S f (z*a)).card ∧
        (SymmetricLabels (weightSet S f (z*a)) → SymmetricMask V) := by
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
  apply from_integer_labels pa la hz mh light dd nn pp supp hc
  intro n
  dsimp only [p]
  rw [←mass_by_weight dif two T g n]
  by_cases existsPair : ∃ i ∈ S, ∃ j ∈ T, i+j = n
  · obtain ⟨i,hi,j,hj,rfl⟩ := existsPair
    exact Or.inr (uniform i hi j hj)
  exact Or.inl (outside_zero n f g existsPair)

theorem cubic_ratio_of_dice (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (degree : (minpoly ℚ a).natDegree = 3)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c) :
    a^3 + a = 1 := by
  obtain ⟨_,_,_,m,_,_,_⟩ := of_dice pa la hz two heavy light anyT pg uniform
  exact G104.ratio m degree

end G106Audit
