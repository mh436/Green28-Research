import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x09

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
   [8],
   [26],
   [-27,1],
   [-27,-2],
   [27,-1,2],
   [-28,3],
   [-28,-4],
   [28,-3,4],
   [-29,5]]

private def chunk1 : List (List Int) :=
  [[-29,-6],
   [29,-5,6],
   [27,28,29],
   [-30,1],
   [-30,7],
   [30,-1,-7],
   [-30,2],
   [-30,8],
   [-31,1],
   [-31,9],
   [31,-1,-9],
   [-32,3],
   [-32,7],
   [32,-3,-7],
   [-31,2,32],
   [-31,10,32],
   [-2,-10,-32],
   [-32,4,31],
   [-32,8,31],
   [-4,-8,-31],
   [-33,1],
   [-33,11],
   [33,-1,-11],
   [-34,3]]

private def chunk2 : List (List Int) :=
  [[-34,9],
   [34,-3,-9],
   [-35,5],
   [-35,7],
   [35,-5,-7],
   [-33,2,34,35],
   [-33,12,34,35],
   [-2,-12,-34],
   [-2,-12,-35],
   [-34,4,33,35],
   [-34,10,33,35],
   [-4,-10,-33],
   [-4,-10,-35],
   [-35,6,33,34],
   [-35,8,33,34],
   [-6,-8,-33],
   [-6,-8,-34],
   [-36,1],
   [-36,13],
   [36,-1,-13],
   [-37,3],
   [-37,11],
   [37,-3,-11],
   [-38,5]]

private def chunk3 : List (List Int) :=
  [[-38,9],
   [38,-5,-9],
   [-36,2,37,38],
   [-36,14,37,38],
   [-2,-14,-37],
   [-2,-14,-38],
   [-37,4,36,38],
   [-37,12,36,38],
   [-4,-12,-36],
   [-4,-12,-38],
   [-38,6,36,37],
   [-38,10,36,37],
   [-6,-10,-36],
   [-6,-10,-37],
   [-39,1],
   [-39,15],
   [39,-1,-15],
   [-40,3],
   [-40,13],
   [40,-3,-13],
   [-41,5],
   [-41,11],
   [41,-5,-11],
   [-39,2,40,41]]

private def chunk4 : List (List Int) :=
  [[-39,16,40,41],
   [-2,-16,-40],
   [-2,-16,-41],
   [-40,4,39,41],
   [-40,14,39,41],
   [-4,-14,-39],
   [-4,-14,-41],
   [-41,6,39,40],
   [-41,12,39,40],
   [-6,-12,-39],
   [-6,-12,-40],
   [-42,1],
   [-42,17],
   [42,-1,-17],
   [-43,3],
   [-43,15],
   [43,-3,-15],
   [-44,5],
   [-44,13],
   [44,-5,-13],
   [-42,2,43,44],
   [-42,18,43,44],
   [-2,-18,-43],
   [-2,-18,-44]]

private def chunk5 : List (List Int) :=
  [[-43,4,42,44],
   [-43,16,42,44],
   [-4,-16,-42],
   [-4,-16,-44],
   [-44,6,42,43],
   [-44,14,42,43],
   [-6,-14,-42],
   [-6,-14,-43],
   [-45,1],
   [-45,19],
   [45,-1,-19],
   [-46,3],
   [-46,17],
   [46,-3,-17],
   [-47,5],
   [-47,15],
   [47,-5,-15],
   [-45,2,46,47],
   [-45,20,46,47],
   [-2,-20,-46],
   [-2,-20,-47],
   [-46,4,45,47],
   [-46,18,45,47],
   [-4,-18,-45]]

private def chunk6 : List (List Int) :=
  [[-4,-18,-47],
   [-47,6,45,46],
   [-47,16,45,46],
   [-6,-16,-45],
   [-6,-16,-46],
   [-48,1],
   [-48,21],
   [48,-1,-21],
   [-49,3],
   [-49,19],
   [49,-3,-19],
   [-50,5],
   [-50,17],
   [50,-5,-17],
   [-48,2,49,50],
   [-48,22,49,50],
   [-2,-22,-49],
   [-2,-22,-50],
   [-49,4,48,50],
   [-49,20,48,50],
   [-4,-20,-48],
   [-4,-20,-50],
   [-50,6,48,49],
   [-50,18,48,49]]

private def chunk7 : List (List Int) :=
  [[-6,-18,-48],
   [-6,-18,-49],
   [-51,1],
   [-51,23],
   [51,-1,-23],
   [-52,3],
   [-52,21],
   [52,-3,-21],
   [-53,5],
   [-53,19],
   [53,-5,-19],
   [-51,2,52,53],
   [-51,24,52,53],
   [-2,-24,-52],
   [-2,-24,-53],
   [-52,4,51,53],
   [-52,22,51,53],
   [-4,-22,-51],
   [-4,-22,-53],
   [-53,6,51,52],
   [-53,20,51,52],
   [-6,-20,-51],
   [-6,-20,-52],
   [-54,1]]

private def chunk8 : List (List Int) :=
  [[-54,25],
   [54,-1,-25],
   [-55,3],
   [-55,23],
   [55,-3,-23],
   [-56,5],
   [-56,21],
   [56,-5,-21],
   [-54,2,55,56],
   [-54,26,55,56],
   [-2,-26,-55],
   [-2,-26,-56],
   [-55,4,54,56],
   [-55,24,54,56],
   [-4,-24,-54],
   [-4,-24,-56],
   [-56,6,54,55],
   [-56,22,54,55],
   [-6,-22,-54],
   [-6,-22,-55],
   [-57,3],
   [-57,25],
   [57,-3,-25],
   [-58,5]]

private def chunk9 : List (List Int) :=
  [[-58,23],
   [58,-5,-23],
   [-57,4,58],
   [-57,26,58],
   [-4,-26,-58],
   [-58,6,57],
   [-58,24,57],
   [-6,-24,-57],
   [-59,5],
   [-59,25],
   [59,-5,-25],
   [-59,6],
   [-59,26]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,-2] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,3] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-4] := hm 0 21 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-6] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,28,29] := hm 1 2 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-1,-7] := hm 1 5 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,9] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-1,-9] := hm 1 10 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-3,-7] := hm 1 13 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-32] := hm 1 16 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,4,31] := hm 1 17 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-1,-11] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-3,-9] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-5,-7] := hm 2 4 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-34] := hm 2 7 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-33] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-34] := hm 2 16 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h6 hm _s0 v0

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h15 hm _s0 v0

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h19 hm v0 _s0

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h25 hm v0 _s0

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h234 hm arg
  have _s1 : ¬p 28 := fun arg => h235 hm arg
  exact h27 hm _s0 v0 _s1

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h236 hm arg)
  exact h21 hm _s0 v0

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h236 hm arg)
  exact h22 hm _s0 v0

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h230 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h232 hm arg)
  exact h30 hm v0 _s0 _s1

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h230 hm arg)
  exact h35 hm v0 _s0 v1

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h237 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h232 hm arg)
  exact h38 hm v0 _s0 _s1

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h241 hm arg)
  exact h41 hm _s0 v0 _s1

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h241 hm arg)
  have _s1 : ¬p 3 := fun arg => h238 hm arg
  exact h42 hm _s0 _s1 v0

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 30 := Classical.byContradiction (fun arg => h243 hm arg)
  exact h34 hm _s0 v0

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h230 hm arg)
  exact h47 hm v0 _s0 v1

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h237 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h244 hm arg)
  exact h50 hm v0 _s0 _s1

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h231 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h232 hm arg)
  exact h53 hm v0 _s0 _s1

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h246 hm arg)
  exact h56 hm _s0 v0 _s1

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h64 hm _s0 _s1 v0

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h249 hm arg
  exact h245 hm _s0 v0

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h16 hm arg)
  have _s2 : p 33 := Classical.byContradiction (fun arg => h246 hm arg)
  exact h65 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h251 hm)

theorem decoded : (numeric data).relabel (decode 2 9) = specification 2 9 [] := by rfl

theorem covered : (specification 2 9 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 9) unsat

#print axioms covered

end Green28R06.Pair02x09

