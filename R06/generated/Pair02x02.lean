import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x02

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [2],
   [6],
   [-8,7],
   [-10,9],
   [-12,11],
   [8],
   [12],
   [-13,1],
   [-13,-2],
   [13,-1,2],
   [-14,3],
   [-14,-4],
   [14,-3,4],
   [-15,5],
   [-15,-6],
   [15,-5,6],
   [13,14,15],
   [-16,1],
   [-16,7],
   [16,-1,-7],
   [-16,2]]

private def chunk1 : List (List Int) :=
  [[-16,8],
   [-17,1],
   [-17,9],
   [17,-1,-9],
   [-18,3],
   [-18,7],
   [18,-3,-7],
   [-17,2,18],
   [-17,10,18],
   [-2,-10,-18],
   [-18,4,17],
   [-18,8,17],
   [-4,-8,-17],
   [-19,1],
   [-19,11],
   [19,-1,-11],
   [-20,3],
   [-20,9],
   [20,-3,-9],
   [-21,5],
   [-21,7],
   [21,-5,-7],
   [-19,2,20,21],
   [-19,12,20,21]]

private def chunk2 : List (List Int) :=
  [[-2,-12,-20],
   [-2,-12,-21],
   [-20,4,19,21],
   [-20,10,19,21],
   [-4,-10,-19],
   [-4,-10,-21],
   [-21,6,19,20],
   [-21,8,19,20],
   [-6,-8,-19],
   [-6,-8,-20],
   [-22,3],
   [-22,11],
   [22,-3,-11],
   [-23,5],
   [-23,9],
   [23,-5,-9],
   [-22,4,23],
   [-22,12,23],
   [-4,-12,-23],
   [-23,6,22],
   [-23,10,22],
   [-6,-10,-22],
   [-24,5],
   [-24,11]]

private def chunk3 : List (List Int) :=
  [[24,-5,-11],
   [-24,6],
   [-24,12]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 9 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13,-2] := hm 0 11 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,3] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-4] := hm 0 14 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15,-6] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13,14,15] := hm 0 19 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16,-1,-7] := hm 0 22 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17,9] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17,-1,-9] := hm 1 3 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18,-3,-7] := hm 1 6 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-18] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,4,17] := hm 1 10 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19,-1,-11] := hm 1 15 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20,-3,-9] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21,-5,-7] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-20] := hm 2 0 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h6 hm _s0 v0

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h8 hm _s0 v0

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h12 hm v0 _s0

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h18 hm v0 _s0

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h80 hm arg
  have _s1 : ¬p 14 := fun arg => h81 hm arg
  exact h20 hm _s0 v0 _s1

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h82 hm arg)
  exact h14 hm _s0 v0

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h82 hm arg)
  exact h15 hm _s0 v0

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h76 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h78 hm arg)
  exact h23 hm v0 _s0 _s1

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h76 hm arg)
  exact h28 hm v0 _s0 v1

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h83 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h78 hm arg)
  exact h31 hm v0 _s0 _s1

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h87 hm arg)
  exact h34 hm _s0 v0 _s1

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h87 hm arg)
  have _s1 : ¬p 3 := fun arg => h84 hm arg
  exact h35 hm _s0 _s1 v0

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h89 hm arg)
  exact h27 hm _s0 v0

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h76 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h79 hm arg)
  exact h40 hm v0 _s0 _s1

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h83 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h90 hm arg)
  exact h43 hm v0 _s0 _s1

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h77 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h78 hm arg)
  exact h46 hm v0 _s0 _s1

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s2 : p 19 := Classical.byContradiction (fun arg => h92 hm arg)
  exact h49 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h94 hm)

theorem decoded : (numeric data).relabel (decode 2 2) = specification 2 2 [] := by rfl

theorem covered : (specification 2 2 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 2) unsat

#print axioms covered

end Green28R06.Pair02x02

