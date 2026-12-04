import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x07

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
   [-22,21],
   [-24,23],
   [-26,25],
   [12],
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
   [27,28,29,30,31],
   [-32,1],
   [-32,11],
   [32,-1,-11],
   [-32,2],
   [-32,12],
   [-33,1],
   [-33,13],
   [33,-1,-13],
   [-34,3],
   [-34,11],
   [34,-3,-11],
   [-33,2,34],
   [-33,14,34],
   [-2,-14,-34],
   [-34,4,33]]

private def chunk2 : List (List Int) :=
  [[-34,12,33],
   [-4,-12,-33],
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
   [-2,-16,-36],
   [-2,-16,-37],
   [-36,4,35,37],
   [-36,14,35,37],
   [-4,-14,-35],
   [-4,-14,-37],
   [-37,6,35,36],
   [-37,12,35,36],
   [-6,-12,-35],
   [-6,-12,-36],
   [-38,1]]

private def chunk3 : List (List Int) :=
  [[-38,17],
   [38,-1,-17],
   [-39,3],
   [-39,15],
   [39,-3,-15],
   [-40,5],
   [-40,13],
   [40,-5,-13],
   [-41,7],
   [-41,11],
   [41,-7,-11],
   [-38,2,39,40,41],
   [-38,18,39,40,41],
   [-2,-18,-39],
   [-2,-18,-40],
   [-2,-18,-41],
   [-39,4,38,40,41],
   [-39,16,38,40,41],
   [-4,-16,-38],
   [-4,-16,-40],
   [-4,-16,-41],
   [-40,6,38,39,41],
   [-40,14,38,39,41],
   [-6,-14,-38]]

private def chunk4 : List (List Int) :=
  [[-6,-14,-39],
   [-6,-14,-41],
   [-41,8,38,39,40],
   [-41,12,38,39,40],
   [-8,-12,-38],
   [-8,-12,-39],
   [-8,-12,-40],
   [-42,1],
   [-42,19],
   [42,-1,-19],
   [-43,3],
   [-43,17],
   [43,-3,-17],
   [-44,5],
   [-44,15],
   [44,-5,-15],
   [-45,7],
   [-45,13],
   [45,-7,-13],
   [-46,9],
   [-46,11],
   [46,-9,-11],
   [-42,2,43,44,45,46],
   [-42,20,43,44,45,46]]

private def chunk5 : List (List Int) :=
  [[-2,-20,-43],
   [-2,-20,-44],
   [-2,-20,-45],
   [-2,-20,-46],
   [-43,4,42,44,45,46],
   [-43,18,42,44,45,46],
   [-4,-18,-42],
   [-4,-18,-44],
   [-4,-18,-45],
   [-4,-18,-46],
   [-44,6,42,43,45,46],
   [-44,16,42,43,45,46],
   [-6,-16,-42],
   [-6,-16,-43],
   [-6,-16,-45],
   [-6,-16,-46],
   [-45,8,42,43,44,46],
   [-45,14,42,43,44,46],
   [-8,-14,-42],
   [-8,-14,-43],
   [-8,-14,-44],
   [-8,-14,-46],
   [-46,10,42,43,44,45],
   [-46,12,42,43,44,45]]

private def chunk6 : List (List Int) :=
  [[-10,-12,-42],
   [-10,-12,-43],
   [-10,-12,-44],
   [-10,-12,-45],
   [-47,1],
   [-47,21],
   [47,-1,-21],
   [-48,3],
   [-48,19],
   [48,-3,-19],
   [-49,5],
   [-49,17],
   [49,-5,-17],
   [-50,7],
   [-50,15],
   [50,-7,-15],
   [-51,9],
   [-51,13],
   [51,-9,-13],
   [-47,2,48,49,50,51],
   [-47,22,48,49,50,51],
   [-2,-22,-48],
   [-2,-22,-49],
   [-2,-22,-50]]

private def chunk7 : List (List Int) :=
  [[-2,-22,-51],
   [-48,4,47,49,50,51],
   [-48,20,47,49,50,51],
   [-4,-20,-47],
   [-4,-20,-49],
   [-4,-20,-50],
   [-4,-20,-51],
   [-49,6,47,48,50,51],
   [-49,18,47,48,50,51],
   [-6,-18,-47],
   [-6,-18,-48],
   [-6,-18,-50],
   [-6,-18,-51],
   [-50,8,47,48,49,51],
   [-50,16,47,48,49,51],
   [-8,-16,-47],
   [-8,-16,-48],
   [-8,-16,-49],
   [-8,-16,-51],
   [-51,10,47,48,49,50],
   [-51,14,47,48,49,50],
   [-10,-14,-47],
   [-10,-14,-48],
   [-10,-14,-49]]

private def chunk8 : List (List Int) :=
  [[-10,-14,-50],
   [-52,1],
   [-52,23],
   [52,-1,-23],
   [-53,3],
   [-53,21],
   [53,-3,-21],
   [-54,5],
   [-54,19],
   [54,-5,-19],
   [-55,7],
   [-55,17],
   [55,-7,-17],
   [-56,9],
   [-56,15],
   [56,-9,-15],
   [-52,2,53,54,55,56],
   [-52,24,53,54,55,56],
   [-2,-24,-53],
   [-2,-24,-54],
   [-2,-24,-55],
   [-2,-24,-56],
   [-53,4,52,54,55,56],
   [-53,22,52,54,55,56]]

private def chunk9 : List (List Int) :=
  [[-4,-22,-52],
   [-4,-22,-54],
   [-4,-22,-55],
   [-4,-22,-56],
   [-54,6,52,53,55,56],
   [-54,20,52,53,55,56],
   [-6,-20,-52],
   [-6,-20,-53],
   [-6,-20,-55],
   [-6,-20,-56],
   [-55,8,52,53,54,56],
   [-55,18,52,53,54,56],
   [-8,-18,-52],
   [-8,-18,-53],
   [-8,-18,-54],
   [-8,-18,-56],
   [-56,10,52,53,54,55],
   [-56,16,52,53,54,55],
   [-10,-16,-52],
   [-10,-16,-53],
   [-10,-16,-54],
   [-10,-16,-55],
   [-57,1],
   [-57,25]]

private def chunk10 : List (List Int) :=
  [[57,-1,-25],
   [-58,3],
   [-58,23],
   [58,-3,-23],
   [-59,5],
   [-59,21],
   [59,-5,-21],
   [-60,7],
   [-60,19],
   [60,-7,-19],
   [-61,9],
   [-61,17],
   [61,-9,-17],
   [-57,2,58,59,60,61],
   [-57,26,58,59,60,61],
   [-2,-26,-58],
   [-2,-26,-59],
   [-2,-26,-60],
   [-2,-26,-61],
   [-58,4,57,59,60,61],
   [-58,24,57,59,60,61],
   [-4,-24,-57],
   [-4,-24,-59],
   [-4,-24,-60]]

private def chunk11 : List (List Int) :=
  [[-4,-24,-61],
   [-59,6,57,58,60,61],
   [-59,22,57,58,60,61],
   [-6,-22,-57],
   [-6,-22,-58],
   [-6,-22,-60],
   [-6,-22,-61],
   [-60,8,57,58,59,61],
   [-60,20,57,58,59,61],
   [-8,-20,-57],
   [-8,-20,-58],
   [-8,-20,-59],
   [-8,-20,-61],
   [-61,10,57,58,59,60],
   [-61,18,57,58,59,60],
   [-10,-18,-57],
   [-10,-18,-58],
   [-10,-18,-59],
   [-10,-18,-60],
   [-62,3],
   [-62,25],
   [62,-3,-25],
   [-63,5],
   [-63,23]]

private def chunk12 : List (List Int) :=
  [[63,-5,-23],
   [-64,7],
   [-64,21],
   [64,-7,-21],
   [-65,9],
   [-65,19],
   [65,-9,-19],
   [-62,4,63,64,65],
   [-62,26,63,64,65],
   [-4,-26,-63],
   [-4,-26,-64],
   [-4,-26,-65],
   [-63,6,62,64,65],
   [-63,24,62,64,65],
   [-6,-24,-62],
   [-6,-24,-64],
   [-6,-24,-65],
   [-64,8,62,63,65],
   [-64,22,62,63,65],
   [-8,-22,-62],
   [-8,-22,-63],
   [-8,-22,-65],
   [-65,10,62,63,64],
   [-65,20,62,63,64]]

private def chunk13 : List (List Int) :=
  [[-10,-20,-62],
   [-10,-20,-63],
   [-10,-20,-64],
   [-66,5],
   [-66,25],
   [66,-5,-25],
   [-67,7],
   [-67,23],
   [67,-7,-23],
   [-68,9],
   [-68,21],
   [68,-9,-21],
   [-66,6,67,68],
   [-66,26,67,68],
   [-6,-26,-67],
   [-6,-26,-68],
   [-67,8,66,68],
   [-67,24,66,68],
   [-8,-24,-66],
   [-8,-24,-68],
   [-68,10,66,67],
   [-68,22,66,67],
   [-10,-22,-66],
   [-10,-22,-67]]

private def chunk14 : List (List Int) :=
  [[-69,7],
   [-69,25],
   [69,-7,-25],
   [-70,9],
   [-70,23],
   [70,-9,-23],
   [-69,8,70],
   [-69,26,70],
   [-8,-26,-70],
   [-70,10,69],
   [-70,24,69],
   [-10,-24,-69],
   [-71,9],
   [-71,25],
   [71,-9,-25],
   [-71,10],
   [-71,26]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,-2] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,3] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-4] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,5] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-6] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,7] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-8] := hm 1 3 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-10] := hm 1 6 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,28,29,30,31] := hm 1 8 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-1,-11] := hm 1 11 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,13] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-1,-13] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-3,-11] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-34] := hm 1 22 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,4,33] := hm 1 23 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-33] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-1,-15] := hm 2 4 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,13] := hm 2 6 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-5,-11] := hm 2 10 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-36] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-37] := hm 2 14 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-35] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-36] := hm 2 22 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,17] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-1,-17] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,3] := hm 3 2 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-3,-15] := hm 3 4 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,13] := hm 3 6 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-7,-11] := hm 3 10 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-39] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-40] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-41] := hm 3 15 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,8,38,39,40] := hm 4 2 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-38] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-39] := hm 4 5 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-40] := hm 4 6 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-19] := hm 4 9 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-7,-13] := hm 4 18 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-9,-11] := hm 4 21 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-43] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-44] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-45] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-46] := hm 5 3 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-46] := hm 5 9 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-46] := hm 5 15 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-46] := hm 5 21 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-42] := hm 6 0 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-43] := hm 6 1 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-44] := hm 6 2 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-45] := hm 6 3 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-21] := hm 6 6 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,19] := hm 6 8 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,17] := hm 6 11 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,13] := hm 6 17 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-9,-13] := hm 6 18 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,22,48,49,50,51] := hm 6 20 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-49] := hm 6 22 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-50] := hm 6 23 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-51] := hm 7 0 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,6,47,48,50,51] := hm 7 7 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,18,47,48,50,51] := hm 7 8 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,8,47,48,49,51] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,16,47,48,49,51] := hm 7 14 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,14,47,48,49,50] := hm 7 20 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-47] := hm 7 21 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-49] := hm 7 23 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-50] := hm 8 0 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,23] := hm 8 2 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-23] := hm 8 3 _ rfl

private theorem h201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,19] := hm 8 8 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,17] := hm 8 11 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-9,-15] := hm 8 15 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,24,53,54,55,56] := hm 8 17 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-53] := hm 8 18 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-55] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-56] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,4,52,54,55,56] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,22,52,54,55,56] := hm 8 23 _ rfl

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,8,52,53,54,56] := hm 9 10 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,18,52,53,54,56] := hm 9 11 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,16,52,53,54,55] := hm 9 17 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-52] := hm 9 18 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-53] := hm 9 19 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-55] := hm 9 21 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-25] := hm 10 0 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-3,-23] := hm 10 3 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-5,-21] := hm 10 6 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,19] := hm 10 8 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-9,-17] := hm 10 12 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-58] := hm 10 15 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-59] := hm 10 16 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-61] := hm 10 18 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-24,-57] := hm 10 21 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-22,-57] := hm 11 3 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,3] := hm 11 19 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-3,-25] := hm 11 21 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,23] := hm 11 23 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-5,-23] := hm 12 0 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,7] := hm 12 1 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,19] := hm 12 5 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,4,63,64,65] := hm 12 7 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-63] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-64] := hm 12 10 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,62,64,65] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,24,62,64,65] := hm 12 13 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,8,62,63,65] := hm 12 17 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,22,62,63,65] := hm 12 18 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-5,-25] := hm 13 5 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,23] := hm 13 7 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,21] := hm 13 10 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-9,-21] := hm 13 11 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,6,67,68] := hm 13 12 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26,-67] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26,-68] := hm 13 15 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-66] := hm 13 22 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-67] := hm 13 23 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-7,-25] := hm 14 2 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,23] := hm 14 4 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-9,-23] := hm 14 5 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,70] := hm 14 6 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-70] := hm 14 8 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-69] := hm 14 11 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-9,-25] := hm 14 14 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h8 hm _s0 v0

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h15 hm _s0 v0

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h19 hm v0 _s0

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h31 hm v0 _s0

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,29,30] := by
  intro v0 v1 v2
  have _s0 : ¬p 26 := fun arg => h358 hm arg
  have _s1 : ¬p 30 := fun arg => h359 hm arg
  exact h33 hm _s0 v0 v1 v2 _s1

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h354 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h356 hm arg)
  exact h36 hm v0 _s0 _s1

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h354 hm arg)
  exact h41 hm v0 _s0 v1

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h356 hm arg)
  exact h44 hm v0 v1 _s0

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h47 hm _s0 v0 v1

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-33] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h50 hm v0 _s0 v1

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h354 hm arg)
  exact h53 hm v0 _s0 v1

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h356 hm arg)
  exact h59 hm v0 v1 _s0

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-36] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h62 hm _s0 v0 v1

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-37] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h63 hm _s0 v0 v1

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-35] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h70 hm v0 _s0 v1

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h71 hm v0 _s0 v1

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h354 hm arg)
  exact h74 hm v0 _s0 v1

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h356 hm arg)
  exact h83 hm v0 v1 _s0

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h86 hm _s0 v0 v1

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h87 hm _s0 v0 v1

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h88 hm _s0 v0 v1

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h101 hm v0 _s0 v1

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-39] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h102 hm v0 _s0 v1

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h103 hm v0 _s0 v1

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h354 hm arg)
  exact h106 hm v0 _s0 v1

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h355 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h356 hm arg)
  exact h118 hm v0 _s0 _s1

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h121 hm _s0 v0 v1

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h122 hm _s0 v0 v1

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h123 hm _s0 v0 v1

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h381 hm arg)
  exact h124 hm _s0 v0 _s1

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h381 hm arg)
  exact h130 hm v0 v1 _s0

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h381 hm arg)
  exact h136 hm v0 v1 _s0

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h381 hm arg)
  exact h142 hm v0 v1 _s0

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h145 hm _s0 _s1 v0

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 41 := fun arg => h389 hm arg
  exact h380 hm _s0 v0

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h146 hm _s0 _s1 v0

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h147 hm _s0 _s1 v0

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h148 hm _s0 _s1 v0

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h354 hm arg)
  exact h151 hm v0 _s0 v1

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h390 hm arg
  exact h153 hm v0 _s0

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h355 hm arg)
  exact h163 hm v0 _s0 v1

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,22,49,50,51] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 47 := fun arg => h395 hm arg
  exact h165 hm v0 v1 _s0 v2 v3 v4

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h167 hm _s0 v0 v1

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h168 hm _s0 v0 v1

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h169 hm _s0 v0 v1

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,6,47,50,51] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 47 := fun arg => h395 hm arg
  exact h176 hm v0 v1 v2 _s0 v3 v4

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,18,47,50,51] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 47 := fun arg => h395 hm arg
  exact h177 hm v0 v1 v2 _s0 v3 v4

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,8,47,49,51] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 47 := fun arg => h395 hm arg
  exact h182 hm v0 v1 v2 _s0 v3 v4

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,16,47,49,51] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 47 := fun arg => h395 hm arg
  exact h183 hm v0 v1 v2 _s0 v3 v4

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,14,47,49,50] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 47 := fun arg => h395 hm arg
  exact h189 hm v0 v1 v2 _s0 v3 v4

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-47] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h190 hm _s0 v0 v1

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-49] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h192 hm _s0 v0 v1

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-50] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h193 hm _s0 v0 v1

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h354 hm arg)
  exact h196 hm v0 _s0 v1

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h390 hm arg
  exact h201 hm v0 _s0

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h355 hm arg)
  exact h208 hm v0 _s0 v1

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,24,53,55,56] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h410 hm arg
  exact h210 hm v0 v1 v2 _s0 v3 v4

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h211 hm _s0 v0 v1

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h213 hm _s0 v0 v1

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h214 hm _s0 v0 v1

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,4,52,55,56] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h410 hm arg
  exact h215 hm v0 v1 v2 _s0 v3 v4

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,22,52,55,56] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h410 hm arg
  exact h216 hm v0 v1 v2 _s0 v3 v4

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,8,52,53,56] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h410 hm arg
  exact h227 hm v0 v1 v2 v3 _s0 v4

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,18,52,53,56] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h410 hm arg
  exact h228 hm v0 v1 v2 v3 _s0 v4

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,16,52,53,55] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 53 := fun arg => h410 hm arg
  exact h234 hm v0 v1 v2 v3 _s0 v4

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-52] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h235 hm _s0 v0 v1

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-53] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h236 hm _s0 v0 v1

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-55] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h238 hm _s0 v0 v1

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h354 hm arg)
  have _s1 : p 24 := Classical.byContradiction (fun arg => h357 hm arg)
  exact h241 hm v0 _s0 _s1

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h390 hm arg
  exact h249 hm v0 _s0

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h355 hm arg)
  exact h253 hm v0 _s0 v1

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h256 hm _s0 _s1 v0

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h257 hm _s0 _s1 v0

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h259 hm _s0 _s1 v0

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 60 := fun arg => h429 hm arg
  exact h426 hm _s0 v0

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h430 hm arg
  exact h11 hm v0 _s0

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h430 hm arg
  exact h73 hm v0 _s0

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h430 hm arg
  exact h156 hm v0 _s0

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h430 hm arg
  exact h204 hm v0 _s0

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-24] := by
  intro v0 v1
  have _s0 : p 56 := Classical.byContradiction (fun arg => h424 hm arg)
  exact h262 hm v0 v1 _s0

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-22] := by
  intro v0 v1
  have _s0 : p 56 := Classical.byContradiction (fun arg => h424 hm arg)
  exact h268 hm v0 v1 _s0

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-3] := by
  intro v0 v1
  have _s0 : p 24 := Classical.byContradiction (fun arg => h357 hm arg)
  exact h286 hm v0 v1 _s0

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h390 hm arg
  exact h294 hm v0 _s0

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,4,63,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 64 := fun arg => h438 hm arg
  exact h296 hm v0 v1 v2 v3 _s0

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-63] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h298 hm v0 _s0 v1

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-64] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,62,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 64 := fun arg => h438 hm arg
  exact h301 hm v0 v1 v2 v3 _s0

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,24,62,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 64 := fun arg => h438 hm arg
  exact h302 hm v0 v1 v2 v3 _s0

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,8,62,63] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 64 := fun arg => h438 hm arg
  exact h306 hm v0 v1 v2 v3 _s0

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,22,62,63] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 64 := fun arg => h438 hm arg
  exact h307 hm v0 v1 v2 v3 _s0

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-5] := by
  intro v0 v1
  have _s0 : p 24 := Classical.byContradiction (fun arg => h357 hm arg)
  exact h318 hm v0 v1 _s0

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h355 hm arg)
  exact h324 hm v0 _s0 v1

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-67] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h327 hm v0 _s0 v1

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-68] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h328 hm v0 _s0 v1

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-66] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h335 hm _s0 v0 v1

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-67] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h336 hm _s0 v0 v1

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-7] := by
  intro v0 v1
  have _s0 : p 24 := Classical.byContradiction (fun arg => h357 hm arg)
  exact h339 hm v0 v1 _s0

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h355 hm arg)
  exact h342 hm v0 _s0 v1

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-70] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h345 hm v0 _s0 v1

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-69] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h348 hm _s0 v0 v1

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h355 hm arg)
  have _s1 : p 24 := Classical.byContradiction (fun arg => h357 hm arg)
  exact h351 hm v0 _s0 _s1

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,-70] := by
  intro v0 v1
  have _s0 : ¬p 57 := fun arg => h427 hm arg
  have _s1 : ¬p 44 := fun arg => h393 hm arg
  have _s2 : ¬p 37 := fun arg => h432 hm arg
  have _s3 : p 22 := Classical.byContradiction (fun arg => h341 hm v1 arg)
  have _s4 : ¬p 2 := fun arg => h244 hm _s0 arg _s3
  have _s5 : ¬p 38 := fun arg => h75 hm arg _s4
  have _s6 : ¬p 7 := fun arg => h454 hm arg v1
  have _s7 : p 40 := Classical.byContradiction (fun arg => h373 hm arg v0)
  have _s8 : ¬p 12 := fun arg => h115 hm _s1 v0 arg
  have _s9 : p 39 := Classical.byContradiction (fun arg => h99 hm _s7 _s6 _s2 _s5 arg)
  exact h79 hm _s9 _s8

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 57 := fun arg => h427 hm arg
  have _s1 : p 22 := Classical.byContradiction (fun arg => h341 hm v0 arg)
  have _s2 : ¬p 2 := fun arg => h244 hm _s0 arg _s1
  have _s3 : ¬p 27 := fun arg => h21 hm arg _s2
  have _s4 : ¬p 61 := fun arg => h284 hm arg _s2
  have _s5 : ¬p 6 := fun arg => h457 hm arg v0
  have _s6 : ¬p 29 := fun arg => h27 hm arg _s5
  have _s7 : ¬p 63 := fun arg => h290 hm arg _s5
  have _s8 : p 28 := Classical.byContradiction (fun arg => h360 hm _s3 arg _s6)
  have _s9 : p 4 := Classical.byContradiction (fun arg => h24 hm _s8 arg)
  have _s10 : ¬p 5 := fun arg => h25 hm _s8 arg
  have _s11 : p 62 := Classical.byContradiction (fun arg => h289 hm arg _s9 _s1)
  exact h442 hm _s11 _s10 _s4 _s7

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 69 := fun arg => h458 hm arg
  exact h453 hm _s0 v0

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h459 hm arg
  exact h14 hm v0 _s0

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h459 hm arg
  exact h195 hm v0 _s0

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h459 hm arg
  exact h288 hm v0 _s0

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h459 hm arg
  exact h320 hm v0 _s0

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,64] := by
  intro v0 v1
  have _s0 : ¬p 62 := fun arg => h462 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h21 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h22 hm v0 arg
  have _s3 : p 61 := Classical.byContradiction (fun arg => h437 hm arg _s1)
  exact h439 hm _s3 _s2 _s0 v1

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 58 := fun arg => h428 hm arg
  have _s1 : ¬p 66 := fun arg => h463 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h24 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h25 hm v0 arg
  have _s4 : ¬p 20 := fun arg => h247 hm _s0 _s2 arg
  have _s5 : p 65 := Classical.byContradiction (fun arg => h446 hm arg _s2)
  have _s6 : ¬p 67 := fun arg => h323 hm arg _s4
  exact h325 hm _s5 _s3 _s1 _s6

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h465 hm arg
  have _s1 : ¬p 29 := fun arg => h27 hm arg v0
  have _s2 : ¬p 63 := fun arg => h290 hm arg v0
  have _s3 : p 27 := Classical.byContradiction (fun arg => h360 hm arg _s0 _s1)
  exact h464 hm _s3 _s2

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h466 hm arg)
  exact h373 hm v0 _s0

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h466 hm arg)
  have _s1 : ¬p 44 := fun arg => h393 hm arg
  exact h115 hm _s1 _s0 v0

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h466 hm arg)
  exact h452 hm v0 _s0

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h468 hm arg
  exact h9 hm v0 _s0

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h468 hm arg
  exact h40 hm v0 _s0

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h468 hm arg
  exact h55 hm v0 _s0

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h468 hm arg
  exact h79 hm v0 _s0

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h468 hm arg
  exact h162 hm v0 _s0

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 68 := Classical.byContradiction (fun arg => h469 hm arg)
  have _s1 : ¬p 69 := fun arg => h458 hm arg
  exact h343 hm _s0 v0 _s1

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h475 hm arg)
  exact h28 hm v0 _s0

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h475 hm arg)
  exact h378 hm _s0 v0

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := by
  intro v0
  have _s0 : ¬p 29 := fun arg => h476 hm arg
  have _s1 : ¬p 28 := fun arg => h465 hm arg
  exact h360 hm v0 _s1 _s0

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h478 hm arg)
  exact h21 hm _s0 v0

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h478 hm arg)
  exact h22 hm _s0 v0

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h478 hm arg)
  exact h464 hm _s0 v0

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h479 hm arg)
  exact h363 hm v0 _s0

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h479 hm arg)
  exact h437 hm v0 _s0

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h479 hm arg)
  have _s1 : ¬p 38 := fun arg => h477 hm arg
  exact h77 hm _s1 _s0 v0

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 33 := Classical.byContradiction (fun arg => h482 hm arg)
  have _s1 : ¬p 3 := fun arg => h480 hm arg
  have _s2 : ¬p 32 := fun arg => h471 hm arg
  exact h48 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h485 hm)

theorem decoded : (numeric data).relabel (decode 4 7) = specification 4 7 [] := by rfl

theorem covered : (specification 4 7 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 7) unsat

#print axioms covered

end Green28R06.Pair04x07

