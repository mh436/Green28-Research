import Fibres109
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104 G105 G106Audit G108
namespace G109

def Allowed (H L : Finset ℤ) (l r i j : ℤ) : Prop :=
    Centred H L ∧ ¬Size H.card L.card (off l r) (min (off l i) (off j r)) (max (off l i) (off j r)) ∧
    Packed (indic l H) (indic l L) (min (off l i) (off j r)) ∧
    ∃ W, Compatible (indic l H) (indic l L) W (off l i) (off j r)

variable {H L : Finset ℤ} {l r i j : ℤ} {a : ℝ} {B : RP}
theorem position_test (main : Endpoints (H ∪ L) l r) (light : Endpoints L i j)
    (c : Input a (indic l H) (indic l L) B) (deg : (minpoly ℚ a).natDegree=3)
    (enough : ¬Allowed H L l r i j) :
    l∈H ∧ r∈H ∧ Bounds (off l r) (off i j) (min (off l i) (off j r)) (max (off l i) (off j r)) := by
  have lo : ∀ x∈H, l≤x := fun _ h => (main.2.2 _ (mem_union.mpr (.inl h))).1
  have hi : ∀ x∈H, x≤r := fun _ h => (main.2.2 _ (mem_union.mpr (.inl h))).2
  have lv : ∀ x∈L, l≤x := fun _ h => (main.2.2 _ (mem_union.mpr (.inr h))).1
  have tv : ∀ x∈L, x≤r := fun _ h => (main.2.2 _ (mem_union.mpr (.inr h))).2
  have lm : l∈H := by
    rcases mem_union.mp main.1 with h|h
    · exact h
    have f := first_mask h
    rw [c.v] at f;contradiction
  have rm : r∈H := by
    rcases mem_union.mp main.2.1 with h|h
    · exact h
    have v := c.dv
    rw [deg_mask h tv] at v
    have u : (indic l H).natDegree≤off l r := by
      apply G103.mask_le
      intro n hn
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hn
      exact Int.toNat_le_toNat (sub_le_sub_right (hi x hx) l)
    omega
  have dv := deg_mask light.2.1 (fun _ h => (light.2.2 _ h).2) l
  have du := deg_mask rm hi l
  have e := c.dv
  have a1 := off_cast (lv _ light.1)
  have a2 := off_cast (lv _ light.2.1)
  have a3 := off_cast (tv _ light.2.1)
  have a4 := off_cast (lo _ rm)
  have a5 := off_cast (light.2.2 _ light.2.1).1
  have ht : First (off j r) (reflect (indic l H).natDegree (indic l L)) := by
    obtain ⟨t,b⟩ := existsFirst c.reverse.hv c.reverse.v c.reverse.nv
    have w := gapTop c.hv c.nv c.dv.le b
    rwa [show off j r=t by omega]
  have hs : First (off l i) (indic l L) := by
    have val : (indic l L).coeff (off l i)=1 := by
      rw [indic,mask_at,if_pos (show off l i ∈ shifts l L from mem_image_of_mem _ light.1)]
    refine ⟨Nat.pos_of_ne_zero (fun f => ?_),val,?_⟩
    · rw [f,c.v] at val;contradiction
    intro n hn
    rw [indic,mask_at,if_neg]
    intro v
    have h := (light.2.2 _ ((at_label lv n).mp v)).1
    omega
  refine ⟨lm,rm,?_⟩
  by_contra fail
  have bad : ¬Bounds (indic l H).natDegree ((indic l L).natDegree-off l i)
      (min (off l i) (off j r)) (max (off l i) (off j r)) := by
    rw [du,dv,←show off i j=off l j-off l i by omega]
    exact fail
  obtain ⟨pk,b,ar,W,ok,_⟩ := residual c deg hs ht bad
  rw [G103.Label.count lo,G103.Label.count lv,du] at b
  exact enough ⟨centred lo lv ar,b,pk,W,ok⟩

variable {S T : Finset ℤ} {z c : ℝ} {f g : ℤ → ℝ}
theorem dice_test (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (ok : ∀ l r i j, Endpoints S l r → Endpoints (weightSet S f (z*a)) i j →
      ¬Allowed (weightSet S f z) (weightSet S f (z*a)) l r i j) :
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
  have h := ok l r i j ends lightEnds
  rw [masks] at ends
  obtain ⟨B,pair⟩ := label_input pa la hz mh light dd nn pp supp hc uni l ends.1
    (fun i hi => (ends.2.2 _ hi).1)
  exact G109.position_test ends lightEnds pair degree h

theorem dice_arithmetic (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (test : ¬Centred (weightSet S f z) (weightSet S f (z*a))) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) :=
  dice_test pa la hz two heavy light anyT pg uniform degree
    (fun _ _ _ _ _ _ allowed => test allowed.1)
end G109
#print G109.Allowed
#check G109.dice_arithmetic
#print axioms G109.dice_arithmetic
#check G109.dice_test
#print axioms G109.dice_test
