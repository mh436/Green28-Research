import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x11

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
   [10],
   [32],
   [-33,1],
   [-33,-2],
   [33,-1,2],
   [-34,3]]

private def chunk1 : List (List Int) :=
  [[-34,-4],
   [34,-3,4],
   [-35,5],
   [-35,-6],
   [35,-5,6],
   [-36,7],
   [-36,-8],
   [36,-7,8],
   [33,34,35,36],
   [-37,1],
   [-37,9],
   [37,-1,-9],
   [-37,2],
   [-37,10],
   [-38,1],
   [-38,11],
   [38,-1,-11],
   [-39,3],
   [-39,9],
   [39,-3,-9],
   [-38,2,39],
   [-38,12,39],
   [-2,-12,-39],
   [-39,4,38]]

private def chunk2 : List (List Int) :=
  [[-39,10,38],
   [-4,-10,-38],
   [-40,1],
   [-40,13],
   [40,-1,-13],
   [-41,3],
   [-41,11],
   [41,-3,-11],
   [-42,5],
   [-42,9],
   [42,-5,-9],
   [-40,2,41,42],
   [-40,14,41,42],
   [-2,-14,-41],
   [-2,-14,-42],
   [-41,4,40,42],
   [-41,12,40,42],
   [-4,-12,-40],
   [-4,-12,-42],
   [-42,6,40,41],
   [-42,10,40,41],
   [-6,-10,-40],
   [-6,-10,-41],
   [-43,1]]

private def chunk3 : List (List Int) :=
  [[-43,15],
   [43,-1,-15],
   [-44,3],
   [-44,13],
   [44,-3,-13],
   [-45,5],
   [-45,11],
   [45,-5,-11],
   [-46,7],
   [-46,9],
   [46,-7,-9],
   [-43,2,44,45,46],
   [-43,16,44,45,46],
   [-2,-16,-44],
   [-2,-16,-45],
   [-2,-16,-46],
   [-44,4,43,45,46],
   [-44,14,43,45,46],
   [-4,-14,-43],
   [-4,-14,-45],
   [-4,-14,-46],
   [-45,6,43,44,46],
   [-45,12,43,44,46],
   [-6,-12,-43]]

private def chunk4 : List (List Int) :=
  [[-6,-12,-44],
   [-6,-12,-46],
   [-46,8,43,44,45],
   [-46,10,43,44,45],
   [-8,-10,-43],
   [-8,-10,-44],
   [-8,-10,-45],
   [-47,1],
   [-47,17],
   [47,-1,-17],
   [-48,3],
   [-48,15],
   [48,-3,-15],
   [-49,5],
   [-49,13],
   [49,-5,-13],
   [-50,7],
   [-50,11],
   [50,-7,-11],
   [-47,2,48,49,50],
   [-47,18,48,49,50],
   [-2,-18,-48],
   [-2,-18,-49],
   [-2,-18,-50]]

private def chunk5 : List (List Int) :=
  [[-48,4,47,49,50],
   [-48,16,47,49,50],
   [-4,-16,-47],
   [-4,-16,-49],
   [-4,-16,-50],
   [-49,6,47,48,50],
   [-49,14,47,48,50],
   [-6,-14,-47],
   [-6,-14,-48],
   [-6,-14,-50],
   [-50,8,47,48,49],
   [-50,12,47,48,49],
   [-8,-12,-47],
   [-8,-12,-48],
   [-8,-12,-49],
   [-51,1],
   [-51,19],
   [51,-1,-19],
   [-52,3],
   [-52,17],
   [52,-3,-17],
   [-53,5],
   [-53,15],
   [53,-5,-15]]

private def chunk6 : List (List Int) :=
  [[-54,7],
   [-54,13],
   [54,-7,-13],
   [-51,2,52,53,54],
   [-51,20,52,53,54],
   [-2,-20,-52],
   [-2,-20,-53],
   [-2,-20,-54],
   [-52,4,51,53,54],
   [-52,18,51,53,54],
   [-4,-18,-51],
   [-4,-18,-53],
   [-4,-18,-54],
   [-53,6,51,52,54],
   [-53,16,51,52,54],
   [-6,-16,-51],
   [-6,-16,-52],
   [-6,-16,-54],
   [-54,8,51,52,53],
   [-54,14,51,52,53],
   [-8,-14,-51],
   [-8,-14,-52],
   [-8,-14,-53],
   [-55,1]]

private def chunk7 : List (List Int) :=
  [[-55,21],
   [55,-1,-21],
   [-56,3],
   [-56,19],
   [56,-3,-19],
   [-57,5],
   [-57,17],
   [57,-5,-17],
   [-58,7],
   [-58,15],
   [58,-7,-15],
   [-55,2,56,57,58],
   [-55,22,56,57,58],
   [-2,-22,-56],
   [-2,-22,-57],
   [-2,-22,-58],
   [-56,4,55,57,58],
   [-56,20,55,57,58],
   [-4,-20,-55],
   [-4,-20,-57],
   [-4,-20,-58],
   [-57,6,55,56,58],
   [-57,18,55,56,58],
   [-6,-18,-55]]

private def chunk8 : List (List Int) :=
  [[-6,-18,-56],
   [-6,-18,-58],
   [-58,8,55,56,57],
   [-58,16,55,56,57],
   [-8,-16,-55],
   [-8,-16,-56],
   [-8,-16,-57],
   [-59,1],
   [-59,23],
   [59,-1,-23],
   [-60,3],
   [-60,21],
   [60,-3,-21],
   [-61,5],
   [-61,19],
   [61,-5,-19],
   [-62,7],
   [-62,17],
   [62,-7,-17],
   [-59,2,60,61,62],
   [-59,24,60,61,62],
   [-2,-24,-60],
   [-2,-24,-61],
   [-2,-24,-62]]

private def chunk9 : List (List Int) :=
  [[-60,4,59,61,62],
   [-60,22,59,61,62],
   [-4,-22,-59],
   [-4,-22,-61],
   [-4,-22,-62],
   [-61,6,59,60,62],
   [-61,20,59,60,62],
   [-6,-20,-59],
   [-6,-20,-60],
   [-6,-20,-62],
   [-62,8,59,60,61],
   [-62,18,59,60,61],
   [-8,-18,-59],
   [-8,-18,-60],
   [-8,-18,-61],
   [-63,1],
   [-63,25],
   [63,-1,-25],
   [-64,3],
   [-64,23],
   [64,-3,-23],
   [-65,5],
   [-65,21],
   [65,-5,-21]]

private def chunk10 : List (List Int) :=
  [[-66,7],
   [-66,19],
   [66,-7,-19],
   [-63,2,64,65,66],
   [-63,26,64,65,66],
   [-2,-26,-64],
   [-2,-26,-65],
   [-2,-26,-66],
   [-64,4,63,65,66],
   [-64,24,63,65,66],
   [-4,-24,-63],
   [-4,-24,-65],
   [-4,-24,-66],
   [-65,6,63,64,66],
   [-65,22,63,64,66],
   [-6,-22,-63],
   [-6,-22,-64],
   [-6,-22,-66],
   [-66,8,63,64,65],
   [-66,20,63,64,65],
   [-8,-20,-63],
   [-8,-20,-64],
   [-8,-20,-65],
   [-67,1]]

private def chunk11 : List (List Int) :=
  [[-67,27],
   [67,-1,-27],
   [-68,3],
   [-68,25],
   [68,-3,-25],
   [-69,5],
   [-69,23],
   [69,-5,-23],
   [-70,7],
   [-70,21],
   [70,-7,-21],
   [-67,2,68,69,70],
   [-67,28,68,69,70],
   [-2,-28,-68],
   [-2,-28,-69],
   [-2,-28,-70],
   [-68,4,67,69,70],
   [-68,26,67,69,70],
   [-4,-26,-67],
   [-4,-26,-69],
   [-4,-26,-70],
   [-69,6,67,68,70],
   [-69,24,67,68,70],
   [-6,-24,-67]]

private def chunk12 : List (List Int) :=
  [[-6,-24,-68],
   [-6,-24,-70],
   [-70,8,67,68,69],
   [-70,22,67,68,69],
   [-8,-22,-67],
   [-8,-22,-68],
   [-8,-22,-69],
   [-71,1],
   [-71,29],
   [71,-1,-29],
   [-72,3],
   [-72,27],
   [72,-3,-27],
   [-73,5],
   [-73,25],
   [73,-5,-25],
   [-74,7],
   [-74,23],
   [74,-7,-23],
   [-71,2,72,73,74],
   [-71,30,72,73,74],
   [-2,-30,-72],
   [-2,-30,-73],
   [-2,-30,-74]]

private def chunk13 : List (List Int) :=
  [[-72,4,71,73,74],
   [-72,28,71,73,74],
   [-4,-28,-71],
   [-4,-28,-73],
   [-4,-28,-74],
   [-73,6,71,72,74],
   [-73,26,71,72,74],
   [-6,-26,-71],
   [-6,-26,-72],
   [-6,-26,-74],
   [-74,8,71,72,73],
   [-74,24,71,72,73],
   [-8,-24,-71],
   [-8,-24,-72],
   [-8,-24,-73],
   [-75,1],
   [-75,31],
   [75,-1,-31],
   [-76,3],
   [-76,29],
   [76,-3,-29],
   [-77,5],
   [-77,27],
   [77,-5,-27]]

private def chunk14 : List (List Int) :=
  [[-78,7],
   [-78,25],
   [78,-7,-25],
   [-75,2,76,77,78],
   [-75,32,76,77,78],
   [-2,-32,-76],
   [-2,-32,-77],
   [-2,-32,-78],
   [-76,4,75,77,78],
   [-76,30,75,77,78],
   [-4,-30,-75],
   [-4,-30,-77],
   [-4,-30,-78],
   [-77,6,75,76,78],
   [-77,28,75,76,78],
   [-6,-28,-75],
   [-6,-28,-76],
   [-6,-28,-78],
   [-78,8,75,76,77],
   [-78,26,75,76,77],
   [-8,-26,-75],
   [-8,-26,-76],
   [-8,-26,-77],
   [-79,3]]

private def chunk15 : List (List Int) :=
  [[-79,31],
   [79,-3,-31],
   [-80,5],
   [-80,29],
   [80,-5,-29],
   [-81,7],
   [-81,27],
   [81,-7,-27],
   [-79,4,80,81],
   [-79,32,80,81],
   [-4,-32,-80],
   [-4,-32,-81],
   [-80,6,79,81],
   [-80,30,79,81],
   [-6,-30,-79],
   [-6,-30,-81],
   [-81,8,79,80],
   [-81,28,79,80],
   [-8,-28,-79],
   [-8,-28,-80],
   [-82,5],
   [-82,31],
   [82,-5,-31],
   [-83,7]]

private def chunk16 : List (List Int) :=
  [[-83,29],
   [83,-7,-29],
   [-82,6,83],
   [-82,32,83],
   [-6,-32,-83],
   [-83,8,82],
   [-83,30,82],
   [-8,-30,-82],
   [-84,7],
   [-84,31],
   [84,-7,-31],
   [-84,8],
   [-84,32]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-2] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,3] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-4] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,5] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-6] := hm 1 3 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-8] := hm 1 6 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,34,35,36] := hm 1 8 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-1,-9] := hm 1 11 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,11] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-1,-11] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-3,-9] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-39] := hm 1 22 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,4,38] := hm 1 23 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-38] := hm 2 1 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,13] := hm 2 3 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-1,-13] := hm 2 4 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-3,-11] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,5] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-5,-9] := hm 2 10 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-41] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-42] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,12,40,42] := hm 2 16 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-40] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-41] := hm 2 22 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-15] := hm 3 1 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-3,-13] := hm 3 4 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-5,-11] := hm 3 7 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-7,-9] := hm 3 10 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-44] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-45] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-46] := hm 3 15 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-46] := hm 3 20 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-46] := hm 4 1 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-43] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-44] := hm 4 5 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-45] := hm 4 6 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-17] := hm 4 9 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,15] := hm 4 11 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,5] := hm 4 13 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-7,-11] := hm 4 18 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,18,48,49,50] := hm 4 20 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-49] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-50] := hm 4 23 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,6,47,48,50] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,14,47,48,50] := hm 5 6 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,12,47,48,49] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-47] := hm 5 12 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-49] := hm 5 14 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-19] := hm 5 17 _ rfl

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,15] := hm 5 22 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,13] := hm 6 1 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-7,-13] := hm 6 2 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,20,52,53,54] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-52] := hm 6 5 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-54] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51,53,54] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,18,51,53,54] := hm 6 9 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,14,51,52,53] := hm 6 19 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-51] := hm 6 20 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-52] := hm 6 21 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-21] := hm 7 1 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,5] := hm 7 5 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,15] := hm 7 9 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,22,56,57,58] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-56] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-57] := hm 7 14 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,4,55,57,58] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,20,55,57,58] := hm 7 17 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,6,55,56,58] := hm 7 21 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,18,55,56,58] := hm 7 22 _ rfl

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-23] := hm 8 9 _ rfl

private theorem h206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,5] := hm 8 13 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7,-17] := hm 8 18 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-60] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-61] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-62] := hm 8 23 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-59] := hm 9 12 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-60] := hm 9 13 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-61] := hm 9 14 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,25] := hm 9 16 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-25] := hm 9 17 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,5] := hm 9 21 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-7,-19] := hm 10 2 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-64] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-65] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-66] := hm 10 7 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-63] := hm 10 20 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-64] := hm 10 21 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-65] := hm 10 22 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-1,-27] := hm 11 1 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,25] := hm 11 3 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,5] := hm 11 5 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-7,-21] := hm 11 10 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-68] := hm 11 13 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-69] := hm 11 14 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-70] := hm 11 15 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-67] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-68] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-69] := hm 12 6 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,29] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-1,-29] := hm 12 9 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,25] := hm 12 14 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-7,-23] := hm 12 18 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-72] := hm 12 21 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-73] := hm 12 22 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 12 23 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-71] := hm 13 12 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-72] := hm 13 13 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-73] := hm 13 14 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-1,-31] := hm 13 17 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-3,-29] := hm 13 20 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-5,-27] := hm 13 23 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-7,-25] := hm 14 2 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-76] := hm 14 5 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-77] := hm 14 6 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-78] := hm 14 7 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-75] := hm 14 10 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-75] := hm 14 15 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,3] := hm 14 23 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-3,-31] := hm 15 1 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,29] := hm 15 3 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-5,-29] := hm 15 4 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,27] := hm 15 6 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-7,-27] := hm 15 7 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,4,80,81] := hm 15 8 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-80] := hm 15 10 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-81] := hm 15 11 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,6,79,81] := hm 15 12 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-79] := hm 15 18 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-80] := hm 15 19 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,5] := hm 15 20 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-5,-31] := hm 15 22 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,29] := hm 16 0 _ rfl

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-7,-29] := hm 16 1 _ rfl

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,6,83] := hm 16 2 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-83] := hm 16 4 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-82] := hm 16 7 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-7,-31] := hm 16 10 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h7 hm _s0 v0

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h18 hm _s0 v0

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h22 hm v0 _s0

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h31 hm v0 _s0

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,35] := by
  intro v0 v1
  have _s0 : ¬p 32 := fun arg => h402 hm arg
  have _s1 : ¬p 35 := fun arg => h403 hm arg
  exact h33 hm _s0 v0 v1 _s1

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h36 hm v0 _s0 _s1

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h41 hm v0 _s0 v1

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h44 hm v0 v1 _s0

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h47 hm _s0 v0 v1

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h50 hm v0 _s0 v1

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h53 hm v0 _s0 v1

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h59 hm v0 v1 _s0

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h62 hm _s0 v0 v1

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h63 hm _s0 v0 v1

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h70 hm v0 _s0 v1

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-41] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h71 hm v0 _s0 v1

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h74 hm v0 _s0 v1

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h400 hm arg)
  exact h83 hm v0 _s0 _s1

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h86 hm _s0 v0 v1

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h87 hm _s0 v0 v1

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h417 hm arg)
  exact h88 hm _s0 v0 _s1

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h417 hm arg)
  exact h93 hm v0 v1 _s0

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h417 hm arg)
  exact h98 hm v0 v1 _s0

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h101 hm _s0 _s1 v0

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h423 hm arg
  exact h416 hm _s0 v0

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h102 hm _s0 _s1 v0

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h103 hm _s0 _s1 v0

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h106 hm v0 _s0 v1

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h424 hm arg
  exact h108 hm v0 _s0

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,18,49,50] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 47 := fun arg => h428 hm arg
  exact h117 hm v0 v1 _s0 v2 v3

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h119 hm _s0 v0 v1

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h120 hm _s0 v0 v1

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,6,47,50] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 47 := fun arg => h428 hm arg
  exact h126 hm v0 v1 v2 _s0 v3

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,14,47,50] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 47 := fun arg => h428 hm arg
  exact h127 hm v0 v1 v2 _s0 v3

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,12,47,49] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 47 := fun arg => h428 hm arg
  exact h132 hm v0 v1 v2 _s0 v3

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-47] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-49] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h138 hm v0 _s0 v1

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h424 hm arg
  exact h143 hm v0 _s0

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  exact h147 hm v0 _s0 v1

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,20,52,54] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 52 := fun arg => h439 hm arg
  exact h149 hm v0 v1 v2 _s0 v3

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h150 hm _s0 v0 v1

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h152 hm _s0 v0 v1

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51,54] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 52 := fun arg => h439 hm arg
  exact h153 hm v0 v1 v2 _s0 v3

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,18,51,54] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 52 := fun arg => h439 hm arg
  exact h154 hm v0 v1 v2 _s0 v3

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,14,51,52] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 52 := fun arg => h439 hm arg
  exact h164 hm v0 v1 v2 v3 _s0

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-51] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h165 hm _s0 v0 v1

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-52] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h166 hm _s0 v0 v1

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h170 hm v0 _s0 v1

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h424 hm arg
  exact h178 hm v0 _s0

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,22,56,57] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 57 := fun arg => h450 hm arg
  exact h181 hm v0 v1 v2 v3 _s0

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,4,55,57] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 57 := fun arg => h450 hm arg
  exact h185 hm v0 v1 v2 v3 _s0

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,20,55,57] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 57 := fun arg => h450 hm arg
  exact h186 hm v0 v1 v2 v3 _s0

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,6,55,56] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 57 := fun arg => h450 hm arg
  exact h190 hm v0 v1 v2 v3 _s0

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,18,55,56] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 57 := fun arg => h450 hm arg
  exact h191 hm v0 v1 v2 v3 _s0

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h202 hm v0 _s0 v1

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  exact h211 hm v0 _s0 v1

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h214 hm _s0 v0 v1

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h215 hm _s0 v0 v1

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h216 hm _s0 v0 v1

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-59] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h229 hm _s0 v0 v1

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-60] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h230 hm _s0 v0 v1

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-61] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h231 hm _s0 v0 v1

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h234 hm v0 _s0 v1

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  exact h243 hm v0 _s0 v1

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-63] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h261 hm _s0 v0 v1

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-64] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h262 hm _s0 v0 v1

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-65] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h263 hm _s0 v0 v1

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h266 hm v0 _s0 v1

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  exact h275 hm v0 _s0 v1

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h278 hm _s0 v0 v1

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h279 hm _s0 v0 v1

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h280 hm _s0 v0 v1

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-67] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h293 hm _s0 v0 v1

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-68] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h294 hm _s0 v0 v1

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-69] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h295 hm _s0 v0 v1

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  exact h298 hm v0 _s0 v1

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  exact h307 hm v0 _s0 v1

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h310 hm _s0 v0 v1

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h311 hm _s0 v0 v1

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h312 hm _s0 v0 v1

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-71] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h325 hm _s0 v0 v1

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-72] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h326 hm _s0 v0 v1

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-73] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h327 hm _s0 v0 v1

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h398 hm arg)
  have _s1 : p 30 := Classical.byContradiction (fun arg => h401 hm arg)
  exact h330 hm v0 _s0 _s1

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-25] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  exact h339 hm v0 _s0 v1

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h342 hm _s0 _s1 v0

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h343 hm _s0 _s1 v0

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h344 hm _s0 _s1 v0

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : ¬p 77 := fun arg => h494 hm arg
  exact h491 hm _s0 v0

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h495 hm arg
  exact h15 hm v0 _s0

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h495 hm arg
  exact h233 hm v0 _s0

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h495 hm arg
  exact h268 hm v0 _s0

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h495 hm arg
  exact h303 hm v0 _s0

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h490 hm arg)
  exact h347 hm v0 v1 _s0

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h490 hm arg)
  exact h352 hm v0 v1 _s0

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-3] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h401 hm arg)
  exact h362 hm v0 v1 _s0

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-27] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  exact h368 hm v0 _s0 v1

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-80] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h371 hm v0 _s0 v1

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-81] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h372 hm v0 _s0 v1

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-79] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h379 hm _s0 v0 v1

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-80] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h380 hm _s0 v0 v1

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-5] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h401 hm arg)
  exact h383 hm v0 v1 _s0

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-29] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  exact h386 hm v0 _s0 v1

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-83] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h389 hm v0 _s0 v1

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-82] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h392 hm _s0 v0 v1

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h399 hm arg)
  have _s1 : p 30 := Classical.byContradiction (fun arg => h401 hm arg)
  exact h395 hm v0 _s0 _s1

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 75 := fun arg => h492 hm arg
  have _s1 : ¬p 76 := fun arg => h493 hm arg
  have _s2 : p 28 := Classical.byContradiction (fun arg => h385 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h510 hm arg v0
  have _s4 : ¬p 2 := fun arg => h333 hm _s0 arg _s2
  have _s5 : ¬p 33 := fun arg => h24 hm arg _s4
  have _s6 : ¬p 78 := fun arg => h360 hm arg _s4
  have _s7 : p 34 := Classical.byContradiction (fun arg => h404 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h27 hm _s7 arg)
  have _s9 : ¬p 26 := fun arg => h336 hm _s1 _s8 arg
  have _s10 : p 79 := Classical.byContradiction (fun arg => h365 hm arg _s8 _s2)
  have _s11 : ¬p 80 := fun arg => h367 hm arg _s9
  exact h373 hm _s10 _s3 _s6 _s11

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 82 := fun arg => h513 hm arg
  exact h509 hm _s0 v0

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h514 hm arg
  exact h17 hm v0 _s0

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h514 hm arg
  exact h297 hm v0 _s0

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h514 hm arg
  exact h364 hm v0 _s0

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 82 := fun arg => h513 hm arg
  have _s1 : ¬p 44 := fun arg => h426 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h381 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h387 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h80 hm _s1 _s2 arg
  have _s5 : ¬p 34 := fun arg => h28 hm arg _s3
  have _s6 : ¬p 37 := fun arg => h40 hm arg _s4
  have _s7 : p 33 := Classical.byContradiction (fun arg => h404 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h24 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h25 hm _s7 arg
  have _s10 : p 38 := Classical.byContradiction (fun arg => h407 hm arg _s8)
  exact h48 hm _s10 _s9 _s6

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 81 := fun arg => h518 hm arg
  exact h508 hm _s0 v0

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h519 hm arg
  exact h3 hm v0 _s0

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h519 hm arg
  exact h27 hm v0 _s0

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h519 hm arg
  exact h57 hm v0 _s0

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h519 hm arg
  exact h110 hm v0 _s0

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h519 hm arg
  exact h174 hm v0 _s0

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h519 hm arg
  exact h206 hm v0 _s0

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h519 hm arg
  exact h238 hm v0 _s0

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h519 hm arg
  exact h270 hm v0 _s0

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h521 hm arg
  exact h404 hm v0 _s0

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h528 hm arg)
  exact h24 hm _s0 v0

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h528 hm arg)
  exact h25 hm _s0 v0

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h529 hm arg)
  exact h407 hm v0 _s0

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h529 hm arg)
  have _s1 : ¬p 43 := fun arg => h425 hm arg
  exact h77 hm _s1 _s0 v0

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h529 hm arg)
  exact h502 hm v0 _s0

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 38 := Classical.byContradiction (fun arg => h531 hm arg)
  exact h408 hm v0 _s0

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : p 38 := Classical.byContradiction (fun arg => h531 hm arg)
  have _s1 : ¬p 3 := fun arg => h530 hm arg
  exact h48 hm _s0 _s1 v0

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h532 hm arg
  exact h9 hm v0 _s0

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h532 hm arg
  exact h52 hm v0 _s0

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h532 hm arg
  exact h146 hm v0 _s0

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 78 := Classical.byContradiction (fun arg => h533 hm arg)
  exact h506 hm v0 _s0

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81] := by
  intro v0
  have _s0 : p 78 := Classical.byContradiction (fun arg => h533 hm arg)
  have _s1 : ¬p 79 := fun arg => h517 hm arg
  have _s2 : ¬p 3 := fun arg => h530 hm arg
  exact h369 hm _s0 _s2 _s1 v0

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h534 hm arg
  have _s1 : ¬p 39 := fun arg => h537 hm arg
  have _s2 : ¬p 41 := fun arg => h522 hm arg
  exact h65 hm v0 _s0 _s1 _s2

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h535 hm arg)
  exact h40 hm _s0 v0

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 80 := Classical.byContradiction (fun arg => h540 hm arg)
  exact h367 hm _s0 v0

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 40 := fun arg => h541 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h542 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h529 hm arg)
  exact h56 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h544 hm)

theorem decoded : (numeric data).relabel (decode 3 11) = specification 3 11 [] := by rfl

theorem covered : (specification 3 11 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 11) unsat

#print axioms covered

end Green28R06.Pair03x11

