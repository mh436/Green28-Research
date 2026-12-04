import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x09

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
   [10],
   [28],
   [-29,1],
   [-29,-2],
   [29,-1,2],
   [-30,3],
   [-30,-4],
   [30,-3,4]]

private def chunk1 : List (List Int) :=
  [[-31,5],
   [-31,-6],
   [31,-5,6],
   [-32,7],
   [-32,-8],
   [32,-7,8],
   [29,30,31,32],
   [-33,1],
   [-33,9],
   [33,-1,-9],
   [-33,2],
   [-33,10],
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
   [-4,-10,-34]]

private def chunk2 : List (List Int) :=
  [[-36,1],
   [-36,13],
   [36,-1,-13],
   [-37,3],
   [-37,11],
   [37,-3,-11],
   [-38,5],
   [-38,9],
   [38,-5,-9],
   [-36,2,37,38],
   [-36,14,37,38],
   [-2,-14,-37],
   [-2,-14,-38],
   [-37,4,36,38],
   [-37,12,36,38],
   [-4,-12,-36],
   [-4,-12,-38],
   [-38,6,36,37],
   [-38,10,36,37],
   [-6,-10,-36],
   [-6,-10,-37],
   [-39,1],
   [-39,15],
   [39,-1,-15]]

private def chunk3 : List (List Int) :=
  [[-40,3],
   [-40,13],
   [40,-3,-13],
   [-41,5],
   [-41,11],
   [41,-5,-11],
   [-42,7],
   [-42,9],
   [42,-7,-9],
   [-39,2,40,41,42],
   [-39,16,40,41,42],
   [-2,-16,-40],
   [-2,-16,-41],
   [-2,-16,-42],
   [-40,4,39,41,42],
   [-40,14,39,41,42],
   [-4,-14,-39],
   [-4,-14,-41],
   [-4,-14,-42],
   [-41,6,39,40,42],
   [-41,12,39,40,42],
   [-6,-12,-39],
   [-6,-12,-40],
   [-6,-12,-42]]

private def chunk4 : List (List Int) :=
  [[-42,8,39,40,41],
   [-42,10,39,40,41],
   [-8,-10,-39],
   [-8,-10,-40],
   [-8,-10,-41],
   [-43,1],
   [-43,17],
   [43,-1,-17],
   [-44,3],
   [-44,15],
   [44,-3,-15],
   [-45,5],
   [-45,13],
   [45,-5,-13],
   [-46,7],
   [-46,11],
   [46,-7,-11],
   [-43,2,44,45,46],
   [-43,18,44,45,46],
   [-2,-18,-44],
   [-2,-18,-45],
   [-2,-18,-46],
   [-44,4,43,45,46],
   [-44,16,43,45,46]]

private def chunk5 : List (List Int) :=
  [[-4,-16,-43],
   [-4,-16,-45],
   [-4,-16,-46],
   [-45,6,43,44,46],
   [-45,14,43,44,46],
   [-6,-14,-43],
   [-6,-14,-44],
   [-6,-14,-46],
   [-46,8,43,44,45],
   [-46,12,43,44,45],
   [-8,-12,-43],
   [-8,-12,-44],
   [-8,-12,-45],
   [-47,1],
   [-47,19],
   [47,-1,-19],
   [-48,3],
   [-48,17],
   [48,-3,-17],
   [-49,5],
   [-49,15],
   [49,-5,-15],
   [-50,7],
   [-50,13]]

private def chunk6 : List (List Int) :=
  [[50,-7,-13],
   [-47,2,48,49,50],
   [-47,20,48,49,50],
   [-2,-20,-48],
   [-2,-20,-49],
   [-2,-20,-50],
   [-48,4,47,49,50],
   [-48,18,47,49,50],
   [-4,-18,-47],
   [-4,-18,-49],
   [-4,-18,-50],
   [-49,6,47,48,50],
   [-49,16,47,48,50],
   [-6,-16,-47],
   [-6,-16,-48],
   [-6,-16,-50],
   [-50,8,47,48,49],
   [-50,14,47,48,49],
   [-8,-14,-47],
   [-8,-14,-48],
   [-8,-14,-49],
   [-51,1],
   [-51,21],
   [51,-1,-21]]

private def chunk7 : List (List Int) :=
  [[-52,3],
   [-52,19],
   [52,-3,-19],
   [-53,5],
   [-53,17],
   [53,-5,-17],
   [-54,7],
   [-54,15],
   [54,-7,-15],
   [-51,2,52,53,54],
   [-51,22,52,53,54],
   [-2,-22,-52],
   [-2,-22,-53],
   [-2,-22,-54],
   [-52,4,51,53,54],
   [-52,20,51,53,54],
   [-4,-20,-51],
   [-4,-20,-53],
   [-4,-20,-54],
   [-53,6,51,52,54],
   [-53,18,51,52,54],
   [-6,-18,-51],
   [-6,-18,-52],
   [-6,-18,-54]]

private def chunk8 : List (List Int) :=
  [[-54,8,51,52,53],
   [-54,16,51,52,53],
   [-8,-16,-51],
   [-8,-16,-52],
   [-8,-16,-53],
   [-55,1],
   [-55,23],
   [55,-1,-23],
   [-56,3],
   [-56,21],
   [56,-3,-21],
   [-57,5],
   [-57,19],
   [57,-5,-19],
   [-58,7],
   [-58,17],
   [58,-7,-17],
   [-55,2,56,57,58],
   [-55,24,56,57,58],
   [-2,-24,-56],
   [-2,-24,-57],
   [-2,-24,-58],
   [-56,4,55,57,58],
   [-56,22,55,57,58]]

private def chunk9 : List (List Int) :=
  [[-4,-22,-55],
   [-4,-22,-57],
   [-4,-22,-58],
   [-57,6,55,56,58],
   [-57,20,55,56,58],
   [-6,-20,-55],
   [-6,-20,-56],
   [-6,-20,-58],
   [-58,8,55,56,57],
   [-58,18,55,56,57],
   [-8,-18,-55],
   [-8,-18,-56],
   [-8,-18,-57],
   [-59,1],
   [-59,25],
   [59,-1,-25],
   [-60,3],
   [-60,23],
   [60,-3,-23],
   [-61,5],
   [-61,21],
   [61,-5,-21],
   [-62,7],
   [-62,19]]

private def chunk10 : List (List Int) :=
  [[62,-7,-19],
   [-59,2,60,61,62],
   [-59,26,60,61,62],
   [-2,-26,-60],
   [-2,-26,-61],
   [-2,-26,-62],
   [-60,4,59,61,62],
   [-60,24,59,61,62],
   [-4,-24,-59],
   [-4,-24,-61],
   [-4,-24,-62],
   [-61,6,59,60,62],
   [-61,22,59,60,62],
   [-6,-22,-59],
   [-6,-22,-60],
   [-6,-22,-62],
   [-62,8,59,60,61],
   [-62,20,59,60,61],
   [-8,-20,-59],
   [-8,-20,-60],
   [-8,-20,-61],
   [-63,1],
   [-63,27],
   [63,-1,-27]]

private def chunk11 : List (List Int) :=
  [[-64,3],
   [-64,25],
   [64,-3,-25],
   [-65,5],
   [-65,23],
   [65,-5,-23],
   [-66,7],
   [-66,21],
   [66,-7,-21],
   [-63,2,64,65,66],
   [-63,28,64,65,66],
   [-2,-28,-64],
   [-2,-28,-65],
   [-2,-28,-66],
   [-64,4,63,65,66],
   [-64,26,63,65,66],
   [-4,-26,-63],
   [-4,-26,-65],
   [-4,-26,-66],
   [-65,6,63,64,66],
   [-65,24,63,64,66],
   [-6,-24,-63],
   [-6,-24,-64],
   [-6,-24,-66]]

private def chunk12 : List (List Int) :=
  [[-66,8,63,64,65],
   [-66,22,63,64,65],
   [-8,-22,-63],
   [-8,-22,-64],
   [-8,-22,-65],
   [-67,3],
   [-67,27],
   [67,-3,-27],
   [-68,5],
   [-68,25],
   [68,-5,-25],
   [-69,7],
   [-69,23],
   [69,-7,-23],
   [-67,4,68,69],
   [-67,28,68,69],
   [-4,-28,-68],
   [-4,-28,-69],
   [-68,6,67,69],
   [-68,26,67,69],
   [-6,-26,-67],
   [-6,-26,-69],
   [-69,8,67,68],
   [-69,24,67,68]]

private def chunk13 : List (List Int) :=
  [[-8,-24,-67],
   [-8,-24,-68],
   [-70,5],
   [-70,27],
   [70,-5,-27],
   [-71,7],
   [-71,25],
   [71,-7,-25],
   [-70,6,71],
   [-70,28,71],
   [-6,-28,-71],
   [-71,8,70],
   [-71,26,70],
   [-8,-26,-70],
   [-72,7],
   [-72,27],
   [72,-7,-27],
   [-72,8],
   [-72,28]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-2] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,3] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-4] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,5] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-6] := hm 1 1 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-8] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,30,31,32] := hm 1 6 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-1,-9] := hm 1 9 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,11] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-1,-11] := hm 1 14 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-3,-9] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-35] := hm 1 20 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,4,34] := hm 1 21 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-34] := hm 1 23 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,13] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-1,-13] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-3,-11] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,5] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-5,-9] := hm 2 8 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-37] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-38] := hm 2 12 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,12,36,38] := hm 2 14 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-36] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-37] := hm 2 20 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-15] := hm 2 23 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-3,-13] := hm 3 2 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-5,-11] := hm 3 5 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-7,-9] := hm 3 8 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-40] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-41] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-42] := hm 3 13 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-42] := hm 3 18 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-42] := hm 3 23 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-39] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-40] := hm 4 3 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-41] := hm 4 4 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-17] := hm 4 7 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,15] := hm 4 9 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,5] := hm 4 11 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-7,-11] := hm 4 16 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,18,44,45,46] := hm 4 18 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-45] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-46] := hm 4 21 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,6,43,44,46] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,14,43,44,46] := hm 5 4 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,12,43,44,45] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-43] := hm 5 10 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-45] := hm 5 12 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,19] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-19] := hm 5 15 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,15] := hm 5 20 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,13] := hm 5 23 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-7,-13] := hm 6 0 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,20,48,49,50] := hm 6 2 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-48] := hm 6 3 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-50] := hm 6 5 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,47,49,50] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,18,47,49,50] := hm 6 7 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,14,47,48,49] := hm 6 17 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-47] := hm 6 18 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-48] := hm 6 19 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,21] := hm 6 22 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-21] := hm 6 23 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-19] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,5] := hm 7 3 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,15] := hm 7 7 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,22,52,53,54] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-52] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-53] := hm 7 12 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51,53,54] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,20,51,53,54] := hm 7 15 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,6,51,52,54] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,18,51,52,54] := hm 7 20 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-23] := hm 8 7 _ rfl

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,21] := hm 8 9 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,5] := hm 8 11 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-7,-17] := hm 8 16 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-56] := hm 8 19 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-57] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-58] := hm 8 21 _ rfl

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-55] := hm 9 10 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-56] := hm 9 11 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-57] := hm 9 12 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,25] := hm 9 14 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-25] := hm 9 15 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,21] := hm 9 20 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,19] := hm 9 23 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7,-19] := hm 10 0 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-60] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-61] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-62] := hm 10 5 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-59] := hm 10 18 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-60] := hm 10 19 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-61] := hm 10 20 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-27] := hm 10 23 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-3,-25] := hm 11 2 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-5,-23] := hm 11 5 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-7,-21] := hm 11 8 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-64] := hm 11 11 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-65] := hm 11 12 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-66] := hm 11 13 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-63] := hm 11 16 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-63] := hm 11 21 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,3] := hm 12 5 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-3,-27] := hm 12 7 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,25] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-5,-25] := hm 12 10 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,23] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-7,-23] := hm 12 13 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,4,68,69] := hm 12 14 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-68] := hm 12 16 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-69] := hm 12 17 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,6,67,69] := hm 12 18 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-67] := hm 13 0 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-68] := hm 13 1 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,5] := hm 13 2 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-5,-27] := hm 13 4 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,25] := hm 13 6 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-7,-25] := hm 13 7 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,6,71] := hm 13 8 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-71] := hm 13 10 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-70] := hm 13 13 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-7,-27] := hm 13 16 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h7 hm _s0 v0

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h16 hm _s0 v0

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h20 hm v0 _s0

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h29 hm v0 _s0

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,31] := by
  intro v0 v1
  have _s0 : ¬p 28 := fun arg => h336 hm arg
  have _s1 : ¬p 31 := fun arg => h337 hm arg
  exact h31 hm _s0 v0 v1 _s1

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h332 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h334 hm arg)
  exact h34 hm v0 _s0 _s1

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h332 hm arg)
  exact h39 hm v0 _s0 v1

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h334 hm arg)
  exact h42 hm v0 v1 _s0

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-35] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h45 hm _s0 v0 v1

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h48 hm v0 _s0 v1

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h332 hm arg)
  exact h51 hm v0 _s0 v1

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h334 hm arg)
  exact h57 hm v0 v1 _s0

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-37] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h60 hm _s0 v0 v1

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h61 hm _s0 v0 v1

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h68 hm v0 _s0 v1

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-37] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h69 hm v0 _s0 v1

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h332 hm arg)
  exact h72 hm v0 _s0 v1

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h333 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h334 hm arg)
  exact h81 hm v0 _s0 _s1

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h84 hm _s0 v0 v1

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h85 hm _s0 v0 v1

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h351 hm arg)
  exact h86 hm _s0 v0 _s1

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h351 hm arg)
  exact h91 hm v0 v1 _s0

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h351 hm arg)
  exact h96 hm v0 v1 _s0

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h99 hm _s0 _s1 v0

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h357 hm arg
  exact h350 hm _s0 v0

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h100 hm _s0 _s1 v0

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h101 hm _s0 _s1 v0

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h332 hm arg)
  exact h104 hm v0 _s0 v1

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h358 hm arg
  exact h106 hm v0 _s0

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h333 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,18,45,46] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 43 := fun arg => h362 hm arg
  exact h115 hm v0 v1 _s0 v2 v3

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h117 hm _s0 v0 v1

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h118 hm _s0 v0 v1

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,6,43,46] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 43 := fun arg => h362 hm arg
  exact h124 hm v0 v1 v2 _s0 v3

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,14,43,46] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 43 := fun arg => h362 hm arg
  exact h125 hm v0 v1 v2 _s0 v3

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,12,43,45] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 43 := fun arg => h362 hm arg
  exact h130 hm v0 v1 v2 _s0 v3

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-43] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-45] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h332 hm arg)
  exact h136 hm v0 _s0 v1

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h358 hm arg
  exact h141 hm v0 _s0

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h333 hm arg)
  exact h145 hm v0 _s0 v1

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,20,48,50] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 48 := fun arg => h373 hm arg
  exact h147 hm v0 v1 v2 _s0 v3

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h148 hm _s0 v0 v1

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h150 hm _s0 v0 v1

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,47,50] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 48 := fun arg => h373 hm arg
  exact h151 hm v0 v1 v2 _s0 v3

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,18,47,50] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 48 := fun arg => h373 hm arg
  exact h152 hm v0 v1 v2 _s0 v3

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,14,47,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 48 := fun arg => h373 hm arg
  exact h162 hm v0 v1 v2 v3 _s0

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-47] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h163 hm _s0 v0 v1

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-48] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h164 hm _s0 v0 v1

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h332 hm arg)
  exact h168 hm v0 _s0 v1

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h358 hm arg
  exact h176 hm v0 _s0

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,22,52,53] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 53 := fun arg => h384 hm arg
  exact h179 hm v0 v1 v2 v3 _s0

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51,53] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 53 := fun arg => h384 hm arg
  exact h183 hm v0 v1 v2 v3 _s0

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,20,51,53] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 53 := fun arg => h384 hm arg
  exact h184 hm v0 v1 v2 v3 _s0

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,6,51,52] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 53 := fun arg => h384 hm arg
  exact h188 hm v0 v1 v2 v3 _s0

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,18,51,52] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 53 := fun arg => h384 hm arg
  exact h189 hm v0 v1 v2 v3 _s0

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h332 hm arg)
  exact h200 hm v0 _s0 v1

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h333 hm arg)
  exact h209 hm v0 _s0 v1

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h212 hm _s0 v0 v1

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h213 hm _s0 v0 v1

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h214 hm _s0 v0 v1

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-55] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h227 hm _s0 v0 v1

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-56] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h228 hm _s0 v0 v1

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-57] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h229 hm _s0 v0 v1

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h332 hm arg)
  exact h232 hm v0 _s0 v1

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h333 hm arg)
  exact h241 hm v0 _s0 v1

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-59] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h259 hm _s0 v0 v1

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-60] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h260 hm _s0 v0 v1

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-61] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h261 hm _s0 v0 v1

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h332 hm arg)
  have _s1 : p 26 := Classical.byContradiction (fun arg => h335 hm arg)
  exact h264 hm v0 _s0 _s1

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h333 hm arg)
  exact h273 hm v0 _s0 v1

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h276 hm _s0 _s1 v0

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h277 hm _s0 _s1 v0

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h278 hm _s0 _s1 v0

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : ¬p 65 := fun arg => h412 hm arg
  exact h409 hm _s0 v0

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h413 hm arg
  exact h13 hm v0 _s0

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h413 hm arg
  exact h167 hm v0 _s0

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h413 hm arg
  exact h202 hm v0 _s0

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h413 hm arg
  exact h237 hm v0 _s0

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 62 := Classical.byContradiction (fun arg => h408 hm arg)
  exact h281 hm v0 v1 _s0

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 62 := Classical.byContradiction (fun arg => h408 hm arg)
  exact h286 hm v0 v1 _s0

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-3] := by
  intro v0 v1
  have _s0 : p 26 := Classical.byContradiction (fun arg => h335 hm arg)
  exact h296 hm v0 v1 _s0

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h333 hm arg)
  exact h302 hm v0 _s0 v1

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-68] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h305 hm v0 _s0 v1

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-69] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h306 hm v0 _s0 v1

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-67] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h313 hm _s0 v0 v1

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-68] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h314 hm _s0 v0 v1

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-5] := by
  intro v0 v1
  have _s0 : p 26 := Classical.byContradiction (fun arg => h335 hm arg)
  exact h317 hm v0 v1 _s0

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-25] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h333 hm arg)
  exact h320 hm v0 _s0 v1

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-71] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h323 hm v0 _s0 v1

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-70] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h326 hm _s0 v0 v1

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h333 hm arg)
  have _s1 : p 26 := Classical.byContradiction (fun arg => h335 hm arg)
  exact h329 hm v0 _s0 _s1

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 63 := fun arg => h410 hm arg
  have _s1 : ¬p 64 := fun arg => h411 hm arg
  have _s2 : p 24 := Classical.byContradiction (fun arg => h319 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h428 hm arg v0
  have _s4 : ¬p 2 := fun arg => h267 hm _s0 arg _s2
  have _s5 : ¬p 29 := fun arg => h22 hm arg _s4
  have _s6 : ¬p 66 := fun arg => h294 hm arg _s4
  have _s7 : p 30 := Classical.byContradiction (fun arg => h338 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h25 hm _s7 arg)
  have _s9 : ¬p 22 := fun arg => h270 hm _s1 _s8 arg
  have _s10 : p 67 := Classical.byContradiction (fun arg => h299 hm arg _s8 _s2)
  have _s11 : ¬p 68 := fun arg => h301 hm arg _s9
  exact h307 hm _s10 _s3 _s6 _s11

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : ¬p 70 := fun arg => h431 hm arg
  exact h427 hm _s0 v0

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h432 hm arg
  exact h15 hm v0 _s0

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h432 hm arg
  exact h231 hm v0 _s0

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h432 hm arg
  exact h298 hm v0 _s0

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 70 := fun arg => h431 hm arg
  have _s1 : ¬p 40 := fun arg => h360 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h315 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h321 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h78 hm _s1 _s2 arg
  have _s5 : ¬p 30 := fun arg => h26 hm arg _s3
  have _s6 : ¬p 33 := fun arg => h38 hm arg _s4
  have _s7 : p 29 := Classical.byContradiction (fun arg => h338 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h22 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h23 hm _s7 arg
  have _s10 : p 34 := Classical.byContradiction (fun arg => h341 hm arg _s8)
  exact h46 hm _s10 _s9 _s6

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 69 := fun arg => h436 hm arg
  exact h426 hm _s0 v0

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h437 hm arg
  exact h3 hm v0 _s0

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h437 hm arg
  exact h25 hm v0 _s0

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h437 hm arg
  exact h55 hm v0 _s0

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h437 hm arg
  exact h108 hm v0 _s0

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h437 hm arg
  exact h172 hm v0 _s0

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h437 hm arg
  exact h204 hm v0 _s0

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h439 hm arg
  exact h338 hm v0 _s0

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h444 hm arg)
  exact h22 hm _s0 v0

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h444 hm arg)
  exact h23 hm _s0 v0

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h445 hm arg)
  exact h341 hm v0 _s0

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h445 hm arg)
  have _s1 : ¬p 39 := fun arg => h359 hm arg
  exact h75 hm _s1 _s0 v0

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h445 hm arg)
  exact h420 hm v0 _s0

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 3 := fun arg => h446 hm arg
  have _s1 : ¬p 50 := fun arg => h415 hm arg
  have _s2 : ¬p 52 := fun arg => h442 hm arg
  exact h388 hm v0 _s0 _s1 _s2

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 34 := Classical.byContradiction (fun arg => h447 hm arg)
  exact h342 hm v0 _s0

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : p 34 := Classical.byContradiction (fun arg => h447 hm arg)
  have _s1 : ¬p 3 := fun arg => h446 hm arg
  exact h46 hm _s0 _s1 v0

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h448 hm arg
  exact h9 hm v0 _s0

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h448 hm arg
  exact h50 hm v0 _s0

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h448 hm arg
  exact h144 hm v0 _s0

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 66 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h424 hm v0 _s0

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69] := by
  intro v0
  have _s0 : p 66 := Classical.byContradiction (fun arg => h449 hm arg)
  have _s1 : ¬p 67 := fun arg => h435 hm arg
  have _s2 : ¬p 3 := fun arg => h446 hm arg
  exact h303 hm _s0 _s2 _s1 v0

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 51 := fun arg => h450 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h445 hm arg)
  exact h171 hm _s0 _s1 v0

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h451 hm arg
  have _s1 : ¬p 35 := fun arg => h454 hm arg
  have _s2 : ¬p 37 := fun arg => h440 hm arg
  exact h63 hm v0 _s0 _s1 _s2

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h452 hm arg)
  exact h38 hm _s0 v0

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : p 68 := Classical.byContradiction (fun arg => h457 hm arg)
  exact h301 hm _s0 v0

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h458 hm arg
  exact h12 hm v0 _s0

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h458 hm arg
  exact h135 hm v0 _s0

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h458 hm arg
  exact h240 hm v0 _s0

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 36 := fun arg => h459 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h460 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h445 hm arg)
  exact h54 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h465 hm)

theorem decoded : (numeric data).relabel (decode 3 9) = specification 3 9 [] := by rfl

theorem covered : (specification 3 9 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 9) unsat

#print axioms covered

end Green28R06.Pair03x09

