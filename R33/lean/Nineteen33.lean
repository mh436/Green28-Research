import Prime31
import Case04x07K19
import Case04x08K19
import Case04x09K19
import Case04x10K19
import Case04x11K19
import Case04x12K19
import Case04x13K19
import Case05x06K19
import Case05x07K19
import Case05x08K19
import Case05x09K19
import Case05x10K19
import Case05x11K19
import Case06x06K19
import Case06x07K19
import Case06x08K19
import Case06x09K19
import Case07x07K19

open Polynomial Green28 Green28R03 Green28R06 Green28R16 Green28R27 Green28R31
namespace Green28R33

/-- The full size list at nineteen. Only the 4 by 9 and 4 by 10 branches
    need the extra complete-pair conditions beyond the R16 grid. -/
theorem no_grid {r c s : ℕ} (sizes : Sizes r c s) (G : Grid r c s)
    (M : Mass G) (cap : s≤19) : False := by
  unfold Sizes at sizes
  rcases (show r=4 ∨ r=5 ∨ r=6 ∨ r=7 by omega) with h|h|h|h <;> subst r
  · rcases (show c=7 ∨ c=8 ∨ c=9 ∨ c=10 ∨ c=11 ∨ c=12 ∨ c=13 by omega) with h|h|h|h|h|h|h <;> subst c
    · exact Case04x07K19.closed G cap
    · exact Case04x08K19.closed G cap
    · exact Case04x09K19.closed G cap M
    · exact Case04x10K19.closed G cap M
    · exact Case04x11K19.closed G cap
    · exact Case04x12K19.closed G cap
    · exact Case04x13K19.closed G cap
  · rcases (show c=6 ∨ c=7 ∨ c=8 ∨ c=9 ∨ c=10 ∨ c=11 by omega) with h|h|h|h|h|h <;> subst c
    · exact Case05x06K19.closed G cap
    · exact Case05x07K19.closed G cap
    · exact Case05x08K19.closed G cap
    · exact Case05x09K19.closed G cap
    · exact Case05x10K19.closed G cap
    · exact Case05x11K19.closed G cap
  · rcases (show c=6 ∨ c=7 ∨ c=8 ∨ c=9 by omega) with h|h|h|h <;> subst c
    · exact Case06x06K19.closed G cap
    · exact Case06x07K19.closed G cap
    · exact Case06x08K19.closed G cap
    · exact Case06x09K19.closed G cap
  · have : c=7 := by omega
    subst c
    exact Case07x07K19.closed G cap

theorem ordered {A B : Poly} (H : Normalized A B) (cap : (A*B).support.card≤19)
    (na : ¬Binary A) (nb : ¬Binary B) (ord : A.support.card≤B.support.card) : False := by
  by_cases small : (A*B).support.card≤18
  · exact na (Green28R28.binary_factors A B H.ma H.mb H.ha H.hb H.bits small).1
  have sizes := (extract_candidate H na nb ord (by omega) (by omega)).2.2.1
  rw [occupied_eq H.ha H.hb] at sizes
  exact no_grid sizes (gridOf A B H na nb) (grid_mass H na nb) cap

/-- No bound on the degree, no hypothesis on the valuation or on the gap pattern. -/
theorem fair_of_support_card_le_nineteen (F : Poly) (bits : Binary F)
    (size : F.support.card ≤ 19) : Fair F := by
  apply reduce_normalized 19 _ F bits size
  intro A B H cap na nb
  rcases le_total A.support.card B.support.card with h|h
  · exact ordered H cap na nb h
  have swap : Normalized B A := ⟨H.mb,H.ma,H.hb,H.ha,by rw [mul_comm]; exact H.bits,H.b0,H.a0⟩
  exact ordered swap (by rwa [mul_comm]) nb na h

theorem binary_factors (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (size : (A*B).support.card ≤ 19) : Binary A ∧ Binary B :=
  fair_of_support_card_le_nineteen (A*B) bits size A B ma mb ha hb rfl

/-- For the original, possibly shifted factors a monomial may have positive degree. -/
theorem nineteen_monomial {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (size : (A*B).support.card=19) : A=X^A.natDegree ∨ B=X^B.natDegree := by
  apply prime_of_fair ma mb ha hb bits (fair_of_support_card_le_nineteen _ bits size.le)
  rw [size]
  decide

theorem unique_sums {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (size : (A*B).support.card ≤ 19)
    {i j k l : ℕ} (ai : i∈A.support) (bj : j∈B.support)
    (ak : k∈A.support) (bl : l∈B.support) (eq : i+j=k+l) : i=k ∧ j=l := by
  obtain ⟨a,b⟩ := binary_factors A B ma mb ha hb bits size
  exact Green28R28.unique_of_bits ha hb bits a b ai bj ak bl eq

end Green28R33
