import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x17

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
   [-38,37],
   [-40,39],
   [-42,41],
   [-44,43]]

private def chunk1 : List (List Int) :=
  [[10],
   [44],
   [-45,1],
   [-45,-2],
   [45,-1,2],
   [-46,3],
   [-46,-4],
   [46,-3,4],
   [-47,5],
   [-47,-6],
   [47,-5,6],
   [-48,7],
   [-48,-8],
   [48,-7,8],
   [45,46,47,48],
   [-49,1],
   [-49,9],
   [49,-1,-9],
   [-49,2],
   [-49,10],
   [-50,1],
   [-50,11],
   [50,-1,-11],
   [-51,3]]

private def chunk2 : List (List Int) :=
  [[-51,9],
   [51,-3,-9],
   [-50,2,51],
   [-50,12,51],
   [-2,-12,-51],
   [-51,4,50],
   [-51,10,50],
   [-4,-10,-50],
   [-52,1],
   [-52,13],
   [52,-1,-13],
   [-53,3],
   [-53,11],
   [53,-3,-11],
   [-54,5],
   [-54,9],
   [54,-5,-9],
   [-52,2,53,54],
   [-52,14,53,54],
   [-2,-14,-53],
   [-2,-14,-54],
   [-53,4,52,54],
   [-53,12,52,54],
   [-4,-12,-52]]

private def chunk3 : List (List Int) :=
  [[-4,-12,-54],
   [-54,6,52,53],
   [-54,10,52,53],
   [-6,-10,-52],
   [-6,-10,-53],
   [-55,1],
   [-55,15],
   [55,-1,-15],
   [-56,3],
   [-56,13],
   [56,-3,-13],
   [-57,5],
   [-57,11],
   [57,-5,-11],
   [-58,7],
   [-58,9],
   [58,-7,-9],
   [-55,2,56,57,58],
   [-55,16,56,57,58],
   [-2,-16,-56],
   [-2,-16,-57],
   [-2,-16,-58],
   [-56,4,55,57,58],
   [-56,14,55,57,58]]

private def chunk4 : List (List Int) :=
  [[-4,-14,-55],
   [-4,-14,-57],
   [-4,-14,-58],
   [-57,6,55,56,58],
   [-57,12,55,56,58],
   [-6,-12,-55],
   [-6,-12,-56],
   [-6,-12,-58],
   [-58,8,55,56,57],
   [-58,10,55,56,57],
   [-8,-10,-55],
   [-8,-10,-56],
   [-8,-10,-57],
   [-59,1],
   [-59,17],
   [59,-1,-17],
   [-60,3],
   [-60,15],
   [60,-3,-15],
   [-61,5],
   [-61,13],
   [61,-5,-13],
   [-62,7],
   [-62,11]]

private def chunk5 : List (List Int) :=
  [[62,-7,-11],
   [-59,2,60,61,62],
   [-59,18,60,61,62],
   [-2,-18,-60],
   [-2,-18,-61],
   [-2,-18,-62],
   [-60,4,59,61,62],
   [-60,16,59,61,62],
   [-4,-16,-59],
   [-4,-16,-61],
   [-4,-16,-62],
   [-61,6,59,60,62],
   [-61,14,59,60,62],
   [-6,-14,-59],
   [-6,-14,-60],
   [-6,-14,-62],
   [-62,8,59,60,61],
   [-62,12,59,60,61],
   [-8,-12,-59],
   [-8,-12,-60],
   [-8,-12,-61],
   [-63,1],
   [-63,19],
   [63,-1,-19]]

private def chunk6 : List (List Int) :=
  [[-64,3],
   [-64,17],
   [64,-3,-17],
   [-65,5],
   [-65,15],
   [65,-5,-15],
   [-66,7],
   [-66,13],
   [66,-7,-13],
   [-63,2,64,65,66],
   [-63,20,64,65,66],
   [-2,-20,-64],
   [-2,-20,-65],
   [-2,-20,-66],
   [-64,4,63,65,66],
   [-64,18,63,65,66],
   [-4,-18,-63],
   [-4,-18,-65],
   [-4,-18,-66],
   [-65,6,63,64,66],
   [-65,16,63,64,66],
   [-6,-16,-63],
   [-6,-16,-64],
   [-6,-16,-66]]

private def chunk7 : List (List Int) :=
  [[-66,8,63,64,65],
   [-66,14,63,64,65],
   [-8,-14,-63],
   [-8,-14,-64],
   [-8,-14,-65],
   [-67,1],
   [-67,21],
   [67,-1,-21],
   [-68,3],
   [-68,19],
   [68,-3,-19],
   [-69,5],
   [-69,17],
   [69,-5,-17],
   [-70,7],
   [-70,15],
   [70,-7,-15],
   [-67,2,68,69,70],
   [-67,22,68,69,70],
   [-2,-22,-68],
   [-2,-22,-69],
   [-2,-22,-70],
   [-68,4,67,69,70],
   [-68,20,67,69,70]]

private def chunk8 : List (List Int) :=
  [[-4,-20,-67],
   [-4,-20,-69],
   [-4,-20,-70],
   [-69,6,67,68,70],
   [-69,18,67,68,70],
   [-6,-18,-67],
   [-6,-18,-68],
   [-6,-18,-70],
   [-70,8,67,68,69],
   [-70,16,67,68,69],
   [-8,-16,-67],
   [-8,-16,-68],
   [-8,-16,-69],
   [-71,1],
   [-71,23],
   [71,-1,-23],
   [-72,3],
   [-72,21],
   [72,-3,-21],
   [-73,5],
   [-73,19],
   [73,-5,-19],
   [-74,7],
   [-74,17]]

private def chunk9 : List (List Int) :=
  [[74,-7,-17],
   [-71,2,72,73,74],
   [-71,24,72,73,74],
   [-2,-24,-72],
   [-2,-24,-73],
   [-2,-24,-74],
   [-72,4,71,73,74],
   [-72,22,71,73,74],
   [-4,-22,-71],
   [-4,-22,-73],
   [-4,-22,-74],
   [-73,6,71,72,74],
   [-73,20,71,72,74],
   [-6,-20,-71],
   [-6,-20,-72],
   [-6,-20,-74],
   [-74,8,71,72,73],
   [-74,18,71,72,73],
   [-8,-18,-71],
   [-8,-18,-72],
   [-8,-18,-73],
   [-75,1],
   [-75,25],
   [75,-1,-25]]

private def chunk10 : List (List Int) :=
  [[-76,3],
   [-76,23],
   [76,-3,-23],
   [-77,5],
   [-77,21],
   [77,-5,-21],
   [-78,7],
   [-78,19],
   [78,-7,-19],
   [-75,2,76,77,78],
   [-75,26,76,77,78],
   [-2,-26,-76],
   [-2,-26,-77],
   [-2,-26,-78],
   [-76,4,75,77,78],
   [-76,24,75,77,78],
   [-4,-24,-75],
   [-4,-24,-77],
   [-4,-24,-78],
   [-77,6,75,76,78],
   [-77,22,75,76,78],
   [-6,-22,-75],
   [-6,-22,-76],
   [-6,-22,-78]]

private def chunk11 : List (List Int) :=
  [[-78,8,75,76,77],
   [-78,20,75,76,77],
   [-8,-20,-75],
   [-8,-20,-76],
   [-8,-20,-77],
   [-79,1],
   [-79,27],
   [79,-1,-27],
   [-80,3],
   [-80,25],
   [80,-3,-25],
   [-81,5],
   [-81,23],
   [81,-5,-23],
   [-82,7],
   [-82,21],
   [82,-7,-21],
   [-79,2,80,81,82],
   [-79,28,80,81,82],
   [-2,-28,-80],
   [-2,-28,-81],
   [-2,-28,-82],
   [-80,4,79,81,82],
   [-80,26,79,81,82]]

private def chunk12 : List (List Int) :=
  [[-4,-26,-79],
   [-4,-26,-81],
   [-4,-26,-82],
   [-81,6,79,80,82],
   [-81,24,79,80,82],
   [-6,-24,-79],
   [-6,-24,-80],
   [-6,-24,-82],
   [-82,8,79,80,81],
   [-82,22,79,80,81],
   [-8,-22,-79],
   [-8,-22,-80],
   [-8,-22,-81],
   [-83,1],
   [-83,29],
   [83,-1,-29],
   [-84,3],
   [-84,27],
   [84,-3,-27],
   [-85,5],
   [-85,25],
   [85,-5,-25],
   [-86,7],
   [-86,23]]

private def chunk13 : List (List Int) :=
  [[86,-7,-23],
   [-83,2,84,85,86],
   [-83,30,84,85,86],
   [-2,-30,-84],
   [-2,-30,-85],
   [-2,-30,-86],
   [-84,4,83,85,86],
   [-84,28,83,85,86],
   [-4,-28,-83],
   [-4,-28,-85],
   [-4,-28,-86],
   [-85,6,83,84,86],
   [-85,26,83,84,86],
   [-6,-26,-83],
   [-6,-26,-84],
   [-6,-26,-86],
   [-86,8,83,84,85],
   [-86,24,83,84,85],
   [-8,-24,-83],
   [-8,-24,-84],
   [-8,-24,-85],
   [-87,1],
   [-87,31],
   [87,-1,-31]]

private def chunk14 : List (List Int) :=
  [[-88,3],
   [-88,29],
   [88,-3,-29],
   [-89,5],
   [-89,27],
   [89,-5,-27],
   [-90,7],
   [-90,25],
   [90,-7,-25],
   [-87,2,88,89,90],
   [-87,32,88,89,90],
   [-2,-32,-88],
   [-2,-32,-89],
   [-2,-32,-90],
   [-88,4,87,89,90],
   [-88,30,87,89,90],
   [-4,-30,-87],
   [-4,-30,-89],
   [-4,-30,-90],
   [-89,6,87,88,90],
   [-89,28,87,88,90],
   [-6,-28,-87],
   [-6,-28,-88],
   [-6,-28,-90]]

private def chunk15 : List (List Int) :=
  [[-90,8,87,88,89],
   [-90,26,87,88,89],
   [-8,-26,-87],
   [-8,-26,-88],
   [-8,-26,-89],
   [-91,1],
   [-91,33],
   [91,-1,-33],
   [-92,3],
   [-92,31],
   [92,-3,-31],
   [-93,5],
   [-93,29],
   [93,-5,-29],
   [-94,7],
   [-94,27],
   [94,-7,-27],
   [-91,2,92,93,94],
   [-91,34,92,93,94],
   [-2,-34,-92],
   [-2,-34,-93],
   [-2,-34,-94],
   [-92,4,91,93,94],
   [-92,32,91,93,94]]

private def chunk16 : List (List Int) :=
  [[-4,-32,-91],
   [-4,-32,-93],
   [-4,-32,-94],
   [-93,6,91,92,94],
   [-93,30,91,92,94],
   [-6,-30,-91],
   [-6,-30,-92],
   [-6,-30,-94],
   [-94,8,91,92,93],
   [-94,28,91,92,93],
   [-8,-28,-91],
   [-8,-28,-92],
   [-8,-28,-93],
   [-95,1],
   [-95,35],
   [95,-1,-35],
   [-96,3],
   [-96,33],
   [96,-3,-33],
   [-97,5],
   [-97,31],
   [97,-5,-31],
   [-98,7],
   [-98,29]]

private def chunk17 : List (List Int) :=
  [[98,-7,-29],
   [-95,2,96,97,98],
   [-95,36,96,97,98],
   [-2,-36,-96],
   [-2,-36,-97],
   [-2,-36,-98],
   [-96,4,95,97,98],
   [-96,34,95,97,98],
   [-4,-34,-95],
   [-4,-34,-97],
   [-4,-34,-98],
   [-97,6,95,96,98],
   [-97,32,95,96,98],
   [-6,-32,-95],
   [-6,-32,-96],
   [-6,-32,-98],
   [-98,8,95,96,97],
   [-98,30,95,96,97],
   [-8,-30,-95],
   [-8,-30,-96],
   [-8,-30,-97],
   [-99,1],
   [-99,37],
   [99,-1,-37]]

private def chunk18 : List (List Int) :=
  [[-100,3],
   [-100,35],
   [100,-3,-35],
   [-101,5],
   [-101,33],
   [101,-5,-33],
   [-102,7],
   [-102,31],
   [102,-7,-31],
   [-99,2,100,101,102],
   [-99,38,100,101,102],
   [-2,-38,-100],
   [-2,-38,-101],
   [-2,-38,-102],
   [-100,4,99,101,102],
   [-100,36,99,101,102],
   [-4,-36,-99],
   [-4,-36,-101],
   [-4,-36,-102],
   [-101,6,99,100,102],
   [-101,34,99,100,102],
   [-6,-34,-99],
   [-6,-34,-100],
   [-6,-34,-102]]

private def chunk19 : List (List Int) :=
  [[-102,8,99,100,101],
   [-102,32,99,100,101],
   [-8,-32,-99],
   [-8,-32,-100],
   [-8,-32,-101],
   [-103,1],
   [-103,39],
   [103,-1,-39],
   [-104,3],
   [-104,37],
   [104,-3,-37],
   [-105,5],
   [-105,35],
   [105,-5,-35],
   [-106,7],
   [-106,33],
   [106,-7,-33],
   [-103,2,104,105,106],
   [-103,40,104,105,106],
   [-2,-40,-104],
   [-2,-40,-105],
   [-2,-40,-106],
   [-104,4,103,105,106],
   [-104,38,103,105,106]]

private def chunk20 : List (List Int) :=
  [[-4,-38,-103],
   [-4,-38,-105],
   [-4,-38,-106],
   [-105,6,103,104,106],
   [-105,36,103,104,106],
   [-6,-36,-103],
   [-6,-36,-104],
   [-6,-36,-106],
   [-106,8,103,104,105],
   [-106,34,103,104,105],
   [-8,-34,-103],
   [-8,-34,-104],
   [-8,-34,-105],
   [-107,1],
   [-107,41],
   [107,-1,-41],
   [-108,3],
   [-108,39],
   [108,-3,-39],
   [-109,5],
   [-109,37],
   [109,-5,-37],
   [-110,7],
   [-110,35]]

private def chunk21 : List (List Int) :=
  [[110,-7,-35],
   [-107,2,108,109,110],
   [-107,42,108,109,110],
   [-2,-42,-108],
   [-2,-42,-109],
   [-2,-42,-110],
   [-108,4,107,109,110],
   [-108,40,107,109,110],
   [-4,-40,-107],
   [-4,-40,-109],
   [-4,-40,-110],
   [-109,6,107,108,110],
   [-109,38,107,108,110],
   [-6,-38,-107],
   [-6,-38,-108],
   [-6,-38,-110],
   [-110,8,107,108,109],
   [-110,36,107,108,109],
   [-8,-36,-107],
   [-8,-36,-108],
   [-8,-36,-109],
   [-111,1],
   [-111,43],
   [111,-1,-43]]

private def chunk22 : List (List Int) :=
  [[-112,3],
   [-112,41],
   [112,-3,-41],
   [-113,5],
   [-113,39],
   [113,-5,-39],
   [-114,7],
   [-114,37],
   [114,-7,-37],
   [-111,2,112,113,114],
   [-111,44,112,113,114],
   [-2,-44,-112],
   [-2,-44,-113],
   [-2,-44,-114],
   [-112,4,111,113,114],
   [-112,42,111,113,114],
   [-4,-42,-111],
   [-4,-42,-113],
   [-4,-42,-114],
   [-113,6,111,112,114],
   [-113,40,111,112,114],
   [-6,-40,-111],
   [-6,-40,-112],
   [-6,-40,-114]]

private def chunk23 : List (List Int) :=
  [[-114,8,111,112,113],
   [-114,38,111,112,113],
   [-8,-38,-111],
   [-8,-38,-112],
   [-8,-38,-113],
   [-115,3],
   [-115,43],
   [115,-3,-43],
   [-116,5],
   [-116,41],
   [116,-5,-41],
   [-117,7],
   [-117,39],
   [117,-7,-39],
   [-115,4,116,117],
   [-115,44,116,117],
   [-4,-44,-116],
   [-4,-44,-117],
   [-116,6,115,117],
   [-116,42,115,117],
   [-6,-42,-115],
   [-6,-42,-117],
   [-117,8,115,116],
   [-117,40,115,116]]

private def chunk24 : List (List Int) :=
  [[-8,-40,-115],
   [-8,-40,-116],
   [-118,5],
   [-118,43],
   [118,-5,-43],
   [-119,7],
   [-119,41],
   [119,-7,-41],
   [-118,6,119],
   [-118,44,119],
   [-6,-44,-119],
   [-119,8,118],
   [-119,42,118],
   [-8,-42,-118],
   [-120,7],
   [-120,43],
   [120,-7,-43],
   [-120,8],
   [-120,44]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,41] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,43] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-2] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,3] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-4] := hm 1 6 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,5] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-6] := hm 1 9 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-8] := hm 1 12 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,46,47,48] := hm 1 14 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-9] := hm 1 17 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,11] := hm 1 21 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-11] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-9] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-51] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,4,50] := hm 2 5 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-50] := hm 2 7 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,13] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-13] := hm 2 10 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3,-11] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,5] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-5,-9] := hm 2 16 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-53] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-54] := hm 2 20 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,12,52,54] := hm 2 22 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-52] := hm 3 3 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-53] := hm 3 4 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-15] := hm 3 7 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-3,-13] := hm 3 10 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-5,-11] := hm 3 13 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-7,-9] := hm 3 16 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-56] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-57] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-58] := hm 3 21 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-58] := hm 4 2 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-58] := hm 4 7 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-55] := hm 4 10 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-56] := hm 4 11 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-57] := hm 4 12 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-17] := hm 4 15 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,15] := hm 4 17 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,5] := hm 4 19 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7,-11] := hm 5 0 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,18,60,61,62] := hm 5 2 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-61] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-62] := hm 5 5 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,6,59,60,62] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,14,59,60,62] := hm 5 12 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,12,59,60,61] := hm 5 17 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-59] := hm 5 18 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-61] := hm 5 20 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-19] := hm 5 23 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,15] := hm 6 4 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,13] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-7,-13] := hm 6 8 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,20,64,65,66] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-64] := hm 6 11 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-66] := hm 6 13 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,4,63,65,66] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,18,63,65,66] := hm 6 15 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,14,63,64,65] := hm 7 1 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-63] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-64] := hm 7 3 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-1,-21] := hm 7 7 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,5] := hm 7 11 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,15] := hm 7 15 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,68,69,70] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-68] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-69] := hm 7 20 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,4,67,69,70] := hm 7 22 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,20,67,69,70] := hm 7 23 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,6,67,68,70] := hm 8 3 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,67,68,70] := hm 8 4 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-1,-23] := hm 8 15 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,5] := hm 8 19 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-7,-17] := hm 9 0 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-72] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-73] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-74] := hm 9 5 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-71] := hm 9 18 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-72] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-73] := hm 9 20 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-1,-25] := hm 9 23 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,5] := hm 10 3 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-7,-19] := hm 10 8 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-76] := hm 10 11 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-77] := hm 10 12 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-78] := hm 10 13 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-75] := hm 11 2 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-76] := hm 11 3 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-77] := hm 11 4 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-1,-27] := hm 11 7 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,5] := hm 11 11 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-7,-21] := hm 11 16 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-80] := hm 11 19 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-81] := hm 11 20 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-82] := hm 11 21 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-79] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-80] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-81] := hm 12 12 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-1,-29] := hm 12 15 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,5] := hm 12 19 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-7,-23] := hm 13 0 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-84] := hm 13 3 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-85] := hm 13 4 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-86] := hm 13 5 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-83] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-84] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-85] := hm 13 20 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-1,-31] := hm 13 23 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,5] := hm 14 3 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-7,-25] := hm 14 8 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-88] := hm 14 11 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-89] := hm 14 12 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-90] := hm 14 13 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-87] := hm 15 2 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-88] := hm 15 3 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-89] := hm 15 4 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-1,-33] := hm 15 7 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,5] := hm 15 11 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-7,-27] := hm 15 16 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-92] := hm 15 19 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-93] := hm 15 20 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-94] := hm 15 21 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-91] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-92] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-93] := hm 16 12 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-1,-35] := hm 16 15 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,5] := hm 16 19 _ rfl

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-7,-29] := hm 17 0 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-96] := hm 17 3 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-97] := hm 17 4 _ rfl

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 17 5 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-95] := hm 17 18 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-96] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-97] := hm 17 20 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,37] := hm 17 22 _ rfl

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-1,-37] := hm 17 23 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,5] := hm 18 3 _ rfl

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-7,-31] := hm 18 8 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-100] := hm 18 11 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-101] := hm 18 12 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-102] := hm 18 13 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-99] := hm 19 2 _ rfl

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-100] := hm 19 3 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-101] := hm 19 4 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-1,-39] := hm 19 7 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,37] := hm 19 9 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,5] := hm 19 11 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-7,-33] := hm 19 16 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-104] := hm 19 19 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-105] := hm 19 20 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-106] := hm 19 21 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-103] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-104] := hm 20 11 _ rfl

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-105] := hm 20 12 _ rfl

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,41] := hm 20 14 _ rfl

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-1,-41] := hm 20 15 _ rfl

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,37] := hm 20 20 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-7,-35] := hm 21 0 _ rfl

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-108] := hm 21 3 _ rfl

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-109] := hm 21 4 _ rfl

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-110] := hm 21 5 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-107] := hm 21 18 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-108] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-109] := hm 21 20 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-1,-43] := hm 21 23 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-3,-41] := hm 22 2 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-5,-39] := hm 22 5 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-7,-37] := hm 22 8 _ rfl

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-112] := hm 22 11 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-113] := hm 22 12 _ rfl

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-114] := hm 22 13 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-111] := hm 22 16 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-111] := hm 22 21 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,3] := hm 23 5 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-3,-43] := hm 23 7 _ rfl

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,41] := hm 23 9 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-5,-41] := hm 23 10 _ rfl

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,39] := hm 23 12 _ rfl

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-7,-39] := hm 23 13 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,4,116,117] := hm 23 14 _ rfl

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-116] := hm 23 16 _ rfl

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-117] := hm 23 17 _ rfl

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,6,115,117] := hm 23 18 _ rfl

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-115] := hm 24 0 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-116] := hm 24 1 _ rfl

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,5] := hm 24 2 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-5,-43] := hm 24 4 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,41] := hm 24 6 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-7,-41] := hm 24 7 _ rfl

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,6,119] := hm 24 8 _ rfl

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44,-119] := hm 24 10 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42,-118] := hm 24 13 _ rfl

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-7,-43] := hm 24 16 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h7 hm _s0 v0

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h24 hm _s0 v0

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h28 hm v0 _s0

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h37 hm v0 _s0

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,47] := by
  intro v0 v1
  have _s0 : ¬p 44 := fun arg => h600 hm arg
  have _s1 : ¬p 47 := fun arg => h601 hm arg
  exact h39 hm _s0 v0 v1 _s1

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h598 hm arg)
  exact h42 hm v0 _s0 _s1

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h47 hm v0 _s0 v1

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h598 hm arg)
  exact h50 hm v0 v1 _s0

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h53 hm _s0 v0 v1

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-50] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h56 hm v0 _s0 v1

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h59 hm v0 _s0 v1

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h598 hm arg)
  exact h65 hm v0 v1 _s0

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h68 hm _s0 v0 v1

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h69 hm _s0 v0 v1

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-52] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h76 hm v0 _s0 v1

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-53] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h77 hm v0 _s0 v1

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h80 hm v0 _s0 v1

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h598 hm arg)
  exact h89 hm v0 _s0 _s1

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h92 hm _s0 v0 v1

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h93 hm _s0 v0 v1

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 57 := Classical.byContradiction (fun arg => h615 hm arg)
  exact h94 hm _s0 v0 _s1

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 57 := Classical.byContradiction (fun arg => h615 hm arg)
  exact h99 hm v0 v1 _s0

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 57 := Classical.byContradiction (fun arg => h615 hm arg)
  exact h104 hm v0 v1 _s0

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h107 hm _s0 _s1 v0

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 54 := fun arg => h621 hm arg
  exact h614 hm _s0 v0

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h108 hm _s0 _s1 v0

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h109 hm _s0 _s1 v0

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h622 hm arg
  exact h114 hm v0 _s0

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h121 hm v0 _s0 v1

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,18,61,62] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 59 := fun arg => h626 hm arg
  exact h123 hm v0 v1 _s0 v2 v3

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h125 hm _s0 v0 v1

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h126 hm _s0 v0 v1

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,6,59,62] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 59 := fun arg => h626 hm arg
  exact h132 hm v0 v1 v2 _s0 v3

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,14,59,62] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 59 := fun arg => h626 hm arg
  exact h133 hm v0 v1 v2 _s0 v3

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,12,59,61] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 59 := fun arg => h626 hm arg
  exact h138 hm v0 v1 v2 _s0 v3

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-59] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h139 hm _s0 v0 v1

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-61] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h141 hm _s0 v0 v1

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h144 hm v0 _s0 v1

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h622 hm arg
  exact h149 hm v0 _s0

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h153 hm v0 _s0 v1

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,20,64,66] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 64 := fun arg => h637 hm arg
  exact h155 hm v0 v1 v2 _s0 v3

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h156 hm _s0 v0 v1

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h158 hm _s0 v0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,4,63,66] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 64 := fun arg => h637 hm arg
  exact h159 hm v0 v1 v2 _s0 v3

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,18,63,66] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 64 := fun arg => h637 hm arg
  exact h160 hm v0 v1 v2 _s0 v3

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,14,63,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 64 := fun arg => h637 hm arg
  exact h170 hm v0 v1 v2 v3 _s0

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-63] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h171 hm _s0 v0 v1

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-64] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h172 hm _s0 v0 v1

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h176 hm v0 _s0 v1

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h622 hm arg
  exact h184 hm v0 _s0

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,68,69] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 69 := fun arg => h648 hm arg
  exact h187 hm v0 v1 v2 v3 _s0

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h188 hm _s0 v0 v1

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h189 hm _s0 v0 v1

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,4,67,69] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 69 := fun arg => h648 hm arg
  exact h191 hm v0 v1 v2 v3 _s0

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,20,67,69] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 69 := fun arg => h648 hm arg
  exact h192 hm v0 v1 v2 v3 _s0

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,6,67,68] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 69 := fun arg => h648 hm arg
  exact h196 hm v0 v1 v2 v3 _s0

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,67,68] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 69 := fun arg => h648 hm arg
  exact h197 hm v0 v1 v2 v3 _s0

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h208 hm v0 _s0 v1

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h217 hm v0 _s0 v1

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h220 hm _s0 v0 v1

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h221 hm _s0 v0 v1

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h222 hm _s0 v0 v1

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-71] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h235 hm _s0 v0 v1

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-72] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h236 hm _s0 v0 v1

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-73] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h237 hm _s0 v0 v1

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h240 hm v0 _s0 v1

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h249 hm v0 _s0 v1

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h252 hm _s0 v0 v1

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h253 hm _s0 v0 v1

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h254 hm _s0 v0 v1

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-75] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h267 hm _s0 v0 v1

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-76] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h268 hm _s0 v0 v1

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-77] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h269 hm _s0 v0 v1

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h272 hm v0 _s0 v1

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h281 hm v0 _s0 v1

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h284 hm _s0 v0 v1

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h285 hm _s0 v0 v1

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h286 hm _s0 v0 v1

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-79] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h299 hm _s0 v0 v1

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-80] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h300 hm _s0 v0 v1

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-81] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h301 hm _s0 v0 v1

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h304 hm v0 _s0 v1

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h313 hm v0 _s0 v1

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h316 hm _s0 v0 v1

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h317 hm _s0 v0 v1

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h318 hm _s0 v0 v1

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-83] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-84] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-85] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h333 hm _s0 v0 v1

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h336 hm v0 _s0 v1

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-25] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h345 hm v0 _s0 v1

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h348 hm _s0 v0 v1

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h349 hm _s0 v0 v1

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h350 hm _s0 v0 v1

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-87] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h363 hm _s0 v0 v1

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-88] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h364 hm _s0 v0 v1

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-89] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h365 hm _s0 v0 v1

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h368 hm v0 _s0 v1

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-27] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h377 hm v0 _s0 v1

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h380 hm _s0 v0 v1

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h381 hm _s0 v0 v1

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h382 hm _s0 v0 v1

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-91] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h395 hm _s0 v0 v1

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-92] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h396 hm _s0 v0 v1

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-93] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h397 hm _s0 v0 v1

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h400 hm v0 _s0 v1

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-29] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h409 hm v0 _s0 v1

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h412 hm _s0 v0 v1

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h413 hm _s0 v0 v1

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h414 hm _s0 v0 v1

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-95] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h427 hm _s0 v0 v1

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-96] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h428 hm _s0 v0 v1

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-97] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h429 hm _s0 v0 v1

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h432 hm v0 _s0 v1

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-31] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h441 hm v0 _s0 v1

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h444 hm _s0 v0 v1

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h445 hm _s0 v0 v1

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h446 hm _s0 v0 v1

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-99] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h459 hm _s0 v0 v1

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-100] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h460 hm _s0 v0 v1

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-101] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h461 hm _s0 v0 v1

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h464 hm v0 _s0 v1

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-33] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h473 hm v0 _s0 v1

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h476 hm _s0 v0 v1

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h477 hm _s0 v0 v1

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h478 hm _s0 v0 v1

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-103] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-104] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h492 hm _s0 v0 v1

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-105] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h493 hm _s0 v0 v1

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-41] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h496 hm v0 _s0 v1

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-35] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h505 hm v0 _s0 v1

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-108] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h508 hm _s0 v0 v1

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h509 hm _s0 v0 v1

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-110] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h510 hm _s0 v0 v1

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-107] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h523 hm _s0 v0 v1

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-108] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h524 hm _s0 v0 v1

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-109] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h525 hm _s0 v0 v1

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h596 hm arg)
  have _s1 : p 42 := Classical.byContradiction (fun arg => h599 hm arg)
  exact h528 hm v0 _s0 _s1

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-37] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h537 hm v0 _s0 v1

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h540 hm _s0 _s1 v0

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h541 hm _s0 _s1 v0

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h542 hm _s0 _s1 v0

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 113 := fun arg => h740 hm arg
  exact h737 hm _s0 v0

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h741 hm arg
  exact h21 hm v0 _s0

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h741 hm arg
  exact h431 hm v0 _s0

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h741 hm arg
  exact h466 hm v0 _s0

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h741 hm arg
  exact h501 hm v0 _s0

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42] := by
  intro v0 v1
  have _s0 : p 110 := Classical.byContradiction (fun arg => h736 hm arg)
  exact h545 hm v0 v1 _s0

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40] := by
  intro v0 v1
  have _s0 : p 110 := Classical.byContradiction (fun arg => h736 hm arg)
  exact h550 hm v0 v1 _s0

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-3] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h599 hm arg)
  exact h560 hm v0 v1 _s0

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-39] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h566 hm v0 _s0 v1

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-116] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h569 hm v0 _s0 v1

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-117] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h570 hm v0 _s0 v1

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-115] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h577 hm _s0 v0 v1

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-116] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h578 hm _s0 v0 v1

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-5] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h599 hm arg)
  exact h581 hm v0 v1 _s0

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-41] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  exact h584 hm v0 _s0 v1

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-119] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h587 hm v0 _s0 v1

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-118] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h590 hm _s0 v0 v1

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h597 hm arg)
  have _s1 : p 42 := Classical.byContradiction (fun arg => h599 hm arg)
  exact h593 hm v0 _s0 _s1

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 111 := fun arg => h738 hm arg
  have _s1 : ¬p 112 := fun arg => h739 hm arg
  have _s2 : p 40 := Classical.byContradiction (fun arg => h583 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h756 hm arg v0
  have _s4 : ¬p 2 := fun arg => h531 hm _s0 arg _s2
  have _s5 : ¬p 45 := fun arg => h30 hm arg _s4
  have _s6 : ¬p 114 := fun arg => h558 hm arg _s4
  have _s7 : p 46 := Classical.byContradiction (fun arg => h602 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h33 hm _s7 arg)
  have _s9 : ¬p 38 := fun arg => h534 hm _s1 _s8 arg
  have _s10 : p 115 := Classical.byContradiction (fun arg => h563 hm arg _s8 _s2)
  have _s11 : ¬p 116 := fun arg => h565 hm arg _s9
  exact h571 hm _s10 _s3 _s6 _s11

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 118 := fun arg => h759 hm arg
  exact h755 hm _s0 v0

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h760 hm arg
  exact h23 hm v0 _s0

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h760 hm arg
  exact h495 hm v0 _s0

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h760 hm arg
  exact h562 hm v0 _s0

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 118 := fun arg => h759 hm arg
  have _s1 : ¬p 56 := fun arg => h624 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h579 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h585 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h86 hm _s1 _s2 arg
  have _s5 : ¬p 46 := fun arg => h34 hm arg _s3
  have _s6 : ¬p 49 := fun arg => h46 hm arg _s4
  have _s7 : p 45 := Classical.byContradiction (fun arg => h602 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h30 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h31 hm _s7 arg
  have _s10 : p 50 := Classical.byContradiction (fun arg => h605 hm arg _s8)
  exact h54 hm _s10 _s9 _s6

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 117 := fun arg => h764 hm arg
  exact h754 hm _s0 v0

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h3 hm v0 _s0

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h33 hm v0 _s0

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h63 hm v0 _s0

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h116 hm v0 _s0

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h180 hm v0 _s0

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h212 hm v0 _s0

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h244 hm v0 _s0

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h276 hm v0 _s0

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h308 hm v0 _s0

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h340 hm v0 _s0

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h372 hm v0 _s0

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h404 hm v0 _s0

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h436 hm v0 _s0

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h765 hm arg
  exact h468 hm v0 _s0

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h767 hm arg
  exact h602 hm v0 _s0

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h30 hm _s0 v0

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h780 hm arg)
  exact h31 hm _s0 v0

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h605 hm v0 _s0

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h781 hm arg)
  have _s1 : ¬p 55 := fun arg => h623 hm arg
  exact h83 hm _s1 _s0 v0

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h748 hm v0 _s0

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 50 := Classical.byContradiction (fun arg => h783 hm arg)
  exact h606 hm v0 _s0

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 50 := Classical.byContradiction (fun arg => h783 hm arg)
  have _s1 : ¬p 3 := fun arg => h782 hm arg
  exact h54 hm _s0 _s1 v0

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h784 hm arg
  exact h9 hm v0 _s0

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h784 hm arg
  exact h58 hm v0 _s0

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h784 hm arg
  exact h152 hm v0 _s0

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 114 := Classical.byContradiction (fun arg => h785 hm arg)
  exact h752 hm v0 _s0

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117] := by
  intro v0
  have _s0 : p 114 := Classical.byContradiction (fun arg => h785 hm arg)
  have _s1 : ¬p 115 := fun arg => h763 hm arg
  have _s2 : ¬p 3 := fun arg => h782 hm arg
  exact h567 hm _s0 _s2 _s1 v0

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h786 hm arg
  have _s1 : ¬p 51 := fun arg => h789 hm arg
  have _s2 : ¬p 53 := fun arg => h768 hm arg
  exact h71 hm v0 _s0 _s1 _s2

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 49 := Classical.byContradiction (fun arg => h787 hm arg)
  exact h46 hm _s0 v0

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 116 := Classical.byContradiction (fun arg => h792 hm arg)
  exact h565 hm _s0 v0

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 52 := fun arg => h793 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h794 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h781 hm arg)
  exact h62 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h796 hm)

theorem decoded : (numeric data).relabel (decode 3 17) = specification 3 17 [] := by rfl

theorem covered : (specification 3 17 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 17) unsat

#print axioms covered

end Green28R06.Pair03x17

