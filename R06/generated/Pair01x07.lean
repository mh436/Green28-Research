import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair01x07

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
   [6],
   [20],
   [-21,1],
   [-21,-2],
   [21,-1,2],
   [-22,3],
   [-22,-4],
   [22,-3,4],
   [21,22],
   [-23,1],
   [-23,5],
   [23,-1,-5]]

private def chunk1 : List (List Int) :=
  [[-23,2],
   [-23,6],
   [-24,1],
   [-24,7],
   [24,-1,-7],
   [-25,3],
   [-25,5],
   [25,-3,-5],
   [-24,2,25],
   [-24,8,25],
   [-2,-8,-25],
   [-25,4,24],
   [-25,6,24],
   [-4,-6,-24],
   [-26,1],
   [-26,9],
   [26,-1,-9],
   [-27,3],
   [-27,7],
   [27,-3,-7],
   [-26,2,27],
   [-26,10,27],
   [-2,-10,-27],
   [-27,4,26]]

private def chunk2 : List (List Int) :=
  [[-27,8,26],
   [-4,-8,-26],
   [-28,1],
   [-28,11],
   [28,-1,-11],
   [-29,3],
   [-29,9],
   [29,-3,-9],
   [-28,2,29],
   [-28,12,29],
   [-2,-12,-29],
   [-29,4,28],
   [-29,10,28],
   [-4,-10,-28],
   [-30,1],
   [-30,13],
   [30,-1,-13],
   [-31,3],
   [-31,11],
   [31,-3,-11],
   [-30,2,31],
   [-30,14,31],
   [-2,-14,-31],
   [-31,4,30]]

private def chunk3 : List (List Int) :=
  [[-31,12,30],
   [-4,-12,-30],
   [-32,1],
   [-32,15],
   [32,-1,-15],
   [-33,3],
   [-33,13],
   [33,-3,-13],
   [-32,2,33],
   [-32,16,33],
   [-2,-16,-33],
   [-33,4,32],
   [-33,14,32],
   [-4,-14,-32],
   [-34,1],
   [-34,17],
   [34,-1,-17],
   [-35,3],
   [-35,15],
   [35,-3,-15],
   [-34,2,35],
   [-34,18,35],
   [-2,-18,-35],
   [-35,4,34]]

private def chunk4 : List (List Int) :=
  [[-35,16,34],
   [-4,-16,-34],
   [-36,1],
   [-36,19],
   [36,-1,-19],
   [-37,3],
   [-37,17],
   [37,-3,-17],
   [-36,2,37],
   [-36,20,37],
   [-2,-20,-37],
   [-37,4,36],
   [-37,18,36],
   [-4,-18,-36],
   [-38,3],
   [-38,19],
   [38,-3,-19],
   [-38,4],
   [-38,20]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 4 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := hm 0 13 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21,-2] := hm 0 15 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-4] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21,22] := hm 0 20 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h1 hm _s0 v0

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h2 hm _s0 v0

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h5 hm _s0 v0

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 19 := Classical.byContradiction (fun arg => h14 hm arg)
  exact h12 hm _s0 v0

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h3 hm arg)
  exact h16 hm v0 _s0

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h19 hm v0 _s0

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 20 := fun arg => h120 hm arg
  have _s1 : ¬p 21 := fun arg => h121 hm arg
  exact h21 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h122 hm)

theorem decoded : (numeric data).relabel (decode 1 7) = specification 1 7 [] := by rfl

theorem covered : (specification 1 7 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 1 7) unsat

#print axioms covered

end Green28R06.Pair01x07

