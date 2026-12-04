import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x10

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [2],
   [8],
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
   [10],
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
   [-34,7],
   [-34,-8],
   [34,-7,8],
   [31,32,33,34],
   [-35,1],
   [-35,9],
   [35,-1,-9],
   [-35,2],
   [-35,10],
   [-36,1],
   [-36,11],
   [36,-1,-11],
   [-37,3],
   [-37,9],
   [37,-3,-9],
   [-36,2,37],
   [-36,12,37],
   [-2,-12,-37],
   [-37,4,36],
   [-37,10,36]]

private def chunk2 : List (List Int) :=
  [[-4,-10,-36],
   [-38,1],
   [-38,13],
   [38,-1,-13],
   [-39,3],
   [-39,11],
   [39,-3,-11],
   [-40,5],
   [-40,9],
   [40,-5,-9],
   [-38,2,39,40],
   [-38,14,39,40],
   [-2,-14,-39],
   [-2,-14,-40],
   [-39,4,38,40],
   [-39,12,38,40],
   [-4,-12,-38],
   [-4,-12,-40],
   [-40,6,38,39],
   [-40,10,38,39],
   [-6,-10,-38],
   [-6,-10,-39],
   [-41,1],
   [-41,15]]

private def chunk3 : List (List Int) :=
  [[41,-1,-15],
   [-42,3],
   [-42,13],
   [42,-3,-13],
   [-43,5],
   [-43,11],
   [43,-5,-11],
   [-44,7],
   [-44,9],
   [44,-7,-9],
   [-41,2,42,43,44],
   [-41,16,42,43,44],
   [-2,-16,-42],
   [-2,-16,-43],
   [-2,-16,-44],
   [-42,4,41,43,44],
   [-42,14,41,43,44],
   [-4,-14,-41],
   [-4,-14,-43],
   [-4,-14,-44],
   [-43,6,41,42,44],
   [-43,12,41,42,44],
   [-6,-12,-41],
   [-6,-12,-42]]

private def chunk4 : List (List Int) :=
  [[-6,-12,-44],
   [-44,8,41,42,43],
   [-44,10,41,42,43],
   [-8,-10,-41],
   [-8,-10,-42],
   [-8,-10,-43],
   [-45,1],
   [-45,17],
   [45,-1,-17],
   [-46,3],
   [-46,15],
   [46,-3,-15],
   [-47,5],
   [-47,13],
   [47,-5,-13],
   [-48,7],
   [-48,11],
   [48,-7,-11],
   [-45,2,46,47,48],
   [-45,18,46,47,48],
   [-2,-18,-46],
   [-2,-18,-47],
   [-2,-18,-48],
   [-46,4,45,47,48]]

private def chunk5 : List (List Int) :=
  [[-46,16,45,47,48],
   [-4,-16,-45],
   [-4,-16,-47],
   [-4,-16,-48],
   [-47,6,45,46,48],
   [-47,14,45,46,48],
   [-6,-14,-45],
   [-6,-14,-46],
   [-6,-14,-48],
   [-48,8,45,46,47],
   [-48,12,45,46,47],
   [-8,-12,-45],
   [-8,-12,-46],
   [-8,-12,-47],
   [-49,1],
   [-49,19],
   [49,-1,-19],
   [-50,3],
   [-50,17],
   [50,-3,-17],
   [-51,5],
   [-51,15],
   [51,-5,-15],
   [-52,7]]

private def chunk6 : List (List Int) :=
  [[-52,13],
   [52,-7,-13],
   [-49,2,50,51,52],
   [-49,20,50,51,52],
   [-2,-20,-50],
   [-2,-20,-51],
   [-2,-20,-52],
   [-50,4,49,51,52],
   [-50,18,49,51,52],
   [-4,-18,-49],
   [-4,-18,-51],
   [-4,-18,-52],
   [-51,6,49,50,52],
   [-51,16,49,50,52],
   [-6,-16,-49],
   [-6,-16,-50],
   [-6,-16,-52],
   [-52,8,49,50,51],
   [-52,14,49,50,51],
   [-8,-14,-49],
   [-8,-14,-50],
   [-8,-14,-51],
   [-53,1],
   [-53,21]]

private def chunk7 : List (List Int) :=
  [[53,-1,-21],
   [-54,3],
   [-54,19],
   [54,-3,-19],
   [-55,5],
   [-55,17],
   [55,-5,-17],
   [-56,7],
   [-56,15],
   [56,-7,-15],
   [-53,2,54,55,56],
   [-53,22,54,55,56],
   [-2,-22,-54],
   [-2,-22,-55],
   [-2,-22,-56],
   [-54,4,53,55,56],
   [-54,20,53,55,56],
   [-4,-20,-53],
   [-4,-20,-55],
   [-4,-20,-56],
   [-55,6,53,54,56],
   [-55,18,53,54,56],
   [-6,-18,-53],
   [-6,-18,-54]]

private def chunk8 : List (List Int) :=
  [[-6,-18,-56],
   [-56,8,53,54,55],
   [-56,16,53,54,55],
   [-8,-16,-53],
   [-8,-16,-54],
   [-8,-16,-55],
   [-57,1],
   [-57,23],
   [57,-1,-23],
   [-58,3],
   [-58,21],
   [58,-3,-21],
   [-59,5],
   [-59,19],
   [59,-5,-19],
   [-60,7],
   [-60,17],
   [60,-7,-17],
   [-57,2,58,59,60],
   [-57,24,58,59,60],
   [-2,-24,-58],
   [-2,-24,-59],
   [-2,-24,-60],
   [-58,4,57,59,60]]

private def chunk9 : List (List Int) :=
  [[-58,22,57,59,60],
   [-4,-22,-57],
   [-4,-22,-59],
   [-4,-22,-60],
   [-59,6,57,58,60],
   [-59,20,57,58,60],
   [-6,-20,-57],
   [-6,-20,-58],
   [-6,-20,-60],
   [-60,8,57,58,59],
   [-60,18,57,58,59],
   [-8,-18,-57],
   [-8,-18,-58],
   [-8,-18,-59],
   [-61,1],
   [-61,25],
   [61,-1,-25],
   [-62,3],
   [-62,23],
   [62,-3,-23],
   [-63,5],
   [-63,21],
   [63,-5,-21],
   [-64,7]]

private def chunk10 : List (List Int) :=
  [[-64,19],
   [64,-7,-19],
   [-61,2,62,63,64],
   [-61,26,62,63,64],
   [-2,-26,-62],
   [-2,-26,-63],
   [-2,-26,-64],
   [-62,4,61,63,64],
   [-62,24,61,63,64],
   [-4,-24,-61],
   [-4,-24,-63],
   [-4,-24,-64],
   [-63,6,61,62,64],
   [-63,22,61,62,64],
   [-6,-22,-61],
   [-6,-22,-62],
   [-6,-22,-64],
   [-64,8,61,62,63],
   [-64,20,61,62,63],
   [-8,-20,-61],
   [-8,-20,-62],
   [-8,-20,-63],
   [-65,1],
   [-65,27]]

private def chunk11 : List (List Int) :=
  [[65,-1,-27],
   [-66,3],
   [-66,25],
   [66,-3,-25],
   [-67,5],
   [-67,23],
   [67,-5,-23],
   [-68,7],
   [-68,21],
   [68,-7,-21],
   [-65,2,66,67,68],
   [-65,28,66,67,68],
   [-2,-28,-66],
   [-2,-28,-67],
   [-2,-28,-68],
   [-66,4,65,67,68],
   [-66,26,65,67,68],
   [-4,-26,-65],
   [-4,-26,-67],
   [-4,-26,-68],
   [-67,6,65,66,68],
   [-67,24,65,66,68],
   [-6,-24,-65],
   [-6,-24,-66]]

private def chunk12 : List (List Int) :=
  [[-6,-24,-68],
   [-68,8,65,66,67],
   [-68,22,65,66,67],
   [-8,-22,-65],
   [-8,-22,-66],
   [-8,-22,-67],
   [-69,1],
   [-69,29],
   [69,-1,-29],
   [-70,3],
   [-70,27],
   [70,-3,-27],
   [-71,5],
   [-71,25],
   [71,-5,-25],
   [-72,7],
   [-72,23],
   [72,-7,-23],
   [-69,2,70,71,72],
   [-69,30,70,71,72],
   [-2,-30,-70],
   [-2,-30,-71],
   [-2,-30,-72],
   [-70,4,69,71,72]]

private def chunk13 : List (List Int) :=
  [[-70,28,69,71,72],
   [-4,-28,-69],
   [-4,-28,-71],
   [-4,-28,-72],
   [-71,6,69,70,72],
   [-71,26,69,70,72],
   [-6,-26,-69],
   [-6,-26,-70],
   [-6,-26,-72],
   [-72,8,69,70,71],
   [-72,24,69,70,71],
   [-8,-24,-69],
   [-8,-24,-70],
   [-8,-24,-71],
   [-73,3],
   [-73,29],
   [73,-3,-29],
   [-74,5],
   [-74,27],
   [74,-5,-27],
   [-75,7],
   [-75,25],
   [75,-7,-25],
   [-73,4,74,75]]

private def chunk14 : List (List Int) :=
  [[-73,30,74,75],
   [-4,-30,-74],
   [-4,-30,-75],
   [-74,6,73,75],
   [-74,28,73,75],
   [-6,-28,-73],
   [-6,-28,-75],
   [-75,8,73,74],
   [-75,26,73,74],
   [-8,-26,-73],
   [-8,-26,-74],
   [-76,5],
   [-76,29],
   [76,-5,-29],
   [-77,7],
   [-77,27],
   [77,-7,-27],
   [-76,6,77],
   [-76,30,77],
   [-6,-30,-77],
   [-77,8,76],
   [-77,28,76],
   [-8,-28,-76],
   [-78,7]]

private def chunk15 : List (List Int) :=
  [[-78,29],
   [78,-7,-29],
   [-78,8],
   [-78,30]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-2] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,3] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-4] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,5] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-6] := hm 1 2 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-8] := hm 1 5 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,32,33,34] := hm 1 7 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-1,-9] := hm 1 10 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,11] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-1,-11] := hm 1 15 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-3,-9] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-37] := hm 1 21 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,4,36] := hm 1 22 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-36] := hm 2 0 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,13] := hm 2 2 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-1,-13] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-3,-11] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,5] := hm 2 7 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-5,-9] := hm 2 9 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-39] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-40] := hm 2 13 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,12,38,40] := hm 2 15 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-38] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-39] := hm 2 21 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-15] := hm 3 0 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-3,-13] := hm 3 3 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5,-11] := hm 3 6 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-7,-9] := hm 3 9 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-42] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-43] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-44] := hm 3 14 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-44] := hm 3 19 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-44] := hm 4 0 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-41] := hm 4 3 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-42] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-43] := hm 4 5 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-17] := hm 4 8 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,15] := hm 4 10 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,5] := hm 4 12 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-7,-11] := hm 4 17 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,18,46,47,48] := hm 4 19 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-47] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-48] := hm 4 22 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,6,45,46,48] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,14,45,46,48] := hm 5 5 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,12,45,46,47] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-45] := hm 5 11 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-47] := hm 5 13 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-19] := hm 5 16 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,15] := hm 5 21 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,13] := hm 6 0 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-7,-13] := hm 6 1 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,20,50,51,52] := hm 6 3 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-50] := hm 6 4 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-52] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49,51,52] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,18,49,51,52] := hm 6 8 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,14,49,50,51] := hm 6 18 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-49] := hm 6 19 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-50] := hm 6 20 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-21] := hm 7 0 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,5] := hm 7 4 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,15] := hm 7 8 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,22,54,55,56] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-54] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-55] := hm 7 13 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53,55,56] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,20,53,55,56] := hm 7 16 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,6,53,54,56] := hm 7 20 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,18,53,54,56] := hm 7 21 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,23] := hm 8 7 _ rfl

private theorem h201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-23] := hm 8 8 _ rfl

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,5] := hm 8 12 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-7,-17] := hm 8 17 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-58] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-59] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-60] := hm 8 22 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-57] := hm 9 11 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-58] := hm 9 12 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-59] := hm 9 13 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-25] := hm 9 16 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,23] := hm 9 18 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,5] := hm 9 20 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-7,-19] := hm 10 1 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-62] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-63] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-64] := hm 10 6 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-61] := hm 10 19 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-62] := hm 10 20 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-63] := hm 10 21 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,27] := hm 10 23 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-1,-27] := hm 11 0 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,23] := hm 11 5 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-7,-21] := hm 11 9 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-66] := hm 11 12 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 11 13 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-68] := hm 11 14 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-65] := hm 12 3 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-66] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-67] := hm 12 5 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-1,-29] := hm 12 8 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-3,-27] := hm 12 11 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-5,-25] := hm 12 14 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-7,-23] := hm 12 17 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-70] := hm 12 20 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-71] := hm 12 21 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-72] := hm 12 22 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-69] := hm 13 1 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26,-69] := hm 13 6 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,3] := hm 13 14 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-3,-29] := hm 13 16 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,27] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-5,-27] := hm 13 19 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,25] := hm 13 21 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-7,-25] := hm 13 22 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,74,75] := hm 13 23 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-74] := hm 14 1 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-75] := hm 14 2 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,6,73,75] := hm 14 3 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-73] := hm 14 9 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-74] := hm 14 10 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,5] := hm 14 11 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-5,-29] := hm 14 13 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,27] := hm 14 15 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-7,-27] := hm 14 16 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,6,77] := hm 14 17 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-77] := hm 14 19 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-76] := hm 14 22 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-7,-29] := hm 15 1 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h7 hm _s0 v0

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h17 hm _s0 v0

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h21 hm v0 _s0

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h30 hm v0 _s0

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,33] := by
  intro v0 v1
  have _s0 : ¬p 30 := fun arg => h369 hm arg
  have _s1 : ¬p 33 := fun arg => h370 hm arg
  exact h32 hm _s0 v0 v1 _s1

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h367 hm arg)
  exact h35 hm v0 _s0 _s1

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  exact h40 hm v0 _s0 v1

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h367 hm arg)
  exact h43 hm v0 v1 _s0

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-37] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h46 hm _s0 v0 v1

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h49 hm v0 _s0 v1

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  exact h52 hm v0 _s0 v1

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h367 hm arg)
  exact h58 hm v0 v1 _s0

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h61 hm _s0 v0 v1

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h62 hm _s0 v0 v1

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h69 hm v0 _s0 v1

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-39] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h70 hm v0 _s0 v1

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  exact h73 hm v0 _s0 v1

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h366 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h367 hm arg)
  exact h82 hm v0 _s0 _s1

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h85 hm _s0 v0 v1

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h86 hm _s0 v0 v1

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h384 hm arg)
  exact h87 hm _s0 v0 _s1

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h384 hm arg)
  exact h92 hm v0 v1 _s0

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h384 hm arg)
  exact h97 hm v0 v1 _s0

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h100 hm _s0 _s1 v0

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h390 hm arg
  exact h383 hm _s0 v0

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h101 hm _s0 _s1 v0

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h102 hm _s0 _s1 v0

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  exact h105 hm v0 _s0 v1

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h391 hm arg
  exact h107 hm v0 _s0

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h366 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,18,47,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 45 := fun arg => h395 hm arg
  exact h116 hm v0 v1 _s0 v2 v3

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h118 hm _s0 v0 v1

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h119 hm _s0 v0 v1

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,6,45,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 45 := fun arg => h395 hm arg
  exact h125 hm v0 v1 v2 _s0 v3

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,14,45,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 45 := fun arg => h395 hm arg
  exact h126 hm v0 v1 v2 _s0 v3

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,12,45,47] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 45 := fun arg => h395 hm arg
  exact h131 hm v0 v1 v2 _s0 v3

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-45] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-47] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  exact h137 hm v0 _s0 v1

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h391 hm arg
  exact h142 hm v0 _s0

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h366 hm arg)
  exact h146 hm v0 _s0 v1

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,20,50,52] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 50 := fun arg => h406 hm arg
  exact h148 hm v0 v1 v2 _s0 v3

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h149 hm _s0 v0 v1

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h151 hm _s0 v0 v1

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49,52] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 50 := fun arg => h406 hm arg
  exact h152 hm v0 v1 v2 _s0 v3

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,18,49,52] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 50 := fun arg => h406 hm arg
  exact h153 hm v0 v1 v2 _s0 v3

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,14,49,50] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 50 := fun arg => h406 hm arg
  exact h163 hm v0 v1 v2 v3 _s0

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-49] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h164 hm _s0 v0 v1

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-50] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h165 hm _s0 v0 v1

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  exact h169 hm v0 _s0 v1

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h391 hm arg
  exact h177 hm v0 _s0

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,22,54,55] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 55 := fun arg => h417 hm arg
  exact h180 hm v0 v1 v2 v3 _s0

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53,55] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 55 := fun arg => h417 hm arg
  exact h184 hm v0 v1 v2 v3 _s0

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,20,53,55] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 55 := fun arg => h417 hm arg
  exact h185 hm v0 v1 v2 v3 _s0

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,6,53,54] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 55 := fun arg => h417 hm arg
  exact h189 hm v0 v1 v2 v3 _s0

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,18,53,54] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 55 := fun arg => h417 hm arg
  exact h190 hm v0 v1 v2 v3 _s0

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  exact h201 hm v0 _s0 v1

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h366 hm arg)
  exact h210 hm v0 _s0 v1

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h213 hm _s0 v0 v1

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h214 hm _s0 v0 v1

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h215 hm _s0 v0 v1

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-57] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h228 hm _s0 v0 v1

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-58] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h229 hm _s0 v0 v1

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-59] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h230 hm _s0 v0 v1

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  exact h233 hm v0 _s0 v1

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h366 hm arg)
  exact h242 hm v0 _s0 v1

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-61] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h260 hm _s0 v0 v1

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-62] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h261 hm _s0 v0 v1

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-63] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h262 hm _s0 v0 v1

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  exact h265 hm v0 _s0 v1

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h366 hm arg)
  exact h274 hm v0 _s0 v1

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h277 hm _s0 v0 v1

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h278 hm _s0 v0 v1

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h279 hm _s0 v0 v1

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-65] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h292 hm _s0 v0 v1

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-66] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h293 hm _s0 v0 v1

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-67] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h294 hm _s0 v0 v1

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h365 hm arg)
  have _s1 : p 28 := Classical.byContradiction (fun arg => h368 hm arg)
  exact h297 hm v0 _s0 _s1

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h366 hm arg)
  exact h306 hm v0 _s0 v1

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h309 hm _s0 _s1 v0

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h310 hm _s0 _s1 v0

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h311 hm _s0 _s1 v0

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 71 := fun arg => h453 hm arg
  exact h450 hm _s0 v0

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h454 hm arg
  exact h14 hm v0 _s0

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h454 hm arg
  exact h200 hm v0 _s0

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h454 hm arg
  exact h235 hm v0 _s0

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h454 hm arg
  exact h270 hm v0 _s0

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h314 hm v0 v1 _s0

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h319 hm v0 v1 _s0

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-3] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h368 hm arg)
  exact h329 hm v0 v1 _s0

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-25] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h366 hm arg)
  exact h335 hm v0 _s0 v1

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-74] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h338 hm v0 _s0 v1

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-75] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h339 hm v0 _s0 v1

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-73] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h346 hm _s0 v0 v1

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-74] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h347 hm _s0 v0 v1

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-5] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h368 hm arg)
  exact h350 hm v0 v1 _s0

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-27] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h366 hm arg)
  exact h353 hm v0 _s0 v1

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-77] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h356 hm v0 _s0 v1

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-76] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h359 hm _s0 v0 v1

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h366 hm arg)
  have _s1 : p 28 := Classical.byContradiction (fun arg => h368 hm arg)
  exact h362 hm v0 _s0 _s1

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 69 := fun arg => h451 hm arg
  have _s1 : ¬p 70 := fun arg => h452 hm arg
  have _s2 : p 26 := Classical.byContradiction (fun arg => h352 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h469 hm arg v0
  have _s4 : ¬p 2 := fun arg => h300 hm _s0 arg _s2
  have _s5 : ¬p 31 := fun arg => h23 hm arg _s4
  have _s6 : ¬p 72 := fun arg => h327 hm arg _s4
  have _s7 : p 32 := Classical.byContradiction (fun arg => h371 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h26 hm _s7 arg)
  have _s9 : ¬p 24 := fun arg => h303 hm _s1 _s8 arg
  have _s10 : p 73 := Classical.byContradiction (fun arg => h332 hm arg _s8 _s2)
  have _s11 : ¬p 74 := fun arg => h334 hm arg _s9
  exact h340 hm _s10 _s3 _s6 _s11

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 76 := fun arg => h472 hm arg
  exact h468 hm _s0 v0

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h473 hm arg
  exact h16 hm v0 _s0

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h473 hm arg
  exact h264 hm v0 _s0

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h473 hm arg
  exact h331 hm v0 _s0

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 76 := fun arg => h472 hm arg
  have _s1 : ¬p 42 := fun arg => h393 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h348 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h354 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h79 hm _s1 _s2 arg
  have _s5 : ¬p 32 := fun arg => h27 hm arg _s3
  have _s6 : ¬p 35 := fun arg => h39 hm arg _s4
  have _s7 : p 31 := Classical.byContradiction (fun arg => h371 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h23 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h24 hm _s7 arg
  have _s10 : p 36 := Classical.byContradiction (fun arg => h374 hm arg _s8)
  exact h47 hm _s10 _s9 _s6

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 75 := fun arg => h477 hm arg
  exact h467 hm _s0 v0

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h478 hm arg
  exact h3 hm v0 _s0

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h478 hm arg
  exact h26 hm v0 _s0

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h478 hm arg
  exact h56 hm v0 _s0

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h478 hm arg
  exact h109 hm v0 _s0

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h478 hm arg
  exact h173 hm v0 _s0

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h478 hm arg
  exact h205 hm v0 _s0

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h478 hm arg
  exact h237 hm v0 _s0

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h480 hm arg
  exact h371 hm v0 _s0

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h486 hm arg)
  exact h23 hm _s0 v0

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h486 hm arg)
  exact h24 hm _s0 v0

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h487 hm arg)
  exact h374 hm v0 _s0

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h487 hm arg)
  have _s1 : ¬p 41 := fun arg => h392 hm arg
  exact h76 hm _s1 _s0 v0

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h487 hm arg)
  exact h461 hm v0 _s0

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 36 := Classical.byContradiction (fun arg => h489 hm arg)
  exact h375 hm v0 _s0

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : p 36 := Classical.byContradiction (fun arg => h489 hm arg)
  have _s1 : ¬p 3 := fun arg => h488 hm arg
  exact h47 hm _s0 _s1 v0

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h490 hm arg
  exact h9 hm v0 _s0

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h490 hm arg
  exact h51 hm v0 _s0

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h490 hm arg
  exact h145 hm v0 _s0

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 72 := Classical.byContradiction (fun arg => h491 hm arg)
  exact h465 hm v0 _s0

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75] := by
  intro v0
  have _s0 : p 72 := Classical.byContradiction (fun arg => h491 hm arg)
  have _s1 : ¬p 73 := fun arg => h476 hm arg
  have _s2 : ¬p 3 := fun arg => h488 hm arg
  exact h336 hm _s0 _s2 _s1 v0

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h492 hm arg
  have _s1 : ¬p 37 := fun arg => h495 hm arg
  have _s2 : ¬p 39 := fun arg => h481 hm arg
  exact h64 hm v0 _s0 _s1 _s2

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h493 hm arg)
  exact h39 hm _s0 v0

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : p 74 := Classical.byContradiction (fun arg => h498 hm arg)
  exact h334 hm _s0 v0

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 38 := fun arg => h499 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h500 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h487 hm arg)
  exact h55 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h502 hm)

theorem decoded : (numeric data).relabel (decode 3 10) = specification 3 10 [] := by rfl

theorem covered : (specification 3 10 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 10) unsat

#print axioms covered

end Green28R06.Pair03x10

