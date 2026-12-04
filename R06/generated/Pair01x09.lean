import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x09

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
   [6],
   [24],
   [-25,1],
   [-25,-2],
   [25,-1,2],
   [-26,3],
   [-26,-4],
   [26,-3,4],
   [25,26],
   [-27,1]]

private def chunk1 : List (List Int) :=
  [[-27,5],
   [27,-1,-5],
   [-27,2],
   [-27,6],
   [-28,1],
   [-28,7],
   [28,-1,-7],
   [-29,3],
   [-29,5],
   [29,-3,-5],
   [-28,2,29],
   [-28,8,29],
   [-2,-8,-29],
   [-29,4,28],
   [-29,6,28],
   [-4,-6,-28],
   [-30,1],
   [-30,9],
   [30,-1,-9],
   [-31,3],
   [-31,7],
   [31,-3,-7],
   [-30,2,31],
   [-30,10,31]]

private def chunk2 : List (List Int) :=
  [[-2,-10,-31],
   [-31,4,30],
   [-31,8,30],
   [-4,-8,-30],
   [-32,1],
   [-32,11],
   [32,-1,-11],
   [-33,3],
   [-33,9],
   [33,-3,-9],
   [-32,2,33],
   [-32,12,33],
   [-2,-12,-33],
   [-33,4,32],
   [-33,10,32],
   [-4,-10,-32],
   [-34,1],
   [-34,13],
   [34,-1,-13],
   [-35,3],
   [-35,11],
   [35,-3,-11],
   [-34,2,35],
   [-34,14,35]]

private def chunk3 : List (List Int) :=
  [[-2,-14,-35],
   [-35,4,34],
   [-35,12,34],
   [-4,-12,-34],
   [-36,1],
   [-36,15],
   [36,-1,-15],
   [-37,3],
   [-37,13],
   [37,-3,-13],
   [-36,2,37],
   [-36,16,37],
   [-2,-16,-37],
   [-37,4,36],
   [-37,14,36],
   [-4,-14,-36],
   [-38,1],
   [-38,17],
   [38,-1,-17],
   [-39,3],
   [-39,15],
   [39,-3,-15],
   [-38,2,39],
   [-38,18,39]]

private def chunk4 : List (List Int) :=
  [[-2,-18,-39],
   [-39,4,38],
   [-39,16,38],
   [-4,-16,-38],
   [-40,1],
   [-40,19],
   [40,-1,-19],
   [-41,3],
   [-41,17],
   [41,-3,-17],
   [-40,2,41],
   [-40,20,41],
   [-2,-20,-41],
   [-41,4,40],
   [-41,18,40],
   [-4,-18,-40],
   [-42,1],
   [-42,21],
   [42,-1,-21],
   [-43,3],
   [-43,19],
   [43,-3,-19],
   [-42,2,43],
   [-42,22,43]]

private def chunk5 : List (List Int) :=
  [[-2,-22,-43],
   [-43,4,42],
   [-43,20,42],
   [-4,-20,-42],
   [-44,1],
   [-44,23],
   [44,-1,-23],
   [-45,3],
   [-45,21],
   [45,-3,-21],
   [-44,2,45],
   [-44,24,45],
   [-2,-24,-45],
   [-45,4,44],
   [-45,22,44],
   [-4,-22,-44],
   [-46,3],
   [-46,23],
   [46,-3,-23],
   [-46,4],
   [-46,24]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,-2] := hm 0 17 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-4] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,26] := hm 0 22 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h5 hm _s0 v0

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h14 hm _s0 v0

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h18 hm v0 _s0

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h21 hm v0 _s0

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 24 := fun arg => h146 hm arg
  have _s1 : ¬p 25 := fun arg => h147 hm arg
  exact h23 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h148 hm)

theorem decoded : (numeric data).relabel (decode 1 9) = specification 1 9 [] := by rfl

theorem covered : (specification 1 9 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 9) unsat

#print axioms covered

end Green28R06.Pair01x09

