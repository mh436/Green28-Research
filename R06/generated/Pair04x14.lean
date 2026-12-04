import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x14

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
   [-32,31],
   [-34,33],
   [-36,35],
   [-38,37],
   [-40,39],
   [12],
   [40]]

private def chunk1 : List (List Int) :=
  [[-41,1],
   [-41,-2],
   [41,-1,2],
   [-42,3],
   [-42,-4],
   [42,-3,4],
   [-43,5],
   [-43,-6],
   [43,-5,6],
   [-44,7],
   [-44,-8],
   [44,-7,8],
   [-45,9],
   [-45,-10],
   [45,-9,10],
   [41,42,43,44,45],
   [-46,1],
   [-46,11],
   [46,-1,-11],
   [-46,2],
   [-46,12],
   [-47,1],
   [-47,13],
   [47,-1,-13]]

private def chunk2 : List (List Int) :=
  [[-48,3],
   [-48,11],
   [48,-3,-11],
   [-47,2,48],
   [-47,14,48],
   [-2,-14,-48],
   [-48,4,47],
   [-48,12,47],
   [-4,-12,-47],
   [-49,1],
   [-49,15],
   [49,-1,-15],
   [-50,3],
   [-50,13],
   [50,-3,-13],
   [-51,5],
   [-51,11],
   [51,-5,-11],
   [-49,2,50,51],
   [-49,16,50,51],
   [-2,-16,-50],
   [-2,-16,-51],
   [-50,4,49,51],
   [-50,14,49,51]]

private def chunk3 : List (List Int) :=
  [[-4,-14,-49],
   [-4,-14,-51],
   [-51,6,49,50],
   [-51,12,49,50],
   [-6,-12,-49],
   [-6,-12,-50],
   [-52,1],
   [-52,17],
   [52,-1,-17],
   [-53,3],
   [-53,15],
   [53,-3,-15],
   [-54,5],
   [-54,13],
   [54,-5,-13],
   [-55,7],
   [-55,11],
   [55,-7,-11],
   [-52,2,53,54,55],
   [-52,18,53,54,55],
   [-2,-18,-53],
   [-2,-18,-54],
   [-2,-18,-55],
   [-53,4,52,54,55]]

private def chunk4 : List (List Int) :=
  [[-53,16,52,54,55],
   [-4,-16,-52],
   [-4,-16,-54],
   [-4,-16,-55],
   [-54,6,52,53,55],
   [-54,14,52,53,55],
   [-6,-14,-52],
   [-6,-14,-53],
   [-6,-14,-55],
   [-55,8,52,53,54],
   [-55,12,52,53,54],
   [-8,-12,-52],
   [-8,-12,-53],
   [-8,-12,-54],
   [-56,1],
   [-56,19],
   [56,-1,-19],
   [-57,3],
   [-57,17],
   [57,-3,-17],
   [-58,5],
   [-58,15],
   [58,-5,-15],
   [-59,7]]

private def chunk5 : List (List Int) :=
  [[-59,13],
   [59,-7,-13],
   [-60,9],
   [-60,11],
   [60,-9,-11],
   [-56,2,57,58,59,60],
   [-56,20,57,58,59,60],
   [-2,-20,-57],
   [-2,-20,-58],
   [-2,-20,-59],
   [-2,-20,-60],
   [-57,4,56,58,59,60],
   [-57,18,56,58,59,60],
   [-4,-18,-56],
   [-4,-18,-58],
   [-4,-18,-59],
   [-4,-18,-60],
   [-58,6,56,57,59,60],
   [-58,16,56,57,59,60],
   [-6,-16,-56],
   [-6,-16,-57],
   [-6,-16,-59],
   [-6,-16,-60],
   [-59,8,56,57,58,60]]

private def chunk6 : List (List Int) :=
  [[-59,14,56,57,58,60],
   [-8,-14,-56],
   [-8,-14,-57],
   [-8,-14,-58],
   [-8,-14,-60],
   [-60,10,56,57,58,59],
   [-60,12,56,57,58,59],
   [-10,-12,-56],
   [-10,-12,-57],
   [-10,-12,-58],
   [-10,-12,-59],
   [-61,1],
   [-61,21],
   [61,-1,-21],
   [-62,3],
   [-62,19],
   [62,-3,-19],
   [-63,5],
   [-63,17],
   [63,-5,-17],
   [-64,7],
   [-64,15],
   [64,-7,-15],
   [-65,9]]

private def chunk7 : List (List Int) :=
  [[-65,13],
   [65,-9,-13],
   [-61,2,62,63,64,65],
   [-61,22,62,63,64,65],
   [-2,-22,-62],
   [-2,-22,-63],
   [-2,-22,-64],
   [-2,-22,-65],
   [-62,4,61,63,64,65],
   [-62,20,61,63,64,65],
   [-4,-20,-61],
   [-4,-20,-63],
   [-4,-20,-64],
   [-4,-20,-65],
   [-63,6,61,62,64,65],
   [-63,18,61,62,64,65],
   [-6,-18,-61],
   [-6,-18,-62],
   [-6,-18,-64],
   [-6,-18,-65],
   [-64,8,61,62,63,65],
   [-64,16,61,62,63,65],
   [-8,-16,-61],
   [-8,-16,-62]]

private def chunk8 : List (List Int) :=
  [[-8,-16,-63],
   [-8,-16,-65],
   [-65,10,61,62,63,64],
   [-65,14,61,62,63,64],
   [-10,-14,-61],
   [-10,-14,-62],
   [-10,-14,-63],
   [-10,-14,-64],
   [-66,1],
   [-66,23],
   [66,-1,-23],
   [-67,3],
   [-67,21],
   [67,-3,-21],
   [-68,5],
   [-68,19],
   [68,-5,-19],
   [-69,7],
   [-69,17],
   [69,-7,-17],
   [-70,9],
   [-70,15],
   [70,-9,-15],
   [-66,2,67,68,69,70]]

private def chunk9 : List (List Int) :=
  [[-66,24,67,68,69,70],
   [-2,-24,-67],
   [-2,-24,-68],
   [-2,-24,-69],
   [-2,-24,-70],
   [-67,4,66,68,69,70],
   [-67,22,66,68,69,70],
   [-4,-22,-66],
   [-4,-22,-68],
   [-4,-22,-69],
   [-4,-22,-70],
   [-68,6,66,67,69,70],
   [-68,20,66,67,69,70],
   [-6,-20,-66],
   [-6,-20,-67],
   [-6,-20,-69],
   [-6,-20,-70],
   [-69,8,66,67,68,70],
   [-69,18,66,67,68,70],
   [-8,-18,-66],
   [-8,-18,-67],
   [-8,-18,-68],
   [-8,-18,-70],
   [-70,10,66,67,68,69]]

private def chunk10 : List (List Int) :=
  [[-70,16,66,67,68,69],
   [-10,-16,-66],
   [-10,-16,-67],
   [-10,-16,-68],
   [-10,-16,-69],
   [-71,1],
   [-71,25],
   [71,-1,-25],
   [-72,3],
   [-72,23],
   [72,-3,-23],
   [-73,5],
   [-73,21],
   [73,-5,-21],
   [-74,7],
   [-74,19],
   [74,-7,-19],
   [-75,9],
   [-75,17],
   [75,-9,-17],
   [-71,2,72,73,74,75],
   [-71,26,72,73,74,75],
   [-2,-26,-72],
   [-2,-26,-73]]

private def chunk11 : List (List Int) :=
  [[-2,-26,-74],
   [-2,-26,-75],
   [-72,4,71,73,74,75],
   [-72,24,71,73,74,75],
   [-4,-24,-71],
   [-4,-24,-73],
   [-4,-24,-74],
   [-4,-24,-75],
   [-73,6,71,72,74,75],
   [-73,22,71,72,74,75],
   [-6,-22,-71],
   [-6,-22,-72],
   [-6,-22,-74],
   [-6,-22,-75],
   [-74,8,71,72,73,75],
   [-74,20,71,72,73,75],
   [-8,-20,-71],
   [-8,-20,-72],
   [-8,-20,-73],
   [-8,-20,-75],
   [-75,10,71,72,73,74],
   [-75,18,71,72,73,74],
   [-10,-18,-71],
   [-10,-18,-72]]

private def chunk12 : List (List Int) :=
  [[-10,-18,-73],
   [-10,-18,-74],
   [-76,1],
   [-76,27],
   [76,-1,-27],
   [-77,3],
   [-77,25],
   [77,-3,-25],
   [-78,5],
   [-78,23],
   [78,-5,-23],
   [-79,7],
   [-79,21],
   [79,-7,-21],
   [-80,9],
   [-80,19],
   [80,-9,-19],
   [-76,2,77,78,79,80],
   [-76,28,77,78,79,80],
   [-2,-28,-77],
   [-2,-28,-78],
   [-2,-28,-79],
   [-2,-28,-80],
   [-77,4,76,78,79,80]]

private def chunk13 : List (List Int) :=
  [[-77,26,76,78,79,80],
   [-4,-26,-76],
   [-4,-26,-78],
   [-4,-26,-79],
   [-4,-26,-80],
   [-78,6,76,77,79,80],
   [-78,24,76,77,79,80],
   [-6,-24,-76],
   [-6,-24,-77],
   [-6,-24,-79],
   [-6,-24,-80],
   [-79,8,76,77,78,80],
   [-79,22,76,77,78,80],
   [-8,-22,-76],
   [-8,-22,-77],
   [-8,-22,-78],
   [-8,-22,-80],
   [-80,10,76,77,78,79],
   [-80,20,76,77,78,79],
   [-10,-20,-76],
   [-10,-20,-77],
   [-10,-20,-78],
   [-10,-20,-79],
   [-81,1]]

private def chunk14 : List (List Int) :=
  [[-81,29],
   [81,-1,-29],
   [-82,3],
   [-82,27],
   [82,-3,-27],
   [-83,5],
   [-83,25],
   [83,-5,-25],
   [-84,7],
   [-84,23],
   [84,-7,-23],
   [-85,9],
   [-85,21],
   [85,-9,-21],
   [-81,2,82,83,84,85],
   [-81,30,82,83,84,85],
   [-2,-30,-82],
   [-2,-30,-83],
   [-2,-30,-84],
   [-2,-30,-85],
   [-82,4,81,83,84,85],
   [-82,28,81,83,84,85],
   [-4,-28,-81],
   [-4,-28,-83]]

private def chunk15 : List (List Int) :=
  [[-4,-28,-84],
   [-4,-28,-85],
   [-83,6,81,82,84,85],
   [-83,26,81,82,84,85],
   [-6,-26,-81],
   [-6,-26,-82],
   [-6,-26,-84],
   [-6,-26,-85],
   [-84,8,81,82,83,85],
   [-84,24,81,82,83,85],
   [-8,-24,-81],
   [-8,-24,-82],
   [-8,-24,-83],
   [-8,-24,-85],
   [-85,10,81,82,83,84],
   [-85,22,81,82,83,84],
   [-10,-22,-81],
   [-10,-22,-82],
   [-10,-22,-83],
   [-10,-22,-84],
   [-86,1],
   [-86,31],
   [86,-1,-31],
   [-87,3]]

private def chunk16 : List (List Int) :=
  [[-87,29],
   [87,-3,-29],
   [-88,5],
   [-88,27],
   [88,-5,-27],
   [-89,7],
   [-89,25],
   [89,-7,-25],
   [-90,9],
   [-90,23],
   [90,-9,-23],
   [-86,2,87,88,89,90],
   [-86,32,87,88,89,90],
   [-2,-32,-87],
   [-2,-32,-88],
   [-2,-32,-89],
   [-2,-32,-90],
   [-87,4,86,88,89,90],
   [-87,30,86,88,89,90],
   [-4,-30,-86],
   [-4,-30,-88],
   [-4,-30,-89],
   [-4,-30,-90],
   [-88,6,86,87,89,90]]

private def chunk17 : List (List Int) :=
  [[-88,28,86,87,89,90],
   [-6,-28,-86],
   [-6,-28,-87],
   [-6,-28,-89],
   [-6,-28,-90],
   [-89,8,86,87,88,90],
   [-89,26,86,87,88,90],
   [-8,-26,-86],
   [-8,-26,-87],
   [-8,-26,-88],
   [-8,-26,-90],
   [-90,10,86,87,88,89],
   [-90,24,86,87,88,89],
   [-10,-24,-86],
   [-10,-24,-87],
   [-10,-24,-88],
   [-10,-24,-89],
   [-91,1],
   [-91,33],
   [91,-1,-33],
   [-92,3],
   [-92,31],
   [92,-3,-31],
   [-93,5]]

private def chunk18 : List (List Int) :=
  [[-93,29],
   [93,-5,-29],
   [-94,7],
   [-94,27],
   [94,-7,-27],
   [-95,9],
   [-95,25],
   [95,-9,-25],
   [-91,2,92,93,94,95],
   [-91,34,92,93,94,95],
   [-2,-34,-92],
   [-2,-34,-93],
   [-2,-34,-94],
   [-2,-34,-95],
   [-92,4,91,93,94,95],
   [-92,32,91,93,94,95],
   [-4,-32,-91],
   [-4,-32,-93],
   [-4,-32,-94],
   [-4,-32,-95],
   [-93,6,91,92,94,95],
   [-93,30,91,92,94,95],
   [-6,-30,-91],
   [-6,-30,-92]]

private def chunk19 : List (List Int) :=
  [[-6,-30,-94],
   [-6,-30,-95],
   [-94,8,91,92,93,95],
   [-94,28,91,92,93,95],
   [-8,-28,-91],
   [-8,-28,-92],
   [-8,-28,-93],
   [-8,-28,-95],
   [-95,10,91,92,93,94],
   [-95,26,91,92,93,94],
   [-10,-26,-91],
   [-10,-26,-92],
   [-10,-26,-93],
   [-10,-26,-94],
   [-96,1],
   [-96,35],
   [96,-1,-35],
   [-97,3],
   [-97,33],
   [97,-3,-33],
   [-98,5],
   [-98,31],
   [98,-5,-31],
   [-99,7]]

private def chunk20 : List (List Int) :=
  [[-99,29],
   [99,-7,-29],
   [-100,9],
   [-100,27],
   [100,-9,-27],
   [-96,2,97,98,99,100],
   [-96,36,97,98,99,100],
   [-2,-36,-97],
   [-2,-36,-98],
   [-2,-36,-99],
   [-2,-36,-100],
   [-97,4,96,98,99,100],
   [-97,34,96,98,99,100],
   [-4,-34,-96],
   [-4,-34,-98],
   [-4,-34,-99],
   [-4,-34,-100],
   [-98,6,96,97,99,100],
   [-98,32,96,97,99,100],
   [-6,-32,-96],
   [-6,-32,-97],
   [-6,-32,-99],
   [-6,-32,-100],
   [-99,8,96,97,98,100]]

private def chunk21 : List (List Int) :=
  [[-99,30,96,97,98,100],
   [-8,-30,-96],
   [-8,-30,-97],
   [-8,-30,-98],
   [-8,-30,-100],
   [-100,10,96,97,98,99],
   [-100,28,96,97,98,99],
   [-10,-28,-96],
   [-10,-28,-97],
   [-10,-28,-98],
   [-10,-28,-99],
   [-101,1],
   [-101,37],
   [101,-1,-37],
   [-102,3],
   [-102,35],
   [102,-3,-35],
   [-103,5],
   [-103,33],
   [103,-5,-33],
   [-104,7],
   [-104,31],
   [104,-7,-31],
   [-105,9]]

private def chunk22 : List (List Int) :=
  [[-105,29],
   [105,-9,-29],
   [-101,2,102,103,104,105],
   [-101,38,102,103,104,105],
   [-2,-38,-102],
   [-2,-38,-103],
   [-2,-38,-104],
   [-2,-38,-105],
   [-102,4,101,103,104,105],
   [-102,36,101,103,104,105],
   [-4,-36,-101],
   [-4,-36,-103],
   [-4,-36,-104],
   [-4,-36,-105],
   [-103,6,101,102,104,105],
   [-103,34,101,102,104,105],
   [-6,-34,-101],
   [-6,-34,-102],
   [-6,-34,-104],
   [-6,-34,-105],
   [-104,8,101,102,103,105],
   [-104,32,101,102,103,105],
   [-8,-32,-101],
   [-8,-32,-102]]

private def chunk23 : List (List Int) :=
  [[-8,-32,-103],
   [-8,-32,-105],
   [-105,10,101,102,103,104],
   [-105,30,101,102,103,104],
   [-10,-30,-101],
   [-10,-30,-102],
   [-10,-30,-103],
   [-10,-30,-104],
   [-106,1],
   [-106,39],
   [106,-1,-39],
   [-107,3],
   [-107,37],
   [107,-3,-37],
   [-108,5],
   [-108,35],
   [108,-5,-35],
   [-109,7],
   [-109,33],
   [109,-7,-33],
   [-110,9],
   [-110,31],
   [110,-9,-31],
   [-106,2,107,108,109,110]]

private def chunk24 : List (List Int) :=
  [[-106,40,107,108,109,110],
   [-2,-40,-107],
   [-2,-40,-108],
   [-2,-40,-109],
   [-2,-40,-110],
   [-107,4,106,108,109,110],
   [-107,38,106,108,109,110],
   [-4,-38,-106],
   [-4,-38,-108],
   [-4,-38,-109],
   [-4,-38,-110],
   [-108,6,106,107,109,110],
   [-108,36,106,107,109,110],
   [-6,-36,-106],
   [-6,-36,-107],
   [-6,-36,-109],
   [-6,-36,-110],
   [-109,8,106,107,108,110],
   [-109,34,106,107,108,110],
   [-8,-34,-106],
   [-8,-34,-107],
   [-8,-34,-108],
   [-8,-34,-110],
   [-110,10,106,107,108,109]]

private def chunk25 : List (List Int) :=
  [[-110,32,106,107,108,109],
   [-10,-32,-106],
   [-10,-32,-107],
   [-10,-32,-108],
   [-10,-32,-109],
   [-111,3],
   [-111,39],
   [111,-3,-39],
   [-112,5],
   [-112,37],
   [112,-5,-37],
   [-113,7],
   [-113,35],
   [113,-7,-35],
   [-114,9],
   [-114,33],
   [114,-9,-33],
   [-111,4,112,113,114],
   [-111,40,112,113,114],
   [-4,-40,-112],
   [-4,-40,-113],
   [-4,-40,-114],
   [-112,6,111,113,114],
   [-112,38,111,113,114]]

private def chunk26 : List (List Int) :=
  [[-6,-38,-111],
   [-6,-38,-113],
   [-6,-38,-114],
   [-113,8,111,112,114],
   [-113,36,111,112,114],
   [-8,-36,-111],
   [-8,-36,-112],
   [-8,-36,-114],
   [-114,10,111,112,113],
   [-114,34,111,112,113],
   [-10,-34,-111],
   [-10,-34,-112],
   [-10,-34,-113],
   [-115,5],
   [-115,39],
   [115,-5,-39],
   [-116,7],
   [-116,37],
   [116,-7,-37],
   [-117,9],
   [-117,35],
   [117,-9,-35],
   [-115,6,116,117],
   [-115,40,116,117]]

private def chunk27 : List (List Int) :=
  [[-6,-40,-116],
   [-6,-40,-117],
   [-116,8,115,117],
   [-116,38,115,117],
   [-8,-38,-115],
   [-8,-38,-117],
   [-117,10,115,116],
   [-117,36,115,116],
   [-10,-36,-115],
   [-10,-36,-116],
   [-118,7],
   [-118,39],
   [118,-7,-39],
   [-119,9],
   [-119,37],
   [119,-9,-37],
   [-118,8,119],
   [-118,40,119],
   [-8,-40,-119],
   [-119,10,118],
   [-119,38,118],
   [-10,-38,-118],
   [-120,9],
   [-120,39]]

private def chunk28 : List (List Int) :=
  [[120,-9,-39],
   [-120,10],
   [-120,40]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-2] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,3] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-4] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,5] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-6] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5,6] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,7] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-8] := hm 1 10 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-10] := hm 1 13 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,42,43,44,45] := hm 1 15 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-11] := hm 1 18 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,13] := hm 1 22 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-13] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-11] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-48] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,47] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-47] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,15] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-15] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,3] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,13] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3,-13] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,5] := hm 2 15 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-5,-11] := hm 2 17 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-50] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-51] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49,51] := hm 2 22 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,6,49,50] := hm 3 2 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-49] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-50] := hm 3 5 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,17] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-17] := hm 3 8 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3,-15] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,5] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,13] := hm 3 13 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,7] := hm 3 15 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-7,-11] := hm 3 17 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-53] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-54] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-55] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,4,52,54,55] := hm 3 23 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-52] := hm 4 11 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-53] := hm 4 12 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-54] := hm 4 13 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-19] := hm 4 16 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-3,-17] := hm 4 19 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-5,-15] := hm 4 22 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-7,-13] := hm 5 1 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-9,-11] := hm 5 4 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-57] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-58] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-59] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-60] := hm 5 10 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-60] := hm 5 16 _ rfl

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-60] := hm 5 22 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-60] := hm 6 4 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-56] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-57] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-58] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-59] := hm 6 10 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-21] := hm 6 13 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,19] := hm 6 15 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,17] := hm 6 18 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,13] := hm 7 0 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-9,-13] := hm 7 1 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,22,62,63,64,65] := hm 7 3 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-63] := hm 7 5 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-64] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-65] := hm 7 7 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,61,62,64,65] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,18,61,62,64,65] := hm 7 15 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,8,61,62,63,65] := hm 7 20 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,16,61,62,63,65] := hm 7 21 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,14,61,62,63,64] := hm 8 3 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-61] := hm 8 4 _ rfl

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-63] := hm 8 6 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-64] := hm 8 7 _ rfl

private theorem h203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-1,-23] := hm 8 10 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,19] := hm 8 15 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,17] := hm 8 18 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-9,-15] := hm 8 22 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,24,67,68,69,70] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-67] := hm 9 1 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-69] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-70] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,4,66,68,69,70] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,66,68,69,70] := hm 9 6 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,66,67,68,70] := hm 9 17 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,66,67,68,70] := hm 9 18 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,16,66,67,68,69] := hm 10 0 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-66] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-67] := hm 10 2 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-69] := hm 10 4 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-1,-25] := hm 10 7 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,19] := hm 10 15 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,17] := hm 10 18 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-9,-17] := hm 10 19 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,26,72,73,74,75] := hm 10 21 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-72] := hm 10 22 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-73] := hm 10 23 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-75] := hm 11 1 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,4,71,73,74,75] := hm 11 2 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,24,71,73,74,75] := hm 11 3 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,6,71,72,74,75] := hm 11 8 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,22,71,72,74,75] := hm 11 9 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,18,71,72,73,74] := hm 11 21 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-71] := hm 11 22 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-72] := hm 11 23 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-73] := hm 12 0 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-1,-27] := hm 12 4 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,19] := hm 12 15 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,28,77,78,79,80] := hm 12 18 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-77] := hm 12 19 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-78] := hm 12 20 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-79] := hm 12 21 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,4,76,78,79,80] := hm 12 23 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,26,76,78,79,80] := hm 13 0 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,6,76,77,79,80] := hm 13 5 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,24,76,77,79,80] := hm 13 6 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,8,76,77,78,80] := hm 13 11 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,22,76,77,78,80] := hm 13 12 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-1,-29] := hm 14 1 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-9,-21] := hm 14 13 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-82] := hm 14 16 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-83] := hm 14 17 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-84] := hm 14 18 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-85] := hm 14 19 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-81] := hm 15 16 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-82] := hm 15 17 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-83] := hm 15 18 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-84] := hm 15 19 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,31] := hm 15 21 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-1,-31] := hm 15 22 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-9,-23] := hm 16 10 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-87] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-88] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-89] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-90] := hm 16 16 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-86] := hm 17 13 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-87] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-88] := hm 17 15 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-89] := hm 17 16 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,33] := hm 17 18 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-1,-33] := hm 17 19 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,31] := hm 17 21 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-9,-25] := hm 18 7 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-92] := hm 18 10 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-93] := hm 18 11 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-94] := hm 18 12 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-95] := hm 18 13 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-91] := hm 19 10 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-92] := hm 19 11 _ rfl

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-93] := hm 19 12 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-94] := hm 19 13 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-1,-35] := hm 19 16 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,33] := hm 19 18 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,31] := hm 19 21 _ rfl

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-9,-27] := hm 20 4 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-97] := hm 20 7 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 20 8 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-99] := hm 20 9 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-100] := hm 20 10 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-96] := hm 21 7 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-97] := hm 21 8 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-98] := hm 21 9 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-99] := hm 21 10 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,37] := hm 21 12 _ rfl

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-1,-37] := hm 21 13 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,33] := hm 21 18 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,31] := hm 21 21 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-9,-29] := hm 22 1 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-102] := hm 22 4 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-103] := hm 22 5 _ rfl

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-104] := hm 22 6 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-105] := hm 22 7 _ rfl

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-101] := hm 23 4 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-102] := hm 23 5 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-103] := hm 23 6 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-104] := hm 23 7 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-1,-39] := hm 23 10 _ rfl

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-3,-37] := hm 23 13 _ rfl

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-5,-35] := hm 23 16 _ rfl

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-7,-33] := hm 23 19 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-9,-31] := hm 23 22 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-107] := hm 24 1 _ rfl

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-108] := hm 24 2 _ rfl

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-109] := hm 24 3 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-110] := hm 24 4 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-106] := hm 24 7 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-106] := hm 24 13 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-106] := hm 24 19 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,3] := hm 25 5 _ rfl

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-3,-39] := hm 25 7 _ rfl

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,5] := hm 25 8 _ rfl

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,37] := hm 25 9 _ rfl

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-5,-37] := hm 25 10 _ rfl

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,35] := hm 25 12 _ rfl

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-7,-35] := hm 25 13 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,33] := hm 25 15 _ rfl

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-9,-33] := hm 25 16 _ rfl

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-112] := hm 25 19 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-113] := hm 25 20 _ rfl

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-114] := hm 25 21 _ rfl

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,38,111,113,114] := hm 25 23 _ rfl

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,8,111,112,114] := hm 26 3 _ rfl

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-111] := hm 26 10 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-112] := hm 26 11 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-113] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,5] := hm 26 13 _ rfl

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-5,-39] := hm 26 15 _ rfl

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,37] := hm 26 17 _ rfl

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-7,-37] := hm 26 18 _ rfl

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,35] := hm 26 20 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-9,-35] := hm 26 21 _ rfl

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,6,116,117] := hm 26 22 _ rfl

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-116] := hm 27 0 _ rfl

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-117] := hm 27 1 _ rfl

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,8,115,117] := hm 27 2 _ rfl

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-115] := hm 27 8 _ rfl

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-116] := hm 27 9 _ rfl

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,7] := hm 27 10 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-7,-39] := hm 27 12 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,37] := hm 27 14 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-9,-37] := hm 27 15 _ rfl

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,8,119] := hm 27 16 _ rfl

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-119] := hm 27 18 _ rfl

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-118] := hm 27 21 _ rfl

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-9,-39] := hm 28 0 _ rfl

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h8 hm _s0 v0

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h22 hm _s0 v0

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h26 hm v0 _s0

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h38 hm v0 _s0

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,43,44] := by
  intro v0 v1 v2
  have _s0 : ¬p 40 := fun arg => h680 hm arg
  have _s1 : ¬p 44 := fun arg => h681 hm arg
  exact h40 hm _s0 v0 v1 v2 _s1

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h678 hm arg)
  exact h43 hm v0 _s0 _s1

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h48 hm v0 _s0 v1

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h678 hm arg)
  exact h51 hm v0 v1 _s0

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h54 hm _s0 v0 v1

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-47] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h57 hm v0 _s0 v1

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h60 hm v0 _s0 v1

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h678 hm arg)
  exact h66 hm v0 v1 _s0

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h69 hm _s0 v0 v1

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h70 hm _s0 v0 v1

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-49] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h77 hm v0 _s0 v1

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-50] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h78 hm v0 _s0 v1

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h81 hm v0 _s0 v1

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h678 hm arg)
  exact h90 hm v0 v1 _s0

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h93 hm _s0 v0 v1

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h94 hm _s0 v0 v1

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h95 hm _s0 v0 v1

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-52] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-53] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-54] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h678 hm arg)
  exact h125 hm v0 _s0 _s1

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h128 hm _s0 v0 v1

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 59 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h131 hm _s0 v0 _s1

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 59 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h137 hm v0 v1 _s0

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 59 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h143 hm v0 v1 _s0

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 59 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h149 hm v0 v1 _s0

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h152 hm _s0 _s1 v0

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 55 := fun arg => h711 hm arg
  exact h702 hm _s0 v0

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h153 hm _s0 _s1 v0

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h154 hm _s0 _s1 v0

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h155 hm _s0 _s1 v0

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h712 hm arg
  exact h160 hm v0 _s0

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h170 hm v0 _s0 v1

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,22,63,64,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h717 hm arg
  exact h172 hm v0 v1 _s0 v2 v3 v4

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h174 hm _s0 v0 v1

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h175 hm _s0 v0 v1

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h176 hm _s0 v0 v1

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,6,61,64,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h717 hm arg
  exact h183 hm v0 v1 v2 _s0 v3 v4

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,18,61,64,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h717 hm arg
  exact h184 hm v0 v1 v2 _s0 v3 v4

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,8,61,63,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h717 hm arg
  exact h189 hm v0 v1 v2 _s0 v3 v4

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,16,61,63,65] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h717 hm arg
  exact h190 hm v0 v1 v2 _s0 v3 v4

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,14,61,63,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h717 hm arg
  exact h196 hm v0 v1 v2 _s0 v3 v4

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-61] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h197 hm _s0 v0 v1

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-63] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h199 hm _s0 v0 v1

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-64] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h200 hm _s0 v0 v1

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h203 hm v0 _s0 v1

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h712 hm arg
  exact h208 hm v0 _s0

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h215 hm v0 _s0 v1

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,24,67,69,70] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h732 hm arg
  exact h217 hm v0 v1 v2 _s0 v3 v4

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h218 hm _s0 v0 v1

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h220 hm _s0 v0 v1

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h221 hm _s0 v0 v1

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,4,66,69,70] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h732 hm arg
  exact h222 hm v0 v1 v2 _s0 v3 v4

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,66,69,70] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h732 hm arg
  exact h223 hm v0 v1 v2 _s0 v3 v4

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,66,67,70] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h732 hm arg
  exact h234 hm v0 v1 v2 v3 _s0 v4

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,66,67,70] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h732 hm arg
  exact h235 hm v0 v1 v2 v3 _s0 v4

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,16,66,67,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h732 hm arg
  exact h241 hm v0 v1 v2 v3 _s0 v4

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-66] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h242 hm _s0 v0 v1

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-67] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-69] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h248 hm v0 _s0 v1

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h712 hm arg
  exact h256 hm v0 _s0

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h260 hm v0 _s0 v1

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,26,72,73,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h747 hm arg
  exact h262 hm v0 v1 v2 v3 _s0 v4

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h263 hm _s0 v0 v1

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h264 hm _s0 v0 v1

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h266 hm _s0 v0 v1

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,4,71,73,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h747 hm arg
  exact h267 hm v0 v1 v2 v3 _s0 v4

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,24,71,73,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h747 hm arg
  exact h268 hm v0 v1 v2 v3 _s0 v4

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,6,71,72,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h747 hm arg
  exact h273 hm v0 v1 v2 v3 _s0 v4

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,22,71,72,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h747 hm arg
  exact h274 hm v0 v1 v2 v3 _s0 v4

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,18,71,72,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h747 hm arg
  exact h286 hm v0 v1 v2 v3 v4 _s0

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-71] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h287 hm _s0 v0 v1

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-72] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h288 hm _s0 v0 v1

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-73] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h289 hm _s0 v0 v1

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h293 hm v0 _s0 v1

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h712 hm arg
  exact h304 hm v0 _s0

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,28,77,78,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h762 hm arg
  exact h307 hm v0 v1 v2 v3 v4 _s0

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h308 hm _s0 v0 v1

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h309 hm _s0 v0 v1

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h310 hm _s0 v0 v1

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,4,76,78,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h762 hm arg
  exact h312 hm v0 v1 v2 v3 v4 _s0

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,26,76,78,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h762 hm arg
  exact h313 hm v0 v1 v2 v3 v4 _s0

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,6,76,77,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h762 hm arg
  exact h318 hm v0 v1 v2 v3 v4 _s0

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,24,76,77,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h762 hm arg
  exact h319 hm v0 v1 v2 v3 v4 _s0

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,8,76,77,78] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h762 hm arg
  exact h324 hm v0 v1 v2 v3 v4 _s0

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,22,76,77,78] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 79 := fun arg => h762 hm arg
  exact h325 hm v0 v1 v2 v3 v4 _s0

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h338 hm v0 _s0 v1

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h350 hm v0 _s0 v1

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h353 hm _s0 v0 v1

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h354 hm _s0 v0 v1

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h355 hm _s0 v0 v1

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h356 hm _s0 v0 v1

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-81] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h377 hm _s0 v0 v1

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-82] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h378 hm _s0 v0 v1

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-83] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h379 hm _s0 v0 v1

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-84] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h380 hm _s0 v0 v1

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h383 hm v0 _s0 v1

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h395 hm v0 _s0 v1

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h398 hm _s0 v0 v1

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h399 hm _s0 v0 v1

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h400 hm _s0 v0 v1

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-86] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h422 hm _s0 v0 v1

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-87] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h423 hm _s0 v0 v1

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-88] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h424 hm _s0 v0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-89] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h428 hm v0 _s0 v1

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-25] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h440 hm v0 _s0 v1

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h443 hm _s0 v0 v1

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h444 hm _s0 v0 v1

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h445 hm _s0 v0 v1

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h446 hm _s0 v0 v1

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-91] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h467 hm _s0 v0 v1

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-92] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h468 hm _s0 v0 v1

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-93] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h469 hm _s0 v0 v1

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-94] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h470 hm _s0 v0 v1

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h473 hm v0 _s0 v1

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-27] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h485 hm v0 _s0 v1

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h488 hm _s0 v0 v1

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h489 hm _s0 v0 v1

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h490 hm _s0 v0 v1

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-96] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h512 hm _s0 v0 v1

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-97] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h513 hm _s0 v0 v1

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-98] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h514 hm _s0 v0 v1

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-99] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h515 hm _s0 v0 v1

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  exact h518 hm v0 _s0 v1

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-29] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h530 hm v0 _s0 v1

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h533 hm _s0 v0 v1

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h534 hm _s0 v0 v1

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h535 hm _s0 v0 v1

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h536 hm _s0 v0 v1

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-101] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h557 hm _s0 v0 v1

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-102] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h558 hm _s0 v0 v1

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-103] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h559 hm _s0 v0 v1

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-104] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h560 hm _s0 v0 v1

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h676 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h679 hm arg)
  exact h563 hm v0 _s0 _s1

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-31] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h575 hm v0 _s0 v1

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h578 hm _s0 _s1 v0

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h579 hm _s0 _s1 v0

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h580 hm _s0 _s1 v0

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h581 hm _s0 _s1 v0

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 109 := fun arg => h828 hm arg
  exact h824 hm _s0 v0

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h829 hm arg
  exact h18 hm v0 _s0

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h829 hm arg
  exact h382 hm v0 _s0

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h829 hm arg
  exact h430 hm v0 _s0

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h829 hm arg
  exact h478 hm v0 _s0

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h829 hm arg
  exact h526 hm v0 _s0

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38] := by
  intro v0 v1
  have _s0 : p 105 := Classical.byContradiction (fun arg => h823 hm arg)
  exact h584 hm v0 v1 _s0

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36] := by
  intro v0 v1
  have _s0 : p 105 := Classical.byContradiction (fun arg => h823 hm arg)
  exact h590 hm v0 v1 _s0

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34] := by
  intro v0 v1
  have _s0 : p 105 := Classical.byContradiction (fun arg => h823 hm arg)
  exact h596 hm v0 v1 _s0

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-3] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h679 hm arg)
  exact h608 hm v0 v1 _s0

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-33] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h617 hm v0 _s0 v1

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-112] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h620 hm v0 _s0 v1

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-113] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h621 hm v0 _s0 v1

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-114] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h622 hm v0 _s0 v1

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-111] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h635 hm _s0 v0 v1

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-112] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h636 hm _s0 v0 v1

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-113] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h637 hm _s0 v0 v1

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-5] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h679 hm arg)
  exact h640 hm v0 v1 _s0

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-35] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h646 hm v0 _s0 v1

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-116] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h649 hm v0 _s0 v1

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-117] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h650 hm v0 _s0 v1

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-115] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h657 hm _s0 v0 v1

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-116] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h658 hm _s0 v0 v1

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-7] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h679 hm arg)
  exact h661 hm v0 v1 _s0

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-37] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  exact h664 hm v0 _s0 v1

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-119] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h667 hm v0 _s0 v1

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-118] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h670 hm _s0 v0 v1

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h677 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h679 hm arg)
  exact h673 hm v0 _s0 _s1

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-7,-119] := by
  intro v0 v1 v2
  have _s0 : ¬p 106 := fun arg => h825 hm arg
  have _s1 : ¬p 108 := fun arg => h827 hm arg
  have _s2 : ¬p 107 := fun arg => h826 hm arg
  have _s3 : ¬p 32 := fun arg => h572 hm _s1 v1 arg
  have _s4 : ¬p 113 := fun arg => h616 hm arg _s3
  have _s5 : p 36 := Classical.byContradiction (fun arg => h663 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h566 hm _s0 arg _s5
  have _s7 : ¬p 110 := fun arg => h606 hm arg _s6
  have _s8 : ¬p 7 := fun arg => h854 hm arg v2
  have _s9 : ¬p 4 := fun arg => h569 hm _s2 arg v0
  have _s10 : p 112 := Classical.byContradiction (fun arg => h614 hm arg v1 v0)
  have _s11 : ¬p 111 := fun arg => h609 hm arg _s9
  exact h628 hm _s10 _s8 _s7 _s11 _s4

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,-119] := by
  intro v0 v1
  have _s0 : ¬p 106 := fun arg => h825 hm arg
  have _s1 : ¬p 108 := fun arg => h827 hm arg
  have _s2 : p 36 := Classical.byContradiction (fun arg => h663 hm v1 arg)
  have _s3 : ¬p 2 := fun arg => h566 hm _s0 arg _s2
  have _s4 : ¬p 110 := fun arg => h606 hm arg _s3
  have _s5 : ¬p 7 := fun arg => h854 hm arg v1
  have _s6 : p 6 := Classical.byContradiction (fun arg => h659 hm v0 arg)
  have _s7 : ¬p 37 := fun arg => h855 hm arg v0
  have _s8 : ¬p 32 := fun arg => h572 hm _s1 _s6 arg
  have _s9 : p 115 := Classical.byContradiction (fun arg => h643 hm arg _s6 _s2)
  have _s10 : ¬p 113 := fun arg => h616 hm arg _s8
  have _s11 : ¬p 34 := fun arg => h857 hm arg _s6 v1
  have _s12 : ¬p 112 := fun arg => h613 hm arg _s11
  have _s13 : ¬p 116 := fun arg => h645 hm arg _s11
  have _s14 : ¬p 111 := fun arg => h624 hm arg _s7 _s4 _s12 _s10
  have _s15 : p 114 := Classical.byContradiction (fun arg => h651 hm _s9 _s5 arg _s13)
  have _s16 : ¬p 4 := fun arg => h611 hm _s14 arg _s2
  exact h638 hm _s15 _s16

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 106 := fun arg => h825 hm arg
  have _s1 : ¬p 57 := fun arg => h714 hm arg
  have _s2 : p 36 := Classical.byContradiction (fun arg => h663 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h566 hm _s0 arg _s2
  have _s4 : ¬p 41 := fun arg => h28 hm arg _s3
  have _s5 : ¬p 49 := fun arg => h61 hm arg _s3
  have _s6 : ¬p 117 := fun arg => h858 hm arg v0
  have _s7 : ¬p 6 := fun arg => h852 hm _s6 arg
  have _s8 : ¬p 43 := fun arg => h34 hm arg _s7
  have _s9 : p 42 := Classical.byContradiction (fun arg => h682 hm _s4 arg _s8)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h31 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h32 hm _s9 arg
  have _s12 : p 50 := Classical.byContradiction (fun arg => h689 hm arg _s10)
  have _s13 : ¬p 14 := fun arg => h119 hm _s1 _s10 arg
  have _s14 : p 48 := Classical.byContradiction (fun arg => h75 hm _s12 _s11 arg _s5)
  exact h59 hm _s14 _s13

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 118 := fun arg => h859 hm arg
  exact h853 hm _s0 v0

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h860 hm arg
  exact h21 hm v0 _s0

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h860 hm arg
  exact h517 hm v0 _s0

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h860 hm arg
  exact h610 hm v0 _s0

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h860 hm arg
  exact h642 hm v0 _s0

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,117] := by
  intro v0 v1
  have _s0 : ¬p 115 := fun arg => h864 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h31 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h32 hm v0 arg
  have _s3 : p 114 := Classical.byContradiction (fun arg => h846 hm arg _s1)
  exact h647 hm _s3 _s2 _s0 v1

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,7] := by
  intro v0 v1
  have _s0 : ¬p 56 := fun arg => h713 hm arg
  have _s1 : ¬p 54 := fun arg => h88 hm arg v1
  have _s2 : ¬p 43 := fun arg => h34 hm arg v1
  have _s3 : p 41 := Classical.byContradiction (fun arg => h682 hm arg v0 _s2)
  have _s4 : p 2 := Classical.byContradiction (fun arg => h28 hm _s3 arg)
  have _s5 : ¬p 3 := fun arg => h29 hm _s3 arg
  have _s6 : p 47 := Classical.byContradiction (fun arg => h685 hm arg _s4)
  have _s7 : ¬p 16 := fun arg => h116 hm _s0 _s4 arg
  have _s8 : p 46 := Classical.byContradiction (fun arg => h55 hm _s6 _s5 arg)
  have _s9 : ¬p 51 := fun arg => h80 hm arg _s7
  have _s10 : p 12 := Classical.byContradiction (fun arg => h47 hm _s8 arg)
  have _s11 : p 49 := Classical.byContradiction (fun arg => h63 hm arg _s4 _s10)
  have _s12 : ¬p 5 := fun arg => h693 hm arg _s11
  have _s13 : ¬p 4 := fun arg => h33 hm v0 arg _s12
  have _s14 : ¬p 50 := fun arg => h64 hm arg _s13
  have _s15 : ¬p 53 := fun arg => h85 hm arg _s13
  have _s16 : p 48 := Classical.byContradiction (fun arg => h71 hm _s11 _s5 arg _s14)
  have _s17 : ¬p 52 := fun arg => h96 hm arg _s5 _s9 _s15 _s1
  have _s18 : p 14 := Classical.byContradiction (fun arg => h59 hm _s16 arg)
  exact h84 hm _s17 _s4 _s18

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 107 := fun arg => h826 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h31 hm v0 arg)
  have _s2 : p 116 := Classical.byContradiction (fun arg => h865 hm v0 arg)
  have _s3 : ¬p 34 := fun arg => h569 hm _s0 _s1 arg
  exact h645 hm _s2 _s3

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h867 hm arg
  exact h866 hm _s0 v0

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h868 hm arg)
  exact h695 hm v0 _s0

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h868 hm arg)
  have _s1 : ¬p 58 := fun arg => h715 hm arg
  exact h122 hm _s1 _s0 v0

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h868 hm arg)
  have _s1 : ¬p 108 := fun arg => h827 hm arg
  exact h572 hm _s1 _s0 v0

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h868 hm arg)
  exact h852 hm v0 _s0

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 54 := Classical.byContradiction (fun arg => h869 hm arg)
  exact h698 hm v0 _s0

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h870 hm arg
  exact h9 hm v0 _s0

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h870 hm arg
  exact h47 hm v0 _s0

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h870 hm arg
  exact h62 hm v0 _s0

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h870 hm arg
  exact h86 hm v0 _s0

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h870 hm arg
  exact h169 hm v0 _s0

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h871 hm arg
  exact h19 hm v0 _s0

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h871 hm arg
  exact h427 hm v0 _s0

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h871 hm arg
  exact h475 hm v0 _s0

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h871 hm arg
  exact h523 hm v0 _s0

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h871 hm arg
  exact h616 hm v0 _s0

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 117 := Classical.byContradiction (fun arg => h872 hm arg)
  have _s1 : ¬p 118 := fun arg => h859 hm arg
  exact h665 hm _s0 v0 _s1

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h884 hm arg)
  exact h35 hm v0 _s0

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h884 hm arg)
  exact h699 hm _s0 v0

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h884 hm arg)
  exact h700 hm _s0 v0

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : ¬p 43 := fun arg => h885 hm arg
  have _s1 : ¬p 42 := fun arg => h867 hm arg
  exact h682 hm v0 _s1 _s0

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 51 := fun arg => h886 hm arg
  exact h694 hm _s0 v0

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h888 hm arg)
  exact h28 hm _s0 v0

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h888 hm arg)
  exact h29 hm _s0 v0

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h889 hm arg
  exact h163 hm v0 _s0

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h889 hm arg
  exact h211 hm v0 _s0

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h889 hm arg
  exact h259 hm v0 _s0

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h890 hm arg)
  exact h685 hm v0 _s0

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h890 hm arg)
  exact h838 hm v0 _s0

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h890 hm arg)
  have _s1 : ¬p 52 := fun arg => h887 hm arg
  exact h84 hm _s1 _s0 v0

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 47 := Classical.byContradiction (fun arg => h895 hm arg)
  have _s1 : ¬p 3 := fun arg => h891 hm arg
  have _s2 : ¬p 46 := fun arg => h875 hm arg
  exact h55 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h898 hm)

theorem decoded : (numeric data).relabel (decode 4 14) = specification 4 14 [] := by rfl

theorem covered : (specification 4 14 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 14) unsat

#print axioms covered

end Green28R06.Pair04x14

