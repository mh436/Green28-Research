import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x14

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
   [-30,29],
   [-32,31],
   [-34,33],
   [6],
   [34],
   [-35,1],
   [-35,-2],
   [35,-1,2]]

private def chunk1 : List (List Int) :=
  [[-36,3],
   [-36,-4],
   [36,-3,4],
   [35,36],
   [-37,1],
   [-37,5],
   [37,-1,-5],
   [-37,2],
   [-37,6],
   [-38,1],
   [-38,7],
   [38,-1,-7],
   [-39,3],
   [-39,5],
   [39,-3,-5],
   [-38,2,39],
   [-38,8,39],
   [-2,-8,-39],
   [-39,4,38],
   [-39,6,38],
   [-4,-6,-38],
   [-40,1],
   [-40,9],
   [40,-1,-9]]

private def chunk2 : List (List Int) :=
  [[-41,3],
   [-41,7],
   [41,-3,-7],
   [-40,2,41],
   [-40,10,41],
   [-2,-10,-41],
   [-41,4,40],
   [-41,8,40],
   [-4,-8,-40],
   [-42,1],
   [-42,11],
   [42,-1,-11],
   [-43,3],
   [-43,9],
   [43,-3,-9],
   [-42,2,43],
   [-42,12,43],
   [-2,-12,-43],
   [-43,4,42],
   [-43,10,42],
   [-4,-10,-42],
   [-44,1],
   [-44,13],
   [44,-1,-13]]

private def chunk3 : List (List Int) :=
  [[-45,3],
   [-45,11],
   [45,-3,-11],
   [-44,2,45],
   [-44,14,45],
   [-2,-14,-45],
   [-45,4,44],
   [-45,12,44],
   [-4,-12,-44],
   [-46,1],
   [-46,15],
   [46,-1,-15],
   [-47,3],
   [-47,13],
   [47,-3,-13],
   [-46,2,47],
   [-46,16,47],
   [-2,-16,-47],
   [-47,4,46],
   [-47,14,46],
   [-4,-14,-46],
   [-48,1],
   [-48,17],
   [48,-1,-17]]

private def chunk4 : List (List Int) :=
  [[-49,3],
   [-49,15],
   [49,-3,-15],
   [-48,2,49],
   [-48,18,49],
   [-2,-18,-49],
   [-49,4,48],
   [-49,16,48],
   [-4,-16,-48],
   [-50,1],
   [-50,19],
   [50,-1,-19],
   [-51,3],
   [-51,17],
   [51,-3,-17],
   [-50,2,51],
   [-50,20,51],
   [-2,-20,-51],
   [-51,4,50],
   [-51,18,50],
   [-4,-18,-50],
   [-52,1],
   [-52,21],
   [52,-1,-21]]

private def chunk5 : List (List Int) :=
  [[-53,3],
   [-53,19],
   [53,-3,-19],
   [-52,2,53],
   [-52,22,53],
   [-2,-22,-53],
   [-53,4,52],
   [-53,20,52],
   [-4,-20,-52],
   [-54,1],
   [-54,23],
   [54,-1,-23],
   [-55,3],
   [-55,21],
   [55,-3,-21],
   [-54,2,55],
   [-54,24,55],
   [-2,-24,-55],
   [-55,4,54],
   [-55,22,54],
   [-4,-22,-54],
   [-56,1],
   [-56,25],
   [56,-1,-25]]

private def chunk6 : List (List Int) :=
  [[-57,3],
   [-57,23],
   [57,-3,-23],
   [-56,2,57],
   [-56,26,57],
   [-2,-26,-57],
   [-57,4,56],
   [-57,24,56],
   [-4,-24,-56],
   [-58,1],
   [-58,27],
   [58,-1,-27],
   [-59,3],
   [-59,25],
   [59,-3,-25],
   [-58,2,59],
   [-58,28,59],
   [-2,-28,-59],
   [-59,4,58],
   [-59,26,58],
   [-4,-26,-58],
   [-60,1],
   [-60,29],
   [60,-1,-29]]

private def chunk7 : List (List Int) :=
  [[-61,3],
   [-61,27],
   [61,-3,-27],
   [-60,2,61],
   [-60,30,61],
   [-2,-30,-61],
   [-61,4,60],
   [-61,28,60],
   [-4,-28,-60],
   [-62,1],
   [-62,31],
   [62,-1,-31],
   [-63,3],
   [-63,29],
   [63,-3,-29],
   [-62,2,63],
   [-62,32,63],
   [-2,-32,-63],
   [-63,4,62],
   [-63,30,62],
   [-4,-30,-62],
   [-64,1],
   [-64,33],
   [64,-1,-33]]

private def chunk8 : List (List Int) :=
  [[-65,3],
   [-65,31],
   [65,-3,-31],
   [-64,2,65],
   [-64,34,65],
   [-2,-34,-65],
   [-65,4,64],
   [-65,32,64],
   [-4,-32,-64],
   [-66,3],
   [-66,33],
   [66,-3,-33],
   [-66,4],
   [-66,34]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-2] := hm 0 22 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-4] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,36] := hm 1 3 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h5 hm _s0 v0

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h19 hm _s0 v0

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h23 hm v0 _s0

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h26 hm v0 _s0

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 34 := fun arg => h211 hm arg
  have _s1 : ¬p 35 := fun arg => h212 hm arg
  exact h28 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h213 hm)

theorem decoded : (numeric data).relabel (decode 1 14) = specification 1 14 [] := by rfl

theorem covered : (specification 1 14 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 14) unsat

#print axioms covered

end Green28R06.Pair01x14

