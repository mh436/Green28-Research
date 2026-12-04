import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x11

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
   [8],
   [30],
   [-31,1],
   [-31,-2],
   [31,-1,2],
   [-32,3],
   [-32,-4]]

private def chunk1 : List (List Int) :=
  [[32,-3,4],
   [-33,5],
   [-33,-6],
   [33,-5,6],
   [31,32,33],
   [-34,1],
   [-34,7],
   [34,-1,-7],
   [-34,2],
   [-34,8],
   [-35,1],
   [-35,9],
   [35,-1,-9],
   [-36,3],
   [-36,7],
   [36,-3,-7],
   [-35,2,36],
   [-35,10,36],
   [-2,-10,-36],
   [-36,4,35],
   [-36,8,35],
   [-4,-8,-35],
   [-37,1],
   [-37,11]]

private def chunk2 : List (List Int) :=
  [[37,-1,-11],
   [-38,3],
   [-38,9],
   [38,-3,-9],
   [-39,5],
   [-39,7],
   [39,-5,-7],
   [-37,2,38,39],
   [-37,12,38,39],
   [-2,-12,-38],
   [-2,-12,-39],
   [-38,4,37,39],
   [-38,10,37,39],
   [-4,-10,-37],
   [-4,-10,-39],
   [-39,6,37,38],
   [-39,8,37,38],
   [-6,-8,-37],
   [-6,-8,-38],
   [-40,1],
   [-40,13],
   [40,-1,-13],
   [-41,3],
   [-41,11]]

private def chunk3 : List (List Int) :=
  [[41,-3,-11],
   [-42,5],
   [-42,9],
   [42,-5,-9],
   [-40,2,41,42],
   [-40,14,41,42],
   [-2,-14,-41],
   [-2,-14,-42],
   [-41,4,40,42],
   [-41,12,40,42],
   [-4,-12,-40],
   [-4,-12,-42],
   [-42,6,40,41],
   [-42,10,40,41],
   [-6,-10,-40],
   [-6,-10,-41],
   [-43,1],
   [-43,15],
   [43,-1,-15],
   [-44,3],
   [-44,13],
   [44,-3,-13],
   [-45,5],
   [-45,11]]

private def chunk4 : List (List Int) :=
  [[45,-5,-11],
   [-43,2,44,45],
   [-43,16,44,45],
   [-2,-16,-44],
   [-2,-16,-45],
   [-44,4,43,45],
   [-44,14,43,45],
   [-4,-14,-43],
   [-4,-14,-45],
   [-45,6,43,44],
   [-45,12,43,44],
   [-6,-12,-43],
   [-6,-12,-44],
   [-46,1],
   [-46,17],
   [46,-1,-17],
   [-47,3],
   [-47,15],
   [47,-3,-15],
   [-48,5],
   [-48,13],
   [48,-5,-13],
   [-46,2,47,48],
   [-46,18,47,48]]

private def chunk5 : List (List Int) :=
  [[-2,-18,-47],
   [-2,-18,-48],
   [-47,4,46,48],
   [-47,16,46,48],
   [-4,-16,-46],
   [-4,-16,-48],
   [-48,6,46,47],
   [-48,14,46,47],
   [-6,-14,-46],
   [-6,-14,-47],
   [-49,1],
   [-49,19],
   [49,-1,-19],
   [-50,3],
   [-50,17],
   [50,-3,-17],
   [-51,5],
   [-51,15],
   [51,-5,-15],
   [-49,2,50,51],
   [-49,20,50,51],
   [-2,-20,-50],
   [-2,-20,-51],
   [-50,4,49,51]]

private def chunk6 : List (List Int) :=
  [[-50,18,49,51],
   [-4,-18,-49],
   [-4,-18,-51],
   [-51,6,49,50],
   [-51,16,49,50],
   [-6,-16,-49],
   [-6,-16,-50],
   [-52,1],
   [-52,21],
   [52,-1,-21],
   [-53,3],
   [-53,19],
   [53,-3,-19],
   [-54,5],
   [-54,17],
   [54,-5,-17],
   [-52,2,53,54],
   [-52,22,53,54],
   [-2,-22,-53],
   [-2,-22,-54],
   [-53,4,52,54],
   [-53,20,52,54],
   [-4,-20,-52],
   [-4,-20,-54]]

private def chunk7 : List (List Int) :=
  [[-54,6,52,53],
   [-54,18,52,53],
   [-6,-18,-52],
   [-6,-18,-53],
   [-55,1],
   [-55,23],
   [55,-1,-23],
   [-56,3],
   [-56,21],
   [56,-3,-21],
   [-57,5],
   [-57,19],
   [57,-5,-19],
   [-55,2,56,57],
   [-55,24,56,57],
   [-2,-24,-56],
   [-2,-24,-57],
   [-56,4,55,57],
   [-56,22,55,57],
   [-4,-22,-55],
   [-4,-22,-57],
   [-57,6,55,56],
   [-57,20,55,56],
   [-6,-20,-55]]

private def chunk8 : List (List Int) :=
  [[-6,-20,-56],
   [-58,1],
   [-58,25],
   [58,-1,-25],
   [-59,3],
   [-59,23],
   [59,-3,-23],
   [-60,5],
   [-60,21],
   [60,-5,-21],
   [-58,2,59,60],
   [-58,26,59,60],
   [-2,-26,-59],
   [-2,-26,-60],
   [-59,4,58,60],
   [-59,24,58,60],
   [-4,-24,-58],
   [-4,-24,-60],
   [-60,6,58,59],
   [-60,22,58,59],
   [-6,-22,-58],
   [-6,-22,-59],
   [-61,1],
   [-61,27]]

private def chunk9 : List (List Int) :=
  [[61,-1,-27],
   [-62,3],
   [-62,25],
   [62,-3,-25],
   [-63,5],
   [-63,23],
   [63,-5,-23],
   [-61,2,62,63],
   [-61,28,62,63],
   [-2,-28,-62],
   [-2,-28,-63],
   [-62,4,61,63],
   [-62,26,61,63],
   [-4,-26,-61],
   [-4,-26,-63],
   [-63,6,61,62],
   [-63,24,61,62],
   [-6,-24,-61],
   [-6,-24,-62],
   [-64,1],
   [-64,29],
   [64,-1,-29],
   [-65,3],
   [-65,27]]

private def chunk10 : List (List Int) :=
  [[65,-3,-27],
   [-66,5],
   [-66,25],
   [66,-5,-25],
   [-64,2,65,66],
   [-64,30,65,66],
   [-2,-30,-65],
   [-2,-30,-66],
   [-65,4,64,66],
   [-65,28,64,66],
   [-4,-28,-64],
   [-4,-28,-66],
   [-66,6,64,65],
   [-66,26,64,65],
   [-6,-26,-64],
   [-6,-26,-65],
   [-67,3],
   [-67,29],
   [67,-3,-29],
   [-68,5],
   [-68,27],
   [68,-5,-27],
   [-67,4,68],
   [-67,30,68]]

private def chunk11 : List (List Int) :=
  [[-4,-30,-68],
   [-68,6,67],
   [-68,28,67],
   [-6,-28,-67],
   [-69,5],
   [-69,29],
   [69,-5,-29],
   [-69,6],
   [-69,30]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-2] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,3] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-4] := hm 0 23 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-6] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,32,33] := hm 1 4 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-1,-7] := hm 1 7 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,9] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-1,-9] := hm 1 12 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-3,-7] := hm 1 15 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-36] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,4,35] := hm 1 19 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-1,-11] := hm 2 0 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-3,-9] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-5,-7] := hm 2 6 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-38] := hm 2 9 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-37] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-38] := hm 2 18 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h6 hm _s0 v0

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h17 hm _s0 v0

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h21 hm v0 _s0

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h27 hm v0 _s0

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h278 hm arg
  have _s1 : ¬p 32 := fun arg => h279 hm arg
  exact h29 hm _s0 v0 _s1

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h280 hm arg)
  exact h23 hm _s0 v0

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h280 hm arg)
  exact h24 hm _s0 v0

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h274 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h276 hm arg)
  exact h32 hm v0 _s0 _s1

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h274 hm arg)
  exact h37 hm v0 _s0 v1

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h281 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h276 hm arg)
  exact h40 hm v0 _s0 _s1

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h285 hm arg)
  exact h43 hm _s0 v0 _s1

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h285 hm arg)
  have _s1 : ¬p 3 := fun arg => h282 hm arg
  exact h44 hm _s0 _s1 v0

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 34 := Classical.byContradiction (fun arg => h287 hm arg)
  exact h36 hm _s0 v0

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h274 hm arg)
  exact h49 hm v0 _s0 v1

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h281 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h288 hm arg)
  exact h52 hm v0 _s0 _s1

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h275 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h276 hm arg)
  exact h55 hm v0 _s0 _s1

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h290 hm arg)
  exact h58 hm _s0 v0 _s1

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h66 hm _s0 _s1 v0

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h293 hm arg
  exact h289 hm _s0 v0

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h18 hm arg)
  have _s2 : p 37 := Classical.byContradiction (fun arg => h290 hm arg)
  exact h67 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h295 hm)

theorem decoded : (numeric data).relabel (decode 2 11) = specification 2 11 [] := by rfl

theorem covered : (specification 2 11 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 11) unsat

#print axioms covered

end Green28R06.Pair02x11

