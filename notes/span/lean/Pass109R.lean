import Zone00P0R
import Zone00P1R
import Zone00P2R
import Zone00P3R
import Zone01P0R
import Zone01P1R
import Zone01P2R
import Zone01P3R
import Zone02P0R
import Zone03P0R
import Zone03P1R
import Zone10P0R
import Zone11P0R
import Zone12P0R
import Zone13P0R
import Zone20P0R
import Zone21P0R
import Zone22P0R
import Zone23P0R
import Zone30P0R
import Zone31P0R
import Zone32P0R
import Zone33P0R
import Zone40P0R
import Zone41P0R
import Zone42P0R
import Zone43P0R
import Zone50P0R
import Zone51P0R
import Zone52P0R
import Zone53P0R
import Zone60P0R
import Zone60P1R
import Zone60P2R
import Zone61P0R
import Zone61P1R
import Zone61P2R
import Zone62P0R
import Zone62P1R
import Zone62P2R
import Zone63P0R
import Zone63P1R
import Zone63P2R
import Zone70P0R
import Zone71P0R
import Zone72P0R
import Zone73P0R

namespace G103.Algebra.Zones109
set_option maxRecDepth 12000
set_option maxHeartbeats 22000000

theorem case00 : Covered (gapZone 552254685 8 s0 0) := by
  intro x
  by_cases cut : x ≤ -1
  · exact ⟨(fun x => decide (x ≤ -1)), decide_eq_true cut, case00part0⟩
  by_cases cut : -1 < x ∧ x ≤ 0
  · exact ⟨(fun x => decide (-1 < x ∧ x ≤ 0)), decide_eq_true cut, case00part1⟩
  by_cases cut : 0 < x ∧ x ≤ 1
  · exact ⟨(fun x => decide (0 < x ∧ x ≤ 1)), decide_eq_true cut, case00part2⟩
  exact ⟨(fun x => decide (1 < x)), decide_eq_true (show 1 < x by omega), case00part3⟩

theorem case01 : Covered (gapZone 552254685 9 s0 1) := by
  intro x
  by_cases cut : x ≤ -1
  · exact ⟨(fun x => decide (x ≤ -1)), decide_eq_true cut, case01part0⟩
  by_cases cut : -1 < x ∧ x ≤ 0
  · exact ⟨(fun x => decide (-1 < x ∧ x ≤ 0)), decide_eq_true cut, case01part1⟩
  by_cases cut : 0 < x ∧ x ≤ 1
  · exact ⟨(fun x => decide (0 < x ∧ x ≤ 1)), decide_eq_true cut, case01part2⟩
  exact ⟨(fun x => decide (1 < x)), decide_eq_true (show 1 < x by omega), case01part3⟩

theorem case02 : Covered (litZone 122607967 6 1 s0 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case02part0⟩

theorem case03 : Covered (litZone 122607967 8 5 s0 1) := by
  intro x
  by_cases cut : x ≤ -1
  · exact ⟨(fun x => decide (x ≤ -1)), decide_eq_true cut, case03part0⟩
  exact ⟨(fun x => decide (-1 < x)), decide_eq_true (show -1 < x by omega), case03part1⟩

theorem score0 {a : ℝ} (ha : Root a) : Pass a false s0 :=
  passZone ha case00 case01 case02 case03

theorem case10 : Covered (gapZone 0 4 s1 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case10part0⟩

theorem case11 : Covered (gapZone 0 4 s1 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case11part0⟩

theorem case12 : Covered (litZone 316909539 4 0 s1 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case12part0⟩

theorem case13 : Covered (litZone 316909539 4 1 s1 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case13part0⟩

theorem score1 {a : ℝ} (ha : Root a) : Pass a false s1 :=
  passZone ha case10 case11 case12 case13

theorem case20 : Covered (gapZone 0 4 s2 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case20part0⟩

theorem case21 : Covered (gapZone 0 4 s2 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case21part0⟩

theorem case22 : Covered (litZone 116420054 3 0 s2 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case22part0⟩

theorem case23 : Covered (litZone 255275271 4 2 s2 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case23part0⟩

theorem score2 {a : ℝ} (ha : Root a) : Pass a false s2 :=
  passZone ha case20 case21 case22 case23

theorem case30 : Covered (gapZone 0 4 s3 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case30part0⟩

theorem case31 : Covered (gapZone 0 4 s3 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case31part0⟩

theorem case32 : Covered (litZone 365132582 3 0 s3 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case32part0⟩

theorem case33 : Covered (litZone 365132582 3 0 s3 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case33part0⟩

theorem score3 {a : ℝ} (ha : Root a) : Pass a false s3 :=
  passZone ha case30 case31 case32 case33

theorem case40 : Covered (gapZone 2747480 4 s4 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case40part0⟩

theorem case41 : Covered (gapZone 0 4 s4 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case41part0⟩

theorem case42 : Covered (litZone 18974691 4 0 s4 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case42part0⟩

theorem case43 : Covered (litZone 10990821 4 0 s4 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case43part0⟩

theorem score4 {a : ℝ} (ha : Root a) : Pass a false s4 :=
  passZone ha case40 case41 case42 case43

theorem case50 : Covered (gapZone 130418954 3 s5 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case50part0⟩

theorem case51 : Covered (gapZone 130418954 3 s5 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case51part0⟩

theorem case52 : Covered (litZone 741617886 5 0 s5 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case52part0⟩

theorem case53 : Covered (litZone 741617886 5 0 s5 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case53part0⟩

theorem score5 {a : ℝ} (ha : Root a) : Pass a false s5 :=
  passZone ha case50 case51 case52 case53

theorem case60 : Covered (gapZone 4804715667 7 s6 0) := by
  intro x
  by_cases cut : x ≤ 0
  · exact ⟨(fun x => decide (x ≤ 0)), decide_eq_true cut, case60part0⟩
  by_cases cut : 0 < x ∧ x ≤ 1
  · exact ⟨(fun x => decide (0 < x ∧ x ≤ 1)), decide_eq_true cut, case60part1⟩
  exact ⟨(fun x => decide (1 < x)), decide_eq_true (show 1 < x by omega), case60part2⟩

theorem case61 : Covered (gapZone 5631511241 8 s6 1) := by
  intro x
  by_cases cut : x ≤ 0
  · exact ⟨(fun x => decide (x ≤ 0)), decide_eq_true cut, case61part0⟩
  by_cases cut : 0 < x ∧ x ≤ 1
  · exact ⟨(fun x => decide (0 < x ∧ x ≤ 1)), decide_eq_true cut, case61part1⟩
  exact ⟨(fun x => decide (1 < x)), decide_eq_true (show 1 < x by omega), case61part2⟩

theorem case62 : Covered (litZone 40518530903 21 0 s6 0) := by
  intro x
  by_cases cut : x ≤ -1
  · exact ⟨(fun x => decide (x ≤ -1)), decide_eq_true cut, case62part0⟩
  by_cases cut : -1 < x ∧ x ≤ 1
  · exact ⟨(fun x => decide (-1 < x ∧ x ≤ 1)), decide_eq_true cut, case62part1⟩
  exact ⟨(fun x => decide (1 < x)), decide_eq_true (show 1 < x by omega), case62part2⟩

theorem case63 : Covered (litZone 54219998137 26 0 s6 1) := by
  intro x
  by_cases cut : x ≤ -1
  · exact ⟨(fun x => decide (x ≤ -1)), decide_eq_true cut, case63part0⟩
  by_cases cut : -1 < x ∧ x ≤ 1
  · exact ⟨(fun x => decide (-1 < x ∧ x ≤ 1)), decide_eq_true cut, case63part1⟩
  exact ⟨(fun x => decide (1 < x)), decide_eq_true (show 1 < x by omega), case63part2⟩

theorem score6 {a : ℝ} (ha : Root a) : Pass a false s6 :=
  passZone ha case60 case61 case62 case63

theorem case70 : Covered (gapZone 306863818 4 s7 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case70part0⟩

theorem case71 : Covered (gapZone 352156488 5 s7 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case71part0⟩

theorem case72 : Covered (litZone 792562124 5 0 s7 0) := by
  intro x
  exact ⟨fun _ => true, rfl, case72part0⟩

theorem case73 : Covered (litZone 1325383516 5 2 s7 1) := by
  intro x
  exact ⟨fun _ => true, rfl, case73part0⟩

theorem score7 {a : ℝ} (ha : Root a) : Pass a false s7 :=
  passZone ha case70 case71 case72 case73

end G103.Algebra.Zones109
