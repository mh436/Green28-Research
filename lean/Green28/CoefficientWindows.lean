import Std

/- Positive exponents of a factor pair are represented by natural numbers.
   See proofs/two-blocks.md for the passage from nonnegative convolution
   to the two gap hypotheses and for the use of the resulting identities. -/
namespace Green28

/-- Exactly one factor degree reaches the upper block when the two product
    blocks have degree d and start at 0 and L > d. -/
theorem degree_split (d L m b : Nat) (hdeg : m + b = L + d)
    (hb : b ≤ d ∨ L ≤ b) :
    (L ≤ m ∧ b ≤ d) ∨ (L ≤ b ∧ m ≤ d) := by
  omega

/-- Under the crossing hypothesis the two deficits have sum at most k. -/
theorem deficit_budget (d L k b s p q : Nat)
    (hL : L + k = 2 * d) (hb : b + p = d) (hs : s + q = d)
    (hcross : L ≤ s + b) : p + q ≤ k := by
  omega

/-- Elementwise isolation of the bottom and top convolution windows.
    i and j are arbitrary support exponents of the high- and low-degree
    factor, respectively. The upper window starts at L+d-k. -/
theorem isolate_windows (d L k b s p q i j : Nat)
    (hL : L + k = 2 * d) (hsep : 2 * k < d)
    (hb : b + p = d) (hs : s + q = d) (hcross : L ≤ s + b)
    (hi : i ≤ L + p) (hj : j ≤ b) (hside : i ≤ s ∨ L ≤ i)
    (hbi : i + b ≤ d ∨ L ≤ i + b) (hsj : s + j ≤ d ∨ L ≤ s + j) :
    (i + j ≤ k ↔ i ≤ p ∧ j ≤ q) ∧
    (L + d ≤ i + j + k ↔ L ≤ i ∧ L ≤ s + j) := by
  rcases hside with hlo | hhi <;> rcases hbi with hil | hir <;>
    rcases hsj with hjl | hjr <;> constructor <;> constructor <;> omega

end Green28

#print axioms Green28.degree_split
#print axioms Green28.deficit_budget
#print axioms Green28.isolate_windows
