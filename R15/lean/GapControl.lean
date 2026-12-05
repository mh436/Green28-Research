import GapRows

open Green28R06
namespace Green28R15

/-- The supplied relaxed (7,23) word pair after dropping the diagonal 14. -/
def controlAssignment : Atom → Bool :=
  let a : List Tag := [.one,.zero,.zero,.frac,.zero,.frac,.frac,.one]
  let b : List Tag := [.one,.zero,.zero,.frac,.zero,.frac,.frac,.zero,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.zero,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.one]
  let left := fun i : Nat => (a[i]?).getD .zero
  let right := fun j : Nat => (b[j]?).getD .zero
  fun atom => match atom with
    | .ap i => decide (left i ≠ .zero)
    | .au i => decide (left i = .one)
    | .bp j => decide (right j ≠ .zero)
    | .bu j => decide (right j = .one)
    | .fraction i => decide (left i = .frac)
    | .pair i j => decide (left i ≠ .zero ∧ right j ≠ .zero)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem control_row (z : Nat) (hz : z<31) :
    (rowClauses 7 23 z).eval controlAssignment=true := by
  have sizes : z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 ∨ z=5 ∨ z=6 ∨ z=7 ∨ z=8 ∨ z=9 ∨ z=10 ∨ z=11 ∨ z=12 ∨ z=13 ∨ z=14 ∨ z=15 ∨ z=16 ∨ z=17 ∨ z=18 ∨ z=19 ∨ z=20 ∨ z=21 ∨ z=22 ∨ z=23 ∨ z=24 ∨ z=25 ∨ z=26 ∨ z=27 ∨ z=28 ∨ z=29 ∨ z=30 := by omega
  rcases sizes with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

theorem relaxed_model : (gapFormula 7 23 [15]).eval controlAssignment=true := by
  have head : (initialRows 7 23).eval controlAssignment=true := rfl
  have core : Std.Sat.CNF.eval controlAssignment ((List.range 31).bind (rowClauses 7 23))=true := by
    apply List.all_eq_true.mpr
    intro cl hc
    obtain ⟨z,hz,mem⟩ := List.mem_bind.mp hc
    exact List.all_eq_true.mp (control_row z (List.mem_range.mp hz)) cl mem
  have tail : (forbidden 7 23 [15]).eval controlAssignment=true := rfl
  change Std.Sat.CNF.eval controlAssignment
    (((initialRows 7 23 ++ (List.range 31).bind (rowClauses 7 23)) ++ []) ++ forbidden 7 23 [15])=true
  simp only [List.append_nil,Std.Sat.CNF.eval_append,head,core,tail,Bool.true_and]

/-- Keeping the actual diagonal 14 rejects this assignment. The deliberately
    wrong equality must fail to typecheck before the correct equality is proved. -/
theorem restored_hole_rejects : (gapFormula 7 23 [14,15]).eval controlAssignment=false := by
  let cl : Clause := [no (.ap 3),no (.bp 11)]
  fail_if_success have wrong : cl.eval controlAssignment=true := rfl
  have tail : (forbidden 7 23 [14,15]).eval controlAssignment=false := rfl
  simp only [gapFormula,Std.Sat.CNF.eval_append,tail,Bool.and_false]

end Green28R15
