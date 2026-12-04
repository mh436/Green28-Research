import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x07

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
   [8],
   [22],
   [-23,1],
   [-23,-2],
   [23,-1,2],
   [-24,3],
   [-24,-4],
   [24,-3,4],
   [-25,5],
   [-25,-6],
   [25,-5,6]]

private def chunk1 : List (List Int) :=
  [[23,24,25],
   [-26,1],
   [-26,7],
   [26,-1,-7],
   [-26,2],
   [-26,8],
   [-27,1],
   [-27,9],
   [27,-1,-9],
   [-28,3],
   [-28,7],
   [28,-3,-7],
   [-27,2,28],
   [-27,10,28],
   [-2,-10,-28],
   [-28,4,27],
   [-28,8,27],
   [-4,-8,-27],
   [-29,1],
   [-29,11],
   [29,-1,-11],
   [-30,3],
   [-30,9],
   [30,-3,-9]]

private def chunk2 : List (List Int) :=
  [[-31,5],
   [-31,7],
   [31,-5,-7],
   [-29,2,30,31],
   [-29,12,30,31],
   [-2,-12,-30],
   [-2,-12,-31],
   [-30,4,29,31],
   [-30,10,29,31],
   [-4,-10,-29],
   [-4,-10,-31],
   [-31,6,29,30],
   [-31,8,29,30],
   [-6,-8,-29],
   [-6,-8,-30],
   [-32,1],
   [-32,13],
   [32,-1,-13],
   [-33,3],
   [-33,11],
   [33,-3,-11],
   [-34,5],
   [-34,9],
   [34,-5,-9]]

private def chunk3 : List (List Int) :=
  [[-32,2,33,34],
   [-32,14,33,34],
   [-2,-14,-33],
   [-2,-14,-34],
   [-33,4,32,34],
   [-33,12,32,34],
   [-4,-12,-32],
   [-4,-12,-34],
   [-34,6,32,33],
   [-34,10,32,33],
   [-6,-10,-32],
   [-6,-10,-33],
   [-35,1],
   [-35,15],
   [35,-1,-15],
   [-36,3],
   [-36,13],
   [36,-3,-13],
   [-37,5],
   [-37,11],
   [37,-5,-11],
   [-35,2,36,37],
   [-35,16,36,37],
   [-2,-16,-36]]

private def chunk4 : List (List Int) :=
  [[-2,-16,-37],
   [-36,4,35,37],
   [-36,14,35,37],
   [-4,-14,-35],
   [-4,-14,-37],
   [-37,6,35,36],
   [-37,12,35,36],
   [-6,-12,-35],
   [-6,-12,-36],
   [-38,1],
   [-38,17],
   [38,-1,-17],
   [-39,3],
   [-39,15],
   [39,-3,-15],
   [-40,5],
   [-40,13],
   [40,-5,-13],
   [-38,2,39,40],
   [-38,18,39,40],
   [-2,-18,-39],
   [-2,-18,-40],
   [-39,4,38,40],
   [-39,16,38,40]]

private def chunk5 : List (List Int) :=
  [[-4,-16,-38],
   [-4,-16,-40],
   [-40,6,38,39],
   [-40,14,38,39],
   [-6,-14,-38],
   [-6,-14,-39],
   [-41,1],
   [-41,19],
   [41,-1,-19],
   [-42,3],
   [-42,17],
   [42,-3,-17],
   [-43,5],
   [-43,15],
   [43,-5,-15],
   [-41,2,42,43],
   [-41,20,42,43],
   [-2,-20,-42],
   [-2,-20,-43],
   [-42,4,41,43],
   [-42,18,41,43],
   [-4,-18,-41],
   [-4,-18,-43],
   [-43,6,41,42]]

private def chunk6 : List (List Int) :=
  [[-43,16,41,42],
   [-6,-16,-41],
   [-6,-16,-42],
   [-44,1],
   [-44,21],
   [44,-1,-21],
   [-45,3],
   [-45,19],
   [45,-3,-19],
   [-46,5],
   [-46,17],
   [46,-5,-17],
   [-44,2,45,46],
   [-44,22,45,46],
   [-2,-22,-45],
   [-2,-22,-46],
   [-45,4,44,46],
   [-45,20,44,46],
   [-4,-20,-44],
   [-4,-20,-46],
   [-46,6,44,45],
   [-46,18,44,45],
   [-6,-18,-44],
   [-6,-18,-45]]

private def chunk7 : List (List Int) :=
  [[-47,3],
   [-47,21],
   [47,-3,-21],
   [-48,5],
   [-48,19],
   [48,-5,-19],
   [-47,4,48],
   [-47,22,48],
   [-4,-22,-48],
   [-48,6,47],
   [-48,20,47],
   [-6,-20,-47],
   [-49,5],
   [-49,21],
   [49,-5,-21],
   [-49,6],
   [-49,22]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22] := hm 0 14 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23,-2] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,3] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-4] := hm 0 19 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,-6] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,24,25] := hm 1 0 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,-1,-7] := hm 1 3 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,9] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-1,-9] := hm 1 8 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,-3,-7] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-28] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,4,27] := hm 1 15 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-1,-11] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-3,-9] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-5,-7] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-30] := hm 2 5 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-29] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-30] := hm 2 14 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h6 hm _s0 v0

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21] := by
  intro v0
  have _s0 : p 21 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h13 hm _s0 v0

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h17 hm v0 _s0

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h23 hm v0 _s0

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h190 hm arg
  have _s1 : ¬p 24 := fun arg => h191 hm arg
  exact h25 hm _s0 v0 _s1

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 23 := Classical.byContradiction (fun arg => h192 hm arg)
  exact h19 hm _s0 v0

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 23 := Classical.byContradiction (fun arg => h192 hm arg)
  exact h20 hm _s0 v0

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h186 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h188 hm arg)
  exact h28 hm v0 _s0 _s1

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h186 hm arg)
  exact h33 hm v0 _s0 v1

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h193 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h188 hm arg)
  exact h36 hm v0 _s0 _s1

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h197 hm arg)
  exact h39 hm _s0 v0 _s1

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h197 hm arg)
  have _s1 : ¬p 3 := fun arg => h194 hm arg
  exact h40 hm _s0 _s1 v0

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 26 := Classical.byContradiction (fun arg => h199 hm arg)
  exact h32 hm _s0 v0

private theorem h201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h186 hm arg)
  exact h45 hm v0 _s0 v1

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h193 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h200 hm arg)
  exact h48 hm v0 _s0 _s1

private theorem h203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h187 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h188 hm arg)
  exact h51 hm v0 _s0 _s1

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h202 hm arg)
  exact h54 hm _s0 v0 _s1

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h62 hm _s0 _s1 v0

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h205 hm arg
  exact h201 hm _s0 v0

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h14 hm arg)
  have _s2 : p 29 := Classical.byContradiction (fun arg => h202 hm arg)
  exact h63 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h207 hm)

theorem decoded : (numeric data).relabel (decode 2 7) = specification 2 7 [] := by rfl

theorem covered : (specification 2 7 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 7) unsat

#print axioms covered

end Green28R06.Pair02x07

