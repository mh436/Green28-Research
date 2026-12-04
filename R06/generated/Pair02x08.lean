import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x08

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
   [8],
   [24],
   [-25,1],
   [-25,-2],
   [25,-1,2],
   [-26,3],
   [-26,-4],
   [26,-3,4],
   [-27,5],
   [-27,-6]]

private def chunk1 : List (List Int) :=
  [[27,-5,6],
   [25,26,27],
   [-28,1],
   [-28,7],
   [28,-1,-7],
   [-28,2],
   [-28,8],
   [-29,1],
   [-29,9],
   [29,-1,-9],
   [-30,3],
   [-30,7],
   [30,-3,-7],
   [-29,2,30],
   [-29,10,30],
   [-2,-10,-30],
   [-30,4,29],
   [-30,8,29],
   [-4,-8,-29],
   [-31,1],
   [-31,11],
   [31,-1,-11],
   [-32,3],
   [-32,9]]

private def chunk2 : List (List Int) :=
  [[32,-3,-9],
   [-33,5],
   [-33,7],
   [33,-5,-7],
   [-31,2,32,33],
   [-31,12,32,33],
   [-2,-12,-32],
   [-2,-12,-33],
   [-32,4,31,33],
   [-32,10,31,33],
   [-4,-10,-31],
   [-4,-10,-33],
   [-33,6,31,32],
   [-33,8,31,32],
   [-6,-8,-31],
   [-6,-8,-32],
   [-34,1],
   [-34,13],
   [34,-1,-13],
   [-35,3],
   [-35,11],
   [35,-3,-11],
   [-36,5],
   [-36,9]]

private def chunk3 : List (List Int) :=
  [[36,-5,-9],
   [-34,2,35,36],
   [-34,14,35,36],
   [-2,-14,-35],
   [-2,-14,-36],
   [-35,4,34,36],
   [-35,12,34,36],
   [-4,-12,-34],
   [-4,-12,-36],
   [-36,6,34,35],
   [-36,10,34,35],
   [-6,-10,-34],
   [-6,-10,-35],
   [-37,1],
   [-37,15],
   [37,-1,-15],
   [-38,3],
   [-38,13],
   [38,-3,-13],
   [-39,5],
   [-39,11],
   [39,-5,-11],
   [-37,2,38,39],
   [-37,16,38,39]]

private def chunk4 : List (List Int) :=
  [[-2,-16,-38],
   [-2,-16,-39],
   [-38,4,37,39],
   [-38,14,37,39],
   [-4,-14,-37],
   [-4,-14,-39],
   [-39,6,37,38],
   [-39,12,37,38],
   [-6,-12,-37],
   [-6,-12,-38],
   [-40,1],
   [-40,17],
   [40,-1,-17],
   [-41,3],
   [-41,15],
   [41,-3,-15],
   [-42,5],
   [-42,13],
   [42,-5,-13],
   [-40,2,41,42],
   [-40,18,41,42],
   [-2,-18,-41],
   [-2,-18,-42],
   [-41,4,40,42]]

private def chunk5 : List (List Int) :=
  [[-41,16,40,42],
   [-4,-16,-40],
   [-4,-16,-42],
   [-42,6,40,41],
   [-42,14,40,41],
   [-6,-14,-40],
   [-6,-14,-41],
   [-43,1],
   [-43,19],
   [43,-1,-19],
   [-44,3],
   [-44,17],
   [44,-3,-17],
   [-45,5],
   [-45,15],
   [45,-5,-15],
   [-43,2,44,45],
   [-43,20,44,45],
   [-2,-20,-44],
   [-2,-20,-45],
   [-44,4,43,45],
   [-44,18,43,45],
   [-4,-18,-43],
   [-4,-18,-45]]

private def chunk6 : List (List Int) :=
  [[-45,6,43,44],
   [-45,16,43,44],
   [-6,-16,-43],
   [-6,-16,-44],
   [-46,1],
   [-46,21],
   [46,-1,-21],
   [-47,3],
   [-47,19],
   [47,-3,-19],
   [-48,5],
   [-48,17],
   [48,-5,-17],
   [-46,2,47,48],
   [-46,22,47,48],
   [-2,-22,-47],
   [-2,-22,-48],
   [-47,4,46,48],
   [-47,20,46,48],
   [-4,-20,-46],
   [-4,-20,-48],
   [-48,6,46,47],
   [-48,18,46,47],
   [-6,-18,-46]]

private def chunk7 : List (List Int) :=
  [[-6,-18,-47],
   [-49,1],
   [-49,23],
   [49,-1,-23],
   [-50,3],
   [-50,21],
   [50,-3,-21],
   [-51,5],
   [-51,19],
   [51,-5,-19],
   [-49,2,50,51],
   [-49,24,50,51],
   [-2,-24,-50],
   [-2,-24,-51],
   [-50,4,49,51],
   [-50,22,49,51],
   [-4,-22,-49],
   [-4,-22,-51],
   [-51,6,49,50],
   [-51,20,49,50],
   [-6,-20,-49],
   [-6,-20,-50],
   [-52,3],
   [-52,23]]

private def chunk8 : List (List Int) :=
  [[52,-3,-23],
   [-53,5],
   [-53,21],
   [53,-5,-21],
   [-52,4,53],
   [-52,24,53],
   [-4,-24,-53],
   [-53,6,52],
   [-53,22,52],
   [-6,-22,-52],
   [-54,5],
   [-54,23],
   [54,-5,-23],
   [-54,6],
   [-54,24]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,-2] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,3] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-4] := hm 0 20 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,-6] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,26,27] := hm 1 1 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-1,-7] := hm 1 4 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,9] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-1,-9] := hm 1 9 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-3,-7] := hm 1 12 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-30] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,4,29] := hm 1 16 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-1,-11] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-3,-9] := hm 2 0 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-5,-7] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-32] := hm 2 6 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-31] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-32] := hm 2 15 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h6 hm _s0 v0

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h14 hm _s0 v0

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h18 hm v0 _s0

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h24 hm v0 _s0

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h212 hm arg
  have _s1 : ¬p 26 := fun arg => h213 hm arg
  exact h26 hm _s0 v0 _s1

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 25 := Classical.byContradiction (fun arg => h214 hm arg)
  exact h20 hm _s0 v0

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 25 := Classical.byContradiction (fun arg => h214 hm arg)
  exact h21 hm _s0 v0

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h208 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h210 hm arg)
  exact h29 hm v0 _s0 _s1

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h208 hm arg)
  exact h34 hm v0 _s0 v1

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h215 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h210 hm arg)
  exact h37 hm v0 _s0 _s1

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h219 hm arg)
  exact h40 hm _s0 v0 _s1

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h219 hm arg)
  have _s1 : ¬p 3 := fun arg => h216 hm arg
  exact h41 hm _s0 _s1 v0

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h221 hm arg)
  exact h33 hm _s0 v0

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h208 hm arg)
  exact h46 hm v0 _s0 v1

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h215 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h222 hm arg)
  exact h49 hm v0 _s0 _s1

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h209 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h210 hm arg)
  exact h52 hm v0 _s0 _s1

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h224 hm arg)
  exact h55 hm _s0 v0 _s1

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h63 hm _s0 _s1 v0

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h227 hm arg
  exact h223 hm _s0 v0

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h15 hm arg)
  have _s2 : p 31 := Classical.byContradiction (fun arg => h224 hm arg)
  exact h64 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h229 hm)

theorem decoded : (numeric data).relabel (decode 2 8) = specification 2 8 [] := by rfl

theorem covered : (specification 2 8 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 8) unsat

#print axioms covered

end Green28R06.Pair02x08

