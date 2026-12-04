import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x06

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [2],
   [12],
   [-14,13],
   [-16,15],
   [-18,17],
   [-20,19],
   [-22,21],
   [-24,23],
   [-26,25],
   [14],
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
   [-30,7],
   [-30,-8],
   [30,-7,8],
   [-31,9],
   [-31,-10],
   [31,-9,10],
   [-32,11],
   [-32,-12],
   [32,-11,12],
   [27,28,29,30,31,32],
   [-33,1],
   [-33,13],
   [33,-1,-13],
   [-33,2],
   [-33,14],
   [-34,1],
   [-34,15],
   [34,-1,-15],
   [-35,3],
   [-35,13],
   [35,-3,-13],
   [-34,2,35]]

private def chunk2 : List (List Int) :=
  [[-34,16,35],
   [-2,-16,-35],
   [-35,4,34],
   [-35,14,34],
   [-4,-14,-34],
   [-36,1],
   [-36,17],
   [36,-1,-17],
   [-37,3],
   [-37,15],
   [37,-3,-15],
   [-38,5],
   [-38,13],
   [38,-5,-13],
   [-36,2,37,38],
   [-36,18,37,38],
   [-2,-18,-37],
   [-2,-18,-38],
   [-37,4,36,38],
   [-37,16,36,38],
   [-4,-16,-36],
   [-4,-16,-38],
   [-38,6,36,37],
   [-38,14,36,37]]

private def chunk3 : List (List Int) :=
  [[-6,-14,-36],
   [-6,-14,-37],
   [-39,1],
   [-39,19],
   [39,-1,-19],
   [-40,3],
   [-40,17],
   [40,-3,-17],
   [-41,5],
   [-41,15],
   [41,-5,-15],
   [-42,7],
   [-42,13],
   [42,-7,-13],
   [-39,2,40,41,42],
   [-39,20,40,41,42],
   [-2,-20,-40],
   [-2,-20,-41],
   [-2,-20,-42],
   [-40,4,39,41,42],
   [-40,18,39,41,42],
   [-4,-18,-39],
   [-4,-18,-41],
   [-4,-18,-42]]

private def chunk4 : List (List Int) :=
  [[-41,6,39,40,42],
   [-41,16,39,40,42],
   [-6,-16,-39],
   [-6,-16,-40],
   [-6,-16,-42],
   [-42,8,39,40,41],
   [-42,14,39,40,41],
   [-8,-14,-39],
   [-8,-14,-40],
   [-8,-14,-41],
   [-43,1],
   [-43,21],
   [43,-1,-21],
   [-44,3],
   [-44,19],
   [44,-3,-19],
   [-45,5],
   [-45,17],
   [45,-5,-17],
   [-46,7],
   [-46,15],
   [46,-7,-15],
   [-47,9],
   [-47,13]]

private def chunk5 : List (List Int) :=
  [[47,-9,-13],
   [-43,2,44,45,46,47],
   [-43,22,44,45,46,47],
   [-2,-22,-44],
   [-2,-22,-45],
   [-2,-22,-46],
   [-2,-22,-47],
   [-44,4,43,45,46,47],
   [-44,20,43,45,46,47],
   [-4,-20,-43],
   [-4,-20,-45],
   [-4,-20,-46],
   [-4,-20,-47],
   [-45,6,43,44,46,47],
   [-45,18,43,44,46,47],
   [-6,-18,-43],
   [-6,-18,-44],
   [-6,-18,-46],
   [-6,-18,-47],
   [-46,8,43,44,45,47],
   [-46,16,43,44,45,47],
   [-8,-16,-43],
   [-8,-16,-44],
   [-8,-16,-45]]

private def chunk6 : List (List Int) :=
  [[-8,-16,-47],
   [-47,10,43,44,45,46],
   [-47,14,43,44,45,46],
   [-10,-14,-43],
   [-10,-14,-44],
   [-10,-14,-45],
   [-10,-14,-46],
   [-48,1],
   [-48,23],
   [48,-1,-23],
   [-49,3],
   [-49,21],
   [49,-3,-21],
   [-50,5],
   [-50,19],
   [50,-5,-19],
   [-51,7],
   [-51,17],
   [51,-7,-17],
   [-52,9],
   [-52,15],
   [52,-9,-15],
   [-53,11],
   [-53,13]]

private def chunk7 : List (List Int) :=
  [[53,-11,-13],
   [-48,2,49,50,51,52,53],
   [-48,24,49,50,51,52,53],
   [-2,-24,-49],
   [-2,-24,-50],
   [-2,-24,-51],
   [-2,-24,-52],
   [-2,-24,-53],
   [-49,4,48,50,51,52,53],
   [-49,22,48,50,51,52,53],
   [-4,-22,-48],
   [-4,-22,-50],
   [-4,-22,-51],
   [-4,-22,-52],
   [-4,-22,-53],
   [-50,6,48,49,51,52,53],
   [-50,20,48,49,51,52,53],
   [-6,-20,-48],
   [-6,-20,-49],
   [-6,-20,-51],
   [-6,-20,-52],
   [-6,-20,-53],
   [-51,8,48,49,50,52,53],
   [-51,18,48,49,50,52,53]]

private def chunk8 : List (List Int) :=
  [[-8,-18,-48],
   [-8,-18,-49],
   [-8,-18,-50],
   [-8,-18,-52],
   [-8,-18,-53],
   [-52,10,48,49,50,51,53],
   [-52,16,48,49,50,51,53],
   [-10,-16,-48],
   [-10,-16,-49],
   [-10,-16,-50],
   [-10,-16,-51],
   [-10,-16,-53],
   [-53,12,48,49,50,51,52],
   [-53,14,48,49,50,51,52],
   [-12,-14,-48],
   [-12,-14,-49],
   [-12,-14,-50],
   [-12,-14,-51],
   [-12,-14,-52],
   [-54,1],
   [-54,25],
   [54,-1,-25],
   [-55,3],
   [-55,23]]

private def chunk9 : List (List Int) :=
  [[55,-3,-23],
   [-56,5],
   [-56,21],
   [56,-5,-21],
   [-57,7],
   [-57,19],
   [57,-7,-19],
   [-58,9],
   [-58,17],
   [58,-9,-17],
   [-59,11],
   [-59,15],
   [59,-11,-15],
   [-54,2,55,56,57,58,59],
   [-54,26,55,56,57,58,59],
   [-2,-26,-55],
   [-2,-26,-56],
   [-2,-26,-57],
   [-2,-26,-58],
   [-2,-26,-59],
   [-55,4,54,56,57,58,59],
   [-55,24,54,56,57,58,59],
   [-4,-24,-54],
   [-4,-24,-56]]

private def chunk10 : List (List Int) :=
  [[-4,-24,-57],
   [-4,-24,-58],
   [-4,-24,-59],
   [-56,6,54,55,57,58,59],
   [-56,22,54,55,57,58,59],
   [-6,-22,-54],
   [-6,-22,-55],
   [-6,-22,-57],
   [-6,-22,-58],
   [-6,-22,-59],
   [-57,8,54,55,56,58,59],
   [-57,20,54,55,56,58,59],
   [-8,-20,-54],
   [-8,-20,-55],
   [-8,-20,-56],
   [-8,-20,-58],
   [-8,-20,-59],
   [-58,10,54,55,56,57,59],
   [-58,18,54,55,56,57,59],
   [-10,-18,-54],
   [-10,-18,-55],
   [-10,-18,-56],
   [-10,-18,-57],
   [-10,-18,-59]]

private def chunk11 : List (List Int) :=
  [[-59,12,54,55,56,57,58],
   [-59,16,54,55,56,57,58],
   [-12,-16,-54],
   [-12,-16,-55],
   [-12,-16,-56],
   [-12,-16,-57],
   [-12,-16,-58],
   [-60,3],
   [-60,25],
   [60,-3,-25],
   [-61,5],
   [-61,23],
   [61,-5,-23],
   [-62,7],
   [-62,21],
   [62,-7,-21],
   [-63,9],
   [-63,19],
   [63,-9,-19],
   [-64,11],
   [-64,17],
   [64,-11,-17],
   [-60,4,61,62,63,64],
   [-60,26,61,62,63,64]]

private def chunk12 : List (List Int) :=
  [[-4,-26,-61],
   [-4,-26,-62],
   [-4,-26,-63],
   [-4,-26,-64],
   [-61,6,60,62,63,64],
   [-61,24,60,62,63,64],
   [-6,-24,-60],
   [-6,-24,-62],
   [-6,-24,-63],
   [-6,-24,-64],
   [-62,8,60,61,63,64],
   [-62,22,60,61,63,64],
   [-8,-22,-60],
   [-8,-22,-61],
   [-8,-22,-63],
   [-8,-22,-64],
   [-63,10,60,61,62,64],
   [-63,20,60,61,62,64],
   [-10,-20,-60],
   [-10,-20,-61],
   [-10,-20,-62],
   [-10,-20,-64],
   [-64,12,60,61,62,63],
   [-64,18,60,61,62,63]]

private def chunk13 : List (List Int) :=
  [[-12,-18,-60],
   [-12,-18,-61],
   [-12,-18,-62],
   [-12,-18,-63],
   [-65,5],
   [-65,25],
   [65,-5,-25],
   [-66,7],
   [-66,23],
   [66,-7,-23],
   [-67,9],
   [-67,21],
   [67,-9,-21],
   [-68,11],
   [-68,19],
   [68,-11,-19],
   [-65,6,66,67,68],
   [-65,26,66,67,68],
   [-6,-26,-66],
   [-6,-26,-67],
   [-6,-26,-68],
   [-66,8,65,67,68],
   [-66,24,65,67,68],
   [-8,-24,-65]]

private def chunk14 : List (List Int) :=
  [[-8,-24,-67],
   [-8,-24,-68],
   [-67,10,65,66,68],
   [-67,22,65,66,68],
   [-10,-22,-65],
   [-10,-22,-66],
   [-10,-22,-68],
   [-68,12,65,66,67],
   [-68,20,65,66,67],
   [-12,-20,-65],
   [-12,-20,-66],
   [-12,-20,-67],
   [-69,7],
   [-69,25],
   [69,-7,-25],
   [-70,9],
   [-70,23],
   [70,-9,-23],
   [-71,11],
   [-71,21],
   [71,-11,-21],
   [-69,8,70,71],
   [-69,26,70,71],
   [-8,-26,-70]]

private def chunk15 : List (List Int) :=
  [[-8,-26,-71],
   [-70,10,69,71],
   [-70,24,69,71],
   [-10,-24,-69],
   [-10,-24,-71],
   [-71,12,69,70],
   [-71,22,69,70],
   [-12,-22,-69],
   [-12,-22,-70],
   [-72,9],
   [-72,25],
   [72,-9,-25],
   [-73,11],
   [-73,23],
   [73,-11,-23],
   [-72,10,73],
   [-72,26,73],
   [-10,-26,-73],
   [-73,12,72],
   [-73,24,72],
   [-12,-24,-72],
   [-74,11],
   [-74,25],
   [74,-11,-25]]

private def chunk16 : List (List Int) :=
  [[-74,12],
   [-74,26]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,-2] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,3] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-4] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,5] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-6] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,7] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-8] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,9] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-10] := hm 1 6 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-12] := hm 1 9 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,28,29,30,31,32] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-1,-13] := hm 1 14 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,15] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-1,-15] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-3,-13] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-35] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,4,34] := hm 2 2 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-34] := hm 2 4 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,17] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-1,-17] := hm 2 7 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,15] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,5] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-5,-13] := hm 2 13 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-37] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-38] := hm 2 17 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,6,36,37] := hm 2 22 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-36] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-37] := hm 3 1 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,19] := hm 3 3 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-19] := hm 3 4 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,17] := hm 3 6 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,15] := hm 3 9 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-7,-13] := hm 3 13 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-40] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-41] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-42] := hm 3 18 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,8,39,40,41] := hm 4 5 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-39] := hm 4 7 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-40] := hm 4 8 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-41] := hm 4 9 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-21] := hm 4 12 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,19] := hm 4 14 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,5] := hm 4 16 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,15] := hm 4 20 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,9] := hm 4 22 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-9,-13] := hm 5 0 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-44] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-45] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-46] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-47] := hm 5 6 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-43] := hm 6 3 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-44] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-45] := hm 6 5 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-46] := hm 6 6 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-23] := hm 6 9 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-5,-19] := hm 6 15 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-7,-17] := hm 6 18 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-11,-13] := hm 7 0 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-49] := hm 7 3 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-50] := hm 7 4 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-51] := hm 7 5 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-52] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-53] := hm 7 7 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-53] := hm 7 14 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-53] := hm 7 21 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-53] := hm 8 4 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-53] := hm 8 11 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-48] := hm 8 14 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-49] := hm 8 15 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-50] := hm 8 16 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-51] := hm 8 17 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-52] := hm 8 18 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-25] := hm 8 21 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,23] := hm 8 23 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-5,-21] := hm 9 3 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-7,-19] := hm 9 6 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-9,-17] := hm 9 9 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-11,-15] := hm 9 12 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-56] := hm 9 16 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-57] := hm 9 17 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-58] := hm 9 18 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-59] := hm 9 19 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-22,-54] := hm 10 5 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-54] := hm 10 12 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-54] := hm 10 19 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-3,-25] := hm 11 9 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,23] := hm 11 11 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,9] := hm 11 16 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,17] := hm 11 20 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-11,-17] := hm 11 21 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,4,61,62,63,64] := hm 11 22 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-62] := hm 12 1 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-63] := hm 12 2 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-64] := hm 12 3 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,8,60,61,63,64] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,22,60,61,63,64] := hm 12 11 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,10,60,61,62,64] := hm 12 16 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,20,60,61,62,64] := hm 12 17 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,18,60,61,62,63] := hm 12 23 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-60] := hm 13 0 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-62] := hm 13 2 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-63] := hm 13 3 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,5] := hm 13 4 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-5,-25] := hm 13 6 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,23] := hm 13 8 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,9] := hm 13 10 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,19] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-11,-19] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,66,67,68] := hm 13 16 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26,-67] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26,-68] := hm 13 20 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,10,65,66,68] := hm 14 2 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,65,66,68] := hm 14 3 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,20,65,66,67] := hm 14 8 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-65] := hm 14 9 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-67] := hm 14 11 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-7,-25] := hm 14 14 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,23] := hm 14 16 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,21] := hm 14 19 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-11,-21] := hm 14 20 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,70,71] := hm 14 21 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-71] := hm 15 0 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,69,70] := hm 15 6 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-69] := hm 15 7 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,9] := hm 15 9 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-9,-25] := hm 15 11 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,23] := hm 15 13 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,10,73] := hm 15 15 _ rfl

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-11,-25] := hm 15 23 _ rfl

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h9 hm _s0 v0

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h15 hm _s0 v0

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h19 hm v0 _s0

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h34 hm v0 _s0

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,29,30,31] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 26 := fun arg => h391 hm arg
  have _s1 : ¬p 31 := fun arg => h392 hm arg
  exact h36 hm _s0 v0 v1 v2 v3 _s1

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h387 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h389 hm arg)
  exact h39 hm v0 _s0 _s1

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h387 hm arg)
  exact h44 hm v0 _s0 v1

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h389 hm arg)
  exact h47 hm v0 v1 _s0

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-35] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h50 hm _s0 v0 v1

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h53 hm v0 _s0 v1

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h387 hm arg)
  exact h56 hm v0 _s0 v1

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h389 hm arg)
  exact h62 hm v0 v1 _s0

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-37] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h65 hm _s0 v0 v1

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-38] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h66 hm _s0 v0 v1

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h73 hm v0 _s0 v1

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-37] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h74 hm v0 _s0 v1

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h387 hm arg)
  exact h77 hm v0 _s0 v1

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h389 hm arg)
  exact h86 hm v0 v1 _s0

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h89 hm _s0 v0 v1

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h90 hm _s0 v0 v1

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h91 hm _s0 v0 v1

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-39] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h104 hm v0 _s0 v1

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h105 hm v0 _s0 v1

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-41] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h106 hm v0 _s0 v1

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h387 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h389 hm arg)
  exact h121 hm v0 v1 _s0

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h124 hm _s0 v0 v1

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h125 hm _s0 v0 v1

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h126 hm _s0 v0 v1

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h127 hm _s0 v0 v1

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-43] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h148 hm v0 _s0 v1

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-44] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h149 hm v0 _s0 v1

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-45] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h150 hm v0 _s0 v1

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-46] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h151 hm v0 _s0 v1

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h387 hm arg)
  exact h154 hm v0 _s0 v1

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h388 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h389 hm arg)
  exact h169 hm v0 _s0 _s1

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h172 hm _s0 v0 v1

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h173 hm _s0 v0 v1

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h174 hm _s0 v0 v1

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h175 hm _s0 v0 v1

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 52 := Classical.byContradiction (fun arg => h424 hm arg)
  exact h176 hm _s0 v0 _s1

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 52 := Classical.byContradiction (fun arg => h424 hm arg)
  exact h183 hm v0 v1 _s0

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 52 := Classical.byContradiction (fun arg => h424 hm arg)
  exact h190 hm v0 v1 _s0

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 52 := Classical.byContradiction (fun arg => h424 hm arg)
  exact h197 hm v0 v1 _s0

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 52 := Classical.byContradiction (fun arg => h424 hm arg)
  exact h204 hm v0 v1 _s0

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h207 hm _s0 _s1 v0

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 47 := fun arg => h434 hm arg
  exact h423 hm _s0 v0

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h208 hm _s0 _s1 v0

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h209 hm _s0 _s1 v0

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h210 hm _s0 _s1 v0

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h211 hm _s0 _s1 v0

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h387 hm arg)
  have _s1 : p 24 := Classical.byContradiction (fun arg => h390 hm arg)
  exact h214 hm v0 _s0 _s1

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h435 hm arg
  exact h216 hm v0 _s0

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h388 hm arg)
  exact h229 hm v0 _s0 v1

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h233 hm _s0 _s1 v0

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h234 hm _s0 _s1 v0

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h235 hm _s0 _s1 v0

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h236 hm _s0 _s1 v0

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 58 := fun arg => h446 hm arg
  exact h442 hm _s0 v0

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h447 hm arg
  exact h10 hm v0 _s0

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h447 hm arg
  exact h43 hm v0 _s0

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h447 hm arg
  exact h58 hm v0 _s0

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h447 hm arg
  exact h82 hm v0 _s0

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h447 hm arg
  exact h117 hm v0 _s0

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-22] := by
  intro v0 v1
  have _s0 : p 53 := Classical.byContradiction (fun arg => h440 hm arg)
  exact h246 hm v0 v1 _s0

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20] := by
  intro v0 v1
  have _s0 : p 53 := Classical.byContradiction (fun arg => h440 hm arg)
  exact h253 hm v0 v1 _s0

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18] := by
  intro v0 v1
  have _s0 : p 53 := Classical.byContradiction (fun arg => h440 hm arg)
  exact h260 hm v0 v1 _s0

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-3] := by
  intro v0 v1
  have _s0 : p 24 := Classical.byContradiction (fun arg => h390 hm arg)
  exact h274 hm v0 v1 _s0

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h435 hm arg
  exact h276 hm v0 _s0

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h388 hm arg)
  exact h286 hm v0 _s0 v1

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,4,62,63,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 60 := fun arg => h457 hm arg
  exact h287 hm v0 v1 _s0 v2 v3 v4

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-62] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h290 hm v0 _s0 v1

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-63] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h291 hm v0 _s0 v1

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-64] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h292 hm v0 _s0 v1

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,8,60,63,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 60 := fun arg => h457 hm arg
  exact h299 hm v0 v1 v2 _s0 v3 v4

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,22,60,63,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 60 := fun arg => h457 hm arg
  exact h300 hm v0 v1 v2 _s0 v3 v4

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,10,60,62,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 60 := fun arg => h457 hm arg
  exact h305 hm v0 v1 v2 _s0 v3 v4

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,20,60,62,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 60 := fun arg => h457 hm arg
  exact h306 hm v0 v1 v2 _s0 v3 v4

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,18,60,62,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 60 := fun arg => h457 hm arg
  exact h312 hm v0 v1 v2 _s0 v3 v4

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-60] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h313 hm _s0 v0 v1

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-62] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h315 hm _s0 v0 v1

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-63] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h316 hm _s0 v0 v1

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-5] := by
  intro v0 v1
  have _s0 : p 24 := Classical.byContradiction (fun arg => h390 hm arg)
  exact h319 hm v0 v1 _s0

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h435 hm arg
  exact h321 hm v0 _s0

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h388 hm arg)
  exact h328 hm v0 _s0 v1

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,67,68] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 65 := fun arg => h472 hm arg
  exact h329 hm v0 v1 _s0 v2 v3

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-67] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h332 hm v0 _s0 v1

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-68] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h333 hm v0 _s0 v1

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,10,65,68] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 65 := fun arg => h472 hm arg
  exact h339 hm v0 v1 v2 _s0 v3

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,65,68] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 65 := fun arg => h472 hm arg
  exact h340 hm v0 v1 v2 _s0 v3

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,20,65,67] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 65 := fun arg => h472 hm arg
  exact h345 hm v0 v1 v2 _s0 v3

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-65] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h346 hm _s0 v0 v1

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-67] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h348 hm _s0 v0 v1

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-7] := by
  intro v0 v1
  have _s0 : p 24 := Classical.byContradiction (fun arg => h390 hm arg)
  exact h351 hm v0 v1 _s0

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h435 hm arg
  exact h353 hm v0 _s0

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h388 hm arg)
  exact h357 hm v0 _s0 v1

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,71] := by
  intro v0 v1 v2
  have _s0 : ¬p 69 := fun arg => h483 hm arg
  exact h358 hm v0 v1 _s0 v2

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-71] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h361 hm v0 _s0 v1

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,69] := by
  intro v0 v1 v2
  have _s0 : ¬p 69 := fun arg => h483 hm arg
  exact h367 hm v0 v1 v2 _s0

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-69] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h368 hm _s0 v0 v1

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-9] := by
  intro v0 v1
  have _s0 : p 24 := Classical.byContradiction (fun arg => h390 hm arg)
  exact h372 hm v0 v1 _s0

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h435 hm arg
  exact h374 hm v0 _s0

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,10] := by
  intro v0 v1
  have _s0 : ¬p 72 := fun arg => h490 hm arg
  exact h376 hm v0 v1 _s0

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h388 hm arg)
  have _s1 : p 24 := Classical.byContradiction (fun arg => h390 hm arg)
  exact h384 hm v0 _s0 _s1

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : ¬p 33 := fun arg => h449 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h21 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h22 hm v0 arg
  have _s3 : p 34 := Classical.byContradiction (fun arg => h396 hm arg _s1)
  exact h51 hm _s3 _s2 _s0

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,36] := by
  intro v0 v1
  have _s0 : ¬p 36 := fun arg => h450 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h24 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h25 hm v0 arg
  have _s3 : p 37 := Classical.byContradiction (fun arg => h400 hm arg _s1)
  exact h71 hm _s3 _s2 v1 _s0

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 57 := fun arg => h445 hm arg
  have _s1 : ¬p 27 := fun arg => h493 hm arg
  have _s2 : p 8 := Classical.byContradiction (fun arg => h370 hm v0 arg)
  have _s3 : p 9 := Classical.byContradiction (fun arg => h491 hm v0 arg)
  have _s4 : ¬p 16 := fun arg => h226 hm _s0 _s2 arg
  have _s5 : ¬p 30 := fun arg => h31 hm arg _s3
  have _s6 : ¬p 42 := fun arg => h419 hm _s3 arg
  have _s7 : ¬p 35 := fun arg => h55 hm arg _s4
  have _s8 : ¬p 20 := fun arg => h413 hm _s6 arg
  have _s9 : ¬p 70 := fun arg => h356 hm arg _s8
  have _s10 : ¬p 28 := fun arg => h494 hm arg _s7
  have _s11 : p 29 := Classical.byContradiction (fun arg => h393 hm _s1 _s10 arg _s5)
  have _s12 : p 6 := Classical.byContradiction (fun arg => h27 hm _s11 arg)
  have _s13 : ¬p 7 := fun arg => h28 hm _s11 arg
  have _s14 : p 68 := Classical.byContradiction (fun arg => h482 hm arg _s12)
  exact h485 hm _s14 _s13 _s9

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : ¬p 71 := fun arg => h495 hm arg
  exact h489 hm _s0 v0

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h496 hm arg
  exact h5 hm v0 _s0

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h496 hm arg
  exact h30 hm v0 _s0

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h496 hm arg
  exact h119 hm v0 _s0

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h496 hm arg
  exact h281 hm v0 _s0

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h496 hm arg
  exact h323 hm v0 _s0

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 49 := fun arg => h437 hm arg
  have _s1 : ¬p 55 := fun arg => h443 hm arg
  have _s2 : ¬p 66 := fun arg => h501 hm arg
  have _s3 : ¬p 30 := fun arg => h498 hm arg
  have _s4 : ¬p 27 := fun arg => h493 hm arg
  have _s5 : ¬p 18 := fun arg => h160 hm _s0 v0 arg
  have _s6 : ¬p 20 := fun arg => h220 hm _s1 v0 arg
  have _s7 : p 64 := Classical.byContradiction (fun arg => h471 hm arg v0)
  have _s8 : ¬p 67 := fun arg => h327 hm arg _s5
  have _s9 : ¬p 70 := fun arg => h356 hm arg _s6
  have _s10 : p 5 := Classical.byContradiction (fun arg => h474 hm _s7 arg _s2 _s8)
  have _s11 : ¬p 28 := fun arg => h25 hm arg _s10
  have _s12 : p 29 := Classical.byContradiction (fun arg => h393 hm _s4 _s11 arg _s3)
  have _s13 : p 6 := Classical.byContradiction (fun arg => h27 hm _s12 arg)
  have _s14 : ¬p 7 := fun arg => h28 hm _s12 arg
  have _s15 : p 68 := Classical.byContradiction (fun arg => h482 hm arg _s13)
  exact h485 hm _s15 _s14 _s9

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h502 hm arg
  exact h3 hm v0 _s0

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h502 hm arg
  exact h24 hm v0 _s0

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h502 hm arg
  exact h60 hm v0 _s0

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h502 hm arg
  exact h113 hm v0 _s0

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h502 hm arg
  exact h317 hm v0 _s0

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h504 hm arg
  have _s1 : ¬p 27 := fun arg => h493 hm arg
  have _s2 : ¬p 30 := fun arg => h498 hm arg
  exact h393 hm _s1 _s0 v0 _s2

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h508 hm arg)
  exact h27 hm _s0 v0

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h508 hm arg)
  exact h28 hm _s0 v0

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h509 hm arg)
  exact h406 hm v0 _s0

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h509 hm arg)
  have _s1 : ¬p 50 := fun arg => h438 hm arg
  exact h163 hm _s1 _s0 v0

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h509 hm arg)
  have _s1 : ¬p 56 := fun arg => h444 hm arg
  exact h223 hm _s1 _s0 v0

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h509 hm arg)
  exact h482 hm v0 _s0

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h511 hm arg)
  exact h409 hm v0 _s0

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h512 hm arg
  exact h11 hm v0 _s0

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h512 hm arg
  exact h55 hm v0 _s0

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h512 hm arg
  exact h79 hm v0 _s0

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h512 hm arg
  exact h285 hm v0 _s0

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h513 hm arg
  exact h76 hm v0 _s0

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h513 hm arg
  exact h111 hm v0 _s0

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h513 hm arg
  exact h327 hm v0 _s0

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71] := by
  intro v0
  have _s0 : p 68 := Classical.byContradiction (fun arg => h514 hm arg)
  have _s1 : ¬p 7 := fun arg => h510 hm arg
  exact h485 hm _s0 _s1 v0

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : p 68 := Classical.byContradiction (fun arg => h514 hm arg)
  exact h488 hm v0 _s0

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 38 := fun arg => h520 hm arg
  have _s1 : ¬p 39 := fun arg => h518 hm arg
  have _s2 : ¬p 7 := fun arg => h510 hm arg
  have _s3 : p 41 := Classical.byContradiction (fun arg => h511 hm arg)
  have _s4 : ¬p 40 := fun arg => h451 hm arg
  exact h102 hm _s3 _s2 _s0 _s1 _s4

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h525 hm)

theorem decoded : (numeric data).relabel (decode 5 6) = specification 5 6 [] := by rfl

theorem covered : (specification 5 6 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 6) unsat

#print axioms covered

end Green28R06.Pair05x06

