import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair02x05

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
   [8],
   [18],
   [-19,1],
   [-19,-2],
   [19,-1,2],
   [-20,3],
   [-20,-4],
   [20,-3,4],
   [-21,5],
   [-21,-6],
   [21,-5,6],
   [19,20,21],
   [-22,1]]

private def chunk1 : List (List Int) :=
  [[-22,7],
   [22,-1,-7],
   [-22,2],
   [-22,8],
   [-23,1],
   [-23,9],
   [23,-1,-9],
   [-24,3],
   [-24,7],
   [24,-3,-7],
   [-23,2,24],
   [-23,10,24],
   [-2,-10,-24],
   [-24,4,23],
   [-24,8,23],
   [-4,-8,-23],
   [-25,1],
   [-25,11],
   [25,-1,-11],
   [-26,3],
   [-26,9],
   [26,-3,-9],
   [-27,5],
   [-27,7]]

private def chunk2 : List (List Int) :=
  [[27,-5,-7],
   [-25,2,26,27],
   [-25,12,26,27],
   [-2,-12,-26],
   [-2,-12,-27],
   [-26,4,25,27],
   [-26,10,25,27],
   [-4,-10,-25],
   [-4,-10,-27],
   [-27,6,25,26],
   [-27,8,25,26],
   [-6,-8,-25],
   [-6,-8,-26],
   [-28,1],
   [-28,13],
   [28,-1,-13],
   [-29,3],
   [-29,11],
   [29,-3,-11],
   [-30,5],
   [-30,9],
   [30,-5,-9],
   [-28,2,29,30],
   [-28,14,29,30]]

private def chunk3 : List (List Int) :=
  [[-2,-14,-29],
   [-2,-14,-30],
   [-29,4,28,30],
   [-29,12,28,30],
   [-4,-12,-28],
   [-4,-12,-30],
   [-30,6,28,29],
   [-30,10,28,29],
   [-6,-10,-28],
   [-6,-10,-29],
   [-31,1],
   [-31,15],
   [31,-1,-15],
   [-32,3],
   [-32,13],
   [32,-3,-13],
   [-33,5],
   [-33,11],
   [33,-5,-11],
   [-31,2,32,33],
   [-31,16,32,33],
   [-2,-16,-32],
   [-2,-16,-33],
   [-32,4,31,33]]

private def chunk4 : List (List Int) :=
  [[-32,14,31,33],
   [-4,-14,-31],
   [-4,-14,-33],
   [-33,6,31,32],
   [-33,12,31,32],
   [-6,-12,-31],
   [-6,-12,-32],
   [-34,1],
   [-34,17],
   [34,-1,-17],
   [-35,3],
   [-35,15],
   [35,-3,-15],
   [-36,5],
   [-36,13],
   [36,-5,-13],
   [-34,2,35,36],
   [-34,18,35,36],
   [-2,-18,-35],
   [-2,-18,-36],
   [-35,4,34,36],
   [-35,16,34,36],
   [-4,-16,-34],
   [-4,-16,-36]]

private def chunk5 : List (List Int) :=
  [[-36,6,34,35],
   [-36,14,34,35],
   [-6,-14,-34],
   [-6,-14,-35],
   [-37,3],
   [-37,17],
   [37,-3,-17],
   [-38,5],
   [-38,15],
   [38,-5,-15],
   [-37,4,38],
   [-37,18,38],
   [-4,-18,-38],
   [-38,6,37],
   [-38,16,37],
   [-6,-16,-37],
   [-39,5],
   [-39,17],
   [39,-5,-17],
   [-39,6],
   [-39,18]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 5 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 12 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19,-2] := hm 0 14 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,3] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-4] := hm 0 17 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21,-6] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19,20,21] := hm 0 22 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22,-1,-7] := hm 1 1 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23,9] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,-1,-9] := hm 1 6 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24,-3,-7] := hm 1 9 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-10,-24] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,4,23] := hm 1 13 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,-1,-11] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,-3,-9] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,-5,-7] := hm 2 0 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-26] := hm 2 3 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-25] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-8,-26] := hm 2 12 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h1 hm _s0 v0

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h3 hm _s0 v0

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h6 hm _s0 v0

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h13 hm arg)
  exact h11 hm _s0 v0

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  exact h15 hm v0 _s0

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h21 hm v0 _s0

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h146 hm arg
  have _s1 : ¬p 20 := fun arg => h147 hm arg
  exact h23 hm _s0 v0 _s1

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 19 := Classical.byContradiction (fun arg => h148 hm arg)
  exact h17 hm _s0 v0

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 19 := Classical.byContradiction (fun arg => h148 hm arg)
  exact h18 hm _s0 v0

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [22] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h142 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h144 hm arg)
  exact h26 hm v0 _s0 _s1

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,-9] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h142 hm arg)
  exact h31 hm v0 _s0 v1

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h149 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h144 hm arg)
  exact h34 hm v0 _s0 _s1

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h153 hm arg)
  exact h37 hm _s0 v0 _s1

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : p 23 := Classical.byContradiction (fun arg => h153 hm arg)
  have _s1 : ¬p 3 := fun arg => h150 hm arg
  exact h38 hm _s0 _s1 v0

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 22 := Classical.byContradiction (fun arg => h155 hm arg)
  exact h30 hm _s0 v0

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h142 hm arg)
  exact h43 hm v0 _s0 v1

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h149 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h156 hm arg)
  exact h46 hm v0 _s0 _s1

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h143 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h144 hm arg)
  exact h49 hm v0 _s0 _s1

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h4 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h158 hm arg)
  exact h52 hm _s0 v0 _s1

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h12 hm arg)
  exact h60 hm _s0 _s1 v0

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h161 hm arg
  exact h157 hm _s0 v0

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 5 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h12 hm arg)
  have _s2 : p 25 := Classical.byContradiction (fun arg => h158 hm arg)
  exact h61 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h163 hm)

theorem decoded : (numeric data).relabel (decode 2 5) = specification 2 5 [] := by rfl

theorem covered : (specification 2 5 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 2 5) unsat

#print axioms covered

end Green28R06.Pair02x05

