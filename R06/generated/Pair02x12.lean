import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x12

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [2],
   [6],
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
   [8],
   [32],
   [-33,1],
   [-33,-2],
   [33,-1,2],
   [-34,3]]

private def chunk1 : List (List Int) :=
  [[-34,-4],
   [34,-3,4],
   [-35,5],
   [-35,-6],
   [35,-5,6],
   [33,34,35],
   [-36,1],
   [-36,7],
   [36,-1,-7],
   [-36,2],
   [-36,8],
   [-37,1],
   [-37,9],
   [37,-1,-9],
   [-38,3],
   [-38,7],
   [38,-3,-7],
   [-37,2,38],
   [-37,10,38],
   [-2,-10,-38],
   [-38,4,37],
   [-38,8,37],
   [-4,-8,-37],
   [-39,1]]

private def chunk2 : List (List Int) :=
  [[-39,11],
   [39,-1,-11],
   [-40,3],
   [-40,9],
   [40,-3,-9],
   [-41,5],
   [-41,7],
   [41,-5,-7],
   [-39,2,40,41],
   [-39,12,40,41],
   [-2,-12,-40],
   [-2,-12,-41],
   [-40,4,39,41],
   [-40,10,39,41],
   [-4,-10,-39],
   [-4,-10,-41],
   [-41,6,39,40],
   [-41,8,39,40],
   [-6,-8,-39],
   [-6,-8,-40],
   [-42,1],
   [-42,13],
   [42,-1,-13],
   [-43,3]]

private def chunk3 : List (List Int) :=
  [[-43,11],
   [43,-3,-11],
   [-44,5],
   [-44,9],
   [44,-5,-9],
   [-42,2,43,44],
   [-42,14,43,44],
   [-2,-14,-43],
   [-2,-14,-44],
   [-43,4,42,44],
   [-43,12,42,44],
   [-4,-12,-42],
   [-4,-12,-44],
   [-44,6,42,43],
   [-44,10,42,43],
   [-6,-10,-42],
   [-6,-10,-43],
   [-45,1],
   [-45,15],
   [45,-1,-15],
   [-46,3],
   [-46,13],
   [46,-3,-13],
   [-47,5]]

private def chunk4 : List (List Int) :=
  [[-47,11],
   [47,-5,-11],
   [-45,2,46,47],
   [-45,16,46,47],
   [-2,-16,-46],
   [-2,-16,-47],
   [-46,4,45,47],
   [-46,14,45,47],
   [-4,-14,-45],
   [-4,-14,-47],
   [-47,6,45,46],
   [-47,12,45,46],
   [-6,-12,-45],
   [-6,-12,-46],
   [-48,1],
   [-48,17],
   [48,-1,-17],
   [-49,3],
   [-49,15],
   [49,-3,-15],
   [-50,5],
   [-50,13],
   [50,-5,-13],
   [-48,2,49,50]]

private def chunk5 : List (List Int) :=
  [[-48,18,49,50],
   [-2,-18,-49],
   [-2,-18,-50],
   [-49,4,48,50],
   [-49,16,48,50],
   [-4,-16,-48],
   [-4,-16,-50],
   [-50,6,48,49],
   [-50,14,48,49],
   [-6,-14,-48],
   [-6,-14,-49],
   [-51,1],
   [-51,19],
   [51,-1,-19],
   [-52,3],
   [-52,17],
   [52,-3,-17],
   [-53,5],
   [-53,15],
   [53,-5,-15],
   [-51,2,52,53],
   [-51,20,52,53],
   [-2,-20,-52],
   [-2,-20,-53]]

private def chunk6 : List (List Int) :=
  [[-52,4,51,53],
   [-52,18,51,53],
   [-4,-18,-51],
   [-4,-18,-53],
   [-53,6,51,52],
   [-53,16,51,52],
   [-6,-16,-51],
   [-6,-16,-52],
   [-54,1],
   [-54,21],
   [54,-1,-21],
   [-55,3],
   [-55,19],
   [55,-3,-19],
   [-56,5],
   [-56,17],
   [56,-5,-17],
   [-54,2,55,56],
   [-54,22,55,56],
   [-2,-22,-55],
   [-2,-22,-56],
   [-55,4,54,56],
   [-55,20,54,56],
   [-4,-20,-54]]

private def chunk7 : List (List Int) :=
  [[-4,-20,-56],
   [-56,6,54,55],
   [-56,18,54,55],
   [-6,-18,-54],
   [-6,-18,-55],
   [-57,1],
   [-57,23],
   [57,-1,-23],
   [-58,3],
   [-58,21],
   [58,-3,-21],
   [-59,5],
   [-59,19],
   [59,-5,-19],
   [-57,2,58,59],
   [-57,24,58,59],
   [-2,-24,-58],
   [-2,-24,-59],
   [-58,4,57,59],
   [-58,22,57,59],
   [-4,-22,-57],
   [-4,-22,-59],
   [-59,6,57,58],
   [-59,20,57,58]]

private def chunk8 : List (List Int) :=
  [[-6,-20,-57],
   [-6,-20,-58],
   [-60,1],
   [-60,25],
   [60,-1,-25],
   [-61,3],
   [-61,23],
   [61,-3,-23],
   [-62,5],
   [-62,21],
   [62,-5,-21],
   [-60,2,61,62],
   [-60,26,61,62],
   [-2,-26,-61],
   [-2,-26,-62],
   [-61,4,60,62],
   [-61,24,60,62],
   [-4,-24,-60],
   [-4,-24,-62],
   [-62,6,60,61],
   [-62,22,60,61],
   [-6,-22,-60],
   [-6,-22,-61],
   [-63,1]]

private def chunk9 : List (List Int) :=
  [[-63,27],
   [63,-1,-27],
   [-64,3],
   [-64,25],
   [64,-3,-25],
   [-65,5],
   [-65,23],
   [65,-5,-23],
   [-63,2,64,65],
   [-63,28,64,65],
   [-2,-28,-64],
   [-2,-28,-65],
   [-64,4,63,65],
   [-64,26,63,65],
   [-4,-26,-63],
   [-4,-26,-65],
   [-65,6,63,64],
   [-65,24,63,64],
   [-6,-24,-63],
   [-6,-24,-64],
   [-66,1],
   [-66,29],
   [66,-1,-29],
   [-67,3]]

private def chunk10 : List (List Int) :=
  [[-67,27],
   [67,-3,-27],
   [-68,5],
   [-68,25],
   [68,-5,-25],
   [-66,2,67,68],
   [-66,30,67,68],
   [-2,-30,-67],
   [-2,-30,-68],
   [-67,4,66,68],
   [-67,28,66,68],
   [-4,-28,-66],
   [-4,-28,-68],
   [-68,6,66,67],
   [-68,26,66,67],
   [-6,-26,-66],
   [-6,-26,-67],
   [-69,1],
   [-69,31],
   [69,-1,-31],
   [-70,3],
   [-70,29],
   [70,-3,-29],
   [-71,5]]

private def chunk11 : List (List Int) :=
  [[-71,27],
   [71,-5,-27],
   [-69,2,70,71],
   [-69,32,70,71],
   [-2,-32,-70],
   [-2,-32,-71],
   [-70,4,69,71],
   [-70,30,69,71],
   [-4,-30,-69],
   [-4,-30,-71],
   [-71,6,69,70],
   [-71,28,69,70],
   [-6,-28,-69],
   [-6,-28,-70],
   [-72,3],
   [-72,31],
   [72,-3,-31],
   [-73,5],
   [-73,29],
   [73,-5,-29],
   [-72,4,73],
   [-72,32,73],
   [-4,-32,-73],
   [-73,6,72]]

private def chunk12 : List (List Int) :=
  [[-73,30,72],
   [-6,-30,-72],
   [-74,5],
   [-74,31],
   [74,-5,-31],
   [-74,6],
   [-74,32]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-2] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,3] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-4] := hm 1 0 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-6] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,34,35] := hm 1 5 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-1,-7] := hm 1 8 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,9] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-1,-9] := hm 1 13 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-3,-7] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-38] := hm 1 19 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,4,37] := hm 1 20 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-11] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-3,-9] := hm 2 4 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-5,-7] := hm 2 7 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-40] := hm 2 10 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-39] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-40] := hm 2 19 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h6 hm _s0 v0

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h18 hm _s0 v0

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h22 hm v0 _s0

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h28 hm v0 _s0

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h300 hm arg
  have _s1 : ¬p 34 := fun arg => h301 hm arg
  exact h30 hm _s0 v0 _s1

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h302 hm arg)
  exact h24 hm _s0 v0

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h302 hm arg)
  exact h25 hm _s0 v0

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h296 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h298 hm arg)
  exact h33 hm v0 _s0 _s1

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h296 hm arg)
  exact h38 hm v0 _s0 v1

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h303 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h298 hm arg)
  exact h41 hm v0 _s0 _s1

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h307 hm arg)
  exact h44 hm _s0 v0 _s1

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h307 hm arg)
  have _s1 : ¬p 3 := fun arg => h304 hm arg
  exact h45 hm _s0 _s1 v0

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 36 := Classical.byContradiction (fun arg => h309 hm arg)
  exact h37 hm _s0 v0

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h296 hm arg)
  exact h50 hm v0 _s0 v1

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h303 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h310 hm arg)
  exact h53 hm v0 _s0 _s1

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h297 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h298 hm arg)
  exact h56 hm v0 _s0 _s1

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h312 hm arg)
  exact h59 hm _s0 v0 _s1

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h67 hm _s0 _s1 v0

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h315 hm arg
  exact h311 hm _s0 v0

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h19 hm arg)
  have _s2 : p 39 := Classical.byContradiction (fun arg => h312 hm arg)
  exact h68 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h317 hm)

theorem decoded : (numeric data).relabel (decode 2 12) = specification 2 12 [] := by rfl

theorem covered : (specification 2 12 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 12) unsat

#print axioms covered

end Green28R06.Pair02x12

