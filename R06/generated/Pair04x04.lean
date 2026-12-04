import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x04

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [2],
   [10],
   [-12,11],
   [-14,13],
   [-16,15],
   [-18,17],
   [-20,19],
   [12],
   [20],
   [-21,1],
   [-21,-2],
   [21,-1,2],
   [-22,3],
   [-22,-4],
   [22,-3,4],
   [-23,5],
   [-23,-6],
   [23,-5,6],
   [-24,7]]

private def chunk1 : List (List Int) :=
  [[-24,-8],
   [24,-7,8],
   [-25,9],
   [-25,-10],
   [25,-9,10],
   [21,22,23,24,25],
   [-26,1],
   [-26,11],
   [26,-1,-11],
   [-26,2],
   [-26,12],
   [-27,1],
   [-27,13],
   [27,-1,-13],
   [-28,3],
   [-28,11],
   [28,-3,-11],
   [-27,2,28],
   [-27,14,28],
   [-2,-14,-28],
   [-28,4,27],
   [-28,12,27],
   [-4,-12,-27],
   [-29,1]]

private def chunk2 : List (List Int) :=
  [[-29,15],
   [29,-1,-15],
   [-30,3],
   [-30,13],
   [30,-3,-13],
   [-31,5],
   [-31,11],
   [31,-5,-11],
   [-29,2,30,31],
   [-29,16,30,31],
   [-2,-16,-30],
   [-2,-16,-31],
   [-30,4,29,31],
   [-30,14,29,31],
   [-4,-14,-29],
   [-4,-14,-31],
   [-31,6,29,30],
   [-31,12,29,30],
   [-6,-12,-29],
   [-6,-12,-30],
   [-32,1],
   [-32,17],
   [32,-1,-17],
   [-33,3]]

private def chunk3 : List (List Int) :=
  [[-33,15],
   [33,-3,-15],
   [-34,5],
   [-34,13],
   [34,-5,-13],
   [-35,7],
   [-35,11],
   [35,-7,-11],
   [-32,2,33,34,35],
   [-32,18,33,34,35],
   [-2,-18,-33],
   [-2,-18,-34],
   [-2,-18,-35],
   [-33,4,32,34,35],
   [-33,16,32,34,35],
   [-4,-16,-32],
   [-4,-16,-34],
   [-4,-16,-35],
   [-34,6,32,33,35],
   [-34,14,32,33,35],
   [-6,-14,-32],
   [-6,-14,-33],
   [-6,-14,-35],
   [-35,8,32,33,34]]

private def chunk4 : List (List Int) :=
  [[-35,12,32,33,34],
   [-8,-12,-32],
   [-8,-12,-33],
   [-8,-12,-34],
   [-36,1],
   [-36,19],
   [36,-1,-19],
   [-37,3],
   [-37,17],
   [37,-3,-17],
   [-38,5],
   [-38,15],
   [38,-5,-15],
   [-39,7],
   [-39,13],
   [39,-7,-13],
   [-40,9],
   [-40,11],
   [40,-9,-11],
   [-36,2,37,38,39,40],
   [-36,20,37,38,39,40],
   [-2,-20,-37],
   [-2,-20,-38],
   [-2,-20,-39]]

private def chunk5 : List (List Int) :=
  [[-2,-20,-40],
   [-37,4,36,38,39,40],
   [-37,18,36,38,39,40],
   [-4,-18,-36],
   [-4,-18,-38],
   [-4,-18,-39],
   [-4,-18,-40],
   [-38,6,36,37,39,40],
   [-38,16,36,37,39,40],
   [-6,-16,-36],
   [-6,-16,-37],
   [-6,-16,-39],
   [-6,-16,-40],
   [-39,8,36,37,38,40],
   [-39,14,36,37,38,40],
   [-8,-14,-36],
   [-8,-14,-37],
   [-8,-14,-38],
   [-8,-14,-40],
   [-40,10,36,37,38,39],
   [-40,12,36,37,38,39],
   [-10,-12,-36],
   [-10,-12,-37],
   [-10,-12,-38]]

private def chunk6 : List (List Int) :=
  [[-10,-12,-39],
   [-41,3],
   [-41,19],
   [41,-3,-19],
   [-42,5],
   [-42,17],
   [42,-5,-17],
   [-43,7],
   [-43,15],
   [43,-7,-15],
   [-44,9],
   [-44,13],
   [44,-9,-13],
   [-41,4,42,43,44],
   [-41,20,42,43,44],
   [-4,-20,-42],
   [-4,-20,-43],
   [-4,-20,-44],
   [-42,6,41,43,44],
   [-42,18,41,43,44],
   [-6,-18,-41],
   [-6,-18,-43],
   [-6,-18,-44],
   [-43,8,41,42,44]]

private def chunk7 : List (List Int) :=
  [[-43,16,41,42,44],
   [-8,-16,-41],
   [-8,-16,-42],
   [-8,-16,-44],
   [-44,10,41,42,43],
   [-44,14,41,42,43],
   [-10,-14,-41],
   [-10,-14,-42],
   [-10,-14,-43],
   [-45,5],
   [-45,19],
   [45,-5,-19],
   [-46,7],
   [-46,17],
   [46,-7,-17],
   [-47,9],
   [-47,15],
   [47,-9,-15],
   [-45,6,46,47],
   [-45,20,46,47],
   [-6,-20,-46],
   [-6,-20,-47],
   [-46,8,45,47],
   [-46,18,45,47]]

private def chunk8 : List (List Int) :=
  [[-8,-18,-45],
   [-8,-18,-47],
   [-47,10,45,46],
   [-47,16,45,46],
   [-10,-16,-45],
   [-10,-16,-46],
   [-48,7],
   [-48,19],
   [48,-7,-19],
   [-49,9],
   [-49,17],
   [49,-9,-17],
   [-48,8,49],
   [-48,20,49],
   [-8,-20,-49],
   [-49,10,48],
   [-49,18,48],
   [-10,-18,-48],
   [-50,9],
   [-50,19],
   [50,-9,-19],
   [-50,10],
   [-50,20]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := hm 0 13 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21,-2] := hm 0 15 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,-10] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21,22,23,24,25] := hm 1 5 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,-1,-11] := hm 1 8 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-1,-13] := hm 1 13 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-3,-11] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-28] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-27] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-1,-15] := hm 2 1 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-5,-11] := hm 2 7 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-30] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-31] := hm 2 11 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-29] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-30] := hm 2 19 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-1,-17] := hm 2 22 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-7,-11] := hm 3 7 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-33] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-34] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-35] := hm 3 12 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-32] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-33] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-34] := hm 4 3 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-1,-19] := hm 4 6 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-9,-11] := hm 4 18 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-37] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-38] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-39] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-40] := hm 5 0 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h8 hm _s0 v0

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h12 hm _s0 v0

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h16 hm v0 _s0

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h28 hm v0 _s0

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22,23,24] := by
  intro v0 v1 v2
  have _s0 : ¬p 20 := fun arg => h220 hm arg
  have _s1 : ¬p 24 := fun arg => h221 hm arg
  exact h30 hm _s0 v0 v1 v2 _s1

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h216 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h218 hm arg)
  exact h33 hm v0 _s0 _s1

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h216 hm arg)
  exact h38 hm v0 _s0 v1

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h218 hm arg)
  exact h41 hm v0 v1 _s0

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-28] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h44 hm _s0 v0 v1

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-27] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h47 hm v0 _s0 v1

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h216 hm arg)
  exact h50 hm v0 _s0 v1

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h218 hm arg)
  exact h56 hm v0 v1 _s0

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h59 hm _s0 v0 v1

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-31] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h60 hm _s0 v0 v1

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-29] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h67 hm v0 _s0 v1

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h68 hm v0 _s0 v1

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h216 hm arg)
  exact h71 hm v0 _s0 v1

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h218 hm arg)
  exact h80 hm v0 v1 _s0

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-33] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h83 hm _s0 v0 v1

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-34] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h84 hm _s0 v0 v1

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-35] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h85 hm _s0 v0 v1

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h98 hm v0 _s0 v1

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-33] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h99 hm v0 _s0 v1

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h100 hm v0 _s0 v1

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h216 hm arg)
  have _s1 : p 18 := Classical.byContradiction (fun arg => h219 hm arg)
  exact h103 hm v0 _s0 _s1

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h217 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h218 hm arg)
  exact h115 hm v0 _s0 _s1

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h118 hm _s0 _s1 v0

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h119 hm _s0 _s1 v0

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h120 hm _s0 _s1 v0

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  have _s2 : p 39 := Classical.byContradiction (fun arg => h243 hm arg)
  exact h121 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h247 hm)

theorem decoded : (numeric data).relabel (decode 4 4) = specification 4 4 [] := by rfl

theorem covered : (specification 4 4 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 4) unsat

#print axioms covered

end Green28R06.Pair04x04

