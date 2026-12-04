import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x15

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
   [-36,35],
   [6],
   [36],
   [-37,1],
   [-37,-2]]

private def chunk1 : List (List Int) :=
  [[37,-1,2],
   [-38,3],
   [-38,-4],
   [38,-3,4],
   [37,38],
   [-39,1],
   [-39,5],
   [39,-1,-5],
   [-39,2],
   [-39,6],
   [-40,1],
   [-40,7],
   [40,-1,-7],
   [-41,3],
   [-41,5],
   [41,-3,-5],
   [-40,2,41],
   [-40,8,41],
   [-2,-8,-41],
   [-41,4,40],
   [-41,6,40],
   [-4,-6,-40],
   [-42,1],
   [-42,9]]

private def chunk2 : List (List Int) :=
  [[42,-1,-9],
   [-43,3],
   [-43,7],
   [43,-3,-7],
   [-42,2,43],
   [-42,10,43],
   [-2,-10,-43],
   [-43,4,42],
   [-43,8,42],
   [-4,-8,-42],
   [-44,1],
   [-44,11],
   [44,-1,-11],
   [-45,3],
   [-45,9],
   [45,-3,-9],
   [-44,2,45],
   [-44,12,45],
   [-2,-12,-45],
   [-45,4,44],
   [-45,10,44],
   [-4,-10,-44],
   [-46,1],
   [-46,13]]

private def chunk3 : List (List Int) :=
  [[46,-1,-13],
   [-47,3],
   [-47,11],
   [47,-3,-11],
   [-46,2,47],
   [-46,14,47],
   [-2,-14,-47],
   [-47,4,46],
   [-47,12,46],
   [-4,-12,-46],
   [-48,1],
   [-48,15],
   [48,-1,-15],
   [-49,3],
   [-49,13],
   [49,-3,-13],
   [-48,2,49],
   [-48,16,49],
   [-2,-16,-49],
   [-49,4,48],
   [-49,14,48],
   [-4,-14,-48],
   [-50,1],
   [-50,17]]

private def chunk4 : List (List Int) :=
  [[50,-1,-17],
   [-51,3],
   [-51,15],
   [51,-3,-15],
   [-50,2,51],
   [-50,18,51],
   [-2,-18,-51],
   [-51,4,50],
   [-51,16,50],
   [-4,-16,-50],
   [-52,1],
   [-52,19],
   [52,-1,-19],
   [-53,3],
   [-53,17],
   [53,-3,-17],
   [-52,2,53],
   [-52,20,53],
   [-2,-20,-53],
   [-53,4,52],
   [-53,18,52],
   [-4,-18,-52],
   [-54,1],
   [-54,21]]

private def chunk5 : List (List Int) :=
  [[54,-1,-21],
   [-55,3],
   [-55,19],
   [55,-3,-19],
   [-54,2,55],
   [-54,22,55],
   [-2,-22,-55],
   [-55,4,54],
   [-55,20,54],
   [-4,-20,-54],
   [-56,1],
   [-56,23],
   [56,-1,-23],
   [-57,3],
   [-57,21],
   [57,-3,-21],
   [-56,2,57],
   [-56,24,57],
   [-2,-24,-57],
   [-57,4,56],
   [-57,22,56],
   [-4,-22,-56],
   [-58,1],
   [-58,25]]

private def chunk6 : List (List Int) :=
  [[58,-1,-25],
   [-59,3],
   [-59,23],
   [59,-3,-23],
   [-58,2,59],
   [-58,26,59],
   [-2,-26,-59],
   [-59,4,58],
   [-59,24,58],
   [-4,-24,-58],
   [-60,1],
   [-60,27],
   [60,-1,-27],
   [-61,3],
   [-61,25],
   [61,-3,-25],
   [-60,2,61],
   [-60,28,61],
   [-2,-28,-61],
   [-61,4,60],
   [-61,26,60],
   [-4,-26,-60],
   [-62,1],
   [-62,29]]

private def chunk7 : List (List Int) :=
  [[62,-1,-29],
   [-63,3],
   [-63,27],
   [63,-3,-27],
   [-62,2,63],
   [-62,30,63],
   [-2,-30,-63],
   [-63,4,62],
   [-63,28,62],
   [-4,-28,-62],
   [-64,1],
   [-64,31],
   [64,-1,-31],
   [-65,3],
   [-65,29],
   [65,-3,-29],
   [-64,2,65],
   [-64,32,65],
   [-2,-32,-65],
   [-65,4,64],
   [-65,30,64],
   [-4,-30,-64],
   [-66,1],
   [-66,33]]

private def chunk8 : List (List Int) :=
  [[66,-1,-33],
   [-67,3],
   [-67,31],
   [67,-3,-31],
   [-66,2,67],
   [-66,34,67],
   [-2,-34,-67],
   [-67,4,66],
   [-67,32,66],
   [-4,-32,-66],
   [-68,1],
   [-68,35],
   [68,-1,-35],
   [-69,3],
   [-69,33],
   [69,-3,-33],
   [-68,2,69],
   [-68,36,69],
   [-2,-36,-69],
   [-69,4,68],
   [-69,34,68],
   [-4,-34,-68],
   [-70,3],
   [-70,35]]

private def chunk9 : List (List Int) :=
  [[70,-3,-35],
   [-70,4],
   [-70,36]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-2] := hm 0 23 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-4] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,38] := hm 1 4 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h5 hm _s0 v0

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h20 hm _s0 v0

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h24 hm v0 _s0

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h27 hm v0 _s0

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 36 := fun arg => h224 hm arg
  have _s1 : ¬p 37 := fun arg => h225 hm arg
  exact h29 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h226 hm)

theorem decoded : (numeric data).relabel (decode 1 15) = specification 1 15 [] := by rfl

theorem covered : (specification 1 15 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 15) unsat

#print axioms covered

end Green28R06.Pair01x15

