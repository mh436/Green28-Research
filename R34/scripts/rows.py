"""Transcribe the numbered integer catalogue. No proof search or external theorem import."""
import sys
from screen import root,rows
def liter(t):
    return chr(10216)+','.join(map(str,t))+chr(10217)
def generate():
    body=',\n   '.join(f'({i},{liter(t)})' for i,t in enumerate(rows,1) if i not in [4,5,33])
    return ("""import Pilot34
import Cubic34

namespace Green28R34

/-- One-based indices of the fixed public remaining list, apart from
    the two controls and the separate pilot. The coordinates retain
    the signs of the original weights, not the signs of Q. -/
def rest : List (ℕ × Row) :=
  ["""+body+"""]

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
""").encode()
def verify():
    assert (root/'lean/Registry34.lean').read_bytes()==generate()
    pilot=(root/'lean/Pilot34.lean').read_text(encoding='utf8')
    for i in (4,5,33):
        assert f'def row{i:02d} : Row := '+liter(rows[i-1]) in pilot.splitlines()
if __name__=='__main__':
    if '--write' in sys.argv:(root/'lean/Registry34.lean').write_bytes(generate())
    verify()
    print('36 integer rows linked to Lean, including the two controls and pilot')
