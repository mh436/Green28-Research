import Std.Tactic.BVDecide.LRAT.Checker

open Std.Sat Std.Tactic.BVDecide.LRAT

set_option maxRecDepth 100000

set_option maxHeartbeats 0

namespace Green28R06.Raw01x01

private def clauses_0 : List (List Int) :=
  [
    [-2,1],
    [-4,3],
    [2],
    [4],
    [-6,5],
    [-8,7],
    [6],
    [8],
    [-9,1],
    [-9,-2],
    [9,-1,2],
    [-10,3],
    [-10,-4],
    [10,-3,4],
    [9,10],
    [-11,1],
    [-11,5],
    [11,-1,-5],
    [-11,2],
    [-11,6],
    [-12,1],
    [-12,7],
    [12,-1,-7],
    [-13,3]
  ]

private def clauses_1 : List (List Int) :=
  [
    [-13,5],
    [13,-3,-5],
    [-12,2,13],
    [-12,8,13],
    [-2,-8,-13],
    [-13,4,12],
    [-13,6,12],
    [-4,-6,-12],
    [-14,3],
    [-14,7],
    [14,-3,-7],
    [-14,4],
    [-14,8]
  ]

def clauses : List (List Int) :=
  [clauses_0,clauses_1].join

private def steps_0 : List (IntAction) :=
  [
    .addRup 38 #[1] #[3,1],
    .addRup 39 #[3] #[4,2],
    .addRup 40 #[5] #[7,5],
    .addRup 41 #[7] #[8,6],
    .del #[9],
    .addRup 42 #[-9] #[3,10],
    .del #[10,11,12],
    .addRup 43 #[-10] #[4,13],
    .del #[13,14],
    .addEmpty 44 #[42,43,15]
  ]

def steps : List (IntAction) :=
  [steps_0].join

def formula : CNF Nat := clauses.map (List.map fun i => (i.natAbs-1, decide (0<i)))

theorem unsat : formula.Unsat := check_sound steps.toArray formula (by rfl)

#print axioms unsat

end Green28R06.Raw01x01
