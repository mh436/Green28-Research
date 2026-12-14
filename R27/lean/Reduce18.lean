import SmallRows27
import FoldCompat27

open Polynomial Green28 Green28R03 Green28R06 Green28R16 Green28R17
namespace Green28R27

/-- Exactly the remaining sizes after the new analytic cuts and the six four-row replays. -/
def TailSize (r c : Nat) : Prop := (r=5 ∧ 6≤c ∧ c≤10) ∨ (r=6 ∧ 6≤c ∧ c≤8)

theorem ordered_tail {A B : Poly} (H : Normalized A B)
    (size : (A*B).support.card≤18) (na : ¬Binary A) (nb : ¬Binary B)
    (order : A.support.card≤B.support.card) : TailSize A.support.card B.support.card := by
  have a:=multi_fraction H.ma H.mb H.ha H.hb H.bits size na
  have b:=multi_fraction H.mb H.ma H.hb H.ha (by rw [mul_comm];exact H.bits) (by rwa [mul_comm]) nb
  have lower:=eleven_inputs H a b
  have r:=normalized_five_rows H size na nb
  have none : A.natDegree≠B.natDegree:=by
    intro e
    have zero:=unit_pair_unique A B H.ha H.hb H.bits A.natDegree 0 0 B.natDegree
      H.ma.coeff_natDegree H.b0 (H.a0 ▸ one_ne_zero) (H.mb.coeff_natDegree ▸ one_ne_zero) (by omega)
    apply na
    intro i
    by_cases iz : i=0
    · exact Or.inr (iz ▸ H.a0)
    exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))
  unfold TailSize
  rcases lt_or_gt_of_ne none with h|h
  · have rev : Normalized B A:=⟨H.mb,H.ma,H.hb,H.ha,by rw [mul_comm];exact H.bits,H.b0,H.a0⟩
    have :=Fold.normalized_diameter rev h
    rw [mul_comm B A] at this
    omega
  have :=Fold.normalized_diameter H h
  omega

/-- A sufficient, explicitly finite list of grid contradictions. No assertions about the
    yet-to-be-imported propositional traces enter the environment as assumptions. -/
def TailClosed : Prop := ∀ {r c s}, TailSize r c → Grid r c s → s≤18 → False

theorem fair_of_eight_sectors (tail : TailClosed) (F : Poly) (bits : Binary F)
    (size : F.support.card≤18) : Fair F := by
  apply reduce_normalized 18 _ F bits size
  intro A B H cap badA badB
  rcases le_total A.support.card B.support.card with le|le
  · exact tail (ordered_tail H cap badA badB le) (gridOf A B H badA badB) cap
  have rev : Normalized B A:=⟨H.mb,H.ma,H.hb,H.ha,by rw [mul_comm];exact H.bits,H.b0,H.a0⟩
  have cap' : (B*A).support.card≤18:=by rwa [mul_comm]
  exact tail (ordered_tail rev cap' badB badA le) (gridOf B A rev badB badA) cap'

end Green28R27
