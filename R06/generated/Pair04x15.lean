import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x15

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
   [-42,41],
   [12]]

private def chunk1 : List (List Int) :=
  [[42],
   [-43,1],
   [-43,-2],
   [43,-1,2],
   [-44,3],
   [-44,-4],
   [44,-3,4],
   [-45,5],
   [-45,-6],
   [45,-5,6],
   [-46,7],
   [-46,-8],
   [46,-7,8],
   [-47,9],
   [-47,-10],
   [47,-9,10],
   [43,44,45,46,47],
   [-48,1],
   [-48,11],
   [48,-1,-11],
   [-48,2],
   [-48,12],
   [-49,1],
   [-49,13]]

private def chunk2 : List (List Int) :=
  [[49,-1,-13],
   [-50,3],
   [-50,11],
   [50,-3,-11],
   [-49,2,50],
   [-49,14,50],
   [-2,-14,-50],
   [-50,4,49],
   [-50,12,49],
   [-4,-12,-49],
   [-51,1],
   [-51,15],
   [51,-1,-15],
   [-52,3],
   [-52,13],
   [52,-3,-13],
   [-53,5],
   [-53,11],
   [53,-5,-11],
   [-51,2,52,53],
   [-51,16,52,53],
   [-2,-16,-52],
   [-2,-16,-53],
   [-52,4,51,53]]

private def chunk3 : List (List Int) :=
  [[-52,14,51,53],
   [-4,-14,-51],
   [-4,-14,-53],
   [-53,6,51,52],
   [-53,12,51,52],
   [-6,-12,-51],
   [-6,-12,-52],
   [-54,1],
   [-54,17],
   [54,-1,-17],
   [-55,3],
   [-55,15],
   [55,-3,-15],
   [-56,5],
   [-56,13],
   [56,-5,-13],
   [-57,7],
   [-57,11],
   [57,-7,-11],
   [-54,2,55,56,57],
   [-54,18,55,56,57],
   [-2,-18,-55],
   [-2,-18,-56],
   [-2,-18,-57]]

private def chunk4 : List (List Int) :=
  [[-55,4,54,56,57],
   [-55,16,54,56,57],
   [-4,-16,-54],
   [-4,-16,-56],
   [-4,-16,-57],
   [-56,6,54,55,57],
   [-56,14,54,55,57],
   [-6,-14,-54],
   [-6,-14,-55],
   [-6,-14,-57],
   [-57,8,54,55,56],
   [-57,12,54,55,56],
   [-8,-12,-54],
   [-8,-12,-55],
   [-8,-12,-56],
   [-58,1],
   [-58,19],
   [58,-1,-19],
   [-59,3],
   [-59,17],
   [59,-3,-17],
   [-60,5],
   [-60,15],
   [60,-5,-15]]

private def chunk5 : List (List Int) :=
  [[-61,7],
   [-61,13],
   [61,-7,-13],
   [-62,9],
   [-62,11],
   [62,-9,-11],
   [-58,2,59,60,61,62],
   [-58,20,59,60,61,62],
   [-2,-20,-59],
   [-2,-20,-60],
   [-2,-20,-61],
   [-2,-20,-62],
   [-59,4,58,60,61,62],
   [-59,18,58,60,61,62],
   [-4,-18,-58],
   [-4,-18,-60],
   [-4,-18,-61],
   [-4,-18,-62],
   [-60,6,58,59,61,62],
   [-60,16,58,59,61,62],
   [-6,-16,-58],
   [-6,-16,-59],
   [-6,-16,-61],
   [-6,-16,-62]]

private def chunk6 : List (List Int) :=
  [[-61,8,58,59,60,62],
   [-61,14,58,59,60,62],
   [-8,-14,-58],
   [-8,-14,-59],
   [-8,-14,-60],
   [-8,-14,-62],
   [-62,10,58,59,60,61],
   [-62,12,58,59,60,61],
   [-10,-12,-58],
   [-10,-12,-59],
   [-10,-12,-60],
   [-10,-12,-61],
   [-63,1],
   [-63,21],
   [63,-1,-21],
   [-64,3],
   [-64,19],
   [64,-3,-19],
   [-65,5],
   [-65,17],
   [65,-5,-17],
   [-66,7],
   [-66,15],
   [66,-7,-15]]

private def chunk7 : List (List Int) :=
  [[-67,9],
   [-67,13],
   [67,-9,-13],
   [-63,2,64,65,66,67],
   [-63,22,64,65,66,67],
   [-2,-22,-64],
   [-2,-22,-65],
   [-2,-22,-66],
   [-2,-22,-67],
   [-64,4,63,65,66,67],
   [-64,20,63,65,66,67],
   [-4,-20,-63],
   [-4,-20,-65],
   [-4,-20,-66],
   [-4,-20,-67],
   [-65,6,63,64,66,67],
   [-65,18,63,64,66,67],
   [-6,-18,-63],
   [-6,-18,-64],
   [-6,-18,-66],
   [-6,-18,-67],
   [-66,8,63,64,65,67],
   [-66,16,63,64,65,67],
   [-8,-16,-63]]

private def chunk8 : List (List Int) :=
  [[-8,-16,-64],
   [-8,-16,-65],
   [-8,-16,-67],
   [-67,10,63,64,65,66],
   [-67,14,63,64,65,66],
   [-10,-14,-63],
   [-10,-14,-64],
   [-10,-14,-65],
   [-10,-14,-66],
   [-68,1],
   [-68,23],
   [68,-1,-23],
   [-69,3],
   [-69,21],
   [69,-3,-21],
   [-70,5],
   [-70,19],
   [70,-5,-19],
   [-71,7],
   [-71,17],
   [71,-7,-17],
   [-72,9],
   [-72,15],
   [72,-9,-15]]

private def chunk9 : List (List Int) :=
  [[-68,2,69,70,71,72],
   [-68,24,69,70,71,72],
   [-2,-24,-69],
   [-2,-24,-70],
   [-2,-24,-71],
   [-2,-24,-72],
   [-69,4,68,70,71,72],
   [-69,22,68,70,71,72],
   [-4,-22,-68],
   [-4,-22,-70],
   [-4,-22,-71],
   [-4,-22,-72],
   [-70,6,68,69,71,72],
   [-70,20,68,69,71,72],
   [-6,-20,-68],
   [-6,-20,-69],
   [-6,-20,-71],
   [-6,-20,-72],
   [-71,8,68,69,70,72],
   [-71,18,68,69,70,72],
   [-8,-18,-68],
   [-8,-18,-69],
   [-8,-18,-70],
   [-8,-18,-72]]

private def chunk10 : List (List Int) :=
  [[-72,10,68,69,70,71],
   [-72,16,68,69,70,71],
   [-10,-16,-68],
   [-10,-16,-69],
   [-10,-16,-70],
   [-10,-16,-71],
   [-73,1],
   [-73,25],
   [73,-1,-25],
   [-74,3],
   [-74,23],
   [74,-3,-23],
   [-75,5],
   [-75,21],
   [75,-5,-21],
   [-76,7],
   [-76,19],
   [76,-7,-19],
   [-77,9],
   [-77,17],
   [77,-9,-17],
   [-73,2,74,75,76,77],
   [-73,26,74,75,76,77],
   [-2,-26,-74]]

private def chunk11 : List (List Int) :=
  [[-2,-26,-75],
   [-2,-26,-76],
   [-2,-26,-77],
   [-74,4,73,75,76,77],
   [-74,24,73,75,76,77],
   [-4,-24,-73],
   [-4,-24,-75],
   [-4,-24,-76],
   [-4,-24,-77],
   [-75,6,73,74,76,77],
   [-75,22,73,74,76,77],
   [-6,-22,-73],
   [-6,-22,-74],
   [-6,-22,-76],
   [-6,-22,-77],
   [-76,8,73,74,75,77],
   [-76,20,73,74,75,77],
   [-8,-20,-73],
   [-8,-20,-74],
   [-8,-20,-75],
   [-8,-20,-77],
   [-77,10,73,74,75,76],
   [-77,18,73,74,75,76],
   [-10,-18,-73]]

private def chunk12 : List (List Int) :=
  [[-10,-18,-74],
   [-10,-18,-75],
   [-10,-18,-76],
   [-78,1],
   [-78,27],
   [78,-1,-27],
   [-79,3],
   [-79,25],
   [79,-3,-25],
   [-80,5],
   [-80,23],
   [80,-5,-23],
   [-81,7],
   [-81,21],
   [81,-7,-21],
   [-82,9],
   [-82,19],
   [82,-9,-19],
   [-78,2,79,80,81,82],
   [-78,28,79,80,81,82],
   [-2,-28,-79],
   [-2,-28,-80],
   [-2,-28,-81],
   [-2,-28,-82]]

private def chunk13 : List (List Int) :=
  [[-79,4,78,80,81,82],
   [-79,26,78,80,81,82],
   [-4,-26,-78],
   [-4,-26,-80],
   [-4,-26,-81],
   [-4,-26,-82],
   [-80,6,78,79,81,82],
   [-80,24,78,79,81,82],
   [-6,-24,-78],
   [-6,-24,-79],
   [-6,-24,-81],
   [-6,-24,-82],
   [-81,8,78,79,80,82],
   [-81,22,78,79,80,82],
   [-8,-22,-78],
   [-8,-22,-79],
   [-8,-22,-80],
   [-8,-22,-82],
   [-82,10,78,79,80,81],
   [-82,20,78,79,80,81],
   [-10,-20,-78],
   [-10,-20,-79],
   [-10,-20,-80],
   [-10,-20,-81]]

private def chunk14 : List (List Int) :=
  [[-83,1],
   [-83,29],
   [83,-1,-29],
   [-84,3],
   [-84,27],
   [84,-3,-27],
   [-85,5],
   [-85,25],
   [85,-5,-25],
   [-86,7],
   [-86,23],
   [86,-7,-23],
   [-87,9],
   [-87,21],
   [87,-9,-21],
   [-83,2,84,85,86,87],
   [-83,30,84,85,86,87],
   [-2,-30,-84],
   [-2,-30,-85],
   [-2,-30,-86],
   [-2,-30,-87],
   [-84,4,83,85,86,87],
   [-84,28,83,85,86,87],
   [-4,-28,-83]]

private def chunk15 : List (List Int) :=
  [[-4,-28,-85],
   [-4,-28,-86],
   [-4,-28,-87],
   [-85,6,83,84,86,87],
   [-85,26,83,84,86,87],
   [-6,-26,-83],
   [-6,-26,-84],
   [-6,-26,-86],
   [-6,-26,-87],
   [-86,8,83,84,85,87],
   [-86,24,83,84,85,87],
   [-8,-24,-83],
   [-8,-24,-84],
   [-8,-24,-85],
   [-8,-24,-87],
   [-87,10,83,84,85,86],
   [-87,22,83,84,85,86],
   [-10,-22,-83],
   [-10,-22,-84],
   [-10,-22,-85],
   [-10,-22,-86],
   [-88,1],
   [-88,31],
   [88,-1,-31]]

private def chunk16 : List (List Int) :=
  [[-89,3],
   [-89,29],
   [89,-3,-29],
   [-90,5],
   [-90,27],
   [90,-5,-27],
   [-91,7],
   [-91,25],
   [91,-7,-25],
   [-92,9],
   [-92,23],
   [92,-9,-23],
   [-88,2,89,90,91,92],
   [-88,32,89,90,91,92],
   [-2,-32,-89],
   [-2,-32,-90],
   [-2,-32,-91],
   [-2,-32,-92],
   [-89,4,88,90,91,92],
   [-89,30,88,90,91,92],
   [-4,-30,-88],
   [-4,-30,-90],
   [-4,-30,-91],
   [-4,-30,-92]]

private def chunk17 : List (List Int) :=
  [[-90,6,88,89,91,92],
   [-90,28,88,89,91,92],
   [-6,-28,-88],
   [-6,-28,-89],
   [-6,-28,-91],
   [-6,-28,-92],
   [-91,8,88,89,90,92],
   [-91,26,88,89,90,92],
   [-8,-26,-88],
   [-8,-26,-89],
   [-8,-26,-90],
   [-8,-26,-92],
   [-92,10,88,89,90,91],
   [-92,24,88,89,90,91],
   [-10,-24,-88],
   [-10,-24,-89],
   [-10,-24,-90],
   [-10,-24,-91],
   [-93,1],
   [-93,33],
   [93,-1,-33],
   [-94,3],
   [-94,31],
   [94,-3,-31]]

private def chunk18 : List (List Int) :=
  [[-95,5],
   [-95,29],
   [95,-5,-29],
   [-96,7],
   [-96,27],
   [96,-7,-27],
   [-97,9],
   [-97,25],
   [97,-9,-25],
   [-93,2,94,95,96,97],
   [-93,34,94,95,96,97],
   [-2,-34,-94],
   [-2,-34,-95],
   [-2,-34,-96],
   [-2,-34,-97],
   [-94,4,93,95,96,97],
   [-94,32,93,95,96,97],
   [-4,-32,-93],
   [-4,-32,-95],
   [-4,-32,-96],
   [-4,-32,-97],
   [-95,6,93,94,96,97],
   [-95,30,93,94,96,97],
   [-6,-30,-93]]

private def chunk19 : List (List Int) :=
  [[-6,-30,-94],
   [-6,-30,-96],
   [-6,-30,-97],
   [-96,8,93,94,95,97],
   [-96,28,93,94,95,97],
   [-8,-28,-93],
   [-8,-28,-94],
   [-8,-28,-95],
   [-8,-28,-97],
   [-97,10,93,94,95,96],
   [-97,26,93,94,95,96],
   [-10,-26,-93],
   [-10,-26,-94],
   [-10,-26,-95],
   [-10,-26,-96],
   [-98,1],
   [-98,35],
   [98,-1,-35],
   [-99,3],
   [-99,33],
   [99,-3,-33],
   [-100,5],
   [-100,31],
   [100,-5,-31]]

private def chunk20 : List (List Int) :=
  [[-101,7],
   [-101,29],
   [101,-7,-29],
   [-102,9],
   [-102,27],
   [102,-9,-27],
   [-98,2,99,100,101,102],
   [-98,36,99,100,101,102],
   [-2,-36,-99],
   [-2,-36,-100],
   [-2,-36,-101],
   [-2,-36,-102],
   [-99,4,98,100,101,102],
   [-99,34,98,100,101,102],
   [-4,-34,-98],
   [-4,-34,-100],
   [-4,-34,-101],
   [-4,-34,-102],
   [-100,6,98,99,101,102],
   [-100,32,98,99,101,102],
   [-6,-32,-98],
   [-6,-32,-99],
   [-6,-32,-101],
   [-6,-32,-102]]

private def chunk21 : List (List Int) :=
  [[-101,8,98,99,100,102],
   [-101,30,98,99,100,102],
   [-8,-30,-98],
   [-8,-30,-99],
   [-8,-30,-100],
   [-8,-30,-102],
   [-102,10,98,99,100,101],
   [-102,28,98,99,100,101],
   [-10,-28,-98],
   [-10,-28,-99],
   [-10,-28,-100],
   [-10,-28,-101],
   [-103,1],
   [-103,37],
   [103,-1,-37],
   [-104,3],
   [-104,35],
   [104,-3,-35],
   [-105,5],
   [-105,33],
   [105,-5,-33],
   [-106,7],
   [-106,31],
   [106,-7,-31]]

private def chunk22 : List (List Int) :=
  [[-107,9],
   [-107,29],
   [107,-9,-29],
   [-103,2,104,105,106,107],
   [-103,38,104,105,106,107],
   [-2,-38,-104],
   [-2,-38,-105],
   [-2,-38,-106],
   [-2,-38,-107],
   [-104,4,103,105,106,107],
   [-104,36,103,105,106,107],
   [-4,-36,-103],
   [-4,-36,-105],
   [-4,-36,-106],
   [-4,-36,-107],
   [-105,6,103,104,106,107],
   [-105,34,103,104,106,107],
   [-6,-34,-103],
   [-6,-34,-104],
   [-6,-34,-106],
   [-6,-34,-107],
   [-106,8,103,104,105,107],
   [-106,32,103,104,105,107],
   [-8,-32,-103]]

private def chunk23 : List (List Int) :=
  [[-8,-32,-104],
   [-8,-32,-105],
   [-8,-32,-107],
   [-107,10,103,104,105,106],
   [-107,30,103,104,105,106],
   [-10,-30,-103],
   [-10,-30,-104],
   [-10,-30,-105],
   [-10,-30,-106],
   [-108,1],
   [-108,39],
   [108,-1,-39],
   [-109,3],
   [-109,37],
   [109,-3,-37],
   [-110,5],
   [-110,35],
   [110,-5,-35],
   [-111,7],
   [-111,33],
   [111,-7,-33],
   [-112,9],
   [-112,31],
   [112,-9,-31]]

private def chunk24 : List (List Int) :=
  [[-108,2,109,110,111,112],
   [-108,40,109,110,111,112],
   [-2,-40,-109],
   [-2,-40,-110],
   [-2,-40,-111],
   [-2,-40,-112],
   [-109,4,108,110,111,112],
   [-109,38,108,110,111,112],
   [-4,-38,-108],
   [-4,-38,-110],
   [-4,-38,-111],
   [-4,-38,-112],
   [-110,6,108,109,111,112],
   [-110,36,108,109,111,112],
   [-6,-36,-108],
   [-6,-36,-109],
   [-6,-36,-111],
   [-6,-36,-112],
   [-111,8,108,109,110,112],
   [-111,34,108,109,110,112],
   [-8,-34,-108],
   [-8,-34,-109],
   [-8,-34,-110],
   [-8,-34,-112]]

private def chunk25 : List (List Int) :=
  [[-112,10,108,109,110,111],
   [-112,32,108,109,110,111],
   [-10,-32,-108],
   [-10,-32,-109],
   [-10,-32,-110],
   [-10,-32,-111],
   [-113,1],
   [-113,41],
   [113,-1,-41],
   [-114,3],
   [-114,39],
   [114,-3,-39],
   [-115,5],
   [-115,37],
   [115,-5,-37],
   [-116,7],
   [-116,35],
   [116,-7,-35],
   [-117,9],
   [-117,33],
   [117,-9,-33],
   [-113,2,114,115,116,117],
   [-113,42,114,115,116,117],
   [-2,-42,-114]]

private def chunk26 : List (List Int) :=
  [[-2,-42,-115],
   [-2,-42,-116],
   [-2,-42,-117],
   [-114,4,113,115,116,117],
   [-114,40,113,115,116,117],
   [-4,-40,-113],
   [-4,-40,-115],
   [-4,-40,-116],
   [-4,-40,-117],
   [-115,6,113,114,116,117],
   [-115,38,113,114,116,117],
   [-6,-38,-113],
   [-6,-38,-114],
   [-6,-38,-116],
   [-6,-38,-117],
   [-116,8,113,114,115,117],
   [-116,36,113,114,115,117],
   [-8,-36,-113],
   [-8,-36,-114],
   [-8,-36,-115],
   [-8,-36,-117],
   [-117,10,113,114,115,116],
   [-117,34,113,114,115,116],
   [-10,-34,-113]]

private def chunk27 : List (List Int) :=
  [[-10,-34,-114],
   [-10,-34,-115],
   [-10,-34,-116],
   [-118,3],
   [-118,41],
   [118,-3,-41],
   [-119,5],
   [-119,39],
   [119,-5,-39],
   [-120,7],
   [-120,37],
   [120,-7,-37],
   [-121,9],
   [-121,35],
   [121,-9,-35],
   [-118,4,119,120,121],
   [-118,42,119,120,121],
   [-4,-42,-119],
   [-4,-42,-120],
   [-4,-42,-121],
   [-119,6,118,120,121],
   [-119,40,118,120,121],
   [-6,-40,-118],
   [-6,-40,-120]]

private def chunk28 : List (List Int) :=
  [[-6,-40,-121],
   [-120,8,118,119,121],
   [-120,38,118,119,121],
   [-8,-38,-118],
   [-8,-38,-119],
   [-8,-38,-121],
   [-121,10,118,119,120],
   [-121,36,118,119,120],
   [-10,-36,-118],
   [-10,-36,-119],
   [-10,-36,-120],
   [-122,5],
   [-122,41],
   [122,-5,-41],
   [-123,7],
   [-123,39],
   [123,-7,-39],
   [-124,9],
   [-124,37],
   [124,-9,-37],
   [-122,6,123,124],
   [-122,42,123,124],
   [-6,-42,-123],
   [-6,-42,-124]]

private def chunk29 : List (List Int) :=
  [[-123,8,122,124],
   [-123,40,122,124],
   [-8,-40,-122],
   [-8,-40,-124],
   [-124,10,122,123],
   [-124,38,122,123],
   [-10,-38,-122],
   [-10,-38,-123],
   [-125,7],
   [-125,41],
   [125,-7,-41],
   [-126,9],
   [-126,39],
   [126,-9,-39],
   [-125,8,126],
   [-125,42,126],
   [-8,-42,-126],
   [-126,10,125],
   [-126,40,125],
   [-10,-40,-125],
   [-127,9],
   [-127,41],
   [127,-9,-41],
   [-127,10]]

private def chunk30 : List (List Int) :=
  [[-127,42]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,41] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-2] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,3] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-4] := hm 1 5 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,5] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-6] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-5,6] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,7] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-8] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-10] := hm 1 14 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,44,45,46,47] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-11] := hm 1 19 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,13] := hm 1 23 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-13] := hm 2 0 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3,-11] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-50] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49] := hm 2 7 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-49] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,15] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-15] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,3] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,13] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-13] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,5] := hm 2 16 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5,-11] := hm 2 18 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-52] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-53] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51,53] := hm 2 23 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,6,51,52] := hm 3 3 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-51] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-52] := hm 3 6 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,17] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-17] := hm 3 9 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3,-15] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,5] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,13] := hm 3 14 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,7] := hm 3 16 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-7,-11] := hm 3 18 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-55] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-56] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-57] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,4,54,56,57] := hm 4 0 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-54] := hm 4 12 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-55] := hm 4 13 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-56] := hm 4 14 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-1,-19] := hm 4 17 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-3,-17] := hm 4 20 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-5,-15] := hm 4 23 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-7,-13] := hm 5 2 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-9,-11] := hm 5 5 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-59] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-60] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-61] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-62] := hm 5 11 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-62] := hm 5 17 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-62] := hm 5 23 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-62] := hm 6 5 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-58] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-59] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-60] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-61] := hm 6 11 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-21] := hm 6 14 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,19] := hm 6 16 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,17] := hm 6 19 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,13] := hm 7 1 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-9,-13] := hm 7 2 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,22,64,65,66,67] := hm 7 4 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-65] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-66] := hm 7 7 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-67] := hm 7 8 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,63,64,66,67] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,18,63,64,66,67] := hm 7 16 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,8,63,64,65,67] := hm 7 21 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,16,63,64,65,67] := hm 7 22 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,14,63,64,65,66] := hm 8 4 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-63] := hm 8 5 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-65] := hm 8 7 _ rfl

private theorem h201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-66] := hm 8 8 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-1,-23] := hm 8 11 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,19] := hm 8 16 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,17] := hm 8 19 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-9,-15] := hm 8 23 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,24,69,70,71,72] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-69] := hm 9 2 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-71] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-72] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,4,68,70,71,72] := hm 9 6 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,22,68,70,71,72] := hm 9 7 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,68,69,70,72] := hm 9 18 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,18,68,69,70,72] := hm 9 19 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,16,68,69,70,71] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-68] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-69] := hm 10 3 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-71] := hm 10 5 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-1,-25] := hm 10 8 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,19] := hm 10 16 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,17] := hm 10 19 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-9,-17] := hm 10 20 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,26,74,75,76,77] := hm 10 22 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-74] := hm 10 23 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-75] := hm 11 0 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-77] := hm 11 2 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,4,73,75,76,77] := hm 11 3 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,24,73,75,76,77] := hm 11 4 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,6,73,74,76,77] := hm 11 9 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,22,73,74,76,77] := hm 11 10 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,18,73,74,75,76] := hm 11 22 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-73] := hm 11 23 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-74] := hm 12 0 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-75] := hm 12 1 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-1,-27] := hm 12 5 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,19] := hm 12 16 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,28,79,80,81,82] := hm 12 19 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-79] := hm 12 20 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-80] := hm 12 21 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-81] := hm 12 22 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,4,78,80,81,82] := hm 13 0 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,26,78,80,81,82] := hm 13 1 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,6,78,79,81,82] := hm 13 6 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,24,78,79,81,82] := hm 13 7 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,8,78,79,80,82] := hm 13 12 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,22,78,79,80,82] := hm 13 13 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-1,-29] := hm 14 2 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-9,-21] := hm 14 14 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-84] := hm 14 17 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-85] := hm 14 18 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-86] := hm 14 19 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-87] := hm 14 20 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-83] := hm 15 17 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-84] := hm 15 18 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-85] := hm 15 19 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-86] := hm 15 20 _ rfl

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-1,-31] := hm 15 23 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-9,-23] := hm 16 11 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-89] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-90] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-91] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-92] := hm 16 17 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-88] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-89] := hm 17 15 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-90] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-91] := hm 17 17 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,33] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-1,-33] := hm 17 20 _ rfl

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-9,-25] := hm 18 8 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-94] := hm 18 11 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-95] := hm 18 12 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-96] := hm 18 13 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-97] := hm 18 14 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-93] := hm 19 11 _ rfl

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-94] := hm 19 12 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-95] := hm 19 13 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-96] := hm 19 14 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,35] := hm 19 16 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-1,-35] := hm 19 17 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,33] := hm 19 19 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-9,-27] := hm 20 5 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-99] := hm 20 8 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-100] := hm 20 9 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-101] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-102] := hm 20 11 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-98] := hm 21 8 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-99] := hm 21 9 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-100] := hm 21 10 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-101] := hm 21 11 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-1,-37] := hm 21 14 _ rfl

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,35] := hm 21 16 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,33] := hm 21 19 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-9,-29] := hm 22 2 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-104] := hm 22 5 _ rfl

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-105] := hm 22 6 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-106] := hm 22 7 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-107] := hm 22 8 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-103] := hm 23 5 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-104] := hm 23 6 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-105] := hm 23 7 _ rfl

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-106] := hm 23 8 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,39] := hm 23 10 _ rfl

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-1,-39] := hm 23 11 _ rfl

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,35] := hm 23 16 _ rfl

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,33] := hm 23 19 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-9,-31] := hm 23 23 _ rfl

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-109] := hm 24 2 _ rfl

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-110] := hm 24 3 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-111] := hm 24 4 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-112] := hm 24 5 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-108] := hm 25 2 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-109] := hm 25 3 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-110] := hm 25 4 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-111] := hm 25 5 _ rfl

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-1,-41] := hm 25 8 _ rfl

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-3,-39] := hm 25 11 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-5,-37] := hm 25 14 _ rfl

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-7,-35] := hm 25 17 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-9,-33] := hm 25 20 _ rfl

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-114] := hm 25 23 _ rfl

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-115] := hm 26 0 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-116] := hm 26 1 _ rfl

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-117] := hm 26 2 _ rfl

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-113] := hm 26 5 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-113] := hm 26 11 _ rfl

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-113] := hm 26 17 _ rfl

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,3] := hm 27 3 _ rfl

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-3,-41] := hm 27 5 _ rfl

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,5] := hm 27 6 _ rfl

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,39] := hm 27 7 _ rfl

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-5,-39] := hm 27 8 _ rfl

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,37] := hm 27 10 _ rfl

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-7,-37] := hm 27 11 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,35] := hm 27 13 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-9,-35] := hm 27 14 _ rfl

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-119] := hm 27 17 _ rfl

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-120] := hm 27 18 _ rfl

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-121] := hm 27 19 _ rfl

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,40,118,120,121] := hm 27 21 _ rfl

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,8,118,119,121] := hm 28 1 _ rfl

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-118] := hm 28 8 _ rfl

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-119] := hm 28 9 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-120] := hm 28 10 _ rfl

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,5] := hm 28 11 _ rfl

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-5,-41] := hm 28 13 _ rfl

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,39] := hm 28 15 _ rfl

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-7,-39] := hm 28 16 _ rfl

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,37] := hm 28 18 _ rfl

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-9,-37] := hm 28 19 _ rfl

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,6,123,124] := hm 28 20 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-123] := hm 28 22 _ rfl

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-124] := hm 28 23 _ rfl

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,8,122,124] := hm 29 0 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-122] := hm 29 6 _ rfl

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-123] := hm 29 7 _ rfl

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,7] := hm 29 8 _ rfl

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-7,-41] := hm 29 10 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,39] := hm 29 12 _ rfl

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-9,-39] := hm 29 13 _ rfl

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,8,126] := hm 29 14 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42,-126] := hm 29 16 _ rfl

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-125] := hm 29 19 _ rfl

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-9,-41] := hm 29 22 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h8 hm _s0 v0

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h23 hm _s0 v0

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h27 hm v0 _s0

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h39 hm v0 _s0

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,45,46] := by
  intro v0 v1 v2
  have _s0 : ¬p 42 := fun arg => h726 hm arg
  have _s1 : ¬p 46 := fun arg => h727 hm arg
  exact h41 hm _s0 v0 v1 v2 _s1

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h724 hm arg)
  exact h44 hm v0 _s0 _s1

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h49 hm v0 _s0 v1

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h724 hm arg)
  exact h52 hm v0 v1 _s0

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h55 hm _s0 v0 v1

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-49] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h58 hm v0 _s0 v1

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h61 hm v0 _s0 v1

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h724 hm arg)
  exact h67 hm v0 v1 _s0

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h70 hm _s0 v0 v1

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h71 hm _s0 v0 v1

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-51] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h78 hm v0 _s0 v1

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-52] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h79 hm v0 _s0 v1

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h82 hm v0 _s0 v1

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h724 hm arg)
  exact h91 hm v0 v1 _s0

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h94 hm _s0 v0 v1

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h95 hm _s0 v0 v1

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h96 hm _s0 v0 v1

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-54] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-55] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-56] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h724 hm arg)
  exact h126 hm v0 _s0 _s1

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 61 := Classical.byContradiction (fun arg => h749 hm arg)
  exact h132 hm _s0 v0 _s1

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 61 := Classical.byContradiction (fun arg => h749 hm arg)
  exact h138 hm v0 v1 _s0

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 61 := Classical.byContradiction (fun arg => h749 hm arg)
  exact h144 hm v0 v1 _s0

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 61 := Classical.byContradiction (fun arg => h749 hm arg)
  exact h150 hm v0 v1 _s0

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h153 hm _s0 _s1 v0

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 57 := fun arg => h757 hm arg
  exact h748 hm _s0 v0

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h154 hm _s0 _s1 v0

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h155 hm _s0 _s1 v0

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h156 hm _s0 _s1 v0

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h758 hm arg
  exact h161 hm v0 _s0

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h171 hm v0 _s0 v1

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,22,65,66,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h763 hm arg
  exact h173 hm v0 v1 _s0 v2 v3 v4

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h175 hm _s0 v0 v1

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h176 hm _s0 v0 v1

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h177 hm _s0 v0 v1

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,63,66,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h763 hm arg
  exact h184 hm v0 v1 v2 _s0 v3 v4

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,18,63,66,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h763 hm arg
  exact h185 hm v0 v1 v2 _s0 v3 v4

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,8,63,65,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h763 hm arg
  exact h190 hm v0 v1 v2 _s0 v3 v4

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,16,63,65,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h763 hm arg
  exact h191 hm v0 v1 v2 _s0 v3 v4

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,14,63,65,66] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 63 := fun arg => h763 hm arg
  exact h197 hm v0 v1 v2 _s0 v3 v4

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-63] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h198 hm _s0 v0 v1

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-65] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h200 hm _s0 v0 v1

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-66] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h201 hm _s0 v0 v1

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h204 hm v0 _s0 v1

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h758 hm arg
  exact h209 hm v0 _s0

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h216 hm v0 _s0 v1

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,24,69,71,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h778 hm arg
  exact h218 hm v0 v1 v2 _s0 v3 v4

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h219 hm _s0 v0 v1

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h221 hm _s0 v0 v1

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h222 hm _s0 v0 v1

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,4,68,71,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h778 hm arg
  exact h223 hm v0 v1 v2 _s0 v3 v4

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,22,68,71,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h778 hm arg
  exact h224 hm v0 v1 v2 _s0 v3 v4

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,68,69,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h778 hm arg
  exact h235 hm v0 v1 v2 v3 _s0 v4

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,18,68,69,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h778 hm arg
  exact h236 hm v0 v1 v2 v3 _s0 v4

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,16,68,69,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h778 hm arg
  exact h242 hm v0 v1 v2 v3 _s0 v4

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-68] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-69] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-71] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h249 hm v0 _s0 v1

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h758 hm arg
  exact h257 hm v0 _s0

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h261 hm v0 _s0 v1

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,26,74,75,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h793 hm arg
  exact h263 hm v0 v1 v2 v3 _s0 v4

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h264 hm _s0 v0 v1

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h265 hm _s0 v0 v1

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h267 hm _s0 v0 v1

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,4,73,75,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h793 hm arg
  exact h268 hm v0 v1 v2 v3 _s0 v4

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,24,73,75,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h793 hm arg
  exact h269 hm v0 v1 v2 v3 _s0 v4

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,6,73,74,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h793 hm arg
  exact h274 hm v0 v1 v2 v3 _s0 v4

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,22,73,74,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h793 hm arg
  exact h275 hm v0 v1 v2 v3 _s0 v4

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,18,73,74,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 75 := fun arg => h793 hm arg
  exact h287 hm v0 v1 v2 v3 v4 _s0

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-73] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h288 hm _s0 v0 v1

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-74] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h289 hm _s0 v0 v1

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-75] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h290 hm _s0 v0 v1

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h294 hm v0 _s0 v1

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h758 hm arg
  exact h305 hm v0 _s0

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,28,79,80,81] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 81 := fun arg => h808 hm arg
  exact h308 hm v0 v1 v2 v3 v4 _s0

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h309 hm _s0 v0 v1

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h310 hm _s0 v0 v1

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h311 hm _s0 v0 v1

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,4,78,80,81] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 81 := fun arg => h808 hm arg
  exact h313 hm v0 v1 v2 v3 v4 _s0

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,26,78,80,81] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 81 := fun arg => h808 hm arg
  exact h314 hm v0 v1 v2 v3 v4 _s0

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,6,78,79,81] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 81 := fun arg => h808 hm arg
  exact h319 hm v0 v1 v2 v3 v4 _s0

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,24,78,79,81] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 81 := fun arg => h808 hm arg
  exact h320 hm v0 v1 v2 v3 v4 _s0

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,8,78,79,80] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 81 := fun arg => h808 hm arg
  exact h325 hm v0 v1 v2 v3 v4 _s0

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,22,78,79,80] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 81 := fun arg => h808 hm arg
  exact h326 hm v0 v1 v2 v3 v4 _s0

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h339 hm v0 _s0 v1

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h351 hm v0 _s0 v1

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h354 hm _s0 v0 v1

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h355 hm _s0 v0 v1

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h356 hm _s0 v0 v1

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h357 hm _s0 v0 v1

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-83] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h378 hm _s0 v0 v1

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-84] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h379 hm _s0 v0 v1

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-85] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h380 hm _s0 v0 v1

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-86] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h381 hm _s0 v0 v1

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h384 hm v0 _s0 v1

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h396 hm v0 _s0 v1

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h399 hm _s0 v0 v1

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h400 hm _s0 v0 v1

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h402 hm _s0 v0 v1

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-88] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h423 hm _s0 v0 v1

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-89] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h424 hm _s0 v0 v1

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-90] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-91] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h429 hm v0 _s0 v1

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-25] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h441 hm v0 _s0 v1

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h444 hm _s0 v0 v1

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h445 hm _s0 v0 v1

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h446 hm _s0 v0 v1

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h447 hm _s0 v0 v1

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-93] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h468 hm _s0 v0 v1

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-94] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h469 hm _s0 v0 v1

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-95] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h470 hm _s0 v0 v1

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-96] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h471 hm _s0 v0 v1

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h474 hm v0 _s0 v1

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-27] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h486 hm v0 _s0 v1

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h489 hm _s0 v0 v1

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h490 hm _s0 v0 v1

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h492 hm _s0 v0 v1

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-98] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h513 hm _s0 v0 v1

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-99] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h514 hm _s0 v0 v1

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-100] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h515 hm _s0 v0 v1

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-101] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h516 hm _s0 v0 v1

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h519 hm v0 _s0 v1

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-29] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h531 hm v0 _s0 v1

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h534 hm _s0 v0 v1

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h535 hm _s0 v0 v1

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h536 hm _s0 v0 v1

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h537 hm _s0 v0 v1

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-103] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h558 hm _s0 v0 v1

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-104] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h559 hm _s0 v0 v1

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-105] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h560 hm _s0 v0 v1

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-106] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h561 hm _s0 v0 v1

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  exact h564 hm v0 _s0 v1

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-31] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h576 hm v0 _s0 v1

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h579 hm _s0 v0 v1

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-110] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h580 hm _s0 v0 v1

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-111] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h581 hm _s0 v0 v1

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-112] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h582 hm _s0 v0 v1

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-108] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h603 hm _s0 v0 v1

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-109] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h604 hm _s0 v0 v1

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-110] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h605 hm _s0 v0 v1

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-111] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h606 hm _s0 v0 v1

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h722 hm arg)
  have _s1 : p 40 := Classical.byContradiction (fun arg => h725 hm arg)
  exact h609 hm v0 _s0 _s1

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-33] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h621 hm v0 _s0 v1

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h624 hm _s0 _s1 v0

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h625 hm _s0 _s1 v0

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h626 hm _s0 _s1 v0

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h627 hm _s0 _s1 v0

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 116 := fun arg => h884 hm arg
  exact h880 hm _s0 v0

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h885 hm arg
  exact h19 hm v0 _s0

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h885 hm arg
  exact h428 hm v0 _s0

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h885 hm arg
  exact h476 hm v0 _s0

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h885 hm arg
  exact h524 hm v0 _s0

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h885 hm arg
  exact h572 hm v0 _s0

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40] := by
  intro v0 v1
  have _s0 : p 112 := Classical.byContradiction (fun arg => h879 hm arg)
  exact h630 hm v0 v1 _s0

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38] := by
  intro v0 v1
  have _s0 : p 112 := Classical.byContradiction (fun arg => h879 hm arg)
  exact h636 hm v0 v1 _s0

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36] := by
  intro v0 v1
  have _s0 : p 112 := Classical.byContradiction (fun arg => h879 hm arg)
  exact h642 hm v0 v1 _s0

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-3] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h725 hm arg)
  exact h654 hm v0 v1 _s0

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-35] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h663 hm v0 _s0 v1

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-119] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h666 hm v0 _s0 v1

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-120] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h667 hm v0 _s0 v1

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-121] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h668 hm v0 _s0 v1

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-118] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h681 hm _s0 v0 v1

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-119] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h682 hm _s0 v0 v1

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-120] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h683 hm _s0 v0 v1

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-5] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h725 hm arg)
  exact h686 hm v0 v1 _s0

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-37] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h692 hm v0 _s0 v1

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-123] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h695 hm v0 _s0 v1

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-124] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h696 hm v0 _s0 v1

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-122] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h703 hm _s0 v0 v1

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-123] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h704 hm _s0 v0 v1

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-7] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h725 hm arg)
  exact h707 hm v0 v1 _s0

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-39] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  exact h710 hm v0 _s0 v1

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-126] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h713 hm v0 _s0 v1

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-125] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h716 hm _s0 v0 v1

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h723 hm arg)
  have _s1 : p 40 := Classical.byContradiction (fun arg => h725 hm arg)
  exact h719 hm v0 _s0 _s1

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-7,-126] := by
  intro v0 v1 v2
  have _s0 : ¬p 113 := fun arg => h881 hm arg
  have _s1 : ¬p 115 := fun arg => h883 hm arg
  have _s2 : ¬p 114 := fun arg => h882 hm arg
  have _s3 : ¬p 34 := fun arg => h618 hm _s1 v1 arg
  have _s4 : ¬p 120 := fun arg => h662 hm arg _s3
  have _s5 : p 38 := Classical.byContradiction (fun arg => h709 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h612 hm _s0 arg _s5
  have _s7 : ¬p 117 := fun arg => h652 hm arg _s6
  have _s8 : ¬p 7 := fun arg => h910 hm arg v2
  have _s9 : ¬p 4 := fun arg => h615 hm _s2 arg v0
  have _s10 : p 119 := Classical.byContradiction (fun arg => h660 hm arg v1 v0)
  have _s11 : ¬p 118 := fun arg => h655 hm arg _s9
  exact h674 hm _s10 _s8 _s7 _s11 _s4

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,-126] := by
  intro v0 v1
  have _s0 : ¬p 113 := fun arg => h881 hm arg
  have _s1 : ¬p 115 := fun arg => h883 hm arg
  have _s2 : p 38 := Classical.byContradiction (fun arg => h709 hm v1 arg)
  have _s3 : ¬p 2 := fun arg => h612 hm _s0 arg _s2
  have _s4 : ¬p 117 := fun arg => h652 hm arg _s3
  have _s5 : ¬p 7 := fun arg => h910 hm arg v1
  have _s6 : p 6 := Classical.byContradiction (fun arg => h705 hm v0 arg)
  have _s7 : ¬p 39 := fun arg => h911 hm arg v0
  have _s8 : ¬p 34 := fun arg => h618 hm _s1 _s6 arg
  have _s9 : p 122 := Classical.byContradiction (fun arg => h689 hm arg _s6 _s2)
  have _s10 : ¬p 120 := fun arg => h662 hm arg _s8
  have _s11 : ¬p 36 := fun arg => h913 hm arg _s6 v1
  have _s12 : ¬p 119 := fun arg => h659 hm arg _s11
  have _s13 : ¬p 123 := fun arg => h691 hm arg _s11
  have _s14 : ¬p 118 := fun arg => h670 hm arg _s7 _s4 _s12 _s10
  have _s15 : p 121 := Classical.byContradiction (fun arg => h697 hm _s9 _s5 arg _s13)
  have _s16 : ¬p 4 := fun arg => h657 hm _s14 arg _s2
  exact h684 hm _s15 _s16

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126] := by
  intro v0
  have _s0 : ¬p 113 := fun arg => h881 hm arg
  have _s1 : ¬p 59 := fun arg => h760 hm arg
  have _s2 : p 38 := Classical.byContradiction (fun arg => h709 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h612 hm _s0 arg _s2
  have _s4 : ¬p 43 := fun arg => h29 hm arg _s3
  have _s5 : ¬p 51 := fun arg => h62 hm arg _s3
  have _s6 : ¬p 124 := fun arg => h914 hm arg v0
  have _s7 : ¬p 6 := fun arg => h908 hm _s6 arg
  have _s8 : ¬p 45 := fun arg => h35 hm arg _s7
  have _s9 : p 44 := Classical.byContradiction (fun arg => h728 hm _s4 arg _s8)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h32 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h33 hm _s9 arg
  have _s12 : p 52 := Classical.byContradiction (fun arg => h735 hm arg _s10)
  have _s13 : ¬p 14 := fun arg => h120 hm _s1 _s10 arg
  have _s14 : p 50 := Classical.byContradiction (fun arg => h76 hm _s12 _s11 arg _s5)
  exact h60 hm _s14 _s13

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 125 := fun arg => h915 hm arg
  exact h909 hm _s0 v0

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h916 hm arg
  exact h22 hm v0 _s0

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h916 hm arg
  exact h563 hm v0 _s0

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h916 hm arg
  exact h656 hm v0 _s0

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h916 hm arg
  exact h688 hm v0 _s0

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,124] := by
  intro v0 v1
  have _s0 : ¬p 122 := fun arg => h920 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h32 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h33 hm v0 arg
  have _s3 : p 121 := Classical.byContradiction (fun arg => h902 hm arg _s1)
  exact h693 hm _s3 _s2 _s0 v1

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,7] := by
  intro v0 v1
  have _s0 : ¬p 58 := fun arg => h759 hm arg
  have _s1 : ¬p 56 := fun arg => h89 hm arg v1
  have _s2 : ¬p 45 := fun arg => h35 hm arg v1
  have _s3 : p 43 := Classical.byContradiction (fun arg => h728 hm arg v0 _s2)
  have _s4 : p 2 := Classical.byContradiction (fun arg => h29 hm _s3 arg)
  have _s5 : ¬p 3 := fun arg => h30 hm _s3 arg
  have _s6 : p 49 := Classical.byContradiction (fun arg => h731 hm arg _s4)
  have _s7 : ¬p 16 := fun arg => h117 hm _s0 _s4 arg
  have _s8 : p 48 := Classical.byContradiction (fun arg => h56 hm _s6 _s5 arg)
  have _s9 : ¬p 53 := fun arg => h81 hm arg _s7
  have _s10 : p 12 := Classical.byContradiction (fun arg => h48 hm _s8 arg)
  have _s11 : p 51 := Classical.byContradiction (fun arg => h64 hm arg _s4 _s10)
  have _s12 : ¬p 5 := fun arg => h739 hm arg _s11
  have _s13 : ¬p 4 := fun arg => h34 hm v0 arg _s12
  have _s14 : ¬p 52 := fun arg => h65 hm arg _s13
  have _s15 : ¬p 55 := fun arg => h86 hm arg _s13
  have _s16 : p 50 := Classical.byContradiction (fun arg => h72 hm _s11 _s5 arg _s14)
  have _s17 : ¬p 54 := fun arg => h97 hm arg _s5 _s9 _s15 _s1
  have _s18 : p 14 := Classical.byContradiction (fun arg => h60 hm _s16 arg)
  exact h85 hm _s17 _s4 _s18

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 114 := fun arg => h882 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h32 hm v0 arg)
  have _s2 : p 123 := Classical.byContradiction (fun arg => h921 hm v0 arg)
  have _s3 : ¬p 36 := fun arg => h615 hm _s0 _s1 arg
  exact h691 hm _s2 _s3

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 44 := fun arg => h923 hm arg
  exact h922 hm _s0 v0

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h924 hm arg)
  exact h741 hm v0 _s0

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h924 hm arg)
  have _s1 : ¬p 60 := fun arg => h761 hm arg
  exact h123 hm _s1 _s0 v0

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h924 hm arg)
  have _s1 : ¬p 115 := fun arg => h883 hm arg
  exact h618 hm _s1 _s0 v0

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h924 hm arg)
  exact h908 hm v0 _s0

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 56 := Classical.byContradiction (fun arg => h925 hm arg)
  exact h744 hm v0 _s0

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h926 hm arg
  exact h9 hm v0 _s0

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h926 hm arg
  exact h48 hm v0 _s0

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h926 hm arg
  exact h63 hm v0 _s0

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h926 hm arg
  exact h87 hm v0 _s0

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h926 hm arg
  exact h170 hm v0 _s0

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h927 hm arg
  exact h20 hm v0 _s0

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h927 hm arg
  exact h473 hm v0 _s0

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h927 hm arg
  exact h521 hm v0 _s0

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h927 hm arg
  exact h569 hm v0 _s0

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h927 hm arg
  exact h662 hm v0 _s0

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 124 := Classical.byContradiction (fun arg => h928 hm arg)
  have _s1 : ¬p 125 := fun arg => h915 hm arg
  exact h711 hm _s0 v0 _s1

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h36 hm v0 _s0

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h745 hm _s0 v0

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h940 hm arg)
  exact h746 hm _s0 v0

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : ¬p 45 := fun arg => h941 hm arg
  have _s1 : ¬p 44 := fun arg => h923 hm arg
  exact h728 hm v0 _s1 _s0

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 53 := fun arg => h942 hm arg
  exact h740 hm _s0 v0

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h944 hm arg)
  exact h29 hm _s0 v0

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h944 hm arg)
  exact h30 hm _s0 v0

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h945 hm arg
  exact h164 hm v0 _s0

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h945 hm arg
  exact h212 hm v0 _s0

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h945 hm arg
  exact h260 hm v0 _s0

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h946 hm arg)
  exact h731 hm v0 _s0

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h946 hm arg)
  exact h894 hm v0 _s0

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h946 hm arg)
  have _s1 : ¬p 54 := fun arg => h943 hm arg
  exact h85 hm _s1 _s0 v0

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 49 := Classical.byContradiction (fun arg => h951 hm arg)
  have _s1 : ¬p 3 := fun arg => h947 hm arg
  have _s2 : ¬p 48 := fun arg => h931 hm arg
  exact h56 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h954 hm)

theorem decoded : (numeric data).relabel (decode 4 15) = specification 4 15 [] := by rfl

theorem covered : (specification 4 15 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 15) unsat

#print axioms covered

end Green28R06.Pair04x15

