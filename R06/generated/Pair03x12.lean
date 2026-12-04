import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x12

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
   [-32,31],
   [-34,33],
   [10],
   [34],
   [-35,1],
   [-35,-2],
   [35,-1,2]]

private def chunk1 : List (List Int) :=
  [[-36,3],
   [-36,-4],
   [36,-3,4],
   [-37,5],
   [-37,-6],
   [37,-5,6],
   [-38,7],
   [-38,-8],
   [38,-7,8],
   [35,36,37,38],
   [-39,1],
   [-39,9],
   [39,-1,-9],
   [-39,2],
   [-39,10],
   [-40,1],
   [-40,11],
   [40,-1,-11],
   [-41,3],
   [-41,9],
   [41,-3,-9],
   [-40,2,41],
   [-40,12,41],
   [-2,-12,-41]]

private def chunk2 : List (List Int) :=
  [[-41,4,40],
   [-41,10,40],
   [-4,-10,-40],
   [-42,1],
   [-42,13],
   [42,-1,-13],
   [-43,3],
   [-43,11],
   [43,-3,-11],
   [-44,5],
   [-44,9],
   [44,-5,-9],
   [-42,2,43,44],
   [-42,14,43,44],
   [-2,-14,-43],
   [-2,-14,-44],
   [-43,4,42,44],
   [-43,12,42,44],
   [-4,-12,-42],
   [-4,-12,-44],
   [-44,6,42,43],
   [-44,10,42,43],
   [-6,-10,-42],
   [-6,-10,-43]]

private def chunk3 : List (List Int) :=
  [[-45,1],
   [-45,15],
   [45,-1,-15],
   [-46,3],
   [-46,13],
   [46,-3,-13],
   [-47,5],
   [-47,11],
   [47,-5,-11],
   [-48,7],
   [-48,9],
   [48,-7,-9],
   [-45,2,46,47,48],
   [-45,16,46,47,48],
   [-2,-16,-46],
   [-2,-16,-47],
   [-2,-16,-48],
   [-46,4,45,47,48],
   [-46,14,45,47,48],
   [-4,-14,-45],
   [-4,-14,-47],
   [-4,-14,-48],
   [-47,6,45,46,48],
   [-47,12,45,46,48]]

private def chunk4 : List (List Int) :=
  [[-6,-12,-45],
   [-6,-12,-46],
   [-6,-12,-48],
   [-48,8,45,46,47],
   [-48,10,45,46,47],
   [-8,-10,-45],
   [-8,-10,-46],
   [-8,-10,-47],
   [-49,1],
   [-49,17],
   [49,-1,-17],
   [-50,3],
   [-50,15],
   [50,-3,-15],
   [-51,5],
   [-51,13],
   [51,-5,-13],
   [-52,7],
   [-52,11],
   [52,-7,-11],
   [-49,2,50,51,52],
   [-49,18,50,51,52],
   [-2,-18,-50],
   [-2,-18,-51]]

private def chunk5 : List (List Int) :=
  [[-2,-18,-52],
   [-50,4,49,51,52],
   [-50,16,49,51,52],
   [-4,-16,-49],
   [-4,-16,-51],
   [-4,-16,-52],
   [-51,6,49,50,52],
   [-51,14,49,50,52],
   [-6,-14,-49],
   [-6,-14,-50],
   [-6,-14,-52],
   [-52,8,49,50,51],
   [-52,12,49,50,51],
   [-8,-12,-49],
   [-8,-12,-50],
   [-8,-12,-51],
   [-53,1],
   [-53,19],
   [53,-1,-19],
   [-54,3],
   [-54,17],
   [54,-3,-17],
   [-55,5],
   [-55,15]]

private def chunk6 : List (List Int) :=
  [[55,-5,-15],
   [-56,7],
   [-56,13],
   [56,-7,-13],
   [-53,2,54,55,56],
   [-53,20,54,55,56],
   [-2,-20,-54],
   [-2,-20,-55],
   [-2,-20,-56],
   [-54,4,53,55,56],
   [-54,18,53,55,56],
   [-4,-18,-53],
   [-4,-18,-55],
   [-4,-18,-56],
   [-55,6,53,54,56],
   [-55,16,53,54,56],
   [-6,-16,-53],
   [-6,-16,-54],
   [-6,-16,-56],
   [-56,8,53,54,55],
   [-56,14,53,54,55],
   [-8,-14,-53],
   [-8,-14,-54],
   [-8,-14,-55]]

private def chunk7 : List (List Int) :=
  [[-57,1],
   [-57,21],
   [57,-1,-21],
   [-58,3],
   [-58,19],
   [58,-3,-19],
   [-59,5],
   [-59,17],
   [59,-5,-17],
   [-60,7],
   [-60,15],
   [60,-7,-15],
   [-57,2,58,59,60],
   [-57,22,58,59,60],
   [-2,-22,-58],
   [-2,-22,-59],
   [-2,-22,-60],
   [-58,4,57,59,60],
   [-58,20,57,59,60],
   [-4,-20,-57],
   [-4,-20,-59],
   [-4,-20,-60],
   [-59,6,57,58,60],
   [-59,18,57,58,60]]

private def chunk8 : List (List Int) :=
  [[-6,-18,-57],
   [-6,-18,-58],
   [-6,-18,-60],
   [-60,8,57,58,59],
   [-60,16,57,58,59],
   [-8,-16,-57],
   [-8,-16,-58],
   [-8,-16,-59],
   [-61,1],
   [-61,23],
   [61,-1,-23],
   [-62,3],
   [-62,21],
   [62,-3,-21],
   [-63,5],
   [-63,19],
   [63,-5,-19],
   [-64,7],
   [-64,17],
   [64,-7,-17],
   [-61,2,62,63,64],
   [-61,24,62,63,64],
   [-2,-24,-62],
   [-2,-24,-63]]

private def chunk9 : List (List Int) :=
  [[-2,-24,-64],
   [-62,4,61,63,64],
   [-62,22,61,63,64],
   [-4,-22,-61],
   [-4,-22,-63],
   [-4,-22,-64],
   [-63,6,61,62,64],
   [-63,20,61,62,64],
   [-6,-20,-61],
   [-6,-20,-62],
   [-6,-20,-64],
   [-64,8,61,62,63],
   [-64,18,61,62,63],
   [-8,-18,-61],
   [-8,-18,-62],
   [-8,-18,-63],
   [-65,1],
   [-65,25],
   [65,-1,-25],
   [-66,3],
   [-66,23],
   [66,-3,-23],
   [-67,5],
   [-67,21]]

private def chunk10 : List (List Int) :=
  [[67,-5,-21],
   [-68,7],
   [-68,19],
   [68,-7,-19],
   [-65,2,66,67,68],
   [-65,26,66,67,68],
   [-2,-26,-66],
   [-2,-26,-67],
   [-2,-26,-68],
   [-66,4,65,67,68],
   [-66,24,65,67,68],
   [-4,-24,-65],
   [-4,-24,-67],
   [-4,-24,-68],
   [-67,6,65,66,68],
   [-67,22,65,66,68],
   [-6,-22,-65],
   [-6,-22,-66],
   [-6,-22,-68],
   [-68,8,65,66,67],
   [-68,20,65,66,67],
   [-8,-20,-65],
   [-8,-20,-66],
   [-8,-20,-67]]

private def chunk11 : List (List Int) :=
  [[-69,1],
   [-69,27],
   [69,-1,-27],
   [-70,3],
   [-70,25],
   [70,-3,-25],
   [-71,5],
   [-71,23],
   [71,-5,-23],
   [-72,7],
   [-72,21],
   [72,-7,-21],
   [-69,2,70,71,72],
   [-69,28,70,71,72],
   [-2,-28,-70],
   [-2,-28,-71],
   [-2,-28,-72],
   [-70,4,69,71,72],
   [-70,26,69,71,72],
   [-4,-26,-69],
   [-4,-26,-71],
   [-4,-26,-72],
   [-71,6,69,70,72],
   [-71,24,69,70,72]]

private def chunk12 : List (List Int) :=
  [[-6,-24,-69],
   [-6,-24,-70],
   [-6,-24,-72],
   [-72,8,69,70,71],
   [-72,22,69,70,71],
   [-8,-22,-69],
   [-8,-22,-70],
   [-8,-22,-71],
   [-73,1],
   [-73,29],
   [73,-1,-29],
   [-74,3],
   [-74,27],
   [74,-3,-27],
   [-75,5],
   [-75,25],
   [75,-5,-25],
   [-76,7],
   [-76,23],
   [76,-7,-23],
   [-73,2,74,75,76],
   [-73,30,74,75,76],
   [-2,-30,-74],
   [-2,-30,-75]]

private def chunk13 : List (List Int) :=
  [[-2,-30,-76],
   [-74,4,73,75,76],
   [-74,28,73,75,76],
   [-4,-28,-73],
   [-4,-28,-75],
   [-4,-28,-76],
   [-75,6,73,74,76],
   [-75,26,73,74,76],
   [-6,-26,-73],
   [-6,-26,-74],
   [-6,-26,-76],
   [-76,8,73,74,75],
   [-76,24,73,74,75],
   [-8,-24,-73],
   [-8,-24,-74],
   [-8,-24,-75],
   [-77,1],
   [-77,31],
   [77,-1,-31],
   [-78,3],
   [-78,29],
   [78,-3,-29],
   [-79,5],
   [-79,27]]

private def chunk14 : List (List Int) :=
  [[79,-5,-27],
   [-80,7],
   [-80,25],
   [80,-7,-25],
   [-77,2,78,79,80],
   [-77,32,78,79,80],
   [-2,-32,-78],
   [-2,-32,-79],
   [-2,-32,-80],
   [-78,4,77,79,80],
   [-78,30,77,79,80],
   [-4,-30,-77],
   [-4,-30,-79],
   [-4,-30,-80],
   [-79,6,77,78,80],
   [-79,28,77,78,80],
   [-6,-28,-77],
   [-6,-28,-78],
   [-6,-28,-80],
   [-80,8,77,78,79],
   [-80,26,77,78,79],
   [-8,-26,-77],
   [-8,-26,-78],
   [-8,-26,-79]]

private def chunk15 : List (List Int) :=
  [[-81,1],
   [-81,33],
   [81,-1,-33],
   [-82,3],
   [-82,31],
   [82,-3,-31],
   [-83,5],
   [-83,29],
   [83,-5,-29],
   [-84,7],
   [-84,27],
   [84,-7,-27],
   [-81,2,82,83,84],
   [-81,34,82,83,84],
   [-2,-34,-82],
   [-2,-34,-83],
   [-2,-34,-84],
   [-82,4,81,83,84],
   [-82,32,81,83,84],
   [-4,-32,-81],
   [-4,-32,-83],
   [-4,-32,-84],
   [-83,6,81,82,84],
   [-83,30,81,82,84]]

private def chunk16 : List (List Int) :=
  [[-6,-30,-81],
   [-6,-30,-82],
   [-6,-30,-84],
   [-84,8,81,82,83],
   [-84,28,81,82,83],
   [-8,-28,-81],
   [-8,-28,-82],
   [-8,-28,-83],
   [-85,3],
   [-85,33],
   [85,-3,-33],
   [-86,5],
   [-86,31],
   [86,-5,-31],
   [-87,7],
   [-87,29],
   [87,-7,-29],
   [-85,4,86,87],
   [-85,34,86,87],
   [-4,-34,-86],
   [-4,-34,-87],
   [-86,6,85,87],
   [-86,32,85,87],
   [-6,-32,-85]]

private def chunk17 : List (List Int) :=
  [[-6,-32,-87],
   [-87,8,85,86],
   [-87,30,85,86],
   [-8,-30,-85],
   [-8,-30,-86],
   [-88,5],
   [-88,33],
   [88,-5,-33],
   [-89,7],
   [-89,31],
   [89,-7,-31],
   [-88,6,89],
   [-88,34,89],
   [-6,-34,-89],
   [-89,8,88],
   [-89,32,88],
   [-8,-32,-88],
   [-90,7],
   [-90,33],
   [90,-7,-33],
   [-90,8],
   [-90,34]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-2] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,3] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-4] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,5] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-6] := hm 1 4 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-8] := hm 1 7 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,36,37,38] := hm 1 9 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-9] := hm 1 12 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,11] := hm 1 16 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-1,-11] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-3,-9] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-41] := hm 1 23 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,4,40] := hm 2 0 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-40] := hm 2 2 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,13] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-13] := hm 2 5 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-3,-11] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,5] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-5,-9] := hm 2 11 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-43] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-44] := hm 2 15 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,12,42,44] := hm 2 17 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-42] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-43] := hm 2 23 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-15] := hm 3 2 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3,-13] := hm 3 5 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-5,-11] := hm 3 8 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-7,-9] := hm 3 11 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-46] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-47] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-48] := hm 3 16 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-48] := hm 3 21 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-48] := hm 4 2 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-45] := hm 4 5 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-46] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-47] := hm 4 7 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-17] := hm 4 10 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,15] := hm 4 12 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,5] := hm 4 14 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-7,-11] := hm 4 19 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,18,50,51,52] := hm 4 21 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-51] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-52] := hm 5 0 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,6,49,50,52] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,14,49,50,52] := hm 5 7 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,12,49,50,51] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-49] := hm 5 13 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-51] := hm 5 15 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-19] := hm 5 18 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,15] := hm 5 23 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,13] := hm 6 2 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-7,-13] := hm 6 3 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,20,54,55,56] := hm 6 5 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-54] := hm 6 6 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-56] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53,55,56] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,18,53,55,56] := hm 6 10 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,14,53,54,55] := hm 6 20 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-53] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-54] := hm 6 22 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-21] := hm 7 2 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,5] := hm 7 6 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,15] := hm 7 10 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,22,58,59,60] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-58] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-59] := hm 7 15 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,4,57,59,60] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,20,57,59,60] := hm 7 18 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,6,57,58,60] := hm 7 22 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,18,57,58,60] := hm 7 23 _ rfl

private theorem h203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-23] := hm 8 10 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,5] := hm 8 14 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-7,-17] := hm 8 19 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-62] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-63] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-64] := hm 9 0 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-61] := hm 9 13 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-62] := hm 9 14 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-63] := hm 9 15 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-1,-25] := hm 9 18 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,5] := hm 9 22 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-7,-19] := hm 10 3 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-66] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-67] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-68] := hm 10 8 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-65] := hm 10 21 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-66] := hm 10 22 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-67] := hm 10 23 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,27] := hm 11 1 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-1,-27] := hm 11 2 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,5] := hm 11 6 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-7,-21] := hm 11 11 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-70] := hm 11 14 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-71] := hm 11 15 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-72] := hm 11 16 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-69] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-70] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-71] := hm 12 7 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-1,-29] := hm 12 10 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,27] := hm 12 12 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,5] := hm 12 14 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-7,-23] := hm 12 19 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 12 22 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-75] := hm 12 23 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-76] := hm 13 0 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-73] := hm 13 13 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-74] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-75] := hm 13 15 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,31] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-1,-31] := hm 13 18 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,27] := hm 13 23 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-7,-25] := hm 14 3 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-78] := hm 14 6 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-79] := hm 14 7 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-80] := hm 14 8 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-77] := hm 14 21 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-78] := hm 14 22 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-79] := hm 14 23 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-1,-33] := hm 15 2 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-3,-31] := hm 15 5 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-5,-29] := hm 15 8 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-7,-27] := hm 15 11 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-82] := hm 15 14 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-83] := hm 15 15 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-84] := hm 15 16 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-81] := hm 15 19 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-81] := hm 16 0 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,3] := hm 16 8 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-3,-33] := hm 16 10 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,31] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-5,-31] := hm 16 13 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,29] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-7,-29] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,4,86,87] := hm 16 17 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-86] := hm 16 19 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-87] := hm 16 20 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,6,85,87] := hm 16 21 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-85] := hm 17 3 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-86] := hm 17 4 _ rfl

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,5] := hm 17 5 _ rfl

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-5,-33] := hm 17 7 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,31] := hm 17 9 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-7,-31] := hm 17 10 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,6,89] := hm 17 11 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-89] := hm 17 13 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-88] := hm 17 16 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-7,-33] := hm 17 19 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h7 hm _s0 v0

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h19 hm _s0 v0

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h23 hm v0 _s0

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h32 hm v0 _s0

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,37] := by
  intro v0 v1
  have _s0 : ¬p 34 := fun arg => h435 hm arg
  have _s1 : ¬p 37 := fun arg => h436 hm arg
  exact h34 hm _s0 v0 v1 _s1

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h433 hm arg)
  exact h37 hm v0 _s0 _s1

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h42 hm v0 _s0 v1

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h433 hm arg)
  exact h45 hm v0 v1 _s0

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h48 hm _s0 v0 v1

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h51 hm v0 _s0 v1

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h54 hm v0 _s0 v1

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h433 hm arg)
  exact h60 hm v0 v1 _s0

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h63 hm _s0 v0 v1

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h64 hm _s0 v0 v1

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h71 hm v0 _s0 v1

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-43] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h72 hm v0 _s0 v1

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h75 hm v0 _s0 v1

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h433 hm arg)
  exact h84 hm v0 _s0 _s1

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h87 hm _s0 v0 v1

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h88 hm _s0 v0 v1

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 47 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h89 hm _s0 v0 _s1

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 47 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h94 hm v0 v1 _s0

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 47 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h99 hm v0 v1 _s0

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h102 hm _s0 _s1 v0

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 44 := fun arg => h456 hm arg
  exact h449 hm _s0 v0

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h103 hm _s0 _s1 v0

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h104 hm _s0 _s1 v0

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h107 hm v0 _s0 v1

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h457 hm arg
  exact h109 hm v0 _s0

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,18,51,52] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 49 := fun arg => h461 hm arg
  exact h118 hm v0 v1 _s0 v2 v3

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h120 hm _s0 v0 v1

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h121 hm _s0 v0 v1

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,6,49,52] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 49 := fun arg => h461 hm arg
  exact h127 hm v0 v1 v2 _s0 v3

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,14,49,52] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 49 := fun arg => h461 hm arg
  exact h128 hm v0 v1 v2 _s0 v3

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,12,49,51] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 49 := fun arg => h461 hm arg
  exact h133 hm v0 v1 v2 _s0 v3

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-49] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-51] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h139 hm v0 _s0 v1

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h457 hm arg
  exact h144 hm v0 _s0

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  exact h148 hm v0 _s0 v1

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,20,54,56] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 54 := fun arg => h472 hm arg
  exact h150 hm v0 v1 v2 _s0 v3

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h151 hm _s0 v0 v1

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h153 hm _s0 v0 v1

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53,56] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 54 := fun arg => h472 hm arg
  exact h154 hm v0 v1 v2 _s0 v3

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,18,53,56] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 54 := fun arg => h472 hm arg
  exact h155 hm v0 v1 v2 _s0 v3

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,14,53,54] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 54 := fun arg => h472 hm arg
  exact h165 hm v0 v1 v2 v3 _s0

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-53] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h166 hm _s0 v0 v1

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-54] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h167 hm _s0 v0 v1

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h171 hm v0 _s0 v1

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h457 hm arg
  exact h179 hm v0 _s0

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,22,58,59] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 59 := fun arg => h483 hm arg
  exact h182 hm v0 v1 v2 v3 _s0

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,4,57,59] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 59 := fun arg => h483 hm arg
  exact h186 hm v0 v1 v2 v3 _s0

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,20,57,59] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 59 := fun arg => h483 hm arg
  exact h187 hm v0 v1 v2 v3 _s0

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,6,57,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 59 := fun arg => h483 hm arg
  exact h191 hm v0 v1 v2 v3 _s0

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,18,57,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 59 := fun arg => h483 hm arg
  exact h192 hm v0 v1 v2 v3 _s0

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h203 hm v0 _s0 v1

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  exact h212 hm v0 _s0 v1

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h215 hm _s0 v0 v1

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h216 hm _s0 v0 v1

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h217 hm _s0 v0 v1

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-61] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h230 hm _s0 v0 v1

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-62] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h231 hm _s0 v0 v1

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-63] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h232 hm _s0 v0 v1

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h235 hm v0 _s0 v1

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  exact h244 hm v0 _s0 v1

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-65] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h262 hm _s0 v0 v1

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-66] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h263 hm _s0 v0 v1

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-67] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h264 hm _s0 v0 v1

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h267 hm v0 _s0 v1

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  exact h276 hm v0 _s0 v1

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h279 hm _s0 v0 v1

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h280 hm _s0 v0 v1

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h281 hm _s0 v0 v1

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-69] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h294 hm _s0 v0 v1

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-70] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h295 hm _s0 v0 v1

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-71] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h296 hm _s0 v0 v1

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  exact h308 hm v0 _s0 v1

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h311 hm _s0 v0 v1

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h312 hm _s0 v0 v1

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h313 hm _s0 v0 v1

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-73] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h326 hm _s0 v0 v1

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-74] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h327 hm _s0 v0 v1

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-75] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h328 hm _s0 v0 v1

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  exact h331 hm v0 _s0 v1

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-25] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  exact h340 hm v0 _s0 v1

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h343 hm _s0 v0 v1

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h344 hm _s0 v0 v1

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h345 hm _s0 v0 v1

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-77] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h358 hm _s0 v0 v1

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-78] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h359 hm _s0 v0 v1

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-79] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h360 hm _s0 v0 v1

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h431 hm arg)
  have _s1 : p 32 := Classical.byContradiction (fun arg => h434 hm arg)
  exact h363 hm v0 _s0 _s1

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-27] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  exact h372 hm v0 _s0 v1

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h375 hm _s0 _s1 v0

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h376 hm _s0 _s1 v0

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h377 hm _s0 _s1 v0

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 83 := fun arg => h535 hm arg
  exact h532 hm _s0 v0

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h536 hm arg
  exact h16 hm v0 _s0

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h536 hm arg
  exact h266 hm v0 _s0

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h536 hm arg
  exact h301 hm v0 _s0

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h536 hm arg
  exact h336 hm v0 _s0

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32] := by
  intro v0 v1
  have _s0 : p 80 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h380 hm v0 v1 _s0

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30] := by
  intro v0 v1
  have _s0 : p 80 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h385 hm v0 v1 _s0

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-3] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h434 hm arg)
  exact h395 hm v0 v1 _s0

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-29] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  exact h401 hm v0 _s0 v1

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-86] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h404 hm v0 _s0 v1

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-87] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h405 hm v0 _s0 v1

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-85] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h412 hm _s0 v0 v1

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-86] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h413 hm _s0 v0 v1

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-5] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h434 hm arg)
  exact h416 hm v0 v1 _s0

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-31] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  exact h419 hm v0 _s0 v1

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-89] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h422 hm v0 _s0 v1

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-88] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h432 hm arg)
  have _s1 : p 32 := Classical.byContradiction (fun arg => h434 hm arg)
  exact h428 hm v0 _s0 _s1

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 81 := fun arg => h533 hm arg
  have _s1 : ¬p 82 := fun arg => h534 hm arg
  have _s2 : p 30 := Classical.byContradiction (fun arg => h418 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h551 hm arg v0
  have _s4 : ¬p 2 := fun arg => h366 hm _s0 arg _s2
  have _s5 : ¬p 35 := fun arg => h25 hm arg _s4
  have _s6 : ¬p 84 := fun arg => h393 hm arg _s4
  have _s7 : p 36 := Classical.byContradiction (fun arg => h437 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h28 hm _s7 arg)
  have _s9 : ¬p 28 := fun arg => h369 hm _s1 _s8 arg
  have _s10 : p 85 := Classical.byContradiction (fun arg => h398 hm arg _s8 _s2)
  have _s11 : ¬p 86 := fun arg => h400 hm arg _s9
  exact h406 hm _s10 _s3 _s6 _s11

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 88 := fun arg => h554 hm arg
  exact h550 hm _s0 v0

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h555 hm arg
  exact h18 hm v0 _s0

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h555 hm arg
  exact h330 hm v0 _s0

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h555 hm arg
  exact h397 hm v0 _s0

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 88 := fun arg => h554 hm arg
  have _s1 : ¬p 46 := fun arg => h459 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h414 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h420 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h81 hm _s1 _s2 arg
  have _s5 : ¬p 36 := fun arg => h29 hm arg _s3
  have _s6 : ¬p 39 := fun arg => h41 hm arg _s4
  have _s7 : p 35 := Classical.byContradiction (fun arg => h437 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h25 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h26 hm _s7 arg
  have _s10 : p 40 := Classical.byContradiction (fun arg => h440 hm arg _s8)
  exact h49 hm _s10 _s9 _s6

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 87 := fun arg => h559 hm arg
  exact h549 hm _s0 v0

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h560 hm arg
  exact h3 hm v0 _s0

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h560 hm arg
  exact h28 hm v0 _s0

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h560 hm arg
  exact h58 hm v0 _s0

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h560 hm arg
  exact h111 hm v0 _s0

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h560 hm arg
  exact h175 hm v0 _s0

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h560 hm arg
  exact h207 hm v0 _s0

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h560 hm arg
  exact h239 hm v0 _s0

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h560 hm arg
  exact h271 hm v0 _s0

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h560 hm arg
  exact h303 hm v0 _s0

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h562 hm arg
  exact h437 hm v0 _s0

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h570 hm arg)
  exact h25 hm _s0 v0

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h570 hm arg)
  exact h26 hm _s0 v0

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h571 hm arg)
  exact h440 hm v0 _s0

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h571 hm arg)
  have _s1 : ¬p 45 := fun arg => h458 hm arg
  exact h78 hm _s1 _s0 v0

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h571 hm arg)
  exact h543 hm v0 _s0

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 40 := Classical.byContradiction (fun arg => h573 hm arg)
  exact h441 hm v0 _s0

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 40 := Classical.byContradiction (fun arg => h573 hm arg)
  have _s1 : ¬p 3 := fun arg => h572 hm arg
  exact h49 hm _s0 _s1 v0

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h574 hm arg
  exact h9 hm v0 _s0

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h574 hm arg
  exact h53 hm v0 _s0

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h574 hm arg
  exact h147 hm v0 _s0

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 84 := Classical.byContradiction (fun arg => h575 hm arg)
  exact h547 hm v0 _s0

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87] := by
  intro v0
  have _s0 : p 84 := Classical.byContradiction (fun arg => h575 hm arg)
  have _s1 : ¬p 85 := fun arg => h558 hm arg
  have _s2 : ¬p 3 := fun arg => h572 hm arg
  exact h402 hm _s0 _s2 _s1 v0

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h576 hm arg
  have _s1 : ¬p 41 := fun arg => h579 hm arg
  have _s2 : ¬p 43 := fun arg => h563 hm arg
  exact h66 hm v0 _s0 _s1 _s2

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h577 hm arg)
  exact h41 hm _s0 v0

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 86 := Classical.byContradiction (fun arg => h582 hm arg)
  exact h400 hm _s0 v0

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 42 := fun arg => h583 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h584 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h571 hm arg)
  exact h57 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h586 hm)

theorem decoded : (numeric data).relabel (decode 3 12) = specification 3 12 [] := by rfl

theorem covered : (specification 3 12 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 12) unsat

#print axioms covered

end Green28R06.Pair03x12

