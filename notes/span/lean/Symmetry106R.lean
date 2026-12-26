import Dice106R
import Distance106R

/- Light-label symmetry within their own span is already obstructed, with
   any number of light labels. The heavy labels need not be symmetric. -/
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G106Audit
variable {a z c : ℝ} {U V : ZP} {B : RP} {H L S T : Finset ℤ} {f g p : ℤ → ℝ}

theorem reflected_slot (hv : Bits V) (nv : V ≠ 0) (sym : SymmetricMask V)
    {s : ℕ} (first : First s V) {k : ℕ} (win : 2*k+s < V.natDegree) :
    V.coeff (s+k) = V.coeff (V.natDegree-k) := by
  obtain ⟨b,hb⟩ := sym
  have low : ∀ i ∈ V.support, s ≤ i := by
    intro i hi
    exact le_of_not_gt fun h => mem_support_iff.mp hi (first.low _ h)
  have sm := mem_support_iff.mpr (first.at_s.trans_ne one_ne_zero)
  have vm : V.natDegree ∈ V.support := mem_support_iff.mpr (leadingCoeff_ne_zero.mpr nv)
  obtain ⟨j,hj,sj⟩ := hb s sm
  obtain ⟨i,hi,di⟩ := hb V.natDegree vm
  have top := le_natDegree_of_ne_zero (mem_support_iff.mp hj)
  have bot := low _ hi
  have mid : b = (s:ℤ)+V.natDegree := by omega
  have pos (x y : ℕ) (h : (x:ℤ)+y=b) (hx : V.coeff x=1) : V.coeff y=1 := by
    obtain ⟨w,hw,hj⟩ := hb x (mem_support_iff.mpr (hx.trans_ne one_ne_zero))
    have eq : y=w := by omega
    rw [eq]
    exact (hv w).resolve_left (mem_support_iff.mp hw)
  have l := pos (s+k) (V.natDegree-k) (by omega)
  have r := pos (V.natDegree-k) (s+k) (by omega)
  rcases hv (s+k) with m|m
  · exact m.trans ((hv _).resolve_right (fun h => zero_ne_one (m.symm.trans (r h)))).symm
  exact m.trans (l m).symm

theorem asymmetric_light_mask (model : Input a U V B) (deg : (minpoly ℚ a).natDegree=3) :
    ¬ SymmetricMask V := by
  intro sym
  obtain ⟨s,sv⟩ := G105.existsFirst model.hv model.v model.nv
  obtain ⟨t,tv⟩ := G105.existsFirst model.reverse.hv model.reverse.v model.reverse.nv
  obtain ⟨_,_,k,_,_,h,one⟩ := marker model deg sv tv
  have pair := reflected_slot model.hv model.nv sym sv h
  omega

theorem symmetric_lights_impossible (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (degree : (minpoly ℚ a).natDegree = 3)
    (major : H.Nonempty) (minor : L.Nonempty) (sep : Disjoint H L)
    (sym : SymmetricLabels L)
    (nonneg : ∀ x, 0 ≤ p x) (positive : ∃ x, 0 < p x)
    (finite : ∃ b e : ℤ, ∀ x, p x ≠ 0 → b ≤ x ∧ x ≤ e) :
    ¬ ∃ c : ℝ, 0 < c ∧ ∀ n : ℤ, G103.sumWeight H L z a p n = 0 ∨
      G103.sumWeight H L z a p n = c := by
  rintro ⟨c,hc,uni⟩
  obtain ⟨_,_,_,m,_,_,turn⟩ := from_integer_labels pa la hz major minor sep
    nonneg positive finite hc uni
  exact asymmetric_light_mask m degree (turn sym)

theorem symmetric_lights_dice (pa : 0 < a) (la : a < 1) (hz : 0 < z)
    (degree : (minpoly ℚ a).natDegree = 3)
    (two : ∀ x ∈ S, f x = z ∨ f x = z*a)
    (heavy : ∃ x ∈ S, f x = z)
    (light : (weightSet S f (z*a)).Nonempty)
    (sym : SymmetricLabels (weightSet S f (z*a)))
    (anyT : T.Nonempty) (pg : ∀ y ∈ T, 0 < g y) :
    ¬ ∃ c : ℝ, ∀ x ∈ S, ∀ y ∈ T, sumMass S T f g (x+y) = c := by
  rintro ⟨c,uniform⟩
  obtain ⟨_,_,_,m,_,_,turn⟩ := of_dice pa la hz two heavy light anyT pg uniform
  exact asymmetric_light_mask m degree (turn sym)

end G106Audit
