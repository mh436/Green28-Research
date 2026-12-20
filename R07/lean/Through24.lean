import Through23
import Total24
import ThirdTransfer

open Polynomial Green28 Green28R02 Green28R06
namespace Green28R07

theorem fair_through_twenty_four : FairThrough 24 := by
  apply finite_of_pairs
  intro m n pos le cap
  by_cases old : m+n≤23
  · exact sizes_through_23 m n pos le old
  exact total_24 m n pos le (by omega)

theorem fair_gap_45_66 (V W : Poly) (dv : V.natDegree=45) (dw : W.natDegree=45)
    (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1)
    (one : Fair V ∨ Fair W) : Fair (V+X^66*W) :=
  Green28R05.third_transfer V W 45 66 24 Green28R06.fair_through_twenty_one
    fair_through_twenty_four (by decide) (by decide) (by decide) (by decide) dv dw bv bw v0 w0 one

theorem gap_45_66_degree (V W : Poly) (dv : V.natDegree=45) (dw : W.natDegree=45)
    (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) :
    (V+X^66*W).natDegree=111 :=
  (Green28R03.separated_data V W 45 45 66 (by decide) dv dw bv bw v0 w0).2.2.1

end Green28R07
