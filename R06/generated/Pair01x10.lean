import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x10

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
   [6],
   [26],
   [-27,1],
   [-27,-2],
   [27,-1,2],
   [-28,3],
   [-28,-4],
   [28,-3,4],
   [27,28]]

private def chunk1 : List (List Int) :=
  [[-29,1],
   [-29,5],
   [29,-1,-5],
   [-29,2],
   [-29,6],
   [-30,1],
   [-30,7],
   [30,-1,-7],
   [-31,3],
   [-31,5],
   [31,-3,-5],
   [-30,2,31],
   [-30,8,31],
   [-2,-8,-31],
   [-31,4,30],
   [-31,6,30],
   [-4,-6,-30],
   [-32,1],
   [-32,9],
   [32,-1,-9],
   [-33,3],
   [-33,7],
   [33,-3,-7],
   [-32,2,33]]

private def chunk2 : List (List Int) :=
  [[-32,10,33],
   [-2,-10,-33],
   [-33,4,32],
   [-33,8,32],
   [-4,-8,-32],
   [-34,1],
   [-34,11],
   [34,-1,-11],
   [-35,3],
   [-35,9],
   [35,-3,-9],
   [-34,2,35],
   [-34,12,35],
   [-2,-12,-35],
   [-35,4,34],
   [-35,10,34],
   [-4,-10,-34],
   [-36,1],
   [-36,13],
   [36,-1,-13],
   [-37,3],
   [-37,11],
   [37,-3,-11],
   [-36,2,37]]

private def chunk3 : List (List Int) :=
  [[-36,14,37],
   [-2,-14,-37],
   [-37,4,36],
   [-37,12,36],
   [-4,-12,-36],
   [-38,1],
   [-38,15],
   [38,-1,-15],
   [-39,3],
   [-39,13],
   [39,-3,-13],
   [-38,2,39],
   [-38,16,39],
   [-2,-16,-39],
   [-39,4,38],
   [-39,14,38],
   [-4,-14,-38],
   [-40,1],
   [-40,17],
   [40,-1,-17],
   [-41,3],
   [-41,15],
   [41,-3,-15],
   [-40,2,41]]

private def chunk4 : List (List Int) :=
  [[-40,18,41],
   [-2,-18,-41],
   [-41,4,40],
   [-41,16,40],
   [-4,-16,-40],
   [-42,1],
   [-42,19],
   [42,-1,-19],
   [-43,3],
   [-43,17],
   [43,-3,-17],
   [-42,2,43],
   [-42,20,43],
   [-2,-20,-43],
   [-43,4,42],
   [-43,18,42],
   [-4,-18,-42],
   [-44,1],
   [-44,21],
   [44,-1,-21],
   [-45,3],
   [-45,19],
   [45,-3,-19],
   [-44,2,45]]

private def chunk5 : List (List Int) :=
  [[-44,22,45],
   [-2,-22,-45],
   [-45,4,44],
   [-45,20,44],
   [-4,-20,-44],
   [-46,1],
   [-46,23],
   [46,-1,-23],
   [-47,3],
   [-47,21],
   [47,-3,-21],
   [-46,2,47],
   [-46,24,47],
   [-2,-24,-47],
   [-47,4,46],
   [-47,22,46],
   [-4,-22,-46],
   [-48,1],
   [-48,25],
   [48,-1,-25],
   [-49,3],
   [-49,23],
   [49,-3,-23],
   [-48,2,49]]

private def chunk6 : List (List Int) :=
  [[-48,26,49],
   [-2,-26,-49],
   [-49,4,48],
   [-49,24,48],
   [-4,-24,-48],
   [-50,3],
   [-50,25],
   [50,-3,-25],
   [-50,4],
   [-50,26]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,-2] := hm 0 18 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-4] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,28] := hm 0 23 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h5 hm _s0 v0

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h15 hm _s0 v0

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h19 hm v0 _s0

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h22 hm v0 _s0

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 26 := fun arg => h159 hm arg
  have _s1 : ¬p 27 := fun arg => h160 hm arg
  exact h24 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h161 hm)

theorem decoded : (numeric data).relabel (decode 1 10) = specification 1 10 [] := by rfl

theorem covered : (specification 1 10 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 10) unsat

#print axioms covered

end Green28R06.Pair01x10

