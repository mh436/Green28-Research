import DiameterFold
import CornerEquality

open Green28 Green28R03 Green28R06 Green28R16 Polynomial
namespace Green28R17

private theorem ordered_fold {A B : Poly} (H : Normalized A B) (bad : ¬Binary A)
    (rc : A.support.card≤B.support.card) :
    B.support.card+2*A.support.card≤(A*B).support.card+2 := by
  have ends : A.natDegree≠B.natDegree := by
    intro eq
    have hit:=unit_pair_unique A B H.ha H.hb H.bits A.natDegree 0 0 B.natDegree
      H.ma.coeff_natDegree H.b0 (H.a0 ▸ one_ne_zero) (H.mb.coeff_natDegree ▸ one_ne_zero) (by omega)
    apply bad
    intro i
    by_cases iz : i=0
    · exact Or.inr (iz ▸ H.a0)
    · exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))
  rcases lt_or_gt_of_ne ends with e|e
  · have H' : Normalized B A := ⟨H.mb,H.ma,H.hb,H.ha,by rw [mul_comm];exact H.bits,H.b0,H.a0⟩
    simpa only [mul_comm B A] using normalized_diameter H' e
  · have :=normalized_diameter H e;omega

/-- Transfer on the smaller cardinality, whichever factor has the shorter diameter. -/
theorem fair_from_folded_sizes (K : Nat)
    (close : ∀ {r c s}, Grid r c s → r≤c → s≤K → c+2*r≤s+2 → False)
    (F : Poly) (bits : Binary F) (cap : F.support.card≤K) : Fair F := by
  apply reduce_normalized K _ F bits cap
  intro A B H size badA badB
  rcases le_total A.support.card B.support.card with h|h
  · exact close (gridOf A B H badA badB) h size (ordered_fold H badA h)
  · have H' : Normalized B A := ⟨H.mb,H.ma,H.hb,H.ha,by rw [mul_comm];exact H.bits,H.b0,H.a0⟩
    exact close (gridOf B A H' badB badA) h (by rwa [mul_comm B A]) (ordered_fold H' badB h)
end Green28R17
