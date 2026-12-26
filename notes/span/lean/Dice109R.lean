import Labels109
import Intervals109R

noncomputable section
open Finset G103.Label G104 G105 G106Audit G108 G103.Algebra.Zones109
namespace G109Audit

def Remaining (m k : ℕ) : Prop :=
  30*m < 7*k ∨ (11*k < 10*m ∧ 27*m < 35*k)

def Residual (S H L : Finset ℤ) : Prop :=
  Remaining H.card L.card ∧ G109.Centred H L ∧
  ∃ l r i j, Endpoints S l r ∧ Endpoints L i j ∧ G109.Allowed H L l r i j

variable {S T : Finset ℤ} {z a c : ℝ} {f g : ℤ → ℝ}
theorem interval_bounds (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (test : Counts (weightSet S f z).card (weightSet S f (z*a)).card) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) := by
  apply conditional_bounds pa la hz two heavy light anyT pg uniform degree
  rintro ha ⟨u⟩
  exact reject ha u (card_pos.mpr light) test

theorem dichotomy (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) ∨
    Residual S (weightSet S f z) (weightSet S f (z*a)) := by
  classical
  by_cases ok : Conclusion S (weightSet S f z) (weightSet S f (z*a))
  · exact Or.inl ok
  have other : ¬ Counts (weightSet S f z).card (weightSet S f (z*a)).card :=
    fun test => ok (interval_bounds pa la hz two heavy light anyT pg uniform degree test)
  have wit : ∃ l r i j, Endpoints S l r ∧ Endpoints (weightSet S f (z*a)) i j ∧
      G109.Allowed (weightSet S f z) (weightSet S f (z*a)) l r i j := by
    by_contra no
    apply ok
    apply G109.dice_test pa la hz two heavy light anyT pg uniform degree
    intro l r i j e le h
    exact no ⟨l,r,i,j,e,le,h⟩
  obtain ⟨l,r,i,j,e,le,h⟩ := wit
  refine Or.inr ⟨?_,h.1,l,r,i,j,e,le,h⟩
  unfold Remaining
  unfold Counts at other
  omega

theorem four_lights (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y)
    (uniform : ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c)
    (degree : (minpoly ℚ a).natDegree=3)
    (four : (weightSet S f (z*a)).card = 4) :
    Conclusion S (weightSet S f z) (weightSet S f (z*a)) ∨
    ((weightSet S f z).card = 5 ∧ (5:ℤ) ∣ (∑ x ∈ weightSet S f z, x) ∧
       Residual S (weightSet S f z) (weightSet S f (z*a))) := by
  rcases dichotomy pa la hz two heavy light anyT pg uniform degree with b|r
  · exact Or.inl b
  have rem := r.1
  have nz : (weightSet S f z).Nonempty := by
    obtain ⟨x,hx,fx⟩ := heavy
    exact ⟨x,mem_filter.mpr ⟨hx,fx⟩⟩
  have pos := card_pos.mpr nz
  unfold Remaining at rem
  have five : (weightSet S f z).card=5 := by omega
  have t := r.2.1
  unfold G109.Centred at t
  rw [five,four] at t
  norm_num at t
  exact Or.inr ⟨five,by omega,r⟩

end G109Audit
#print G109Audit.Residual
#check G109Audit.interval_bounds
#print axioms G109Audit.interval_bounds
#check G109Audit.dichotomy
#print axioms G109Audit.dichotomy
#check G109Audit.four_lights
#print axioms G109Audit.four_lights
