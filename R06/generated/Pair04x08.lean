import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x08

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
   [-28,27],
   [12],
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
   [-33,9],
   [-33,-10],
   [33,-9,10],
   [29,30,31,32,33],
   [-34,1],
   [-34,11],
   [34,-1,-11],
   [-34,2],
   [-34,12],
   [-35,1],
   [-35,13],
   [35,-1,-13],
   [-36,3],
   [-36,11],
   [36,-3,-11],
   [-35,2,36],
   [-35,14,36],
   [-2,-14,-36]]

private def chunk2 : List (List Int) :=
  [[-36,4,35],
   [-36,12,35],
   [-4,-12,-35],
   [-37,1],
   [-37,15],
   [37,-1,-15],
   [-38,3],
   [-38,13],
   [38,-3,-13],
   [-39,5],
   [-39,11],
   [39,-5,-11],
   [-37,2,38,39],
   [-37,16,38,39],
   [-2,-16,-38],
   [-2,-16,-39],
   [-38,4,37,39],
   [-38,14,37,39],
   [-4,-14,-37],
   [-4,-14,-39],
   [-39,6,37,38],
   [-39,12,37,38],
   [-6,-12,-37],
   [-6,-12,-38]]

private def chunk3 : List (List Int) :=
  [[-40,1],
   [-40,17],
   [40,-1,-17],
   [-41,3],
   [-41,15],
   [41,-3,-15],
   [-42,5],
   [-42,13],
   [42,-5,-13],
   [-43,7],
   [-43,11],
   [43,-7,-11],
   [-40,2,41,42,43],
   [-40,18,41,42,43],
   [-2,-18,-41],
   [-2,-18,-42],
   [-2,-18,-43],
   [-41,4,40,42,43],
   [-41,16,40,42,43],
   [-4,-16,-40],
   [-4,-16,-42],
   [-4,-16,-43],
   [-42,6,40,41,43],
   [-42,14,40,41,43]]

private def chunk4 : List (List Int) :=
  [[-6,-14,-40],
   [-6,-14,-41],
   [-6,-14,-43],
   [-43,8,40,41,42],
   [-43,12,40,41,42],
   [-8,-12,-40],
   [-8,-12,-41],
   [-8,-12,-42],
   [-44,1],
   [-44,19],
   [44,-1,-19],
   [-45,3],
   [-45,17],
   [45,-3,-17],
   [-46,5],
   [-46,15],
   [46,-5,-15],
   [-47,7],
   [-47,13],
   [47,-7,-13],
   [-48,9],
   [-48,11],
   [48,-9,-11],
   [-44,2,45,46,47,48]]

private def chunk5 : List (List Int) :=
  [[-44,20,45,46,47,48],
   [-2,-20,-45],
   [-2,-20,-46],
   [-2,-20,-47],
   [-2,-20,-48],
   [-45,4,44,46,47,48],
   [-45,18,44,46,47,48],
   [-4,-18,-44],
   [-4,-18,-46],
   [-4,-18,-47],
   [-4,-18,-48],
   [-46,6,44,45,47,48],
   [-46,16,44,45,47,48],
   [-6,-16,-44],
   [-6,-16,-45],
   [-6,-16,-47],
   [-6,-16,-48],
   [-47,8,44,45,46,48],
   [-47,14,44,45,46,48],
   [-8,-14,-44],
   [-8,-14,-45],
   [-8,-14,-46],
   [-8,-14,-48],
   [-48,10,44,45,46,47]]

private def chunk6 : List (List Int) :=
  [[-48,12,44,45,46,47],
   [-10,-12,-44],
   [-10,-12,-45],
   [-10,-12,-46],
   [-10,-12,-47],
   [-49,1],
   [-49,21],
   [49,-1,-21],
   [-50,3],
   [-50,19],
   [50,-3,-19],
   [-51,5],
   [-51,17],
   [51,-5,-17],
   [-52,7],
   [-52,15],
   [52,-7,-15],
   [-53,9],
   [-53,13],
   [53,-9,-13],
   [-49,2,50,51,52,53],
   [-49,22,50,51,52,53],
   [-2,-22,-50],
   [-2,-22,-51]]

private def chunk7 : List (List Int) :=
  [[-2,-22,-52],
   [-2,-22,-53],
   [-50,4,49,51,52,53],
   [-50,20,49,51,52,53],
   [-4,-20,-49],
   [-4,-20,-51],
   [-4,-20,-52],
   [-4,-20,-53],
   [-51,6,49,50,52,53],
   [-51,18,49,50,52,53],
   [-6,-18,-49],
   [-6,-18,-50],
   [-6,-18,-52],
   [-6,-18,-53],
   [-52,8,49,50,51,53],
   [-52,16,49,50,51,53],
   [-8,-16,-49],
   [-8,-16,-50],
   [-8,-16,-51],
   [-8,-16,-53],
   [-53,10,49,50,51,52],
   [-53,14,49,50,51,52],
   [-10,-14,-49],
   [-10,-14,-50]]

private def chunk8 : List (List Int) :=
  [[-10,-14,-51],
   [-10,-14,-52],
   [-54,1],
   [-54,23],
   [54,-1,-23],
   [-55,3],
   [-55,21],
   [55,-3,-21],
   [-56,5],
   [-56,19],
   [56,-5,-19],
   [-57,7],
   [-57,17],
   [57,-7,-17],
   [-58,9],
   [-58,15],
   [58,-9,-15],
   [-54,2,55,56,57,58],
   [-54,24,55,56,57,58],
   [-2,-24,-55],
   [-2,-24,-56],
   [-2,-24,-57],
   [-2,-24,-58],
   [-55,4,54,56,57,58]]

private def chunk9 : List (List Int) :=
  [[-55,22,54,56,57,58],
   [-4,-22,-54],
   [-4,-22,-56],
   [-4,-22,-57],
   [-4,-22,-58],
   [-56,6,54,55,57,58],
   [-56,20,54,55,57,58],
   [-6,-20,-54],
   [-6,-20,-55],
   [-6,-20,-57],
   [-6,-20,-58],
   [-57,8,54,55,56,58],
   [-57,18,54,55,56,58],
   [-8,-18,-54],
   [-8,-18,-55],
   [-8,-18,-56],
   [-8,-18,-58],
   [-58,10,54,55,56,57],
   [-58,16,54,55,56,57],
   [-10,-16,-54],
   [-10,-16,-55],
   [-10,-16,-56],
   [-10,-16,-57],
   [-59,1]]

private def chunk10 : List (List Int) :=
  [[-59,25],
   [59,-1,-25],
   [-60,3],
   [-60,23],
   [60,-3,-23],
   [-61,5],
   [-61,21],
   [61,-5,-21],
   [-62,7],
   [-62,19],
   [62,-7,-19],
   [-63,9],
   [-63,17],
   [63,-9,-17],
   [-59,2,60,61,62,63],
   [-59,26,60,61,62,63],
   [-2,-26,-60],
   [-2,-26,-61],
   [-2,-26,-62],
   [-2,-26,-63],
   [-60,4,59,61,62,63],
   [-60,24,59,61,62,63],
   [-4,-24,-59],
   [-4,-24,-61]]

private def chunk11 : List (List Int) :=
  [[-4,-24,-62],
   [-4,-24,-63],
   [-61,6,59,60,62,63],
   [-61,22,59,60,62,63],
   [-6,-22,-59],
   [-6,-22,-60],
   [-6,-22,-62],
   [-6,-22,-63],
   [-62,8,59,60,61,63],
   [-62,20,59,60,61,63],
   [-8,-20,-59],
   [-8,-20,-60],
   [-8,-20,-61],
   [-8,-20,-63],
   [-63,10,59,60,61,62],
   [-63,18,59,60,61,62],
   [-10,-18,-59],
   [-10,-18,-60],
   [-10,-18,-61],
   [-10,-18,-62],
   [-64,1],
   [-64,27],
   [64,-1,-27],
   [-65,3]]

private def chunk12 : List (List Int) :=
  [[-65,25],
   [65,-3,-25],
   [-66,5],
   [-66,23],
   [66,-5,-23],
   [-67,7],
   [-67,21],
   [67,-7,-21],
   [-68,9],
   [-68,19],
   [68,-9,-19],
   [-64,2,65,66,67,68],
   [-64,28,65,66,67,68],
   [-2,-28,-65],
   [-2,-28,-66],
   [-2,-28,-67],
   [-2,-28,-68],
   [-65,4,64,66,67,68],
   [-65,26,64,66,67,68],
   [-4,-26,-64],
   [-4,-26,-66],
   [-4,-26,-67],
   [-4,-26,-68],
   [-66,6,64,65,67,68]]

private def chunk13 : List (List Int) :=
  [[-66,24,64,65,67,68],
   [-6,-24,-64],
   [-6,-24,-65],
   [-6,-24,-67],
   [-6,-24,-68],
   [-67,8,64,65,66,68],
   [-67,22,64,65,66,68],
   [-8,-22,-64],
   [-8,-22,-65],
   [-8,-22,-66],
   [-8,-22,-68],
   [-68,10,64,65,66,67],
   [-68,20,64,65,66,67],
   [-10,-20,-64],
   [-10,-20,-65],
   [-10,-20,-66],
   [-10,-20,-67],
   [-69,3],
   [-69,27],
   [69,-3,-27],
   [-70,5],
   [-70,25],
   [70,-5,-25],
   [-71,7]]

private def chunk14 : List (List Int) :=
  [[-71,23],
   [71,-7,-23],
   [-72,9],
   [-72,21],
   [72,-9,-21],
   [-69,4,70,71,72],
   [-69,28,70,71,72],
   [-4,-28,-70],
   [-4,-28,-71],
   [-4,-28,-72],
   [-70,6,69,71,72],
   [-70,26,69,71,72],
   [-6,-26,-69],
   [-6,-26,-71],
   [-6,-26,-72],
   [-71,8,69,70,72],
   [-71,24,69,70,72],
   [-8,-24,-69],
   [-8,-24,-70],
   [-8,-24,-72],
   [-72,10,69,70,71],
   [-72,22,69,70,71],
   [-10,-22,-69],
   [-10,-22,-70]]

private def chunk15 : List (List Int) :=
  [[-10,-22,-71],
   [-73,5],
   [-73,27],
   [73,-5,-27],
   [-74,7],
   [-74,25],
   [74,-7,-25],
   [-75,9],
   [-75,23],
   [75,-9,-23],
   [-73,6,74,75],
   [-73,28,74,75],
   [-6,-28,-74],
   [-6,-28,-75],
   [-74,8,73,75],
   [-74,26,73,75],
   [-8,-26,-73],
   [-8,-26,-75],
   [-75,10,73,74],
   [-75,24,73,74],
   [-10,-24,-73],
   [-10,-24,-74],
   [-76,7],
   [-76,27]]

private def chunk16 : List (List Int) :=
  [[76,-7,-27],
   [-77,9],
   [-77,25],
   [77,-9,-25],
   [-76,8,77],
   [-76,28,77],
   [-8,-28,-77],
   [-77,10,76],
   [-77,26,76],
   [-10,-26,-76],
   [-78,9],
   [-78,27],
   [78,-9,-27],
   [-78,10],
   [-78,28]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-2] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,3] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-4] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,5] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-6] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,7] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-8] := hm 1 4 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-10] := hm 1 7 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,30,31,32,33] := hm 1 9 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-1,-11] := hm 1 12 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,13] := hm 1 16 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-1,-13] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-3,-11] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-36] := hm 1 23 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,4,35] := hm 2 0 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-35] := hm 2 2 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,15] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-1,-15] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,3] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,13] := hm 2 7 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-5,-11] := hm 2 11 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-38] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-39] := hm 2 15 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,6,37,38] := hm 2 20 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-37] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-38] := hm 2 23 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,17] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-1,-17] := hm 3 2 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-3,-15] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,5] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,13] := hm 3 7 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,7] := hm 3 9 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-7,-11] := hm 3 11 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-41] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-42] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-43] := hm 3 16 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,16,40,42,43] := hm 3 18 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-40] := hm 4 5 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-41] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-42] := hm 4 7 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-19] := hm 4 10 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-3,-17] := hm 4 13 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-5,-15] := hm 4 16 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-7,-13] := hm 4 19 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-9,-11] := hm 4 22 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-45] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-46] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-47] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-48] := hm 5 4 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-48] := hm 5 10 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-48] := hm 5 16 _ rfl

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-48] := hm 5 22 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-44] := hm 6 1 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-45] := hm 6 2 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-46] := hm 6 3 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-47] := hm 6 4 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,21] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-21] := hm 6 7 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,19] := hm 6 9 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,17] := hm 6 12 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,13] := hm 6 18 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-9,-13] := hm 6 19 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,22,50,51,52,53] := hm 6 21 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-51] := hm 6 23 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-52] := hm 7 0 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-53] := hm 7 1 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,6,49,50,52,53] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,18,49,50,52,53] := hm 7 9 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,8,49,50,51,53] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,16,49,50,51,53] := hm 7 15 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,14,49,50,51,52] := hm 7 21 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-49] := hm 7 22 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-51] := hm 8 0 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-52] := hm 8 1 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,23] := hm 8 3 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-23] := hm 8 4 _ rfl

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,21] := hm 8 6 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3,-21] := hm 8 7 _ rfl

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,19] := hm 8 9 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,7] := hm 8 11 _ rfl

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,17] := hm 8 12 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,15] := hm 8 15 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-9,-15] := hm 8 16 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,24,55,56,57,58] := hm 8 18 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-55] := hm 8 19 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-57] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-58] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,4,54,56,57,58] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,22,54,56,57,58] := hm 9 0 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,8,54,55,56,58] := hm 9 11 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,18,54,55,56,58] := hm 9 12 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,16,54,55,56,57] := hm 9 18 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-54] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-55] := hm 9 20 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-57] := hm 9 22 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,25] := hm 10 0 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-25] := hm 10 1 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,23] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-3,-23] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,5] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,21] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-5,-21] := hm 10 7 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,19] := hm 10 9 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,17] := hm 10 12 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-9,-17] := hm 10 13 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,26,60,61,62,63] := hm 10 15 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-60] := hm 10 16 _ rfl

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-61] := hm 10 17 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-63] := hm 10 19 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,4,59,61,62,63] := hm 10 20 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,24,59,61,62,63] := hm 10 21 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,6,59,60,62,63] := hm 11 2 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,22,59,60,62,63] := hm 11 3 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,18,59,60,61,62] := hm 11 15 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-59] := hm 11 16 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-60] := hm 11 17 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-61] := hm 11 18 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-1,-27] := hm 11 22 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-3,-25] := hm 12 1 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-5,-23] := hm 12 4 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-7,-21] := hm 12 7 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,19] := hm 12 9 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-65] := hm 12 13 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-66] := hm 12 14 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 12 15 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-64] := hm 12 19 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-64] := hm 13 1 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-64] := hm 13 7 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,3] := hm 13 17 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-3,-27] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,5] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,25] := hm 13 21 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-5,-25] := hm 13 22 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,7] := hm 13 23 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,23] := hm 14 0 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-7,-23] := hm 14 1 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,21] := hm 14 3 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-9,-21] := hm 14 4 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,4,70,71,72] := hm 14 5 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-70] := hm 14 7 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-71] := hm 14 8 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-72] := hm 14 9 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,26,69,71,72] := hm 14 11 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,69,70,72] := hm 14 15 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-69] := hm 14 22 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-70] := hm 14 23 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-71] := hm 15 0 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,5] := hm 15 1 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-5,-27] := hm 15 3 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,25] := hm 15 5 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-7,-25] := hm 15 6 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,23] := hm 15 8 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-9,-23] := hm 15 9 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,6,74,75] := hm 15 10 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-74] := hm 15 12 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-75] := hm 15 13 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,8,73,75] := hm 15 14 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-73] := hm 15 20 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-74] := hm 15 21 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,7] := hm 15 22 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-7,-27] := hm 16 0 _ rfl

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,25] := hm 16 2 _ rfl

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-9,-25] := hm 16 3 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,8,77] := hm 16 4 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-77] := hm 16 6 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-76] := hm 16 9 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-9,-27] := hm 16 12 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h8 hm _s0 v0

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h16 hm _s0 v0

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h20 hm v0 _s0

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h32 hm v0 _s0

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,31,32] := by
  intro v0 v1 v2
  have _s0 : ¬p 28 := fun arg => h404 hm arg
  have _s1 : ¬p 32 := fun arg => h405 hm arg
  exact h34 hm _s0 v0 v1 v2 _s1

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h400 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h402 hm arg)
  exact h37 hm v0 _s0 _s1

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h42 hm v0 _s0 v1

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h402 hm arg)
  exact h45 hm v0 v1 _s0

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h48 hm _s0 v0 v1

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-35] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h51 hm v0 _s0 v1

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h54 hm v0 _s0 v1

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h402 hm arg)
  exact h60 hm v0 v1 _s0

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-38] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h63 hm _s0 v0 v1

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h64 hm _s0 v0 v1

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-37] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h71 hm v0 _s0 v1

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h72 hm v0 _s0 v1

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h75 hm v0 _s0 v1

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h402 hm arg)
  exact h84 hm v0 v1 _s0

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h87 hm _s0 v0 v1

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h88 hm _s0 v0 v1

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h89 hm _s0 v0 v1

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h102 hm v0 _s0 v1

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-41] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h103 hm v0 _s0 v1

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h104 hm v0 _s0 v1

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h107 hm v0 _s0 v1

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h401 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h402 hm arg)
  exact h119 hm v0 _s0 _s1

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h122 hm _s0 v0 v1

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h123 hm _s0 v0 v1

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h124 hm _s0 v0 v1

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 47 := Classical.byContradiction (fun arg => h427 hm arg)
  exact h125 hm _s0 v0 _s1

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 47 := Classical.byContradiction (fun arg => h427 hm arg)
  exact h131 hm v0 v1 _s0

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 47 := Classical.byContradiction (fun arg => h427 hm arg)
  exact h137 hm v0 v1 _s0

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 47 := Classical.byContradiction (fun arg => h427 hm arg)
  exact h143 hm v0 v1 _s0

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h146 hm _s0 _s1 v0

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 43 := fun arg => h435 hm arg
  exact h426 hm _s0 v0

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h147 hm _s0 _s1 v0

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h148 hm _s0 _s1 v0

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h149 hm _s0 _s1 v0

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h152 hm v0 _s0 v1

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h436 hm arg
  exact h154 hm v0 _s0

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h401 hm arg)
  exact h164 hm v0 _s0 v1

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,22,51,52,53] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 49 := fun arg => h441 hm arg
  exact h166 hm v0 v1 _s0 v2 v3 v4

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h168 hm _s0 v0 v1

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h169 hm _s0 v0 v1

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h170 hm _s0 v0 v1

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,6,49,52,53] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 49 := fun arg => h441 hm arg
  exact h177 hm v0 v1 v2 _s0 v3 v4

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,18,49,52,53] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 49 := fun arg => h441 hm arg
  exact h178 hm v0 v1 v2 _s0 v3 v4

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,8,49,51,53] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 49 := fun arg => h441 hm arg
  exact h183 hm v0 v1 v2 _s0 v3 v4

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,16,49,51,53] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 49 := fun arg => h441 hm arg
  exact h184 hm v0 v1 v2 _s0 v3 v4

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,14,49,51,52] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 49 := fun arg => h441 hm arg
  exact h190 hm v0 v1 v2 _s0 v3 v4

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-49] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h191 hm _s0 v0 v1

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-51] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h193 hm _s0 v0 v1

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-52] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h194 hm _s0 v0 v1

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h197 hm v0 _s0 v1

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h436 hm arg
  exact h202 hm v0 _s0

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h401 hm arg)
  exact h209 hm v0 _s0 v1

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,24,55,57,58] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h456 hm arg
  exact h211 hm v0 v1 v2 _s0 v3 v4

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h212 hm _s0 v0 v1

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h214 hm _s0 v0 v1

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h215 hm _s0 v0 v1

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,4,54,57,58] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h456 hm arg
  exact h216 hm v0 v1 v2 _s0 v3 v4

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,22,54,57,58] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h456 hm arg
  exact h217 hm v0 v1 v2 _s0 v3 v4

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,8,54,55,58] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h456 hm arg
  exact h228 hm v0 v1 v2 v3 _s0 v4

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,18,54,55,58] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h456 hm arg
  exact h229 hm v0 v1 v2 v3 _s0 v4

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,16,54,55,57] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h456 hm arg
  exact h235 hm v0 v1 v2 v3 _s0 v4

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-54] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h236 hm _s0 v0 v1

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-55] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h237 hm _s0 v0 v1

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-57] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h239 hm _s0 v0 v1

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h242 hm v0 _s0 v1

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h436 hm arg
  exact h250 hm v0 _s0

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h401 hm arg)
  exact h254 hm v0 _s0 v1

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,26,60,61,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h471 hm arg
  exact h256 hm v0 v1 v2 v3 _s0 v4

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h257 hm _s0 v0 v1

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h258 hm _s0 v0 v1

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h260 hm _s0 v0 v1

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,4,59,61,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h471 hm arg
  exact h261 hm v0 v1 v2 v3 _s0 v4

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,24,59,61,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h471 hm arg
  exact h262 hm v0 v1 v2 v3 _s0 v4

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,6,59,60,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h471 hm arg
  exact h267 hm v0 v1 v2 v3 _s0 v4

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,22,59,60,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h471 hm arg
  exact h268 hm v0 v1 v2 v3 _s0 v4

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,18,59,60,61] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h471 hm arg
  exact h280 hm v0 v1 v2 v3 v4 _s0

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-59] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h281 hm _s0 v0 v1

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-60] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h282 hm _s0 v0 v1

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-61] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h283 hm _s0 v0 v1

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h400 hm arg)
  have _s1 : p 26 := Classical.byContradiction (fun arg => h403 hm arg)
  exact h287 hm v0 _s0 _s1

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h436 hm arg
  exact h298 hm v0 _s0

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h302 hm _s0 _s1 v0

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h303 hm _s0 _s1 v0

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h304 hm _s0 _s1 v0

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 63 := Classical.byContradiction (fun arg => h485 hm arg)
  exact h308 hm v0 v1 _s0

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 63 := Classical.byContradiction (fun arg => h485 hm arg)
  exact h314 hm v0 v1 _s0

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22] := by
  intro v0 v1
  have _s0 : p 63 := Classical.byContradiction (fun arg => h485 hm arg)
  exact h320 hm v0 v1 _s0

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-3] := by
  intro v0 v1
  have _s0 : p 26 := Classical.byContradiction (fun arg => h403 hm arg)
  exact h332 hm v0 v1 _s0

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h401 hm arg)
  exact h341 hm v0 _s0 v1

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-70] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h344 hm v0 _s0 v1

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-71] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h345 hm v0 _s0 v1

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-72] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h346 hm v0 _s0 v1

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-69] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h359 hm _s0 v0 v1

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-70] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h360 hm _s0 v0 v1

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-71] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h361 hm _s0 v0 v1

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-5] := by
  intro v0 v1
  have _s0 : p 26 := Classical.byContradiction (fun arg => h403 hm arg)
  exact h364 hm v0 v1 _s0

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h401 hm arg)
  exact h370 hm v0 _s0 v1

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-74] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h373 hm v0 _s0 v1

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-75] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h374 hm v0 _s0 v1

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-73] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h381 hm _s0 v0 v1

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-74] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h382 hm _s0 v0 v1

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-7] := by
  intro v0 v1
  have _s0 : p 26 := Classical.byContradiction (fun arg => h403 hm arg)
  exact h385 hm v0 v1 _s0

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-25] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h401 hm arg)
  exact h388 hm v0 _s0 v1

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-77] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h391 hm v0 _s0 v1

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-76] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h394 hm _s0 v0 v1

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h401 hm arg)
  have _s1 : p 26 := Classical.byContradiction (fun arg => h403 hm arg)
  exact h397 hm v0 _s0 _s1

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23,-7,-77] := by
  intro v0 v1 v2
  have _s0 : ¬p 64 := fun arg => h487 hm arg
  have _s1 : ¬p 66 := fun arg => h489 hm arg
  have _s2 : ¬p 65 := fun arg => h488 hm arg
  have _s3 : ¬p 20 := fun arg => h296 hm _s1 v1 arg
  have _s4 : ¬p 71 := fun arg => h340 hm arg _s3
  have _s5 : p 24 := Classical.byContradiction (fun arg => h387 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h290 hm _s0 arg _s5
  have _s7 : ¬p 68 := fun arg => h330 hm arg _s6
  have _s8 : ¬p 7 := fun arg => h509 hm arg v2
  have _s9 : ¬p 4 := fun arg => h293 hm _s2 arg v0
  have _s10 : p 70 := Classical.byContradiction (fun arg => h338 hm arg v1 v0)
  have _s11 : ¬p 69 := fun arg => h333 hm arg _s9
  exact h352 hm _s10 _s8 _s7 _s11 _s4

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,-77] := by
  intro v0 v1
  have _s0 : ¬p 64 := fun arg => h487 hm arg
  have _s1 : ¬p 66 := fun arg => h489 hm arg
  have _s2 : p 24 := Classical.byContradiction (fun arg => h387 hm v1 arg)
  have _s3 : ¬p 2 := fun arg => h290 hm _s0 arg _s2
  have _s4 : ¬p 68 := fun arg => h330 hm arg _s3
  have _s5 : ¬p 7 := fun arg => h509 hm arg v1
  have _s6 : p 6 := Classical.byContradiction (fun arg => h383 hm v0 arg)
  have _s7 : ¬p 25 := fun arg => h510 hm arg v0
  have _s8 : ¬p 20 := fun arg => h296 hm _s1 _s6 arg
  have _s9 : p 73 := Classical.byContradiction (fun arg => h367 hm arg _s6 _s2)
  have _s10 : ¬p 71 := fun arg => h340 hm arg _s8
  have _s11 : ¬p 22 := fun arg => h512 hm arg _s6 v1
  have _s12 : ¬p 70 := fun arg => h337 hm arg _s11
  have _s13 : ¬p 74 := fun arg => h369 hm arg _s11
  have _s14 : ¬p 69 := fun arg => h348 hm arg _s7 _s4 _s12 _s10
  have _s15 : p 72 := Classical.byContradiction (fun arg => h375 hm _s9 _s5 arg _s13)
  have _s16 : ¬p 4 := fun arg => h335 hm _s14 arg _s2
  exact h362 hm _s15 _s16

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 64 := fun arg => h487 hm arg
  have _s1 : ¬p 45 := fun arg => h438 hm arg
  have _s2 : p 24 := Classical.byContradiction (fun arg => h387 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h290 hm _s0 arg _s2
  have _s4 : ¬p 29 := fun arg => h22 hm arg _s3
  have _s5 : ¬p 37 := fun arg => h55 hm arg _s3
  have _s6 : ¬p 75 := fun arg => h513 hm arg v0
  have _s7 : ¬p 6 := fun arg => h507 hm _s6 arg
  have _s8 : ¬p 31 := fun arg => h28 hm arg _s7
  have _s9 : p 30 := Classical.byContradiction (fun arg => h406 hm _s4 arg _s8)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h25 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h26 hm _s9 arg
  have _s12 : p 38 := Classical.byContradiction (fun arg => h413 hm arg _s10)
  have _s13 : ¬p 14 := fun arg => h113 hm _s1 _s10 arg
  have _s14 : p 36 := Classical.byContradiction (fun arg => h69 hm _s12 _s11 arg _s5)
  exact h53 hm _s14 _s13

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : ¬p 76 := fun arg => h514 hm arg
  exact h508 hm _s0 v0

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h515 hm arg
  exact h15 hm v0 _s0

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h515 hm arg
  exact h241 hm v0 _s0

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h515 hm arg
  exact h334 hm v0 _s0

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h515 hm arg
  exact h366 hm v0 _s0

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,75] := by
  intro v0 v1
  have _s0 : ¬p 73 := fun arg => h519 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h25 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h26 hm v0 arg
  have _s3 : p 72 := Classical.byContradiction (fun arg => h501 hm arg _s1)
  exact h371 hm _s3 _s2 _s0 v1

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,7] := by
  intro v0 v1
  have _s0 : ¬p 44 := fun arg => h437 hm arg
  have _s1 : ¬p 69 := fun arg => h518 hm arg
  have _s2 : ¬p 58 := fun arg => h517 hm arg
  have _s3 : ¬p 70 := fun arg => h336 hm arg v1
  have _s4 : ¬p 56 := fun arg => h204 hm arg v1
  have _s5 : ¬p 42 := fun arg => h82 hm arg v1
  have _s6 : ¬p 31 := fun arg => h28 hm arg v1
  have _s7 : ¬p 22 := fun arg => h502 hm v0 arg
  have _s8 : ¬p 53 := fun arg => h196 hm arg _s7
  have _s9 : ¬p 59 := fun arg => h244 hm arg _s7
  have _s10 : ¬p 30 := fun arg => h520 hm arg v0
  have _s11 : p 29 := Classical.byContradiction (fun arg => h406 hm arg _s10 _s6)
  have _s12 : p 2 := Classical.byContradiction (fun arg => h22 hm _s11 arg)
  have _s13 : ¬p 3 := fun arg => h23 hm _s11 arg
  have _s14 : ¬p 16 := fun arg => h110 hm _s0 _s12 arg
  have _s15 : p 68 := Classical.byContradiction (fun arg => h493 hm arg _s12)
  have _s16 : p 71 := Classical.byContradiction (fun arg => h342 hm _s15 _s13 _s1 _s3 arg)
  have _s17 : ¬p 39 := fun arg => h74 hm arg _s14
  have _s18 : ¬p 62 := fun arg => h253 hm arg _s14
  have _s19 : ¬p 21 := fun arg => h498 hm arg _s15
  have _s20 : p 20 := Classical.byContradiction (fun arg => h340 hm _s16 arg)
  have _s21 : ¬p 60 := fun arg => h480 hm arg _s19 _s2 _s9 _s18
  have _s22 : p 54 := Classical.byContradiction (fun arg => h200 hm arg _s12 _s20)
  have _s23 : ¬p 4 := fun arg => h248 hm _s21 arg _s20
  have _s24 : p 57 := Classical.byContradiction (fun arg => h462 hm _s22 _s13 _s8 _s4 arg)
  have _s25 : ¬p 15 := fun arg => h468 hm arg _s22
  have _s26 : ¬p 41 := fun arg => h79 hm arg _s23
  have _s27 : p 14 := Classical.byContradiction (fun arg => h208 hm _s24 arg)
  have _s28 : ¬p 40 := fun arg => h91 hm arg _s25 _s17 _s26 _s5
  exact h78 hm _s28 _s12 _s27

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 65 := fun arg => h488 hm arg
  have _s1 : ¬p 44 := fun arg => h437 hm arg
  have _s2 : ¬p 58 := fun arg => h517 hm arg
  have _s3 : ¬p 31 := fun arg => h28 hm arg v0
  have _s4 : p 74 := Classical.byContradiction (fun arg => h521 hm arg v0)
  have _s5 : p 22 := Classical.byContradiction (fun arg => h369 hm _s4 arg)
  have _s6 : ¬p 4 := fun arg => h293 hm _s0 arg _s5
  have _s7 : ¬p 30 := fun arg => h25 hm arg _s6
  have _s8 : ¬p 60 := fun arg => h246 hm arg _s6
  have _s9 : p 29 := Classical.byContradiction (fun arg => h406 hm arg _s7 _s3)
  have _s10 : p 2 := Classical.byContradiction (fun arg => h22 hm _s9 arg)
  have _s11 : ¬p 3 := fun arg => h23 hm _s9 arg
  have _s12 : ¬p 16 := fun arg => h110 hm _s1 _s10 arg
  have _s13 : p 59 := Classical.byContradiction (fun arg => h245 hm arg _s10 _s5)
  have _s14 : ¬p 62 := fun arg => h253 hm arg _s12
  exact h477 hm _s13 _s11 _s2 _s8 _s14

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h522 hm arg)
  exact h419 hm v0 _s0

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h522 hm arg)
  have _s1 : ¬p 46 := fun arg => h439 hm arg
  exact h116 hm _s1 _s0 v0

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h522 hm arg)
  have _s1 : ¬p 66 := fun arg => h489 hm arg
  exact h296 hm _s1 _s0 v0

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h522 hm arg)
  exact h507 hm v0 _s0

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 42 := Classical.byContradiction (fun arg => h523 hm arg)
  exact h422 hm v0 _s0

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h524 hm arg
  exact h9 hm v0 _s0

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h524 hm arg
  exact h41 hm v0 _s0

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h524 hm arg
  exact h56 hm v0 _s0

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h524 hm arg
  exact h80 hm v0 _s0

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h524 hm arg
  exact h163 hm v0 _s0

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h525 hm arg
  exact h13 hm v0 _s0

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h525 hm arg
  exact h151 hm v0 _s0

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h525 hm arg
  exact h199 hm v0 _s0

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h525 hm arg
  exact h247 hm v0 _s0

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h525 hm arg
  exact h340 hm v0 _s0

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 75 := Classical.byContradiction (fun arg => h526 hm arg)
  have _s1 : ¬p 76 := fun arg => h514 hm arg
  exact h389 hm _s0 v0 _s1

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h29 hm v0 _s0

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h423 hm _s0 v0

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h424 hm _s0 v0

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 39 := fun arg => h540 hm arg
  exact h418 hm _s0 v0

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h542 hm arg
  exact h157 hm v0 _s0

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h542 hm arg
  exact h205 hm v0 _s0

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h542 hm arg
  exact h253 hm v0 _s0

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 65 := fun arg => h488 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h522 hm arg)
  have _s2 : ¬p 31 := fun arg => h539 hm arg
  have _s3 : ¬p 34 := fun arg => h529 hm arg
  have _s4 : ¬p 4 := fun arg => h293 hm _s0 arg v0
  have _s5 : p 70 := Classical.byContradiction (fun arg => h338 hm arg _s1 v0)
  have _s6 : ¬p 30 := fun arg => h25 hm arg _s4
  have _s7 : ¬p 3 := fun arg => h496 hm arg _s5
  have _s8 : p 29 := Classical.byContradiction (fun arg => h406 hm arg _s6 _s2)
  have _s9 : ¬p 35 := fun arg => h49 hm arg _s7 _s3
  have _s10 : p 2 := Classical.byContradiction (fun arg => h22 hm _s8 arg)
  exact h409 hm _s9 _s10

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h546 hm arg
  exact h14 hm v0 _s0

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h546 hm arg
  exact h196 hm v0 _s0

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h546 hm arg
  exact h244 hm v0 _s0

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h546 hm arg
  exact h337 hm v0 _s0

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h546 hm arg
  exact h369 hm v0 _s0

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 74 := fun arg => h551 hm arg
  exact h520 hm v0 _s0

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h552 hm arg
  have _s1 : ¬p 31 := fun arg => h539 hm arg
  exact h406 hm v0 _s0 _s1

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h553 hm arg)
  exact h22 hm _s0 v0

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h553 hm arg)
  exact h23 hm _s0 v0

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h554 hm arg)
  exact h409 hm v0 _s0

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h554 hm arg)
  exact h493 hm v0 _s0

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h554 hm arg)
  have _s1 : ¬p 40 := fun arg => h541 hm arg
  exact h78 hm _s1 _s0 v0

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 3 := fun arg => h555 hm arg
  have _s1 : p 68 := Classical.byContradiction (fun arg => h557 hm arg)
  have _s2 : ¬p 69 := fun arg => h518 hm arg
  have _s3 : ¬p 70 := fun arg => h550 hm arg
  have _s4 : ¬p 71 := fun arg => h537 hm arg
  exact h342 hm _s1 _s0 _s2 _s3 _s4

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h559 hm)

theorem decoded : (numeric data).relabel (decode 4 8) = specification 4 8 [] := by rfl

theorem covered : (specification 4 8 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 8) unsat

#print axioms covered

end Green28R06.Pair04x08

