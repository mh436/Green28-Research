import Walk34

namespace Green28R34

def row33 : Row := ⟨-1,3,-1,0,1,0,1,-1,1⟩
def row04 : Row := ⟨-1,0,1,-1,0,2,0,0,1⟩
def row05 : Row := ⟨-1,0,1,-1,0,2,1,-1,1⟩

set_option maxHeartbeats 1200000 in
set_option maxRecDepth 4096 in
theorem deep_check : screen row33 4 = true := by rfl

theorem two_controls : screen row04 4 = false ∧ screen row05 4 = false := by
  constructor <;> rfl

end Green28R34
