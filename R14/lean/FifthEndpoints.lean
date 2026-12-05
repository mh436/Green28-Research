import ZeroWindow
import WindowContacts

noncomputable section
open Polynomial Green28 Green28R13.Examples
namespace Green28R14
open Samples

/-- The first k admitted by the fifth-layer theorem. Both original
windows are fair and the constant coefficient of the high window is zero. -/
theorem at_eleven :
    let V := endpointBlock 17
    cut V (·≤11)=1 ∧ down V 6=(X:Poly)^11 ∧ (down V 6).coeff 0=0 ∧ Fair (V+X^23*V) :=
  zero_window_family 11 (by decide)

/-- At the first stated member of the simultaneous-contact family, both
inclusive windows end in one while both rectangles end in zero. -/
theorem double_at_eighteen :
    let A := ofSet (doubleA 18)
    let B := ofSet (doubleB 18)
    edgeValues A B 13 5 23 1 0 ∧ edgeValues A.reverse B.reverse 13 5 23 1 0 :=
  both_windows_changed (g:=18) (by decide)

end Green28R14
