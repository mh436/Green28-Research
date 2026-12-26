import Encoding103
noncomputable section
open Polynomial Finset
namespace G103
open Poly Label
/- Finite convolutions on arbitrary integer labels, including negative labels.
   Heavy labels have weight z, light labels weight z*a. The weight of sum n
   for independent draws is written out as two finite sums. -/

def sumWeight (H L : Finset ℤ) (z a : ℝ) (p : ℤ → ℝ) (n : ℤ) : ℝ :=
  z * (∑ x ∈ H, p (n-x)) + z*a * (∑ x ∈ L, p (n-x))

theorem integer_labels {a : ℝ} (ha : 0 < a) (cubic : a^3+a=1)
    (H L : Finset ℤ) (l r : ℤ)
    (hl : l ∈ H) (hr : r ∈ H)
    (hH : ∀ x ∈ H, l ≤ x ∧ x ≤ r) (sym : ∀ x ∈ H, l+r-x ∈ H)
    (hL : ∀ x ∈ L, l < x ∧ x < r) (hasL : L.Nonempty)
    (bound : L.card ≤ 3 ∨ 4*L.card ≤ 3*H.card)
    (p : ℤ → ℝ) (nonneg : ∀ x, 0 ≤ p x) (positive : ∃ x, 0 < p x)
    (finite : ∃ b e : ℤ, ∀ x, p x ≠ 0 → b ≤ x ∧ x ≤ e)
    {z : ℝ} (hz : 0 < z) :
    ¬ ∃ c : ℝ, 0 < c ∧ ∀ n : ℤ, sumWeight H L z a p n = 0 ∨ sumWeight H L z a p n = c := by
  rintro ⟨c,hc,uni⟩
  obtain ⟨b,e,bds⟩ := finite
  obtain ⟨j,hj⟩ := positive
  let q := fun x => z/c*p x
  have scale := div_pos hz hc
  have supp : ∀ x, q x ≠ 0 → b ≤ x ∧ x ≤ e := by
    intro x hq
    exact bds _ (fun h => hq (by dsimp [q];rw [h,mul_zero]))
  have nz : encoding q b e ≠ 0 := by
    intro h
    have t := read_q supp (off b j)
    rw [h,coeff_zero,off_cast (bds j hj.ne').1,show b+(j-b)=j by ring] at t
    exact (mul_pos scale hj).ne t
  have pos : ∀ i, 0 ≤ (encoding q b e).coeff i := by
    intro i
    rw [read_q supp]
    exact mul_nonneg scale.le (nonneg _)
  have hu : ∀ x ∈ H, l ≤ x := fun x hx => (hH x hx).1
  have hv : ∀ x ∈ L, l ≤ x := fun x hx => (hL x hx).1.le
  have hi : ∀ x ∈ H, x ≤ r := fun x hx => (hH x hx).2
  have dv : (indic l L).natDegree < (indic l H).natDegree := by
    rw [deg_mask hr hi]
    obtain ⟨j',hj'⟩ := hasL
    exact below hv (fun x hx => (hL x hx).2) ((hL _ hj').1.trans (hL _ hj').2)
  have nv : indic l L ≠ 0 := by
    intro h
    have v := count hv
    rw [h,support_zero,card_empty] at v
    exact (card_pos.mpr hasL).ne v
  have range_ok : (indic l L).support.card ≤ 3 ∨
      4*(indic l L).support.card ≤ 3*(indic l H).support.card := by
    rw [count hu,count hv];exact bound
  apply no_binary_product ha cubic (indic l H) (indic l L) (mask_bits _) (mask_bits _)
    (first_mask hl) (pal_mask hr hu hi sym) dv nv range_ok (encoding q b e) nz pos
  intro i
  let n := l+b+(i:ℤ)
  rw [add_mul,mul_assoc (C a),coeff_add,coeff_C_mul,sum_conv hu supp,sum_conv hv supp]
  have algebra : readAt H q n + a*readAt L q n = sumWeight H L z a p n / c := by
    simp only [readAt,q,sumWeight,←Finset.mul_sum]
    ring
  change readAt H q n + a*readAt L q n = 0 ∨ readAt H q n + a*readAt L q n = 1
  rw [algebra]
  rcases uni n with h|h
  · exact Or.inl (by rw [h,zero_div])
  · exact Or.inr (by rw [h,div_self hc.ne'])
end G103
#print axioms G103.integer_labels
