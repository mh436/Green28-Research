import SupportSeventeen
import PrimeSupport

open Green28 Polynomial
namespace Green28R17

theorem seventeen_has_monomial_factor {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (size : (A*B).support.card=17) :
    (∃ a,A=X^a) ∨ (∃ b,B=X^b) :=
  prime_fair_product ma mb ha hb bits (fair_of_support_card_le_seventeen _ bits size.le)
    (by rw [size];exact factors_of_seventeen)

end Green28R17
