import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x18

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
  [[-46,45],
   [10],
   [46],
   [-47,1],
   [-47,-2],
   [47,-1,2],
   [-48,3],
   [-48,-4],
   [48,-3,4],
   [-49,5],
   [-49,-6],
   [49,-5,6],
   [-50,7],
   [-50,-8],
   [50,-7,8],
   [47,48,49,50],
   [-51,1],
   [-51,9],
   [51,-1,-9],
   [-51,2],
   [-51,10],
   [-52,1],
   [-52,11],
   [52,-1,-11]]

private def chunk2 : List (List Int) :=
  [[-53,3],
   [-53,9],
   [53,-3,-9],
   [-52,2,53],
   [-52,12,53],
   [-2,-12,-53],
   [-53,4,52],
   [-53,10,52],
   [-4,-10,-52],
   [-54,1],
   [-54,13],
   [54,-1,-13],
   [-55,3],
   [-55,11],
   [55,-3,-11],
   [-56,5],
   [-56,9],
   [56,-5,-9],
   [-54,2,55,56],
   [-54,14,55,56],
   [-2,-14,-55],
   [-2,-14,-56],
   [-55,4,54,56],
   [-55,12,54,56]]

private def chunk3 : List (List Int) :=
  [[-4,-12,-54],
   [-4,-12,-56],
   [-56,6,54,55],
   [-56,10,54,55],
   [-6,-10,-54],
   [-6,-10,-55],
   [-57,1],
   [-57,15],
   [57,-1,-15],
   [-58,3],
   [-58,13],
   [58,-3,-13],
   [-59,5],
   [-59,11],
   [59,-5,-11],
   [-60,7],
   [-60,9],
   [60,-7,-9],
   [-57,2,58,59,60],
   [-57,16,58,59,60],
   [-2,-16,-58],
   [-2,-16,-59],
   [-2,-16,-60],
   [-58,4,57,59,60]]

private def chunk4 : List (List Int) :=
  [[-58,14,57,59,60],
   [-4,-14,-57],
   [-4,-14,-59],
   [-4,-14,-60],
   [-59,6,57,58,60],
   [-59,12,57,58,60],
   [-6,-12,-57],
   [-6,-12,-58],
   [-6,-12,-60],
   [-60,8,57,58,59],
   [-60,10,57,58,59],
   [-8,-10,-57],
   [-8,-10,-58],
   [-8,-10,-59],
   [-61,1],
   [-61,17],
   [61,-1,-17],
   [-62,3],
   [-62,15],
   [62,-3,-15],
   [-63,5],
   [-63,13],
   [63,-5,-13],
   [-64,7]]

private def chunk5 : List (List Int) :=
  [[-64,11],
   [64,-7,-11],
   [-61,2,62,63,64],
   [-61,18,62,63,64],
   [-2,-18,-62],
   [-2,-18,-63],
   [-2,-18,-64],
   [-62,4,61,63,64],
   [-62,16,61,63,64],
   [-4,-16,-61],
   [-4,-16,-63],
   [-4,-16,-64],
   [-63,6,61,62,64],
   [-63,14,61,62,64],
   [-6,-14,-61],
   [-6,-14,-62],
   [-6,-14,-64],
   [-64,8,61,62,63],
   [-64,12,61,62,63],
   [-8,-12,-61],
   [-8,-12,-62],
   [-8,-12,-63],
   [-65,1],
   [-65,19]]

private def chunk6 : List (List Int) :=
  [[65,-1,-19],
   [-66,3],
   [-66,17],
   [66,-3,-17],
   [-67,5],
   [-67,15],
   [67,-5,-15],
   [-68,7],
   [-68,13],
   [68,-7,-13],
   [-65,2,66,67,68],
   [-65,20,66,67,68],
   [-2,-20,-66],
   [-2,-20,-67],
   [-2,-20,-68],
   [-66,4,65,67,68],
   [-66,18,65,67,68],
   [-4,-18,-65],
   [-4,-18,-67],
   [-4,-18,-68],
   [-67,6,65,66,68],
   [-67,16,65,66,68],
   [-6,-16,-65],
   [-6,-16,-66]]

private def chunk7 : List (List Int) :=
  [[-6,-16,-68],
   [-68,8,65,66,67],
   [-68,14,65,66,67],
   [-8,-14,-65],
   [-8,-14,-66],
   [-8,-14,-67],
   [-69,1],
   [-69,21],
   [69,-1,-21],
   [-70,3],
   [-70,19],
   [70,-3,-19],
   [-71,5],
   [-71,17],
   [71,-5,-17],
   [-72,7],
   [-72,15],
   [72,-7,-15],
   [-69,2,70,71,72],
   [-69,22,70,71,72],
   [-2,-22,-70],
   [-2,-22,-71],
   [-2,-22,-72],
   [-70,4,69,71,72]]

private def chunk8 : List (List Int) :=
  [[-70,20,69,71,72],
   [-4,-20,-69],
   [-4,-20,-71],
   [-4,-20,-72],
   [-71,6,69,70,72],
   [-71,18,69,70,72],
   [-6,-18,-69],
   [-6,-18,-70],
   [-6,-18,-72],
   [-72,8,69,70,71],
   [-72,16,69,70,71],
   [-8,-16,-69],
   [-8,-16,-70],
   [-8,-16,-71],
   [-73,1],
   [-73,23],
   [73,-1,-23],
   [-74,3],
   [-74,21],
   [74,-3,-21],
   [-75,5],
   [-75,19],
   [75,-5,-19],
   [-76,7]]

private def chunk9 : List (List Int) :=
  [[-76,17],
   [76,-7,-17],
   [-73,2,74,75,76],
   [-73,24,74,75,76],
   [-2,-24,-74],
   [-2,-24,-75],
   [-2,-24,-76],
   [-74,4,73,75,76],
   [-74,22,73,75,76],
   [-4,-22,-73],
   [-4,-22,-75],
   [-4,-22,-76],
   [-75,6,73,74,76],
   [-75,20,73,74,76],
   [-6,-20,-73],
   [-6,-20,-74],
   [-6,-20,-76],
   [-76,8,73,74,75],
   [-76,18,73,74,75],
   [-8,-18,-73],
   [-8,-18,-74],
   [-8,-18,-75],
   [-77,1],
   [-77,25]]

private def chunk10 : List (List Int) :=
  [[77,-1,-25],
   [-78,3],
   [-78,23],
   [78,-3,-23],
   [-79,5],
   [-79,21],
   [79,-5,-21],
   [-80,7],
   [-80,19],
   [80,-7,-19],
   [-77,2,78,79,80],
   [-77,26,78,79,80],
   [-2,-26,-78],
   [-2,-26,-79],
   [-2,-26,-80],
   [-78,4,77,79,80],
   [-78,24,77,79,80],
   [-4,-24,-77],
   [-4,-24,-79],
   [-4,-24,-80],
   [-79,6,77,78,80],
   [-79,22,77,78,80],
   [-6,-22,-77],
   [-6,-22,-78]]

private def chunk11 : List (List Int) :=
  [[-6,-22,-80],
   [-80,8,77,78,79],
   [-80,20,77,78,79],
   [-8,-20,-77],
   [-8,-20,-78],
   [-8,-20,-79],
   [-81,1],
   [-81,27],
   [81,-1,-27],
   [-82,3],
   [-82,25],
   [82,-3,-25],
   [-83,5],
   [-83,23],
   [83,-5,-23],
   [-84,7],
   [-84,21],
   [84,-7,-21],
   [-81,2,82,83,84],
   [-81,28,82,83,84],
   [-2,-28,-82],
   [-2,-28,-83],
   [-2,-28,-84],
   [-82,4,81,83,84]]

private def chunk12 : List (List Int) :=
  [[-82,26,81,83,84],
   [-4,-26,-81],
   [-4,-26,-83],
   [-4,-26,-84],
   [-83,6,81,82,84],
   [-83,24,81,82,84],
   [-6,-24,-81],
   [-6,-24,-82],
   [-6,-24,-84],
   [-84,8,81,82,83],
   [-84,22,81,82,83],
   [-8,-22,-81],
   [-8,-22,-82],
   [-8,-22,-83],
   [-85,1],
   [-85,29],
   [85,-1,-29],
   [-86,3],
   [-86,27],
   [86,-3,-27],
   [-87,5],
   [-87,25],
   [87,-5,-25],
   [-88,7]]

private def chunk13 : List (List Int) :=
  [[-88,23],
   [88,-7,-23],
   [-85,2,86,87,88],
   [-85,30,86,87,88],
   [-2,-30,-86],
   [-2,-30,-87],
   [-2,-30,-88],
   [-86,4,85,87,88],
   [-86,28,85,87,88],
   [-4,-28,-85],
   [-4,-28,-87],
   [-4,-28,-88],
   [-87,6,85,86,88],
   [-87,26,85,86,88],
   [-6,-26,-85],
   [-6,-26,-86],
   [-6,-26,-88],
   [-88,8,85,86,87],
   [-88,24,85,86,87],
   [-8,-24,-85],
   [-8,-24,-86],
   [-8,-24,-87],
   [-89,1],
   [-89,31]]

private def chunk14 : List (List Int) :=
  [[89,-1,-31],
   [-90,3],
   [-90,29],
   [90,-3,-29],
   [-91,5],
   [-91,27],
   [91,-5,-27],
   [-92,7],
   [-92,25],
   [92,-7,-25],
   [-89,2,90,91,92],
   [-89,32,90,91,92],
   [-2,-32,-90],
   [-2,-32,-91],
   [-2,-32,-92],
   [-90,4,89,91,92],
   [-90,30,89,91,92],
   [-4,-30,-89],
   [-4,-30,-91],
   [-4,-30,-92],
   [-91,6,89,90,92],
   [-91,28,89,90,92],
   [-6,-28,-89],
   [-6,-28,-90]]

private def chunk15 : List (List Int) :=
  [[-6,-28,-92],
   [-92,8,89,90,91],
   [-92,26,89,90,91],
   [-8,-26,-89],
   [-8,-26,-90],
   [-8,-26,-91],
   [-93,1],
   [-93,33],
   [93,-1,-33],
   [-94,3],
   [-94,31],
   [94,-3,-31],
   [-95,5],
   [-95,29],
   [95,-5,-29],
   [-96,7],
   [-96,27],
   [96,-7,-27],
   [-93,2,94,95,96],
   [-93,34,94,95,96],
   [-2,-34,-94],
   [-2,-34,-95],
   [-2,-34,-96],
   [-94,4,93,95,96]]

private def chunk16 : List (List Int) :=
  [[-94,32,93,95,96],
   [-4,-32,-93],
   [-4,-32,-95],
   [-4,-32,-96],
   [-95,6,93,94,96],
   [-95,30,93,94,96],
   [-6,-30,-93],
   [-6,-30,-94],
   [-6,-30,-96],
   [-96,8,93,94,95],
   [-96,28,93,94,95],
   [-8,-28,-93],
   [-8,-28,-94],
   [-8,-28,-95],
   [-97,1],
   [-97,35],
   [97,-1,-35],
   [-98,3],
   [-98,33],
   [98,-3,-33],
   [-99,5],
   [-99,31],
   [99,-5,-31],
   [-100,7]]

private def chunk17 : List (List Int) :=
  [[-100,29],
   [100,-7,-29],
   [-97,2,98,99,100],
   [-97,36,98,99,100],
   [-2,-36,-98],
   [-2,-36,-99],
   [-2,-36,-100],
   [-98,4,97,99,100],
   [-98,34,97,99,100],
   [-4,-34,-97],
   [-4,-34,-99],
   [-4,-34,-100],
   [-99,6,97,98,100],
   [-99,32,97,98,100],
   [-6,-32,-97],
   [-6,-32,-98],
   [-6,-32,-100],
   [-100,8,97,98,99],
   [-100,30,97,98,99],
   [-8,-30,-97],
   [-8,-30,-98],
   [-8,-30,-99],
   [-101,1],
   [-101,37]]

private def chunk18 : List (List Int) :=
  [[101,-1,-37],
   [-102,3],
   [-102,35],
   [102,-3,-35],
   [-103,5],
   [-103,33],
   [103,-5,-33],
   [-104,7],
   [-104,31],
   [104,-7,-31],
   [-101,2,102,103,104],
   [-101,38,102,103,104],
   [-2,-38,-102],
   [-2,-38,-103],
   [-2,-38,-104],
   [-102,4,101,103,104],
   [-102,36,101,103,104],
   [-4,-36,-101],
   [-4,-36,-103],
   [-4,-36,-104],
   [-103,6,101,102,104],
   [-103,34,101,102,104],
   [-6,-34,-101],
   [-6,-34,-102]]

private def chunk19 : List (List Int) :=
  [[-6,-34,-104],
   [-104,8,101,102,103],
   [-104,32,101,102,103],
   [-8,-32,-101],
   [-8,-32,-102],
   [-8,-32,-103],
   [-105,1],
   [-105,39],
   [105,-1,-39],
   [-106,3],
   [-106,37],
   [106,-3,-37],
   [-107,5],
   [-107,35],
   [107,-5,-35],
   [-108,7],
   [-108,33],
   [108,-7,-33],
   [-105,2,106,107,108],
   [-105,40,106,107,108],
   [-2,-40,-106],
   [-2,-40,-107],
   [-2,-40,-108],
   [-106,4,105,107,108]]

private def chunk20 : List (List Int) :=
  [[-106,38,105,107,108],
   [-4,-38,-105],
   [-4,-38,-107],
   [-4,-38,-108],
   [-107,6,105,106,108],
   [-107,36,105,106,108],
   [-6,-36,-105],
   [-6,-36,-106],
   [-6,-36,-108],
   [-108,8,105,106,107],
   [-108,34,105,106,107],
   [-8,-34,-105],
   [-8,-34,-106],
   [-8,-34,-107],
   [-109,1],
   [-109,41],
   [109,-1,-41],
   [-110,3],
   [-110,39],
   [110,-3,-39],
   [-111,5],
   [-111,37],
   [111,-5,-37],
   [-112,7]]

private def chunk21 : List (List Int) :=
  [[-112,35],
   [112,-7,-35],
   [-109,2,110,111,112],
   [-109,42,110,111,112],
   [-2,-42,-110],
   [-2,-42,-111],
   [-2,-42,-112],
   [-110,4,109,111,112],
   [-110,40,109,111,112],
   [-4,-40,-109],
   [-4,-40,-111],
   [-4,-40,-112],
   [-111,6,109,110,112],
   [-111,38,109,110,112],
   [-6,-38,-109],
   [-6,-38,-110],
   [-6,-38,-112],
   [-112,8,109,110,111],
   [-112,36,109,110,111],
   [-8,-36,-109],
   [-8,-36,-110],
   [-8,-36,-111],
   [-113,1],
   [-113,43]]

private def chunk22 : List (List Int) :=
  [[113,-1,-43],
   [-114,3],
   [-114,41],
   [114,-3,-41],
   [-115,5],
   [-115,39],
   [115,-5,-39],
   [-116,7],
   [-116,37],
   [116,-7,-37],
   [-113,2,114,115,116],
   [-113,44,114,115,116],
   [-2,-44,-114],
   [-2,-44,-115],
   [-2,-44,-116],
   [-114,4,113,115,116],
   [-114,42,113,115,116],
   [-4,-42,-113],
   [-4,-42,-115],
   [-4,-42,-116],
   [-115,6,113,114,116],
   [-115,40,113,114,116],
   [-6,-40,-113],
   [-6,-40,-114]]

private def chunk23 : List (List Int) :=
  [[-6,-40,-116],
   [-116,8,113,114,115],
   [-116,38,113,114,115],
   [-8,-38,-113],
   [-8,-38,-114],
   [-8,-38,-115],
   [-117,1],
   [-117,45],
   [117,-1,-45],
   [-118,3],
   [-118,43],
   [118,-3,-43],
   [-119,5],
   [-119,41],
   [119,-5,-41],
   [-120,7],
   [-120,39],
   [120,-7,-39],
   [-117,2,118,119,120],
   [-117,46,118,119,120],
   [-2,-46,-118],
   [-2,-46,-119],
   [-2,-46,-120],
   [-118,4,117,119,120]]

private def chunk24 : List (List Int) :=
  [[-118,44,117,119,120],
   [-4,-44,-117],
   [-4,-44,-119],
   [-4,-44,-120],
   [-119,6,117,118,120],
   [-119,42,117,118,120],
   [-6,-42,-117],
   [-6,-42,-118],
   [-6,-42,-120],
   [-120,8,117,118,119],
   [-120,40,117,118,119],
   [-8,-40,-117],
   [-8,-40,-118],
   [-8,-40,-119],
   [-121,3],
   [-121,45],
   [121,-3,-45],
   [-122,5],
   [-122,43],
   [122,-5,-43],
   [-123,7],
   [-123,41],
   [123,-7,-41],
   [-121,4,122,123]]

private def chunk25 : List (List Int) :=
  [[-121,46,122,123],
   [-4,-46,-122],
   [-4,-46,-123],
   [-122,6,121,123],
   [-122,44,121,123],
   [-6,-44,-121],
   [-6,-44,-123],
   [-123,8,121,122],
   [-123,42,121,122],
   [-8,-42,-121],
   [-8,-42,-122],
   [-124,5],
   [-124,45],
   [124,-5,-45],
   [-125,7],
   [-125,43],
   [125,-7,-43],
   [-124,6,125],
   [-124,46,125],
   [-6,-46,-125],
   [-125,8,124],
   [-125,44,124],
   [-8,-44,-124],
   [-126,7]]

private def chunk26 : List (List Int) :=
  [[-126,45],
   [126,-7,-45],
   [-126,8],
   [-126,46]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,43] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,45] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-2] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,3] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-4] := hm 1 7 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,5] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,-6] := hm 1 10 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,-8] := hm 1 13 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,48,49,50] := hm 1 15 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-9] := hm 1 18 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,11] := hm 1 22 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-11] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3,-9] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-53] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,4,52] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-52] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,13] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-13] := hm 2 11 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3,-11] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,5] := hm 2 15 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-5,-9] := hm 2 17 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-55] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-56] := hm 2 21 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,12,54,56] := hm 2 23 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-54] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-55] := hm 3 5 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-15] := hm 3 8 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-3,-13] := hm 3 11 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-5,-11] := hm 3 14 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-7,-9] := hm 3 17 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-58] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-59] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-60] := hm 3 22 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-60] := hm 4 3 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-60] := hm 4 8 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-57] := hm 4 11 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-58] := hm 4 12 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-59] := hm 4 13 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-17] := hm 4 16 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,15] := hm 4 18 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,5] := hm 4 20 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-7,-11] := hm 5 1 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,18,62,63,64] := hm 5 3 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-63] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-64] := hm 5 6 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,61,62,64] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,14,61,62,64] := hm 5 13 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,12,61,62,63] := hm 5 18 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-61] := hm 5 19 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-63] := hm 5 21 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-1,-19] := hm 6 0 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,15] := hm 6 5 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,13] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-7,-13] := hm 6 9 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,20,66,67,68] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-66] := hm 6 12 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-68] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,4,65,67,68] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,18,65,67,68] := hm 6 16 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,14,65,66,67] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-65] := hm 7 3 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-66] := hm 7 4 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-1,-21] := hm 7 8 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,5] := hm 7 12 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,15] := hm 7 16 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,22,70,71,72] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-70] := hm 7 20 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-71] := hm 7 21 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,4,69,71,72] := hm 7 23 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,20,69,71,72] := hm 8 0 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,6,69,70,72] := hm 8 4 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,18,69,70,72] := hm 8 5 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-1,-23] := hm 8 16 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,5] := hm 8 20 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-7,-17] := hm 9 1 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-74] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-75] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-76] := hm 9 6 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-73] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-74] := hm 9 20 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-75] := hm 9 21 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-1,-25] := hm 10 0 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,5] := hm 10 4 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-7,-19] := hm 10 9 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-78] := hm 10 12 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-79] := hm 10 13 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-80] := hm 10 14 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-77] := hm 11 3 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-78] := hm 11 4 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-79] := hm 11 5 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-1,-27] := hm 11 8 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,5] := hm 11 12 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-7,-21] := hm 11 17 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-82] := hm 11 20 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-83] := hm 11 21 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-84] := hm 11 22 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-81] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-82] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-83] := hm 12 13 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-1,-29] := hm 12 16 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,5] := hm 12 20 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-7,-23] := hm 13 1 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-86] := hm 13 4 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-87] := hm 13 5 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-88] := hm 13 6 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-85] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-86] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-87] := hm 13 21 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-1,-31] := hm 14 0 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,5] := hm 14 4 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-7,-25] := hm 14 9 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-90] := hm 14 12 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-91] := hm 14 13 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-92] := hm 14 14 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-89] := hm 15 3 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-90] := hm 15 4 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-91] := hm 15 5 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-1,-33] := hm 15 8 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,5] := hm 15 12 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-7,-27] := hm 15 17 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-94] := hm 15 20 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-95] := hm 15 21 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-96] := hm 15 22 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-93] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-94] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-95] := hm 16 13 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-1,-35] := hm 16 16 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,5] := hm 16 20 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-7,-29] := hm 17 1 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 17 4 _ rfl

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-99] := hm 17 5 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-100] := hm 17 6 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-97] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-98] := hm 17 20 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-99] := hm 17 21 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-1,-37] := hm 18 0 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,5] := hm 18 4 _ rfl

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-7,-31] := hm 18 9 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-102] := hm 18 12 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-103] := hm 18 13 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-104] := hm 18 14 _ rfl

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-101] := hm 19 3 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-102] := hm 19 4 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-103] := hm 19 5 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,39] := hm 19 7 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-1,-39] := hm 19 8 _ rfl

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,5] := hm 19 12 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-7,-33] := hm 19 17 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-106] := hm 19 20 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-107] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-108] := hm 19 22 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-105] := hm 20 11 _ rfl

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-106] := hm 20 12 _ rfl

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-107] := hm 20 13 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-1,-41] := hm 20 16 _ rfl

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,39] := hm 20 18 _ rfl

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,5] := hm 20 20 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-7,-35] := hm 21 1 _ rfl

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-110] := hm 21 4 _ rfl

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-111] := hm 21 5 _ rfl

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-112] := hm 21 6 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-109] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-110] := hm 21 20 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-111] := hm 21 21 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,43] := hm 21 23 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-1,-43] := hm 22 0 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,39] := hm 22 5 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-7,-37] := hm 22 9 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-114] := hm 22 12 _ rfl

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-115] := hm 22 13 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-116] := hm 22 14 _ rfl

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-113] := hm 23 3 _ rfl

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-114] := hm 23 4 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-115] := hm 23 5 _ rfl

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-1,-45] := hm 23 8 _ rfl

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-3,-43] := hm 23 11 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-5,-41] := hm 23 14 _ rfl

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-7,-39] := hm 23 17 _ rfl

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-118] := hm 23 20 _ rfl

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-119] := hm 23 21 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-120] := hm 23 22 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-117] := hm 24 1 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-117] := hm 24 6 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,3] := hm 24 14 _ rfl

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-3,-45] := hm 24 16 _ rfl

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,43] := hm 24 18 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-5,-43] := hm 24 19 _ rfl

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,41] := hm 24 21 _ rfl

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-7,-41] := hm 24 22 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,4,122,123] := hm 24 23 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46,-122] := hm 25 1 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46,-123] := hm 25 2 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,6,121,123] := hm 25 3 _ rfl

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42,-121] := hm 25 9 _ rfl

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42,-122] := hm 25 10 _ rfl

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,5] := hm 25 11 _ rfl

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-5,-45] := hm 25 13 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,43] := hm 25 15 _ rfl

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-7,-43] := hm 25 16 _ rfl

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,6,125] := hm 25 17 _ rfl

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46,-125] := hm 25 19 _ rfl

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44,-124] := hm 25 22 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-7,-45] := hm 26 1 _ rfl

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h7 hm _s0 v0

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h25 hm _s0 v0

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h29 hm v0 _s0

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h38 hm v0 _s0

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,49] := by
  intro v0 v1
  have _s0 : ¬p 46 := fun arg => h633 hm arg
  have _s1 : ¬p 49 := fun arg => h634 hm arg
  exact h40 hm _s0 v0 v1 _s1

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h43 hm v0 _s0 _s1

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h48 hm v0 _s0 v1

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h51 hm v0 v1 _s0

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h54 hm _s0 v0 v1

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-52] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h57 hm v0 _s0 v1

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h60 hm v0 _s0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h66 hm v0 v1 _s0

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h69 hm _s0 v0 v1

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h70 hm _s0 v0 v1

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-54] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h77 hm v0 _s0 v1

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-55] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h78 hm v0 _s0 v1

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h81 hm v0 _s0 v1

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h90 hm v0 _s0 _s1

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h93 hm _s0 v0 v1

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h94 hm _s0 v0 v1

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 59 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h95 hm _s0 v0 _s1

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 59 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h100 hm v0 v1 _s0

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 59 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h105 hm v0 v1 _s0

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h108 hm _s0 _s1 v0

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 56 := fun arg => h654 hm arg
  exact h647 hm _s0 v0

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h109 hm _s0 _s1 v0

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h110 hm _s0 _s1 v0

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h655 hm arg
  exact h115 hm v0 _s0

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h122 hm v0 _s0 v1

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,18,63,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 61 := fun arg => h659 hm arg
  exact h124 hm v0 v1 _s0 v2 v3

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h126 hm _s0 v0 v1

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h127 hm _s0 v0 v1

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,61,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 61 := fun arg => h659 hm arg
  exact h133 hm v0 v1 v2 _s0 v3

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,14,61,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 61 := fun arg => h659 hm arg
  exact h134 hm v0 v1 v2 _s0 v3

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,12,61,63] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 61 := fun arg => h659 hm arg
  exact h139 hm v0 v1 v2 _s0 v3

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-61] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h140 hm _s0 v0 v1

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-63] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h142 hm _s0 v0 v1

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h145 hm v0 _s0 v1

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h655 hm arg
  exact h150 hm v0 _s0

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h154 hm v0 _s0 v1

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,20,66,68] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 66 := fun arg => h670 hm arg
  exact h156 hm v0 v1 v2 _s0 v3

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h157 hm _s0 v0 v1

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h159 hm _s0 v0 v1

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,4,65,68] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 66 := fun arg => h670 hm arg
  exact h160 hm v0 v1 v2 _s0 v3

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,18,65,68] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 66 := fun arg => h670 hm arg
  exact h161 hm v0 v1 v2 _s0 v3

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,14,65,66] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 66 := fun arg => h670 hm arg
  exact h171 hm v0 v1 v2 v3 _s0

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-65] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h172 hm _s0 v0 v1

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-66] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h173 hm _s0 v0 v1

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h177 hm v0 _s0 v1

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h655 hm arg
  exact h185 hm v0 _s0

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,22,70,71] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 71 := fun arg => h681 hm arg
  exact h188 hm v0 v1 v2 v3 _s0

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h189 hm _s0 v0 v1

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h190 hm _s0 v0 v1

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,4,69,71] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 71 := fun arg => h681 hm arg
  exact h192 hm v0 v1 v2 v3 _s0

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,20,69,71] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 71 := fun arg => h681 hm arg
  exact h193 hm v0 v1 v2 v3 _s0

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,6,69,70] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 71 := fun arg => h681 hm arg
  exact h197 hm v0 v1 v2 v3 _s0

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,18,69,70] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 71 := fun arg => h681 hm arg
  exact h198 hm v0 v1 v2 v3 _s0

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h209 hm v0 _s0 v1

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h221 hm _s0 v0 v1

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h222 hm _s0 v0 v1

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h223 hm _s0 v0 v1

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-73] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h236 hm _s0 v0 v1

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-74] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h237 hm _s0 v0 v1

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-75] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h238 hm _s0 v0 v1

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h241 hm v0 _s0 v1

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h250 hm v0 _s0 v1

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h253 hm _s0 v0 v1

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h254 hm _s0 v0 v1

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h255 hm _s0 v0 v1

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-77] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h268 hm _s0 v0 v1

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-78] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h269 hm _s0 v0 v1

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-79] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h270 hm _s0 v0 v1

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h273 hm v0 _s0 v1

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h282 hm v0 _s0 v1

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h285 hm _s0 v0 v1

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h286 hm _s0 v0 v1

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h287 hm _s0 v0 v1

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-81] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h300 hm _s0 v0 v1

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-82] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h301 hm _s0 v0 v1

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-83] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h302 hm _s0 v0 v1

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h305 hm v0 _s0 v1

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h314 hm v0 _s0 v1

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h317 hm _s0 v0 v1

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h318 hm _s0 v0 v1

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h319 hm _s0 v0 v1

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-85] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-86] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h333 hm _s0 v0 v1

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-87] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h334 hm _s0 v0 v1

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h337 hm v0 _s0 v1

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-25] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h346 hm v0 _s0 v1

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h349 hm _s0 v0 v1

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h350 hm _s0 v0 v1

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h351 hm _s0 v0 v1

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-89] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h364 hm _s0 v0 v1

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-90] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h365 hm _s0 v0 v1

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-91] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h366 hm _s0 v0 v1

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h369 hm v0 _s0 v1

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-27] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h378 hm v0 _s0 v1

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h381 hm _s0 v0 v1

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h382 hm _s0 v0 v1

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h383 hm _s0 v0 v1

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-93] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h396 hm _s0 v0 v1

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-94] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h397 hm _s0 v0 v1

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-95] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h398 hm _s0 v0 v1

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h401 hm v0 _s0 v1

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-29] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h410 hm v0 _s0 v1

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h413 hm _s0 v0 v1

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h414 hm _s0 v0 v1

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h415 hm _s0 v0 v1

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-97] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h428 hm _s0 v0 v1

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-98] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h429 hm _s0 v0 v1

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-99] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h430 hm _s0 v0 v1

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h433 hm v0 _s0 v1

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-31] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h442 hm v0 _s0 v1

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h445 hm _s0 v0 v1

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h446 hm _s0 v0 v1

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h447 hm _s0 v0 v1

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-101] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h460 hm _s0 v0 v1

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-102] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h461 hm _s0 v0 v1

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-103] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h462 hm _s0 v0 v1

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h465 hm v0 _s0 v1

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-33] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h474 hm v0 _s0 v1

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h477 hm _s0 v0 v1

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h478 hm _s0 v0 v1

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-108] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h479 hm _s0 v0 v1

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-105] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h492 hm _s0 v0 v1

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-106] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h493 hm _s0 v0 v1

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-107] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h494 hm _s0 v0 v1

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-41] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h497 hm v0 _s0 v1

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-35] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h506 hm v0 _s0 v1

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-110] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h509 hm _s0 v0 v1

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-111] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h510 hm _s0 v0 v1

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-112] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h511 hm _s0 v0 v1

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-109] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h524 hm _s0 v0 v1

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-110] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h525 hm _s0 v0 v1

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-111] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h526 hm _s0 v0 v1

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-43] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  exact h529 hm v0 _s0 v1

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-37] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h538 hm v0 _s0 v1

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-114] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h541 hm _s0 v0 v1

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-115] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h542 hm _s0 v0 v1

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-116] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h543 hm _s0 v0 v1

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-113] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h556 hm _s0 v0 v1

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-114] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h557 hm _s0 v0 v1

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-115] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h558 hm _s0 v0 v1

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h629 hm arg)
  have _s1 : p 44 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h561 hm v0 _s0 _s1

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-39] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h570 hm v0 _s0 v1

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h573 hm _s0 _s1 v0

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h574 hm _s0 _s1 v0

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h575 hm _s0 _s1 v0

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 119 := fun arg => h781 hm arg
  exact h778 hm _s0 v0

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h782 hm arg
  exact h22 hm v0 _s0

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h782 hm arg
  exact h464 hm v0 _s0

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h782 hm arg
  exact h499 hm v0 _s0

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h782 hm arg
  exact h534 hm v0 _s0

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44] := by
  intro v0 v1
  have _s0 : p 116 := Classical.byContradiction (fun arg => h777 hm arg)
  exact h578 hm v0 v1 _s0

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42] := by
  intro v0 v1
  have _s0 : p 116 := Classical.byContradiction (fun arg => h777 hm arg)
  exact h583 hm v0 v1 _s0

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-3] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h593 hm v0 v1 _s0

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-41] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h599 hm v0 _s0 v1

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-122] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h602 hm v0 _s0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-123] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h603 hm v0 _s0 v1

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-121] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h610 hm _s0 v0 v1

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-122] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h611 hm _s0 v0 v1

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-5] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h614 hm v0 v1 _s0

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-43] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h617 hm v0 _s0 v1

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-125] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h620 hm v0 _s0 v1

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-124] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h623 hm _s0 v0 v1

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h630 hm arg)
  have _s1 : p 44 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h626 hm v0 _s0 _s1

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : ¬p 117 := fun arg => h779 hm arg
  have _s1 : ¬p 118 := fun arg => h780 hm arg
  have _s2 : p 42 := Classical.byContradiction (fun arg => h616 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h797 hm arg v0
  have _s4 : ¬p 2 := fun arg => h564 hm _s0 arg _s2
  have _s5 : ¬p 47 := fun arg => h31 hm arg _s4
  have _s6 : ¬p 120 := fun arg => h591 hm arg _s4
  have _s7 : p 48 := Classical.byContradiction (fun arg => h635 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h34 hm _s7 arg)
  have _s9 : ¬p 40 := fun arg => h567 hm _s1 _s8 arg
  have _s10 : p 121 := Classical.byContradiction (fun arg => h596 hm arg _s8 _s2)
  have _s11 : ¬p 122 := fun arg => h598 hm arg _s9
  exact h604 hm _s10 _s3 _s6 _s11

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 124 := fun arg => h800 hm arg
  exact h796 hm _s0 v0

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h801 hm arg
  exact h24 hm v0 _s0

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h801 hm arg
  exact h528 hm v0 _s0

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h801 hm arg
  exact h595 hm v0 _s0

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124] := by
  intro v0
  have _s0 : ¬p 124 := fun arg => h800 hm arg
  have _s1 : ¬p 58 := fun arg => h657 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h612 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h618 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h87 hm _s1 _s2 arg
  have _s5 : ¬p 48 := fun arg => h35 hm arg _s3
  have _s6 : ¬p 51 := fun arg => h47 hm arg _s4
  have _s7 : p 47 := Classical.byContradiction (fun arg => h635 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h31 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h32 hm _s7 arg
  have _s10 : p 52 := Classical.byContradiction (fun arg => h638 hm arg _s8)
  exact h55 hm _s10 _s9 _s6

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 123 := fun arg => h805 hm arg
  exact h795 hm _s0 v0

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h3 hm v0 _s0

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h34 hm v0 _s0

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h64 hm v0 _s0

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h117 hm v0 _s0

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h181 hm v0 _s0

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h213 hm v0 _s0

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h245 hm v0 _s0

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h277 hm v0 _s0

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h309 hm v0 _s0

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h341 hm v0 _s0

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h373 hm v0 _s0

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h405 hm v0 _s0

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h437 hm v0 _s0

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h469 hm v0 _s0

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h806 hm arg
  exact h501 hm v0 _s0

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : ¬p 48 := fun arg => h808 hm arg
  exact h635 hm v0 _s0

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h822 hm arg)
  exact h31 hm _s0 v0

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h822 hm arg)
  exact h32 hm _s0 v0

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h823 hm arg)
  exact h638 hm v0 _s0

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h823 hm arg)
  have _s1 : ¬p 57 := fun arg => h656 hm arg
  exact h84 hm _s1 _s0 v0

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h823 hm arg)
  exact h789 hm v0 _s0

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 52 := Classical.byContradiction (fun arg => h825 hm arg)
  exact h639 hm v0 _s0

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 52 := Classical.byContradiction (fun arg => h825 hm arg)
  have _s1 : ¬p 3 := fun arg => h824 hm arg
  exact h55 hm _s0 _s1 v0

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h826 hm arg
  exact h9 hm v0 _s0

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h826 hm arg
  exact h59 hm v0 _s0

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h826 hm arg
  exact h153 hm v0 _s0

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 120 := Classical.byContradiction (fun arg => h827 hm arg)
  exact h793 hm v0 _s0

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123] := by
  intro v0
  have _s0 : p 120 := Classical.byContradiction (fun arg => h827 hm arg)
  have _s1 : ¬p 121 := fun arg => h804 hm arg
  have _s2 : ¬p 3 := fun arg => h824 hm arg
  exact h600 hm _s0 _s2 _s1 v0

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h828 hm arg
  have _s1 : ¬p 53 := fun arg => h831 hm arg
  have _s2 : ¬p 55 := fun arg => h809 hm arg
  exact h72 hm v0 _s0 _s1 _s2

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 51 := Classical.byContradiction (fun arg => h829 hm arg)
  exact h47 hm _s0 v0

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 122 := Classical.byContradiction (fun arg => h834 hm arg)
  exact h598 hm _s0 v0

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 54 := fun arg => h835 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h836 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h823 hm arg)
  exact h63 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h838 hm)

theorem decoded : (numeric data).relabel (decode 3 18) = specification 3 18 [] := by rfl

theorem covered : (specification 3 18 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 18) unsat

#print axioms covered

end Green28R06.Pair03x18

