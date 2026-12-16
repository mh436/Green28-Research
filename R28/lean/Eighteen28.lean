import SupportPairs28
import Case05x06K18
import Case05x07K18
import Case05x08K18
import Case05x09K18
import Case05x10K18
import Case06x06K18
import Case06x07K18
import Case06x08K18

open Green28 Green28R16 Green28R27

namespace Green28R28

/-- The last eight real grids from the R27 reduction. -/
theorem tail_closed : TailClosed := by
  intro r c s size G cap
  rcases size with ⟨rfl,lo,hi⟩ | ⟨rfl,lo,hi⟩
  · rcases (show c=6 ∨ c=7 ∨ c=8 ∨ c=9 ∨ c=10 by omega) with h|h|h|h|h <;> subst c
    · exact Case05x06K18.closed G cap
    · exact Case05x07K18.closed G cap
    · exact Case05x08K18.closed G cap
    · exact Case05x09K18.closed G cap
    · exact Case05x10K18.closed G cap
  · rcases (show c=6 ∨ c=7 ∨ c=8 by omega) with h|h|h <;> subst c
    · exact Case06x06K18.closed G cap
    · exact Case06x07K18.closed G cap
    · exact Case06x08K18.closed G cap

/-- At most eighteen nonzero coefficients. No degree or constant-term hypothesis. -/
theorem fair_of_support_card_le_eighteen (F : Poly) (bits : Binary F)
    (size : F.support.card ≤ 18) : Fair F :=
  fair_of_eight_sectors tail_closed F bits size

/-- Version with all real factor assumptions exposed. -/
theorem binary_factors (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (size : (A*B).support.card ≤ 18) : Binary A ∧ Binary B :=
  fair_of_support_card_le_eighteen (A*B) bits size A B ma mb ha hb rfl

theorem unique_sums (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (size : (A*B).support.card ≤ 18)
    {i j k l : ℕ} (hi : i∈A.support) (hj : j∈B.support)
    (hk : k∈A.support) (hl : l∈B.support) (eq : i+j=k+l) : i=k ∧ j=l := by
  obtain ⟨a,b⟩ := binary_factors A B ma mb ha hb bits size
  exact unique_of_bits ha hb bits a b hi hj hk hl eq

theorem exact_eighteen_sizes (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (size : (A*B).support.card = 18) (ord : A.support.card ≤ B.support.card) :
    Sizes18 A.support.card B.support.card := by
  obtain ⟨a,b⟩ := binary_factors A B ma mb ha hb bits size.le
  exact sizes_of_product ord ((card_product_of_bits a b bits).trans size)

end Green28R28
