import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x09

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
   [-30,29],
   [12],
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
   [-35,9],
   [-35,-10],
   [35,-9,10],
   [31,32,33,34,35],
   [-36,1],
   [-36,11],
   [36,-1,-11],
   [-36,2],
   [-36,12],
   [-37,1],
   [-37,13],
   [37,-1,-13],
   [-38,3],
   [-38,11],
   [38,-3,-11],
   [-37,2,38],
   [-37,14,38]]

private def chunk2 : List (List Int) :=
  [[-2,-14,-38],
   [-38,4,37],
   [-38,12,37],
   [-4,-12,-37],
   [-39,1],
   [-39,15],
   [39,-1,-15],
   [-40,3],
   [-40,13],
   [40,-3,-13],
   [-41,5],
   [-41,11],
   [41,-5,-11],
   [-39,2,40,41],
   [-39,16,40,41],
   [-2,-16,-40],
   [-2,-16,-41],
   [-40,4,39,41],
   [-40,14,39,41],
   [-4,-14,-39],
   [-4,-14,-41],
   [-41,6,39,40],
   [-41,12,39,40],
   [-6,-12,-39]]

private def chunk3 : List (List Int) :=
  [[-6,-12,-40],
   [-42,1],
   [-42,17],
   [42,-1,-17],
   [-43,3],
   [-43,15],
   [43,-3,-15],
   [-44,5],
   [-44,13],
   [44,-5,-13],
   [-45,7],
   [-45,11],
   [45,-7,-11],
   [-42,2,43,44,45],
   [-42,18,43,44,45],
   [-2,-18,-43],
   [-2,-18,-44],
   [-2,-18,-45],
   [-43,4,42,44,45],
   [-43,16,42,44,45],
   [-4,-16,-42],
   [-4,-16,-44],
   [-4,-16,-45],
   [-44,6,42,43,45]]

private def chunk4 : List (List Int) :=
  [[-44,14,42,43,45],
   [-6,-14,-42],
   [-6,-14,-43],
   [-6,-14,-45],
   [-45,8,42,43,44],
   [-45,12,42,43,44],
   [-8,-12,-42],
   [-8,-12,-43],
   [-8,-12,-44],
   [-46,1],
   [-46,19],
   [46,-1,-19],
   [-47,3],
   [-47,17],
   [47,-3,-17],
   [-48,5],
   [-48,15],
   [48,-5,-15],
   [-49,7],
   [-49,13],
   [49,-7,-13],
   [-50,9],
   [-50,11],
   [50,-9,-11]]

private def chunk5 : List (List Int) :=
  [[-46,2,47,48,49,50],
   [-46,20,47,48,49,50],
   [-2,-20,-47],
   [-2,-20,-48],
   [-2,-20,-49],
   [-2,-20,-50],
   [-47,4,46,48,49,50],
   [-47,18,46,48,49,50],
   [-4,-18,-46],
   [-4,-18,-48],
   [-4,-18,-49],
   [-4,-18,-50],
   [-48,6,46,47,49,50],
   [-48,16,46,47,49,50],
   [-6,-16,-46],
   [-6,-16,-47],
   [-6,-16,-49],
   [-6,-16,-50],
   [-49,8,46,47,48,50],
   [-49,14,46,47,48,50],
   [-8,-14,-46],
   [-8,-14,-47],
   [-8,-14,-48],
   [-8,-14,-50]]

private def chunk6 : List (List Int) :=
  [[-50,10,46,47,48,49],
   [-50,12,46,47,48,49],
   [-10,-12,-46],
   [-10,-12,-47],
   [-10,-12,-48],
   [-10,-12,-49],
   [-51,1],
   [-51,21],
   [51,-1,-21],
   [-52,3],
   [-52,19],
   [52,-3,-19],
   [-53,5],
   [-53,17],
   [53,-5,-17],
   [-54,7],
   [-54,15],
   [54,-7,-15],
   [-55,9],
   [-55,13],
   [55,-9,-13],
   [-51,2,52,53,54,55],
   [-51,22,52,53,54,55],
   [-2,-22,-52]]

private def chunk7 : List (List Int) :=
  [[-2,-22,-53],
   [-2,-22,-54],
   [-2,-22,-55],
   [-52,4,51,53,54,55],
   [-52,20,51,53,54,55],
   [-4,-20,-51],
   [-4,-20,-53],
   [-4,-20,-54],
   [-4,-20,-55],
   [-53,6,51,52,54,55],
   [-53,18,51,52,54,55],
   [-6,-18,-51],
   [-6,-18,-52],
   [-6,-18,-54],
   [-6,-18,-55],
   [-54,8,51,52,53,55],
   [-54,16,51,52,53,55],
   [-8,-16,-51],
   [-8,-16,-52],
   [-8,-16,-53],
   [-8,-16,-55],
   [-55,10,51,52,53,54],
   [-55,14,51,52,53,54],
   [-10,-14,-51]]

private def chunk8 : List (List Int) :=
  [[-10,-14,-52],
   [-10,-14,-53],
   [-10,-14,-54],
   [-56,1],
   [-56,23],
   [56,-1,-23],
   [-57,3],
   [-57,21],
   [57,-3,-21],
   [-58,5],
   [-58,19],
   [58,-5,-19],
   [-59,7],
   [-59,17],
   [59,-7,-17],
   [-60,9],
   [-60,15],
   [60,-9,-15],
   [-56,2,57,58,59,60],
   [-56,24,57,58,59,60],
   [-2,-24,-57],
   [-2,-24,-58],
   [-2,-24,-59],
   [-2,-24,-60]]

private def chunk9 : List (List Int) :=
  [[-57,4,56,58,59,60],
   [-57,22,56,58,59,60],
   [-4,-22,-56],
   [-4,-22,-58],
   [-4,-22,-59],
   [-4,-22,-60],
   [-58,6,56,57,59,60],
   [-58,20,56,57,59,60],
   [-6,-20,-56],
   [-6,-20,-57],
   [-6,-20,-59],
   [-6,-20,-60],
   [-59,8,56,57,58,60],
   [-59,18,56,57,58,60],
   [-8,-18,-56],
   [-8,-18,-57],
   [-8,-18,-58],
   [-8,-18,-60],
   [-60,10,56,57,58,59],
   [-60,16,56,57,58,59],
   [-10,-16,-56],
   [-10,-16,-57],
   [-10,-16,-58],
   [-10,-16,-59]]

private def chunk10 : List (List Int) :=
  [[-61,1],
   [-61,25],
   [61,-1,-25],
   [-62,3],
   [-62,23],
   [62,-3,-23],
   [-63,5],
   [-63,21],
   [63,-5,-21],
   [-64,7],
   [-64,19],
   [64,-7,-19],
   [-65,9],
   [-65,17],
   [65,-9,-17],
   [-61,2,62,63,64,65],
   [-61,26,62,63,64,65],
   [-2,-26,-62],
   [-2,-26,-63],
   [-2,-26,-64],
   [-2,-26,-65],
   [-62,4,61,63,64,65],
   [-62,24,61,63,64,65],
   [-4,-24,-61]]

private def chunk11 : List (List Int) :=
  [[-4,-24,-63],
   [-4,-24,-64],
   [-4,-24,-65],
   [-63,6,61,62,64,65],
   [-63,22,61,62,64,65],
   [-6,-22,-61],
   [-6,-22,-62],
   [-6,-22,-64],
   [-6,-22,-65],
   [-64,8,61,62,63,65],
   [-64,20,61,62,63,65],
   [-8,-20,-61],
   [-8,-20,-62],
   [-8,-20,-63],
   [-8,-20,-65],
   [-65,10,61,62,63,64],
   [-65,18,61,62,63,64],
   [-10,-18,-61],
   [-10,-18,-62],
   [-10,-18,-63],
   [-10,-18,-64],
   [-66,1],
   [-66,27],
   [66,-1,-27]]

private def chunk12 : List (List Int) :=
  [[-67,3],
   [-67,25],
   [67,-3,-25],
   [-68,5],
   [-68,23],
   [68,-5,-23],
   [-69,7],
   [-69,21],
   [69,-7,-21],
   [-70,9],
   [-70,19],
   [70,-9,-19],
   [-66,2,67,68,69,70],
   [-66,28,67,68,69,70],
   [-2,-28,-67],
   [-2,-28,-68],
   [-2,-28,-69],
   [-2,-28,-70],
   [-67,4,66,68,69,70],
   [-67,26,66,68,69,70],
   [-4,-26,-66],
   [-4,-26,-68],
   [-4,-26,-69],
   [-4,-26,-70]]

private def chunk13 : List (List Int) :=
  [[-68,6,66,67,69,70],
   [-68,24,66,67,69,70],
   [-6,-24,-66],
   [-6,-24,-67],
   [-6,-24,-69],
   [-6,-24,-70],
   [-69,8,66,67,68,70],
   [-69,22,66,67,68,70],
   [-8,-22,-66],
   [-8,-22,-67],
   [-8,-22,-68],
   [-8,-22,-70],
   [-70,10,66,67,68,69],
   [-70,20,66,67,68,69],
   [-10,-20,-66],
   [-10,-20,-67],
   [-10,-20,-68],
   [-10,-20,-69],
   [-71,1],
   [-71,29],
   [71,-1,-29],
   [-72,3],
   [-72,27],
   [72,-3,-27]]

private def chunk14 : List (List Int) :=
  [[-73,5],
   [-73,25],
   [73,-5,-25],
   [-74,7],
   [-74,23],
   [74,-7,-23],
   [-75,9],
   [-75,21],
   [75,-9,-21],
   [-71,2,72,73,74,75],
   [-71,30,72,73,74,75],
   [-2,-30,-72],
   [-2,-30,-73],
   [-2,-30,-74],
   [-2,-30,-75],
   [-72,4,71,73,74,75],
   [-72,28,71,73,74,75],
   [-4,-28,-71],
   [-4,-28,-73],
   [-4,-28,-74],
   [-4,-28,-75],
   [-73,6,71,72,74,75],
   [-73,26,71,72,74,75],
   [-6,-26,-71]]

private def chunk15 : List (List Int) :=
  [[-6,-26,-72],
   [-6,-26,-74],
   [-6,-26,-75],
   [-74,8,71,72,73,75],
   [-74,24,71,72,73,75],
   [-8,-24,-71],
   [-8,-24,-72],
   [-8,-24,-73],
   [-8,-24,-75],
   [-75,10,71,72,73,74],
   [-75,22,71,72,73,74],
   [-10,-22,-71],
   [-10,-22,-72],
   [-10,-22,-73],
   [-10,-22,-74],
   [-76,3],
   [-76,29],
   [76,-3,-29],
   [-77,5],
   [-77,27],
   [77,-5,-27],
   [-78,7],
   [-78,25],
   [78,-7,-25]]

private def chunk16 : List (List Int) :=
  [[-79,9],
   [-79,23],
   [79,-9,-23],
   [-76,4,77,78,79],
   [-76,30,77,78,79],
   [-4,-30,-77],
   [-4,-30,-78],
   [-4,-30,-79],
   [-77,6,76,78,79],
   [-77,28,76,78,79],
   [-6,-28,-76],
   [-6,-28,-78],
   [-6,-28,-79],
   [-78,8,76,77,79],
   [-78,26,76,77,79],
   [-8,-26,-76],
   [-8,-26,-77],
   [-8,-26,-79],
   [-79,10,76,77,78],
   [-79,24,76,77,78],
   [-10,-24,-76],
   [-10,-24,-77],
   [-10,-24,-78],
   [-80,5]]

private def chunk17 : List (List Int) :=
  [[-80,29],
   [80,-5,-29],
   [-81,7],
   [-81,27],
   [81,-7,-27],
   [-82,9],
   [-82,25],
   [82,-9,-25],
   [-80,6,81,82],
   [-80,30,81,82],
   [-6,-30,-81],
   [-6,-30,-82],
   [-81,8,80,82],
   [-81,28,80,82],
   [-8,-28,-80],
   [-8,-28,-82],
   [-82,10,80,81],
   [-82,26,80,81],
   [-10,-26,-80],
   [-10,-26,-81],
   [-83,7],
   [-83,29],
   [83,-7,-29],
   [-84,9]]

private def chunk18 : List (List Int) :=
  [[-84,27],
   [84,-9,-27],
   [-83,8,84],
   [-83,30,84],
   [-8,-30,-84],
   [-84,10,83],
   [-84,28,83],
   [-10,-28,-83],
   [-85,9],
   [-85,29],
   [85,-9,-29],
   [-85,10],
   [-85,30]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-2] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,3] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-4] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,5] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-6] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,7] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-8] := hm 1 5 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-10] := hm 1 8 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,32,33,34,35] := hm 1 10 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-1,-11] := hm 1 13 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,13] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-1,-13] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-3,-11] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-38] := hm 2 0 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,4,37] := hm 2 1 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-37] := hm 2 3 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,15] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-15] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,3] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,13] := hm 2 8 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-5,-11] := hm 2 12 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-40] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-41] := hm 2 16 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,6,39,40] := hm 2 21 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-39] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-40] := hm 3 0 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-17] := hm 3 3 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,13] := hm 3 8 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-7,-11] := hm 3 12 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-43] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-44] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-45] := hm 3 17 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-42] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-43] := hm 4 7 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-44] := hm 4 8 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-19] := hm 4 11 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-3,-17] := hm 4 14 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-5,-15] := hm 4 17 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-7,-13] := hm 4 20 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-9,-11] := hm 4 23 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-47] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-48] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-49] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-50] := hm 5 5 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-50] := hm 5 11 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-50] := hm 5 17 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-50] := hm 5 23 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-46] := hm 6 2 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-47] := hm 6 3 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-48] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-49] := hm 6 5 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,21] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-21] := hm 6 8 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,19] := hm 6 10 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,17] := hm 6 13 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,13] := hm 6 19 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-9,-13] := hm 6 20 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,22,52,53,54,55] := hm 6 22 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-53] := hm 7 0 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-54] := hm 7 1 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-55] := hm 7 2 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,6,51,52,54,55] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,18,51,52,54,55] := hm 7 10 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,8,51,52,53,55] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,16,51,52,53,55] := hm 7 16 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,14,51,52,53,54] := hm 7 22 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-51] := hm 7 23 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-53] := hm 8 1 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-54] := hm 8 2 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,23] := hm 8 4 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-23] := hm 8 5 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,21] := hm 8 7 _ rfl

private theorem h203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,19] := hm 8 10 _ rfl

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,17] := hm 8 13 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-9,-15] := hm 8 17 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,24,57,58,59,60] := hm 8 19 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-57] := hm 8 20 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-59] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-60] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,4,56,58,59,60] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,22,56,58,59,60] := hm 9 1 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,8,56,57,58,60] := hm 9 12 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,18,56,57,58,60] := hm 9 13 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,16,56,57,58,59] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-56] := hm 9 20 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-57] := hm 9 21 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-59] := hm 9 23 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,25] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-25] := hm 10 2 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,23] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-3,-23] := hm 10 5 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,21] := hm 10 7 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,19] := hm 10 10 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,17] := hm 10 13 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-9,-17] := hm 10 14 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,26,62,63,64,65] := hm 10 16 _ rfl

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-62] := hm 10 17 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-63] := hm 10 18 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-65] := hm 10 20 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,4,61,63,64,65] := hm 10 21 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,24,61,63,64,65] := hm 10 22 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,61,62,64,65] := hm 11 3 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,22,61,62,64,65] := hm 11 4 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,18,61,62,63,64] := hm 11 16 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-61] := hm 11 17 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-62] := hm 11 18 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-63] := hm 11 19 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,27] := hm 11 22 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-1,-27] := hm 11 23 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,3] := hm 12 0 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-3,-25] := hm 12 2 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,5] := hm 12 3 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,23] := hm 12 4 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,21] := hm 12 7 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,19] := hm 12 10 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,28,67,68,69,70] := hm 12 13 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 12 14 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-68] := hm 12 15 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-69] := hm 12 16 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,4,66,68,69,70] := hm 12 18 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,26,66,68,69,70] := hm 12 19 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,6,66,67,69,70] := hm 13 0 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,24,66,67,69,70] := hm 13 1 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,66,67,68,70] := hm 13 6 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,22,66,67,68,70] := hm 13 7 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-1,-29] := hm 13 20 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-3,-27] := hm 13 23 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-5,-25] := hm 14 2 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-7,-23] := hm 14 5 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-9,-21] := hm 14 8 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-72] := hm 14 11 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-73] := hm 14 12 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 14 13 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-75] := hm 14 14 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-71] := hm 14 17 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26,-71] := hm 14 23 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-71] := hm 15 5 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-3,-29] := hm 15 17 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,27] := hm 15 19 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,7] := hm 15 21 _ rfl

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,23] := hm 16 1 _ rfl

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-9,-23] := hm 16 2 _ rfl

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,4,77,78,79] := hm 16 3 _ rfl

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-77] := hm 16 5 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-78] := hm 16 6 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-79] := hm 16 7 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-76] := hm 16 20 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-77] := hm 16 21 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-78] := hm 16 22 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-5,-29] := hm 17 1 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,27] := hm 17 3 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,25] := hm 17 6 _ rfl

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-9,-25] := hm 17 7 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,6,81,82] := hm 17 8 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-81] := hm 17 10 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-82] := hm 17 11 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-80] := hm 17 18 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-81] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,7] := hm 17 20 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-7,-29] := hm 17 22 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,27] := hm 18 0 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-9,-27] := hm 18 1 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,8,84] := hm 18 2 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-84] := hm 18 4 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-83] := hm 18 7 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-9,-29] := hm 18 10 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h8 hm _s0 v0

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h17 hm _s0 v0

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h21 hm v0 _s0

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h33 hm v0 _s0

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,33,34] := by
  intro v0 v1 v2
  have _s0 : ¬p 30 := fun arg => h450 hm arg
  have _s1 : ¬p 34 := fun arg => h451 hm arg
  exact h35 hm _s0 v0 v1 v2 _s1

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h446 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h38 hm v0 _s0 _s1

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h446 hm arg)
  exact h43 hm v0 _s0 v1

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h46 hm v0 v1 _s0

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h49 hm _s0 v0 v1

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-37] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h52 hm v0 _s0 v1

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h446 hm arg)
  exact h55 hm v0 _s0 v1

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h61 hm v0 v1 _s0

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h64 hm _s0 v0 v1

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h65 hm _s0 v0 v1

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-39] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h72 hm v0 _s0 v1

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h73 hm v0 _s0 v1

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h446 hm arg)
  exact h76 hm v0 _s0 v1

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h85 hm v0 v1 _s0

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h88 hm _s0 v0 v1

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h89 hm _s0 v0 v1

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h90 hm _s0 v0 v1

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h103 hm v0 _s0 v1

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-43] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h104 hm v0 _s0 v1

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h105 hm v0 _s0 v1

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h446 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h447 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h120 hm v0 _s0 _s1

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h123 hm _s0 v0 v1

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h124 hm _s0 v0 v1

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h125 hm _s0 v0 v1

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 49 := Classical.byContradiction (fun arg => h473 hm arg)
  exact h126 hm _s0 v0 _s1

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h473 hm arg)
  exact h132 hm v0 v1 _s0

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h473 hm arg)
  exact h138 hm v0 v1 _s0

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h473 hm arg)
  exact h144 hm v0 v1 _s0

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h147 hm _s0 _s1 v0

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 45 := fun arg => h481 hm arg
  exact h472 hm _s0 v0

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h148 hm _s0 _s1 v0

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h149 hm _s0 _s1 v0

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h150 hm _s0 _s1 v0

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h446 hm arg)
  exact h153 hm v0 _s0 v1

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h482 hm arg
  exact h155 hm v0 _s0

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h447 hm arg)
  exact h165 hm v0 _s0 v1

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,22,53,54,55] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 51 := fun arg => h487 hm arg
  exact h167 hm v0 v1 _s0 v2 v3 v4

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h169 hm _s0 v0 v1

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h170 hm _s0 v0 v1

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h171 hm _s0 v0 v1

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,6,51,54,55] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 51 := fun arg => h487 hm arg
  exact h178 hm v0 v1 v2 _s0 v3 v4

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,18,51,54,55] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 51 := fun arg => h487 hm arg
  exact h179 hm v0 v1 v2 _s0 v3 v4

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,8,51,53,55] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 51 := fun arg => h487 hm arg
  exact h184 hm v0 v1 v2 _s0 v3 v4

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,16,51,53,55] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 51 := fun arg => h487 hm arg
  exact h185 hm v0 v1 v2 _s0 v3 v4

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,14,51,53,54] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 51 := fun arg => h487 hm arg
  exact h191 hm v0 v1 v2 _s0 v3 v4

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-51] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h192 hm _s0 v0 v1

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-53] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h194 hm _s0 v0 v1

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-54] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h195 hm _s0 v0 v1

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h446 hm arg)
  exact h198 hm v0 _s0 v1

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h482 hm arg
  exact h203 hm v0 _s0

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h447 hm arg)
  exact h210 hm v0 _s0 v1

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,24,57,59,60] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h502 hm arg
  exact h212 hm v0 v1 v2 _s0 v3 v4

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h213 hm _s0 v0 v1

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h215 hm _s0 v0 v1

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h216 hm _s0 v0 v1

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,4,56,59,60] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h502 hm arg
  exact h217 hm v0 v1 v2 _s0 v3 v4

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,22,56,59,60] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h502 hm arg
  exact h218 hm v0 v1 v2 _s0 v3 v4

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,8,56,57,60] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h502 hm arg
  exact h229 hm v0 v1 v2 v3 _s0 v4

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,18,56,57,60] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h502 hm arg
  exact h230 hm v0 v1 v2 v3 _s0 v4

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,16,56,57,59] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 57 := fun arg => h502 hm arg
  exact h236 hm v0 v1 v2 v3 _s0 v4

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-56] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h237 hm _s0 v0 v1

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-57] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h238 hm _s0 v0 v1

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-59] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h240 hm _s0 v0 v1

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h446 hm arg)
  exact h243 hm v0 _s0 v1

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h482 hm arg
  exact h251 hm v0 _s0

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h447 hm arg)
  exact h255 hm v0 _s0 v1

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,26,62,63,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h517 hm arg
  exact h257 hm v0 v1 v2 v3 _s0 v4

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h258 hm _s0 v0 v1

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h259 hm _s0 v0 v1

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h261 hm _s0 v0 v1

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,4,61,63,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h517 hm arg
  exact h262 hm v0 v1 v2 v3 _s0 v4

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,24,61,63,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h517 hm arg
  exact h263 hm v0 v1 v2 v3 _s0 v4

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,61,62,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h517 hm arg
  exact h268 hm v0 v1 v2 v3 _s0 v4

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,22,61,62,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h517 hm arg
  exact h269 hm v0 v1 v2 v3 _s0 v4

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,18,61,62,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h517 hm arg
  exact h281 hm v0 v1 v2 v3 v4 _s0

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-61] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h282 hm _s0 v0 v1

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-62] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h283 hm _s0 v0 v1

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-63] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h284 hm _s0 v0 v1

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h446 hm arg)
  exact h288 hm v0 _s0 v1

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h482 hm arg
  exact h299 hm v0 _s0

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,28,67,68,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h532 hm arg
  exact h302 hm v0 v1 v2 v3 v4 _s0

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h303 hm _s0 v0 v1

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h304 hm _s0 v0 v1

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h305 hm _s0 v0 v1

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,4,66,68,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h532 hm arg
  exact h307 hm v0 v1 v2 v3 v4 _s0

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,26,66,68,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h532 hm arg
  exact h308 hm v0 v1 v2 v3 v4 _s0

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,6,66,67,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h532 hm arg
  exact h313 hm v0 v1 v2 v3 v4 _s0

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,24,66,67,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h532 hm arg
  exact h314 hm v0 v1 v2 v3 v4 _s0

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,66,67,68] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h532 hm arg
  exact h319 hm v0 v1 v2 v3 v4 _s0

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,22,66,67,68] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h532 hm arg
  exact h320 hm v0 v1 v2 v3 v4 _s0

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h446 hm arg)
  have _s1 : p 28 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h333 hm v0 _s0 _s1

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h447 hm arg)
  exact h345 hm v0 _s0 v1

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h348 hm _s0 _s1 v0

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h349 hm _s0 _s1 v0

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h350 hm _s0 _s1 v0

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h351 hm _s0 _s1 v0

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : ¬p 74 := fun arg => h548 hm arg
  exact h544 hm _s0 v0

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h549 hm arg
  exact h13 hm v0 _s0

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h549 hm arg
  exact h152 hm v0 _s0

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h549 hm arg
  exact h200 hm v0 _s0

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h549 hm arg
  exact h248 hm v0 _s0

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h549 hm arg
  exact h296 hm v0 _s0

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h543 hm arg)
  exact h354 hm v0 v1 _s0

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h543 hm arg)
  exact h360 hm v0 v1 _s0

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24] := by
  intro v0 v1
  have _s0 : p 70 := Classical.byContradiction (fun arg => h543 hm arg)
  exact h366 hm v0 v1 _s0

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-3] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h378 hm v0 v1 _s0

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h447 hm arg)
  exact h387 hm v0 _s0 v1

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-77] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h390 hm v0 _s0 v1

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-78] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h391 hm v0 _s0 v1

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-79] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h392 hm v0 _s0 v1

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-76] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h405 hm _s0 v0 v1

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-77] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h406 hm _s0 v0 v1

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-78] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h407 hm _s0 v0 v1

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-5] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h410 hm v0 v1 _s0

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-25] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h447 hm arg)
  exact h416 hm v0 _s0 v1

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-81] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h419 hm v0 _s0 v1

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-82] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h420 hm v0 _s0 v1

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-80] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h427 hm _s0 v0 v1

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-81] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h428 hm _s0 v0 v1

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-7] := by
  intro v0 v1
  have _s0 : p 28 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h431 hm v0 v1 _s0

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-27] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h447 hm arg)
  exact h434 hm v0 _s0 v1

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-84] := by
  intro v0 v1
  have _s0 : p 29 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h437 hm v0 _s0 v1

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-83] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h440 hm _s0 v0 v1

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h447 hm arg)
  have _s1 : p 28 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h443 hm v0 _s0 _s1

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,-27] := by
  intro v0 v1
  have _s0 : ¬p 71 := fun arg => h545 hm arg
  have _s1 : ¬p 73 := fun arg => h547 hm arg
  have _s2 : ¬p 68 := fun arg => h554 hm arg
  have _s3 : ¬p 2 := fun arg => h336 hm _s0 arg v1
  have _s4 : ¬p 66 := fun arg => h289 hm arg _s3
  have _s5 : p 65 := Classical.byContradiction (fun arg => h531 hm arg v1)
  have _s6 : p 6 := Classical.byContradiction (fun arg => h429 hm v0 arg)
  have _s7 : ¬p 27 := fun arg => h575 hm arg v0
  have _s8 : ¬p 22 := fun arg => h342 hm _s1 _s6 arg
  have _s9 : p 67 := Classical.byContradiction (fun arg => h533 hm _s5 _s7 _s4 arg _s2)
  exact h293 hm _s9 _s8

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 71 := fun arg => h545 hm arg
  have _s1 : ¬p 47 := fun arg => h484 hm arg
  have _s2 : ¬p 2 := fun arg => h336 hm _s0 arg v0
  have _s3 : ¬p 31 := fun arg => h23 hm arg _s2
  have _s4 : ¬p 39 := fun arg => h56 hm arg _s2
  have _s5 : ¬p 82 := fun arg => h577 hm arg v0
  have _s6 : ¬p 6 := fun arg => h572 hm _s5 arg
  have _s7 : ¬p 33 := fun arg => h29 hm arg _s6
  have _s8 : p 32 := Classical.byContradiction (fun arg => h452 hm _s3 arg _s7)
  have _s9 : p 4 := Classical.byContradiction (fun arg => h26 hm _s8 arg)
  have _s10 : ¬p 5 := fun arg => h27 hm _s8 arg
  have _s11 : p 40 := Classical.byContradiction (fun arg => h459 hm arg _s9)
  have _s12 : ¬p 14 := fun arg => h114 hm _s1 _s9 arg
  have _s13 : p 38 := Classical.byContradiction (fun arg => h70 hm _s11 _s10 arg _s4)
  exact h54 hm _s13 _s12

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h578 hm arg
  exact h16 hm v0 _s0

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h578 hm arg
  exact h287 hm v0 _s0

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h578 hm arg
  exact h380 hm v0 _s0

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h578 hm arg
  exact h412 hm v0 _s0

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h578 hm arg
  exact h433 hm v0 _s0

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,67,34] := by
  intro v0 v1 v2
  have _s0 : ¬p 72 := fun arg => h546 hm arg
  have _s1 : ¬p 4 := fun arg => h339 hm _s0 arg v0
  have _s2 : ¬p 2 := fun arg => h291 hm v1 arg v0
  have _s3 : ¬p 32 := fun arg => h26 hm arg _s1
  have _s4 : ¬p 31 := fun arg => h23 hm arg _s2
  exact h452 hm _s4 _s3 v2

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,79,78] := by
  intro v0 v1 v2
  have _s0 : ¬p 76 := fun arg => h581 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h23 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h24 hm v0 arg
  have _s3 : p 75 := Classical.byContradiction (fun arg => h558 hm arg _s1)
  exact h388 hm _s3 _s2 _s0 v2 v1

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,82] := by
  intro v0 v1
  have _s0 : ¬p 80 := fun arg => h582 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h26 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h27 hm v0 arg
  have _s3 : p 79 := Classical.byContradiction (fun arg => h566 hm arg _s1)
  exact h417 hm _s3 _s2 _s0 v1

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,7] := by
  intro v0 v1
  have _s0 : ¬p 46 := fun arg => h483 hm arg
  have _s1 : ¬p 62 := fun arg => h553 hm arg
  have _s2 : ¬p 77 := fun arg => h382 hm arg v1
  have _s3 : ¬p 33 := fun arg => h29 hm arg v1
  have _s4 : ¬p 60 := fun arg => h242 hm arg v0
  have _s5 : ¬p 81 := fun arg => h415 hm arg v0
  have _s6 : ¬p 32 := fun arg => h586 hm arg _s5
  have _s7 : p 31 := Classical.byContradiction (fun arg => h452 hm arg _s6 _s3)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h23 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h24 hm _s7 arg
  have _s10 : p 78 := Classical.byContradiction (fun arg => h585 hm _s7 arg _s2)
  have _s11 : ¬p 16 := fun arg => h111 hm _s0 _s8 arg
  have _s12 : p 22 := Classical.byContradiction (fun arg => h386 hm _s10 arg)
  have _s13 : ¬p 64 := fun arg => h254 hm arg _s11
  have _s14 : p 61 := Classical.byContradiction (fun arg => h246 hm arg _s8 _s12)
  exact h523 hm _s14 _s9 _s4 _s1 _s13

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 72 := fun arg => h546 hm arg
  have _s1 : ¬p 68 := fun arg => h554 hm arg
  have _s2 : ¬p 65 := fun arg => h580 hm arg
  have _s3 : ¬p 33 := fun arg => h29 hm arg v0
  have _s4 : p 24 := Classical.byContradiction (fun arg => h587 hm arg v0)
  have _s5 : ¬p 4 := fun arg => h339 hm _s0 arg _s4
  have _s6 : p 66 := Classical.byContradiction (fun arg => h584 hm _s4 arg _s3)
  have _s7 : ¬p 32 := fun arg => h26 hm arg _s5
  have _s8 : p 31 := Classical.byContradiction (fun arg => h452 hm arg _s7 _s3)
  have _s9 : ¬p 3 := fun arg => h24 hm _s8 arg
  have _s10 : ¬p 67 := fun arg => h292 hm arg _s5
  exact h537 hm _s6 _s9 _s2 _s10 _s1

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h588 hm arg)
  exact h465 hm v0 _s0

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h588 hm arg)
  have _s1 : ¬p 48 := fun arg => h485 hm arg
  exact h117 hm _s1 _s0 v0

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h588 hm arg)
  have _s1 : ¬p 73 := fun arg => h547 hm arg
  exact h342 hm _s1 _s0 v0

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h588 hm arg)
  exact h572 hm v0 _s0

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h589 hm arg)
  exact h468 hm v0 _s0

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h590 hm arg
  exact h9 hm v0 _s0

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h590 hm arg
  exact h42 hm v0 _s0

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h590 hm arg
  exact h57 hm v0 _s0

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h590 hm arg
  exact h81 hm v0 _s0

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h590 hm arg
  exact h164 hm v0 _s0

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h591 hm arg
  exact h14 hm v0 _s0

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h591 hm arg
  exact h197 hm v0 _s0

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h591 hm arg
  exact h245 hm v0 _s0

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h591 hm arg
  exact h293 hm v0 _s0

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h591 hm arg
  exact h386 hm v0 _s0

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 82 := Classical.byContradiction (fun arg => h592 hm arg)
  have _s1 : ¬p 83 := fun arg => h583 hm arg
  exact h435 hm _s0 v0 _s1

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h604 hm arg)
  exact h30 hm v0 _s0

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h604 hm arg)
  exact h469 hm _s0 v0

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h604 hm arg)
  exact h470 hm _s0 v0

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 41 := fun arg => h606 hm arg
  exact h464 hm _s0 v0

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h608 hm arg
  exact h158 hm v0 _s0

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h608 hm arg
  exact h206 hm v0 _s0

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h608 hm arg
  exact h254 hm v0 _s0

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h595 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h23 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h24 hm v0 arg
  have _s3 : p 37 := Classical.byContradiction (fun arg => h455 hm arg _s1)
  exact h50 hm _s3 _s2 _s0

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : ¬p 31 := fun arg => h612 hm arg
  have _s1 : ¬p 33 := fun arg => h605 hm arg
  exact h452 hm _s0 v0 _s1

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h613 hm arg)
  exact h26 hm _s0 v0

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h613 hm arg)
  exact h27 hm _s0 v0

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h613 hm arg)
  exact h586 hm _s0 v0

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h614 hm arg)
  exact h459 hm v0 _s0

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h614 hm arg)
  have _s1 : ¬p 47 := fun arg => h484 hm arg
  exact h114 hm _s1 _s0 v0

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h614 hm arg)
  have _s1 : ¬p 72 := fun arg => h546 hm arg
  exact h339 hm _s1 _s0 v0

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h614 hm arg)
  exact h566 hm v0 _s0

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 81 := Classical.byContradiction (fun arg => h616 hm arg)
  have _s1 : ¬p 24 := fun arg => h619 hm arg
  exact h415 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h621 hm)

theorem decoded : (numeric data).relabel (decode 4 9) = specification 4 9 [] := by rfl

theorem covered : (specification 4 9 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 9) unsat

#print axioms covered

end Green28R06.Pair04x09

