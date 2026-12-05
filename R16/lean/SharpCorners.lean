import CornerPacking

namespace Green28R16

/-- Sharpness for the hypothesis about uniquely represented off-diagonal corners alone. -/
theorem sharp_corner_sets :
    let D := ({0,1,3} : Finset Nat) ×ˢ ({0,1,5} : Finset Nat)
    (D.image (fun z=>z.1+z.2)).card=8 ∧
    D.filter (fun z=>z.1+z.2=3)={(3,0)} ∧ D.filter (fun z=>z.1+z.2=5)={(0,5)} := by
  decide
end Green28R16
