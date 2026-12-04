import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x11

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [2],
   [4],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [-14,13],
   [-16,15],
   [-18,17],
   [-20,19],
   [-22,21],
   [-24,23],
   [-26,25],
   [-28,27],
   [6],
   [28],
   [-29,1],
   [-29,-2],
   [29,-1,2],
   [-30,3],
   [-30,-4],
   [30,-3,4]]

private def chunk1 : List (List Int) :=
  [[29,30],
   [-31,1],
   [-31,5],
   [31,-1,-5],
   [-31,2],
   [-31,6],
   [-32,1],
   [-32,7],
   [32,-1,-7],
   [-33,3],
   [-33,5],
   [33,-3,-5],
   [-32,2,33],
   [-32,8,33],
   [-2,-8,-33],
   [-33,4,32],
   [-33,6,32],
   [-4,-6,-32],
   [-34,1],
   [-34,9],
   [34,-1,-9],
   [-35,3],
   [-35,7],
   [35,-3,-7]]

private def chunk2 : List (List Int) :=
  [[-34,2,35],
   [-34,10,35],
   [-2,-10,-35],
   [-35,4,34],
   [-35,8,34],
   [-4,-8,-34],
   [-36,1],
   [-36,11],
   [36,-1,-11],
   [-37,3],
   [-37,9],
   [37,-3,-9],
   [-36,2,37],
   [-36,12,37],
   [-2,-12,-37],
   [-37,4,36],
   [-37,10,36],
   [-4,-10,-36],
   [-38,1],
   [-38,13],
   [38,-1,-13],
   [-39,3],
   [-39,11],
   [39,-3,-11]]

private def chunk3 : List (List Int) :=
  [[-38,2,39],
   [-38,14,39],
   [-2,-14,-39],
   [-39,4,38],
   [-39,12,38],
   [-4,-12,-38],
   [-40,1],
   [-40,15],
   [40,-1,-15],
   [-41,3],
   [-41,13],
   [41,-3,-13],
   [-40,2,41],
   [-40,16,41],
   [-2,-16,-41],
   [-41,4,40],
   [-41,14,40],
   [-4,-14,-40],
   [-42,1],
   [-42,17],
   [42,-1,-17],
   [-43,3],
   [-43,15],
   [43,-3,-15]]

private def chunk4 : List (List Int) :=
  [[-42,2,43],
   [-42,18,43],
   [-2,-18,-43],
   [-43,4,42],
   [-43,16,42],
   [-4,-16,-42],
   [-44,1],
   [-44,19],
   [44,-1,-19],
   [-45,3],
   [-45,17],
   [45,-3,-17],
   [-44,2,45],
   [-44,20,45],
   [-2,-20,-45],
   [-45,4,44],
   [-45,18,44],
   [-4,-18,-44],
   [-46,1],
   [-46,21],
   [46,-1,-21],
   [-47,3],
   [-47,19],
   [47,-3,-19]]

private def chunk5 : List (List Int) :=
  [[-46,2,47],
   [-46,22,47],
   [-2,-22,-47],
   [-47,4,46],
   [-47,20,46],
   [-4,-20,-46],
   [-48,1],
   [-48,23],
   [48,-1,-23],
   [-49,3],
   [-49,21],
   [49,-3,-21],
   [-48,2,49],
   [-48,24,49],
   [-2,-24,-49],
   [-49,4,48],
   [-49,22,48],
   [-4,-22,-48],
   [-50,1],
   [-50,25],
   [50,-1,-25],
   [-51,3],
   [-51,23],
   [51,-3,-23]]

private def chunk6 : List (List Int) :=
  [[-50,2,51],
   [-50,26,51],
   [-2,-26,-51],
   [-51,4,50],
   [-51,24,50],
   [-4,-24,-50],
   [-52,1],
   [-52,27],
   [52,-1,-27],
   [-53,3],
   [-53,25],
   [53,-3,-25],
   [-52,2,53],
   [-52,28,53],
   [-2,-28,-53],
   [-53,4,52],
   [-53,26,52],
   [-4,-26,-52],
   [-54,3],
   [-54,27],
   [54,-3,-27],
   [-54,4],
   [-54,28]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-2] := hm 0 19 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-4] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,30] := hm 1 0 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h5 hm _s0 v0

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h16 hm _s0 v0

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h20 hm v0 _s0

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h23 hm v0 _s0

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 28 := fun arg => h172 hm arg
  have _s1 : ¬p 29 := fun arg => h173 hm arg
  exact h25 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h174 hm)

theorem decoded : (numeric data).relabel (decode 1 11) = specification 1 11 [] := by rfl

theorem covered : (specification 1 11 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 11) unsat

#print axioms covered

end Green28R06.Pair01x11

