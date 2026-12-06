import Occurrences

noncomputable section
open Polynomial Green28 Green28R03 Green28R06 Green28R17
namespace Green28R20

/-- Flipping just the one-fraction factor cannot give a second binary product. -/
theorem no_binary_flip {A B : Poly} {t : ℕ} (P : Single A B t) (flip : Binary (A.reverse*B)) : False := by
  have R:=P.reflected
  have Q : Single A.reverse B (A.natDegree-t) :=
    ⟨⟨R.ma,P.mb,R.ha,P.hb,flip,R.a0,P.b0⟩,R.sole⟩
  have left:=P.first_weight.2.2 _ Q.first_weight.1
  have right:=Q.first_weight.2.2 _ P.first_weight.1
  have bounds:=P.ends
  have clash:=unit_pair_unique A B P.ha P.hb P.bits A.natDegree 0 t t P.ma.coeff_natDegree P.b0
    P.fraction.1 (mem_fracs.mp P.first_weight.1).1 (by omega)
  omega

end Green28R20
