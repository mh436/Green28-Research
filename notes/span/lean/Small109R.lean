import FiveLabels109R
import Scale109R
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104 G105 G106Audit G108 G103.Algebra.Zones109
namespace G109Audit

theorem wide_bound {s t : ℕ} {U V : ZP} {a : ℝ} {B : RP}
    (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V))
    (test : Counts U.support.card V.support.card) :
    Wide U.natDegree (V.natDegree-s) (min s t) (max s t) (GCDMonoid.gcd U V).natDegree := by
  refine (alternative c deg hs ht).resolve_right ?_
  intro u
  exact reject ⟨c.pos,ratio c deg⟩ (Classical.choice u) (positive_card c.nv) test

variable {S T : Finset ℤ} {z a c : ℝ} {f g : ℤ → ℝ}
theorem count_input (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    : 2 ≤ (weightSet S f z).card ∧ 4 ≤ (weightSet S f (z*a)).card ∧
      S.card=(weightSet S f z).card+(weightSet S f (z*a)).card := by
  have dif : z ≠ z*a := (show z*a < z by simpa using mul_lt_mul_of_pos_left la hz).ne'
  have dd : Disjoint (weightSet S f z) (weightSet S f (z*a)) := by
    apply Finset.disjoint_left.mpr
    intro i h k
    exact dif ((mem_filter.mp h).2.symm.trans (mem_filter.mp k).2)
  have masks : S = weightSet S f z ∪ weightSet S f (z*a) := by
    ext i
    simp only [weightSet,mem_union,mem_filter]
    exact ⟨fun h => (two i h).imp (And.intro h) (And.intro h),fun h => h.elim And.left And.left⟩
  obtain ⟨U,V,B,h,cu,cv,_⟩ := of_dice pa la hz two heavy light anyT pg uniform
  have bound : 0<U.natDegree := (zero_le _).trans_lt h.dv
  have h0 := mem_support_iff.mpr (h.u.trans_ne one_ne_zero)
  have h1 := mem_support_iff.mpr ((mono_of_bit h.hu (nz0 h.u)).coeff_natDegree.trans_ne one_ne_zero)
  have base := card_le_card (show ({0,U.natDegree} : Finset ℕ) ⊆ U.support by
    intro x hx
    simp only [mem_insert,mem_singleton] at hx
    rcases hx with rfl|rfl
    · exact h0
    exact h1)
  rw [card_pair bound.ne,cu] at base
  exact ⟨base,by rw [←cv];exact G106.four_or_more h degree,
    (congrArg Finset.card masks).trans (card_union_of_disjoint dd)⟩

theorem small_dice (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (size : S.card ≤ 8 ∨ S.card = 10) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) := by
  have := count_input pa la hz two heavy light anyT pg uniform degree
  apply interval_bounds pa la hz two heavy light anyT pg uniform degree
  unfold Counts
  omega

theorem up_to_ten (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (size : S.card ≤ 10) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) ∨
      (S.card = 9 ∧ (weightSet S f (z*a)).card=4 ∧
       Residual S (weightSet S f z) (weightSet S f (z*a)) ∧
       ∃ l r, Endpoints S l r ∧ Shape (weightSet S f z) (weightSet S f (z*a)) l r) := by
  have n := count_input pa la hz two heavy light anyT pg uniform degree
  by_cases enough : Counts (weightSet S f z).card (weightSet S f (z*a)).card
  · exact .inl (interval_bounds pa la hz two heavy light anyT pg uniform degree enough)
  unfold Counts at enough
  have four : (weightSet S f (z*a)).card=4 := by omega
  rcases dice_four pa la hz two heavy light anyT pg uniform degree four with h|u
  · exact Or.inl h
  exact Or.inr ⟨by omega,four,u⟩

end G109Audit
#check G109Audit.wide_bound
#print axioms G109Audit.wide_bound
#check G109Audit.count_input
#print axioms G109Audit.count_input
#check G109Audit.small_dice
#print axioms G109Audit.small_dice
#check G109Audit.up_to_ten
#print axioms G109Audit.up_to_ten
