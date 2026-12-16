import Pilot34
import Cubic34

namespace Green28R34

/-- One-based indices of the fixed public remaining list, apart from
    the two controls and the separate pilot. The coordinates retain
    the signs of the original weights, not the signs of Q. -/
def rest : List (ℕ × Row) :=
  [(1,⟨-3,5,-2,-1,2,0,1,-2,1⟩),
   (2,⟨-2,1,2,-1,1,1,0,0,1⟩),
   (3,⟨-2,4,-2,-1,2,0,1,-2,1⟩),
   (6,⟨-1,0,1,-1,2,0,0,0,1⟩),
   (7,⟨-1,0,1,0,0,1,0,1,-1⟩),
   (8,⟨-1,1,0,-1,2,0,0,0,1⟩),
   (9,⟨-1,1,0,-1,2,0,1,-2,1⟩),
   (10,⟨-1,1,0,0,0,1,1,0,-2⟩),
   (11,⟨-1,1,1,-1,2,0,0,0,1⟩),
   (12,⟨-1,1,1,-1,2,0,1,-1,1⟩),
   (13,⟨-1,1,1,0,0,1,0,1,-1⟩),
   (14,⟨-1,1,1,0,0,1,1,-1,-1⟩),
   (15,⟨-1,1,2,0,0,1,1,-1,-1⟩),
   (16,⟨-1,2,-1,-1,2,0,0,0,1⟩),
   (17,⟨-1,2,-1,-1,2,0,1,-1,1⟩),
   (18,⟨-1,2,-1,-1,2,0,2,-3,1⟩),
   (19,⟨-1,2,-1,0,0,1,0,1,-1⟩),
   (20,⟨-1,2,-1,0,0,1,1,-1,-1⟩),
   (21,⟨-1,2,-1,0,1,0,1,-2,1⟩),
   (22,⟨-1,2,-1,0,1,-1,1,-2,1⟩),
   (23,⟨-1,2,0,-1,3,0,0,0,1⟩),
   (24,⟨-1,2,0,0,0,1,0,1,0⟩),
   (25,⟨-1,2,0,0,0,1,0,1,-1⟩),
   (26,⟨-1,2,0,0,0,1,1,-1,-1⟩),
   (27,⟨-1,2,0,0,0,1,1,0,-2⟩),
   (28,⟨-1,2,0,0,0,1,1,0,-1⟩),
   (29,⟨-1,3,-2,-1,3,-1,1,-2,1⟩),
   (30,⟨-1,3,-2,-1,4,-2,1,-2,1⟩),
   (31,⟨-1,3,-2,0,1,0,1,-2,1⟩),
   (32,⟨-1,3,-2,0,2,-1,1,-2,1⟩),
   (34,⟨-1,3,-1,0,1,-1,1,-1,1⟩),
   (35,⟨-1,4,-3,0,2,-1,1,-2,1⟩),
   (36,⟨-1,5,-4,0,2,-1,1,-2,1⟩)]

def Listed (i : ℕ) (t : Row) : Prop :=
  (i = 4 ∧ t = row04) ∨ (i = 5 ∧ t = row05) ∨ (i = 33 ∧ t = row33) ∨ (i,t) ∈ rest

set_option maxHeartbeats 3000000 in
set_option maxRecDepth 4096 in
theorem remainingChecks :
    rest.all (fun z => rootCheck z.2 && screen z.2 4) = true := by rfl

theorem checked {i : ℕ} {t : Row} (h : Listed i t) (ne4 : i ≠ 4) (ne5 : i ≠ 5) :
    rootCheck t = true ∧ screen t 4 = true := by
  rcases h with ⟨e,_⟩|⟨e,_⟩|⟨_,rfl⟩|h
  · exact (ne4 e).elim
  · exact (ne5 e).elim
  · exact ⟨by rfl, deep_check⟩
  · have m := List.all_eq_true.mp remainingChecks _ h
    simpa only [Bool.and_eq_true] using m

end Green28R34
