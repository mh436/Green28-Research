import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x13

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
   [-36,35],
   [10],
   [36],
   [-37,1],
   [-37,-2]]

private def chunk1 : List (List Int) :=
  [[37,-1,2],
   [-38,3],
   [-38,-4],
   [38,-3,4],
   [-39,5],
   [-39,-6],
   [39,-5,6],
   [-40,7],
   [-40,-8],
   [40,-7,8],
   [37,38,39,40],
   [-41,1],
   [-41,9],
   [41,-1,-9],
   [-41,2],
   [-41,10],
   [-42,1],
   [-42,11],
   [42,-1,-11],
   [-43,3],
   [-43,9],
   [43,-3,-9],
   [-42,2,43],
   [-42,12,43]]

private def chunk2 : List (List Int) :=
  [[-2,-12,-43],
   [-43,4,42],
   [-43,10,42],
   [-4,-10,-42],
   [-44,1],
   [-44,13],
   [44,-1,-13],
   [-45,3],
   [-45,11],
   [45,-3,-11],
   [-46,5],
   [-46,9],
   [46,-5,-9],
   [-44,2,45,46],
   [-44,14,45,46],
   [-2,-14,-45],
   [-2,-14,-46],
   [-45,4,44,46],
   [-45,12,44,46],
   [-4,-12,-44],
   [-4,-12,-46],
   [-46,6,44,45],
   [-46,10,44,45],
   [-6,-10,-44]]

private def chunk3 : List (List Int) :=
  [[-6,-10,-45],
   [-47,1],
   [-47,15],
   [47,-1,-15],
   [-48,3],
   [-48,13],
   [48,-3,-13],
   [-49,5],
   [-49,11],
   [49,-5,-11],
   [-50,7],
   [-50,9],
   [50,-7,-9],
   [-47,2,48,49,50],
   [-47,16,48,49,50],
   [-2,-16,-48],
   [-2,-16,-49],
   [-2,-16,-50],
   [-48,4,47,49,50],
   [-48,14,47,49,50],
   [-4,-14,-47],
   [-4,-14,-49],
   [-4,-14,-50],
   [-49,6,47,48,50]]

private def chunk4 : List (List Int) :=
  [[-49,12,47,48,50],
   [-6,-12,-47],
   [-6,-12,-48],
   [-6,-12,-50],
   [-50,8,47,48,49],
   [-50,10,47,48,49],
   [-8,-10,-47],
   [-8,-10,-48],
   [-8,-10,-49],
   [-51,1],
   [-51,17],
   [51,-1,-17],
   [-52,3],
   [-52,15],
   [52,-3,-15],
   [-53,5],
   [-53,13],
   [53,-5,-13],
   [-54,7],
   [-54,11],
   [54,-7,-11],
   [-51,2,52,53,54],
   [-51,18,52,53,54],
   [-2,-18,-52]]

private def chunk5 : List (List Int) :=
  [[-2,-18,-53],
   [-2,-18,-54],
   [-52,4,51,53,54],
   [-52,16,51,53,54],
   [-4,-16,-51],
   [-4,-16,-53],
   [-4,-16,-54],
   [-53,6,51,52,54],
   [-53,14,51,52,54],
   [-6,-14,-51],
   [-6,-14,-52],
   [-6,-14,-54],
   [-54,8,51,52,53],
   [-54,12,51,52,53],
   [-8,-12,-51],
   [-8,-12,-52],
   [-8,-12,-53],
   [-55,1],
   [-55,19],
   [55,-1,-19],
   [-56,3],
   [-56,17],
   [56,-3,-17],
   [-57,5]]

private def chunk6 : List (List Int) :=
  [[-57,15],
   [57,-5,-15],
   [-58,7],
   [-58,13],
   [58,-7,-13],
   [-55,2,56,57,58],
   [-55,20,56,57,58],
   [-2,-20,-56],
   [-2,-20,-57],
   [-2,-20,-58],
   [-56,4,55,57,58],
   [-56,18,55,57,58],
   [-4,-18,-55],
   [-4,-18,-57],
   [-4,-18,-58],
   [-57,6,55,56,58],
   [-57,16,55,56,58],
   [-6,-16,-55],
   [-6,-16,-56],
   [-6,-16,-58],
   [-58,8,55,56,57],
   [-58,14,55,56,57],
   [-8,-14,-55],
   [-8,-14,-56]]

private def chunk7 : List (List Int) :=
  [[-8,-14,-57],
   [-59,1],
   [-59,21],
   [59,-1,-21],
   [-60,3],
   [-60,19],
   [60,-3,-19],
   [-61,5],
   [-61,17],
   [61,-5,-17],
   [-62,7],
   [-62,15],
   [62,-7,-15],
   [-59,2,60,61,62],
   [-59,22,60,61,62],
   [-2,-22,-60],
   [-2,-22,-61],
   [-2,-22,-62],
   [-60,4,59,61,62],
   [-60,20,59,61,62],
   [-4,-20,-59],
   [-4,-20,-61],
   [-4,-20,-62],
   [-61,6,59,60,62]]

private def chunk8 : List (List Int) :=
  [[-61,18,59,60,62],
   [-6,-18,-59],
   [-6,-18,-60],
   [-6,-18,-62],
   [-62,8,59,60,61],
   [-62,16,59,60,61],
   [-8,-16,-59],
   [-8,-16,-60],
   [-8,-16,-61],
   [-63,1],
   [-63,23],
   [63,-1,-23],
   [-64,3],
   [-64,21],
   [64,-3,-21],
   [-65,5],
   [-65,19],
   [65,-5,-19],
   [-66,7],
   [-66,17],
   [66,-7,-17],
   [-63,2,64,65,66],
   [-63,24,64,65,66],
   [-2,-24,-64]]

private def chunk9 : List (List Int) :=
  [[-2,-24,-65],
   [-2,-24,-66],
   [-64,4,63,65,66],
   [-64,22,63,65,66],
   [-4,-22,-63],
   [-4,-22,-65],
   [-4,-22,-66],
   [-65,6,63,64,66],
   [-65,20,63,64,66],
   [-6,-20,-63],
   [-6,-20,-64],
   [-6,-20,-66],
   [-66,8,63,64,65],
   [-66,18,63,64,65],
   [-8,-18,-63],
   [-8,-18,-64],
   [-8,-18,-65],
   [-67,1],
   [-67,25],
   [67,-1,-25],
   [-68,3],
   [-68,23],
   [68,-3,-23],
   [-69,5]]

private def chunk10 : List (List Int) :=
  [[-69,21],
   [69,-5,-21],
   [-70,7],
   [-70,19],
   [70,-7,-19],
   [-67,2,68,69,70],
   [-67,26,68,69,70],
   [-2,-26,-68],
   [-2,-26,-69],
   [-2,-26,-70],
   [-68,4,67,69,70],
   [-68,24,67,69,70],
   [-4,-24,-67],
   [-4,-24,-69],
   [-4,-24,-70],
   [-69,6,67,68,70],
   [-69,22,67,68,70],
   [-6,-22,-67],
   [-6,-22,-68],
   [-6,-22,-70],
   [-70,8,67,68,69],
   [-70,20,67,68,69],
   [-8,-20,-67],
   [-8,-20,-68]]

private def chunk11 : List (List Int) :=
  [[-8,-20,-69],
   [-71,1],
   [-71,27],
   [71,-1,-27],
   [-72,3],
   [-72,25],
   [72,-3,-25],
   [-73,5],
   [-73,23],
   [73,-5,-23],
   [-74,7],
   [-74,21],
   [74,-7,-21],
   [-71,2,72,73,74],
   [-71,28,72,73,74],
   [-2,-28,-72],
   [-2,-28,-73],
   [-2,-28,-74],
   [-72,4,71,73,74],
   [-72,26,71,73,74],
   [-4,-26,-71],
   [-4,-26,-73],
   [-4,-26,-74],
   [-73,6,71,72,74]]

private def chunk12 : List (List Int) :=
  [[-73,24,71,72,74],
   [-6,-24,-71],
   [-6,-24,-72],
   [-6,-24,-74],
   [-74,8,71,72,73],
   [-74,22,71,72,73],
   [-8,-22,-71],
   [-8,-22,-72],
   [-8,-22,-73],
   [-75,1],
   [-75,29],
   [75,-1,-29],
   [-76,3],
   [-76,27],
   [76,-3,-27],
   [-77,5],
   [-77,25],
   [77,-5,-25],
   [-78,7],
   [-78,23],
   [78,-7,-23],
   [-75,2,76,77,78],
   [-75,30,76,77,78],
   [-2,-30,-76]]

private def chunk13 : List (List Int) :=
  [[-2,-30,-77],
   [-2,-30,-78],
   [-76,4,75,77,78],
   [-76,28,75,77,78],
   [-4,-28,-75],
   [-4,-28,-77],
   [-4,-28,-78],
   [-77,6,75,76,78],
   [-77,26,75,76,78],
   [-6,-26,-75],
   [-6,-26,-76],
   [-6,-26,-78],
   [-78,8,75,76,77],
   [-78,24,75,76,77],
   [-8,-24,-75],
   [-8,-24,-76],
   [-8,-24,-77],
   [-79,1],
   [-79,31],
   [79,-1,-31],
   [-80,3],
   [-80,29],
   [80,-3,-29],
   [-81,5]]

private def chunk14 : List (List Int) :=
  [[-81,27],
   [81,-5,-27],
   [-82,7],
   [-82,25],
   [82,-7,-25],
   [-79,2,80,81,82],
   [-79,32,80,81,82],
   [-2,-32,-80],
   [-2,-32,-81],
   [-2,-32,-82],
   [-80,4,79,81,82],
   [-80,30,79,81,82],
   [-4,-30,-79],
   [-4,-30,-81],
   [-4,-30,-82],
   [-81,6,79,80,82],
   [-81,28,79,80,82],
   [-6,-28,-79],
   [-6,-28,-80],
   [-6,-28,-82],
   [-82,8,79,80,81],
   [-82,26,79,80,81],
   [-8,-26,-79],
   [-8,-26,-80]]

private def chunk15 : List (List Int) :=
  [[-8,-26,-81],
   [-83,1],
   [-83,33],
   [83,-1,-33],
   [-84,3],
   [-84,31],
   [84,-3,-31],
   [-85,5],
   [-85,29],
   [85,-5,-29],
   [-86,7],
   [-86,27],
   [86,-7,-27],
   [-83,2,84,85,86],
   [-83,34,84,85,86],
   [-2,-34,-84],
   [-2,-34,-85],
   [-2,-34,-86],
   [-84,4,83,85,86],
   [-84,32,83,85,86],
   [-4,-32,-83],
   [-4,-32,-85],
   [-4,-32,-86],
   [-85,6,83,84,86]]

private def chunk16 : List (List Int) :=
  [[-85,30,83,84,86],
   [-6,-30,-83],
   [-6,-30,-84],
   [-6,-30,-86],
   [-86,8,83,84,85],
   [-86,28,83,84,85],
   [-8,-28,-83],
   [-8,-28,-84],
   [-8,-28,-85],
   [-87,1],
   [-87,35],
   [87,-1,-35],
   [-88,3],
   [-88,33],
   [88,-3,-33],
   [-89,5],
   [-89,31],
   [89,-5,-31],
   [-90,7],
   [-90,29],
   [90,-7,-29],
   [-87,2,88,89,90],
   [-87,36,88,89,90],
   [-2,-36,-88]]

private def chunk17 : List (List Int) :=
  [[-2,-36,-89],
   [-2,-36,-90],
   [-88,4,87,89,90],
   [-88,34,87,89,90],
   [-4,-34,-87],
   [-4,-34,-89],
   [-4,-34,-90],
   [-89,6,87,88,90],
   [-89,32,87,88,90],
   [-6,-32,-87],
   [-6,-32,-88],
   [-6,-32,-90],
   [-90,8,87,88,89],
   [-90,30,87,88,89],
   [-8,-30,-87],
   [-8,-30,-88],
   [-8,-30,-89],
   [-91,3],
   [-91,35],
   [91,-3,-35],
   [-92,5],
   [-92,33],
   [92,-5,-33],
   [-93,7]]

private def chunk18 : List (List Int) :=
  [[-93,31],
   [93,-7,-31],
   [-91,4,92,93],
   [-91,36,92,93],
   [-4,-36,-92],
   [-4,-36,-93],
   [-92,6,91,93],
   [-92,34,91,93],
   [-6,-34,-91],
   [-6,-34,-93],
   [-93,8,91,92],
   [-93,32,91,92],
   [-8,-32,-91],
   [-8,-32,-92],
   [-94,5],
   [-94,35],
   [94,-5,-35],
   [-95,7],
   [-95,33],
   [95,-7,-33],
   [-94,6,95],
   [-94,36,95],
   [-6,-36,-95],
   [-95,8,94]]

private def chunk19 : List (List Int) :=
  [[-95,34,94],
   [-8,-34,-94],
   [-96,7],
   [-96,35],
   [96,-7,-35],
   [-96,8],
   [-96,36]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-2] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,3] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-4] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,5] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-6] := hm 1 5 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-8] := hm 1 8 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,38,39,40] := hm 1 10 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-9] := hm 1 13 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,11] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-11] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-3,-9] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-43] := hm 2 0 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,4,42] := hm 2 1 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-42] := hm 2 3 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,13] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-13] := hm 2 6 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-3,-11] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,5] := hm 2 10 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-5,-9] := hm 2 12 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-45] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-46] := hm 2 16 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,12,44,46] := hm 2 18 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-44] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-45] := hm 3 0 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-15] := hm 3 3 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-13] := hm 3 6 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-5,-11] := hm 3 9 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-7,-9] := hm 3 12 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-48] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-49] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-50] := hm 3 17 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-50] := hm 3 22 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-50] := hm 4 3 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-47] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-48] := hm 4 7 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-49] := hm 4 8 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-17] := hm 4 11 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,15] := hm 4 13 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,5] := hm 4 15 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-7,-11] := hm 4 20 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,18,52,53,54] := hm 4 22 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-53] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-54] := hm 5 1 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,6,51,52,54] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,14,51,52,54] := hm 5 8 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,12,51,52,53] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-51] := hm 5 14 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-53] := hm 5 16 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-19] := hm 5 19 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,15] := hm 6 0 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,13] := hm 6 3 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-7,-13] := hm 6 4 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,20,56,57,58] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-56] := hm 6 7 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-58] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,4,55,57,58] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,18,55,57,58] := hm 6 11 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,14,55,56,57] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-55] := hm 6 22 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-56] := hm 6 23 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-21] := hm 7 3 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,5] := hm 7 7 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,15] := hm 7 11 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,22,60,61,62] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-60] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-61] := hm 7 16 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,4,59,61,62] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,20,59,61,62] := hm 7 19 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,6,59,60,62] := hm 7 23 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,18,59,60,62] := hm 8 0 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-23] := hm 8 11 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,5] := hm 8 15 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-7,-17] := hm 8 20 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-64] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-65] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-66] := hm 9 1 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-63] := hm 9 14 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-64] := hm 9 15 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-65] := hm 9 16 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-1,-25] := hm 9 19 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,5] := hm 9 23 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-7,-19] := hm 10 4 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-68] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-69] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-70] := hm 10 9 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-67] := hm 10 22 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-68] := hm 10 23 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-69] := hm 11 0 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-1,-27] := hm 11 3 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,5] := hm 11 7 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-7,-21] := hm 11 12 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-72] := hm 11 15 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-73] := hm 11 16 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-74] := hm 11 17 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-71] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-72] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-73] := hm 12 8 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,29] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-1,-29] := hm 12 11 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,5] := hm 12 15 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-7,-23] := hm 12 20 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-76] := hm 12 23 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-77] := hm 13 0 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-78] := hm 13 1 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-75] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-76] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-77] := hm 13 16 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-1,-31] := hm 13 19 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,29] := hm 13 21 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,5] := hm 13 23 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-7,-25] := hm 14 4 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-80] := hm 14 7 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-81] := hm 14 8 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-82] := hm 14 9 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-79] := hm 14 22 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-80] := hm 14 23 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-81] := hm 15 0 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,33] := hm 15 2 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-1,-33] := hm 15 3 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,29] := hm 15 8 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-7,-27] := hm 15 12 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-84] := hm 15 15 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-85] := hm 15 16 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-86] := hm 15 17 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-83] := hm 16 6 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-84] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-85] := hm 16 8 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-1,-35] := hm 16 11 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-3,-33] := hm 16 14 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-5,-31] := hm 16 17 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-7,-29] := hm 16 20 _ rfl

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-88] := hm 16 23 _ rfl

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-89] := hm 17 0 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-90] := hm 17 1 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-87] := hm 17 4 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-87] := hm 17 9 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,3] := hm 17 17 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-3,-35] := hm 17 19 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,33] := hm 17 21 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-5,-33] := hm 17 22 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,31] := hm 18 0 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-7,-31] := hm 18 1 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,92,93] := hm 18 2 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-92] := hm 18 4 _ rfl

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-93] := hm 18 5 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,91,93] := hm 18 6 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-91] := hm 18 12 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-92] := hm 18 13 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,5] := hm 18 14 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-5,-35] := hm 18 16 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,33] := hm 18 18 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-7,-33] := hm 18 19 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,6,95] := hm 18 20 _ rfl

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-95] := hm 18 22 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-94] := hm 19 1 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-7,-35] := hm 19 4 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h7 hm _s0 v0

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h20 hm _s0 v0

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h24 hm v0 _s0

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h33 hm v0 _s0

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,39] := by
  intro v0 v1
  have _s0 : ¬p 36 := fun arg => h468 hm arg
  have _s1 : ¬p 39 := fun arg => h469 hm arg
  exact h35 hm _s0 v0 v1 _s1

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h466 hm arg)
  exact h38 hm v0 _s0 _s1

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h43 hm v0 _s0 v1

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h466 hm arg)
  exact h46 hm v0 v1 _s0

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h49 hm _s0 v0 v1

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h52 hm v0 _s0 v1

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h55 hm v0 _s0 v1

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h466 hm arg)
  exact h61 hm v0 v1 _s0

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h64 hm _s0 v0 v1

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h65 hm _s0 v0 v1

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h72 hm v0 _s0 v1

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-45] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h73 hm v0 _s0 v1

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h76 hm v0 _s0 v1

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h466 hm arg)
  exact h85 hm v0 _s0 _s1

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h88 hm _s0 v0 v1

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h89 hm _s0 v0 v1

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 49 := Classical.byContradiction (fun arg => h483 hm arg)
  exact h90 hm _s0 v0 _s1

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h483 hm arg)
  exact h95 hm v0 v1 _s0

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h483 hm arg)
  exact h100 hm v0 v1 _s0

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h103 hm _s0 _s1 v0

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h489 hm arg
  exact h482 hm _s0 v0

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h104 hm _s0 _s1 v0

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h105 hm _s0 _s1 v0

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h490 hm arg
  exact h110 hm v0 _s0

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h117 hm v0 _s0 v1

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,18,53,54] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 51 := fun arg => h494 hm arg
  exact h119 hm v0 v1 _s0 v2 v3

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h121 hm _s0 v0 v1

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h122 hm _s0 v0 v1

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,6,51,54] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 51 := fun arg => h494 hm arg
  exact h128 hm v0 v1 v2 _s0 v3

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,14,51,54] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 51 := fun arg => h494 hm arg
  exact h129 hm v0 v1 v2 _s0 v3

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,12,51,53] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 51 := fun arg => h494 hm arg
  exact h134 hm v0 v1 v2 _s0 v3

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-51] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-53] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h140 hm v0 _s0 v1

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h490 hm arg
  exact h145 hm v0 _s0

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h149 hm v0 _s0 v1

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,20,56,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 56 := fun arg => h505 hm arg
  exact h151 hm v0 v1 v2 _s0 v3

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h152 hm _s0 v0 v1

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h154 hm _s0 v0 v1

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,4,55,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 56 := fun arg => h505 hm arg
  exact h155 hm v0 v1 v2 _s0 v3

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,18,55,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 56 := fun arg => h505 hm arg
  exact h156 hm v0 v1 v2 _s0 v3

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,14,55,56] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 56 := fun arg => h505 hm arg
  exact h166 hm v0 v1 v2 v3 _s0

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-55] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h167 hm _s0 v0 v1

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-56] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h168 hm _s0 v0 v1

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h172 hm v0 _s0 v1

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h490 hm arg
  exact h180 hm v0 _s0

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,22,60,61] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 61 := fun arg => h516 hm arg
  exact h183 hm v0 v1 v2 v3 _s0

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,4,59,61] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 61 := fun arg => h516 hm arg
  exact h187 hm v0 v1 v2 v3 _s0

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,20,59,61] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 61 := fun arg => h516 hm arg
  exact h188 hm v0 v1 v2 v3 _s0

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,6,59,60] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 61 := fun arg => h516 hm arg
  exact h192 hm v0 v1 v2 v3 _s0

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,18,59,60] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 61 := fun arg => h516 hm arg
  exact h193 hm v0 v1 v2 v3 _s0

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h204 hm v0 _s0 v1

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h213 hm v0 _s0 v1

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h216 hm _s0 v0 v1

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h217 hm _s0 v0 v1

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h218 hm _s0 v0 v1

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-63] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h231 hm _s0 v0 v1

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-64] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h232 hm _s0 v0 v1

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-65] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h233 hm _s0 v0 v1

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h236 hm v0 _s0 v1

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h245 hm v0 _s0 v1

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-67] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h263 hm _s0 v0 v1

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-68] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h264 hm _s0 v0 v1

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-69] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h265 hm _s0 v0 v1

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h268 hm v0 _s0 v1

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h277 hm v0 _s0 v1

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h280 hm _s0 v0 v1

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h281 hm _s0 v0 v1

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h282 hm _s0 v0 v1

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-71] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h295 hm _s0 v0 v1

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-72] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h296 hm _s0 v0 v1

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-73] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h297 hm _s0 v0 v1

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h300 hm v0 _s0 v1

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h309 hm v0 _s0 v1

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h312 hm _s0 v0 v1

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h313 hm _s0 v0 v1

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h314 hm _s0 v0 v1

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-75] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h327 hm _s0 v0 v1

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-76] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h328 hm _s0 v0 v1

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-77] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h329 hm _s0 v0 v1

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h332 hm v0 _s0 v1

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-25] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h341 hm v0 _s0 v1

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h344 hm _s0 v0 v1

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h345 hm _s0 v0 v1

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h346 hm _s0 v0 v1

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-79] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h359 hm _s0 v0 v1

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-80] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h360 hm _s0 v0 v1

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-81] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h361 hm _s0 v0 v1

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  exact h364 hm v0 _s0 v1

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-27] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h373 hm v0 _s0 v1

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h376 hm _s0 v0 v1

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h377 hm _s0 v0 v1

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h378 hm _s0 v0 v1

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-83] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h391 hm _s0 v0 v1

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-84] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h392 hm _s0 v0 v1

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-85] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h393 hm _s0 v0 v1

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h464 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h467 hm arg)
  exact h396 hm v0 _s0 _s1

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-29] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h405 hm v0 _s0 v1

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h408 hm _s0 _s1 v0

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h409 hm _s0 _s1 v0

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h410 hm _s0 _s1 v0

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 89 := fun arg => h576 hm arg
  exact h573 hm _s0 v0

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h577 hm arg
  exact h17 hm v0 _s0

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h577 hm arg
  exact h299 hm v0 _s0

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h577 hm arg
  exact h334 hm v0 _s0

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h577 hm arg
  exact h369 hm v0 _s0

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34] := by
  intro v0 v1
  have _s0 : p 86 := Classical.byContradiction (fun arg => h572 hm arg)
  exact h413 hm v0 v1 _s0

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32] := by
  intro v0 v1
  have _s0 : p 86 := Classical.byContradiction (fun arg => h572 hm arg)
  exact h418 hm v0 v1 _s0

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-3] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h467 hm arg)
  exact h428 hm v0 v1 _s0

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-31] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h434 hm v0 _s0 v1

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-92] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h437 hm v0 _s0 v1

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-93] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h438 hm v0 _s0 v1

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-91] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h445 hm _s0 v0 v1

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-92] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h446 hm _s0 v0 v1

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-5] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h467 hm arg)
  exact h449 hm v0 v1 _s0

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-33] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  exact h452 hm v0 _s0 v1

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-95] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h455 hm v0 _s0 v1

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-94] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h458 hm _s0 v0 v1

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h465 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h467 hm arg)
  exact h461 hm v0 _s0 _s1

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 87 := fun arg => h574 hm arg
  have _s1 : ¬p 88 := fun arg => h575 hm arg
  have _s2 : p 32 := Classical.byContradiction (fun arg => h451 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h592 hm arg v0
  have _s4 : ¬p 2 := fun arg => h399 hm _s0 arg _s2
  have _s5 : ¬p 37 := fun arg => h26 hm arg _s4
  have _s6 : ¬p 90 := fun arg => h426 hm arg _s4
  have _s7 : p 38 := Classical.byContradiction (fun arg => h470 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h29 hm _s7 arg)
  have _s9 : ¬p 30 := fun arg => h402 hm _s1 _s8 arg
  have _s10 : p 91 := Classical.byContradiction (fun arg => h431 hm arg _s8 _s2)
  have _s11 : ¬p 92 := fun arg => h433 hm arg _s9
  exact h439 hm _s10 _s3 _s6 _s11

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 94 := fun arg => h595 hm arg
  exact h591 hm _s0 v0

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h596 hm arg
  exact h19 hm v0 _s0

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h596 hm arg
  exact h363 hm v0 _s0

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h596 hm arg
  exact h430 hm v0 _s0

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 94 := fun arg => h595 hm arg
  have _s1 : ¬p 48 := fun arg => h492 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h447 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h453 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h82 hm _s1 _s2 arg
  have _s5 : ¬p 38 := fun arg => h30 hm arg _s3
  have _s6 : ¬p 41 := fun arg => h42 hm arg _s4
  have _s7 : p 37 := Classical.byContradiction (fun arg => h470 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h26 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h27 hm _s7 arg
  have _s10 : p 42 := Classical.byContradiction (fun arg => h473 hm arg _s8)
  exact h50 hm _s10 _s9 _s6

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 93 := fun arg => h600 hm arg
  exact h590 hm _s0 v0

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h601 hm arg
  exact h3 hm v0 _s0

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h601 hm arg
  exact h29 hm v0 _s0

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h601 hm arg
  exact h59 hm v0 _s0

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h601 hm arg
  exact h112 hm v0 _s0

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h601 hm arg
  exact h176 hm v0 _s0

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h601 hm arg
  exact h208 hm v0 _s0

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h601 hm arg
  exact h240 hm v0 _s0

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h601 hm arg
  exact h272 hm v0 _s0

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h601 hm arg
  exact h304 hm v0 _s0

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h601 hm arg
  exact h336 hm v0 _s0

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h603 hm arg
  exact h470 hm v0 _s0

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h612 hm arg)
  exact h26 hm _s0 v0

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h612 hm arg)
  exact h27 hm _s0 v0

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h613 hm arg)
  exact h473 hm v0 _s0

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h613 hm arg)
  have _s1 : ¬p 47 := fun arg => h491 hm arg
  exact h79 hm _s1 _s0 v0

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h613 hm arg)
  exact h584 hm v0 _s0

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 42 := Classical.byContradiction (fun arg => h615 hm arg)
  exact h474 hm v0 _s0

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 42 := Classical.byContradiction (fun arg => h615 hm arg)
  have _s1 : ¬p 3 := fun arg => h614 hm arg
  exact h50 hm _s0 _s1 v0

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h616 hm arg
  exact h9 hm v0 _s0

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h616 hm arg
  exact h54 hm v0 _s0

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h616 hm arg
  exact h148 hm v0 _s0

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 90 := Classical.byContradiction (fun arg => h617 hm arg)
  exact h588 hm v0 _s0

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93] := by
  intro v0
  have _s0 : p 90 := Classical.byContradiction (fun arg => h617 hm arg)
  have _s1 : ¬p 91 := fun arg => h599 hm arg
  have _s2 : ¬p 3 := fun arg => h614 hm arg
  exact h435 hm _s0 _s2 _s1 v0

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h618 hm arg
  have _s1 : ¬p 43 := fun arg => h621 hm arg
  have _s2 : ¬p 45 := fun arg => h604 hm arg
  exact h67 hm v0 _s0 _s1 _s2

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h619 hm arg)
  exact h42 hm _s0 v0

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 92 := Classical.byContradiction (fun arg => h624 hm arg)
  exact h433 hm _s0 v0

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 44 := fun arg => h625 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h626 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h613 hm arg)
  exact h58 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h628 hm)

theorem decoded : (numeric data).relabel (decode 3 13) = specification 3 13 [] := by rfl

theorem covered : (specification 3 13 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 13) unsat

#print axioms covered

end Green28R06.Pair03x13

