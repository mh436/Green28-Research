import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x16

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
   [-44,43]]

private def chunk1 : List (List Int) :=
  [[12],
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
   [-49,9],
   [-49,-10],
   [49,-9,10],
   [45,46,47,48,49],
   [-50,1],
   [-50,11],
   [50,-1,-11],
   [-50,2],
   [-50,12],
   [-51,1]]

private def chunk2 : List (List Int) :=
  [[-51,13],
   [51,-1,-13],
   [-52,3],
   [-52,11],
   [52,-3,-11],
   [-51,2,52],
   [-51,14,52],
   [-2,-14,-52],
   [-52,4,51],
   [-52,12,51],
   [-4,-12,-51],
   [-53,1],
   [-53,15],
   [53,-1,-15],
   [-54,3],
   [-54,13],
   [54,-3,-13],
   [-55,5],
   [-55,11],
   [55,-5,-11],
   [-53,2,54,55],
   [-53,16,54,55],
   [-2,-16,-54],
   [-2,-16,-55]]

private def chunk3 : List (List Int) :=
  [[-54,4,53,55],
   [-54,14,53,55],
   [-4,-14,-53],
   [-4,-14,-55],
   [-55,6,53,54],
   [-55,12,53,54],
   [-6,-12,-53],
   [-6,-12,-54],
   [-56,1],
   [-56,17],
   [56,-1,-17],
   [-57,3],
   [-57,15],
   [57,-3,-15],
   [-58,5],
   [-58,13],
   [58,-5,-13],
   [-59,7],
   [-59,11],
   [59,-7,-11],
   [-56,2,57,58,59],
   [-56,18,57,58,59],
   [-2,-18,-57],
   [-2,-18,-58]]

private def chunk4 : List (List Int) :=
  [[-2,-18,-59],
   [-57,4,56,58,59],
   [-57,16,56,58,59],
   [-4,-16,-56],
   [-4,-16,-58],
   [-4,-16,-59],
   [-58,6,56,57,59],
   [-58,14,56,57,59],
   [-6,-14,-56],
   [-6,-14,-57],
   [-6,-14,-59],
   [-59,8,56,57,58],
   [-59,12,56,57,58],
   [-8,-12,-56],
   [-8,-12,-57],
   [-8,-12,-58],
   [-60,1],
   [-60,19],
   [60,-1,-19],
   [-61,3],
   [-61,17],
   [61,-3,-17],
   [-62,5],
   [-62,15]]

private def chunk5 : List (List Int) :=
  [[62,-5,-15],
   [-63,7],
   [-63,13],
   [63,-7,-13],
   [-64,9],
   [-64,11],
   [64,-9,-11],
   [-60,2,61,62,63,64],
   [-60,20,61,62,63,64],
   [-2,-20,-61],
   [-2,-20,-62],
   [-2,-20,-63],
   [-2,-20,-64],
   [-61,4,60,62,63,64],
   [-61,18,60,62,63,64],
   [-4,-18,-60],
   [-4,-18,-62],
   [-4,-18,-63],
   [-4,-18,-64],
   [-62,6,60,61,63,64],
   [-62,16,60,61,63,64],
   [-6,-16,-60],
   [-6,-16,-61],
   [-6,-16,-63]]

private def chunk6 : List (List Int) :=
  [[-6,-16,-64],
   [-63,8,60,61,62,64],
   [-63,14,60,61,62,64],
   [-8,-14,-60],
   [-8,-14,-61],
   [-8,-14,-62],
   [-8,-14,-64],
   [-64,10,60,61,62,63],
   [-64,12,60,61,62,63],
   [-10,-12,-60],
   [-10,-12,-61],
   [-10,-12,-62],
   [-10,-12,-63],
   [-65,1],
   [-65,21],
   [65,-1,-21],
   [-66,3],
   [-66,19],
   [66,-3,-19],
   [-67,5],
   [-67,17],
   [67,-5,-17],
   [-68,7],
   [-68,15]]

private def chunk7 : List (List Int) :=
  [[68,-7,-15],
   [-69,9],
   [-69,13],
   [69,-9,-13],
   [-65,2,66,67,68,69],
   [-65,22,66,67,68,69],
   [-2,-22,-66],
   [-2,-22,-67],
   [-2,-22,-68],
   [-2,-22,-69],
   [-66,4,65,67,68,69],
   [-66,20,65,67,68,69],
   [-4,-20,-65],
   [-4,-20,-67],
   [-4,-20,-68],
   [-4,-20,-69],
   [-67,6,65,66,68,69],
   [-67,18,65,66,68,69],
   [-6,-18,-65],
   [-6,-18,-66],
   [-6,-18,-68],
   [-6,-18,-69],
   [-68,8,65,66,67,69],
   [-68,16,65,66,67,69]]

private def chunk8 : List (List Int) :=
  [[-8,-16,-65],
   [-8,-16,-66],
   [-8,-16,-67],
   [-8,-16,-69],
   [-69,10,65,66,67,68],
   [-69,14,65,66,67,68],
   [-10,-14,-65],
   [-10,-14,-66],
   [-10,-14,-67],
   [-10,-14,-68],
   [-70,1],
   [-70,23],
   [70,-1,-23],
   [-71,3],
   [-71,21],
   [71,-3,-21],
   [-72,5],
   [-72,19],
   [72,-5,-19],
   [-73,7],
   [-73,17],
   [73,-7,-17],
   [-74,9],
   [-74,15]]

private def chunk9 : List (List Int) :=
  [[74,-9,-15],
   [-70,2,71,72,73,74],
   [-70,24,71,72,73,74],
   [-2,-24,-71],
   [-2,-24,-72],
   [-2,-24,-73],
   [-2,-24,-74],
   [-71,4,70,72,73,74],
   [-71,22,70,72,73,74],
   [-4,-22,-70],
   [-4,-22,-72],
   [-4,-22,-73],
   [-4,-22,-74],
   [-72,6,70,71,73,74],
   [-72,20,70,71,73,74],
   [-6,-20,-70],
   [-6,-20,-71],
   [-6,-20,-73],
   [-6,-20,-74],
   [-73,8,70,71,72,74],
   [-73,18,70,71,72,74],
   [-8,-18,-70],
   [-8,-18,-71],
   [-8,-18,-72]]

private def chunk10 : List (List Int) :=
  [[-8,-18,-74],
   [-74,10,70,71,72,73],
   [-74,16,70,71,72,73],
   [-10,-16,-70],
   [-10,-16,-71],
   [-10,-16,-72],
   [-10,-16,-73],
   [-75,1],
   [-75,25],
   [75,-1,-25],
   [-76,3],
   [-76,23],
   [76,-3,-23],
   [-77,5],
   [-77,21],
   [77,-5,-21],
   [-78,7],
   [-78,19],
   [78,-7,-19],
   [-79,9],
   [-79,17],
   [79,-9,-17],
   [-75,2,76,77,78,79],
   [-75,26,76,77,78,79]]

private def chunk11 : List (List Int) :=
  [[-2,-26,-76],
   [-2,-26,-77],
   [-2,-26,-78],
   [-2,-26,-79],
   [-76,4,75,77,78,79],
   [-76,24,75,77,78,79],
   [-4,-24,-75],
   [-4,-24,-77],
   [-4,-24,-78],
   [-4,-24,-79],
   [-77,6,75,76,78,79],
   [-77,22,75,76,78,79],
   [-6,-22,-75],
   [-6,-22,-76],
   [-6,-22,-78],
   [-6,-22,-79],
   [-78,8,75,76,77,79],
   [-78,20,75,76,77,79],
   [-8,-20,-75],
   [-8,-20,-76],
   [-8,-20,-77],
   [-8,-20,-79],
   [-79,10,75,76,77,78],
   [-79,18,75,76,77,78]]

private def chunk12 : List (List Int) :=
  [[-10,-18,-75],
   [-10,-18,-76],
   [-10,-18,-77],
   [-10,-18,-78],
   [-80,1],
   [-80,27],
   [80,-1,-27],
   [-81,3],
   [-81,25],
   [81,-3,-25],
   [-82,5],
   [-82,23],
   [82,-5,-23],
   [-83,7],
   [-83,21],
   [83,-7,-21],
   [-84,9],
   [-84,19],
   [84,-9,-19],
   [-80,2,81,82,83,84],
   [-80,28,81,82,83,84],
   [-2,-28,-81],
   [-2,-28,-82],
   [-2,-28,-83]]

private def chunk13 : List (List Int) :=
  [[-2,-28,-84],
   [-81,4,80,82,83,84],
   [-81,26,80,82,83,84],
   [-4,-26,-80],
   [-4,-26,-82],
   [-4,-26,-83],
   [-4,-26,-84],
   [-82,6,80,81,83,84],
   [-82,24,80,81,83,84],
   [-6,-24,-80],
   [-6,-24,-81],
   [-6,-24,-83],
   [-6,-24,-84],
   [-83,8,80,81,82,84],
   [-83,22,80,81,82,84],
   [-8,-22,-80],
   [-8,-22,-81],
   [-8,-22,-82],
   [-8,-22,-84],
   [-84,10,80,81,82,83],
   [-84,20,80,81,82,83],
   [-10,-20,-80],
   [-10,-20,-81],
   [-10,-20,-82]]

private def chunk14 : List (List Int) :=
  [[-10,-20,-83],
   [-85,1],
   [-85,29],
   [85,-1,-29],
   [-86,3],
   [-86,27],
   [86,-3,-27],
   [-87,5],
   [-87,25],
   [87,-5,-25],
   [-88,7],
   [-88,23],
   [88,-7,-23],
   [-89,9],
   [-89,21],
   [89,-9,-21],
   [-85,2,86,87,88,89],
   [-85,30,86,87,88,89],
   [-2,-30,-86],
   [-2,-30,-87],
   [-2,-30,-88],
   [-2,-30,-89],
   [-86,4,85,87,88,89],
   [-86,28,85,87,88,89]]

private def chunk15 : List (List Int) :=
  [[-4,-28,-85],
   [-4,-28,-87],
   [-4,-28,-88],
   [-4,-28,-89],
   [-87,6,85,86,88,89],
   [-87,26,85,86,88,89],
   [-6,-26,-85],
   [-6,-26,-86],
   [-6,-26,-88],
   [-6,-26,-89],
   [-88,8,85,86,87,89],
   [-88,24,85,86,87,89],
   [-8,-24,-85],
   [-8,-24,-86],
   [-8,-24,-87],
   [-8,-24,-89],
   [-89,10,85,86,87,88],
   [-89,22,85,86,87,88],
   [-10,-22,-85],
   [-10,-22,-86],
   [-10,-22,-87],
   [-10,-22,-88],
   [-90,1],
   [-90,31]]

private def chunk16 : List (List Int) :=
  [[90,-1,-31],
   [-91,3],
   [-91,29],
   [91,-3,-29],
   [-92,5],
   [-92,27],
   [92,-5,-27],
   [-93,7],
   [-93,25],
   [93,-7,-25],
   [-94,9],
   [-94,23],
   [94,-9,-23],
   [-90,2,91,92,93,94],
   [-90,32,91,92,93,94],
   [-2,-32,-91],
   [-2,-32,-92],
   [-2,-32,-93],
   [-2,-32,-94],
   [-91,4,90,92,93,94],
   [-91,30,90,92,93,94],
   [-4,-30,-90],
   [-4,-30,-92],
   [-4,-30,-93]]

private def chunk17 : List (List Int) :=
  [[-4,-30,-94],
   [-92,6,90,91,93,94],
   [-92,28,90,91,93,94],
   [-6,-28,-90],
   [-6,-28,-91],
   [-6,-28,-93],
   [-6,-28,-94],
   [-93,8,90,91,92,94],
   [-93,26,90,91,92,94],
   [-8,-26,-90],
   [-8,-26,-91],
   [-8,-26,-92],
   [-8,-26,-94],
   [-94,10,90,91,92,93],
   [-94,24,90,91,92,93],
   [-10,-24,-90],
   [-10,-24,-91],
   [-10,-24,-92],
   [-10,-24,-93],
   [-95,1],
   [-95,33],
   [95,-1,-33],
   [-96,3],
   [-96,31]]

private def chunk18 : List (List Int) :=
  [[96,-3,-31],
   [-97,5],
   [-97,29],
   [97,-5,-29],
   [-98,7],
   [-98,27],
   [98,-7,-27],
   [-99,9],
   [-99,25],
   [99,-9,-25],
   [-95,2,96,97,98,99],
   [-95,34,96,97,98,99],
   [-2,-34,-96],
   [-2,-34,-97],
   [-2,-34,-98],
   [-2,-34,-99],
   [-96,4,95,97,98,99],
   [-96,32,95,97,98,99],
   [-4,-32,-95],
   [-4,-32,-97],
   [-4,-32,-98],
   [-4,-32,-99],
   [-97,6,95,96,98,99],
   [-97,30,95,96,98,99]]

private def chunk19 : List (List Int) :=
  [[-6,-30,-95],
   [-6,-30,-96],
   [-6,-30,-98],
   [-6,-30,-99],
   [-98,8,95,96,97,99],
   [-98,28,95,96,97,99],
   [-8,-28,-95],
   [-8,-28,-96],
   [-8,-28,-97],
   [-8,-28,-99],
   [-99,10,95,96,97,98],
   [-99,26,95,96,97,98],
   [-10,-26,-95],
   [-10,-26,-96],
   [-10,-26,-97],
   [-10,-26,-98],
   [-100,1],
   [-100,35],
   [100,-1,-35],
   [-101,3],
   [-101,33],
   [101,-3,-33],
   [-102,5],
   [-102,31]]

private def chunk20 : List (List Int) :=
  [[102,-5,-31],
   [-103,7],
   [-103,29],
   [103,-7,-29],
   [-104,9],
   [-104,27],
   [104,-9,-27],
   [-100,2,101,102,103,104],
   [-100,36,101,102,103,104],
   [-2,-36,-101],
   [-2,-36,-102],
   [-2,-36,-103],
   [-2,-36,-104],
   [-101,4,100,102,103,104],
   [-101,34,100,102,103,104],
   [-4,-34,-100],
   [-4,-34,-102],
   [-4,-34,-103],
   [-4,-34,-104],
   [-102,6,100,101,103,104],
   [-102,32,100,101,103,104],
   [-6,-32,-100],
   [-6,-32,-101],
   [-6,-32,-103]]

private def chunk21 : List (List Int) :=
  [[-6,-32,-104],
   [-103,8,100,101,102,104],
   [-103,30,100,101,102,104],
   [-8,-30,-100],
   [-8,-30,-101],
   [-8,-30,-102],
   [-8,-30,-104],
   [-104,10,100,101,102,103],
   [-104,28,100,101,102,103],
   [-10,-28,-100],
   [-10,-28,-101],
   [-10,-28,-102],
   [-10,-28,-103],
   [-105,1],
   [-105,37],
   [105,-1,-37],
   [-106,3],
   [-106,35],
   [106,-3,-35],
   [-107,5],
   [-107,33],
   [107,-5,-33],
   [-108,7],
   [-108,31]]

private def chunk22 : List (List Int) :=
  [[108,-7,-31],
   [-109,9],
   [-109,29],
   [109,-9,-29],
   [-105,2,106,107,108,109],
   [-105,38,106,107,108,109],
   [-2,-38,-106],
   [-2,-38,-107],
   [-2,-38,-108],
   [-2,-38,-109],
   [-106,4,105,107,108,109],
   [-106,36,105,107,108,109],
   [-4,-36,-105],
   [-4,-36,-107],
   [-4,-36,-108],
   [-4,-36,-109],
   [-107,6,105,106,108,109],
   [-107,34,105,106,108,109],
   [-6,-34,-105],
   [-6,-34,-106],
   [-6,-34,-108],
   [-6,-34,-109],
   [-108,8,105,106,107,109],
   [-108,32,105,106,107,109]]

private def chunk23 : List (List Int) :=
  [[-8,-32,-105],
   [-8,-32,-106],
   [-8,-32,-107],
   [-8,-32,-109],
   [-109,10,105,106,107,108],
   [-109,30,105,106,107,108],
   [-10,-30,-105],
   [-10,-30,-106],
   [-10,-30,-107],
   [-10,-30,-108],
   [-110,1],
   [-110,39],
   [110,-1,-39],
   [-111,3],
   [-111,37],
   [111,-3,-37],
   [-112,5],
   [-112,35],
   [112,-5,-35],
   [-113,7],
   [-113,33],
   [113,-7,-33],
   [-114,9],
   [-114,31]]

private def chunk24 : List (List Int) :=
  [[114,-9,-31],
   [-110,2,111,112,113,114],
   [-110,40,111,112,113,114],
   [-2,-40,-111],
   [-2,-40,-112],
   [-2,-40,-113],
   [-2,-40,-114],
   [-111,4,110,112,113,114],
   [-111,38,110,112,113,114],
   [-4,-38,-110],
   [-4,-38,-112],
   [-4,-38,-113],
   [-4,-38,-114],
   [-112,6,110,111,113,114],
   [-112,36,110,111,113,114],
   [-6,-36,-110],
   [-6,-36,-111],
   [-6,-36,-113],
   [-6,-36,-114],
   [-113,8,110,111,112,114],
   [-113,34,110,111,112,114],
   [-8,-34,-110],
   [-8,-34,-111],
   [-8,-34,-112]]

private def chunk25 : List (List Int) :=
  [[-8,-34,-114],
   [-114,10,110,111,112,113],
   [-114,32,110,111,112,113],
   [-10,-32,-110],
   [-10,-32,-111],
   [-10,-32,-112],
   [-10,-32,-113],
   [-115,1],
   [-115,41],
   [115,-1,-41],
   [-116,3],
   [-116,39],
   [116,-3,-39],
   [-117,5],
   [-117,37],
   [117,-5,-37],
   [-118,7],
   [-118,35],
   [118,-7,-35],
   [-119,9],
   [-119,33],
   [119,-9,-33],
   [-115,2,116,117,118,119],
   [-115,42,116,117,118,119]]

private def chunk26 : List (List Int) :=
  [[-2,-42,-116],
   [-2,-42,-117],
   [-2,-42,-118],
   [-2,-42,-119],
   [-116,4,115,117,118,119],
   [-116,40,115,117,118,119],
   [-4,-40,-115],
   [-4,-40,-117],
   [-4,-40,-118],
   [-4,-40,-119],
   [-117,6,115,116,118,119],
   [-117,38,115,116,118,119],
   [-6,-38,-115],
   [-6,-38,-116],
   [-6,-38,-118],
   [-6,-38,-119],
   [-118,8,115,116,117,119],
   [-118,36,115,116,117,119],
   [-8,-36,-115],
   [-8,-36,-116],
   [-8,-36,-117],
   [-8,-36,-119],
   [-119,10,115,116,117,118],
   [-119,34,115,116,117,118]]

private def chunk27 : List (List Int) :=
  [[-10,-34,-115],
   [-10,-34,-116],
   [-10,-34,-117],
   [-10,-34,-118],
   [-120,1],
   [-120,43],
   [120,-1,-43],
   [-121,3],
   [-121,41],
   [121,-3,-41],
   [-122,5],
   [-122,39],
   [122,-5,-39],
   [-123,7],
   [-123,37],
   [123,-7,-37],
   [-124,9],
   [-124,35],
   [124,-9,-35],
   [-120,2,121,122,123,124],
   [-120,44,121,122,123,124],
   [-2,-44,-121],
   [-2,-44,-122],
   [-2,-44,-123]]

private def chunk28 : List (List Int) :=
  [[-2,-44,-124],
   [-121,4,120,122,123,124],
   [-121,42,120,122,123,124],
   [-4,-42,-120],
   [-4,-42,-122],
   [-4,-42,-123],
   [-4,-42,-124],
   [-122,6,120,121,123,124],
   [-122,40,120,121,123,124],
   [-6,-40,-120],
   [-6,-40,-121],
   [-6,-40,-123],
   [-6,-40,-124],
   [-123,8,120,121,122,124],
   [-123,38,120,121,122,124],
   [-8,-38,-120],
   [-8,-38,-121],
   [-8,-38,-122],
   [-8,-38,-124],
   [-124,10,120,121,122,123],
   [-124,36,120,121,122,123],
   [-10,-36,-120],
   [-10,-36,-121],
   [-10,-36,-122]]

private def chunk29 : List (List Int) :=
  [[-10,-36,-123],
   [-125,3],
   [-125,43],
   [125,-3,-43],
   [-126,5],
   [-126,41],
   [126,-5,-41],
   [-127,7],
   [-127,39],
   [127,-7,-39],
   [-128,9],
   [-128,37],
   [128,-9,-37],
   [-125,4,126,127,128],
   [-125,44,126,127,128],
   [-4,-44,-126],
   [-4,-44,-127],
   [-4,-44,-128],
   [-126,6,125,127,128],
   [-126,42,125,127,128],
   [-6,-42,-125],
   [-6,-42,-127],
   [-6,-42,-128],
   [-127,8,125,126,128]]

private def chunk30 : List (List Int) :=
  [[-127,40,125,126,128],
   [-8,-40,-125],
   [-8,-40,-126],
   [-8,-40,-128],
   [-128,10,125,126,127],
   [-128,38,125,126,127],
   [-10,-38,-125],
   [-10,-38,-126],
   [-10,-38,-127],
   [-129,5],
   [-129,43],
   [129,-5,-43],
   [-130,7],
   [-130,41],
   [130,-7,-41],
   [-131,9],
   [-131,39],
   [131,-9,-39],
   [-129,6,130,131],
   [-129,44,130,131],
   [-6,-44,-130],
   [-6,-44,-131],
   [-130,8,129,131],
   [-130,42,129,131]]

private def chunk31 : List (List Int) :=
  [[-8,-42,-129],
   [-8,-42,-131],
   [-131,10,129,130],
   [-131,40,129,130],
   [-10,-40,-129],
   [-10,-40,-130],
   [-132,7],
   [-132,43],
   [132,-7,-43],
   [-133,9],
   [-133,41],
   [133,-9,-41],
   [-132,8,133],
   [-132,44,133],
   [-8,-44,-133],
   [-133,10,132],
   [-133,42,132],
   [-10,-42,-132],
   [-134,9],
   [-134,43],
   [134,-9,-43],
   [-134,10],
   [-134,44]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,41] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,43] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-2] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,3] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-4] := hm 1 6 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,5] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-6] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-5,6] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,7] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-8] := hm 1 12 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,-10] := hm 1 15 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,46,47,48,49] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-11] := hm 1 20 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,13] := hm 2 0 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-13] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-11] := hm 2 4 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-52] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-51] := hm 2 10 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,15] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-15] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,3] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,13] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3,-13] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,5] := hm 2 17 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-5,-11] := hm 2 19 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-54] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-55] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53,55] := hm 3 0 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,6,53,54] := hm 3 4 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-53] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-54] := hm 3 7 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,17] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-17] := hm 3 10 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-3,-15] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,5] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,13] := hm 3 15 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,7] := hm 3 17 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-7,-11] := hm 3 19 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-57] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-58] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-59] := hm 4 0 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,4,56,58,59] := hm 4 1 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-56] := hm 4 13 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-57] := hm 4 14 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-58] := hm 4 15 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-1,-19] := hm 4 18 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-3,-17] := hm 4 21 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-5,-15] := hm 5 0 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-7,-13] := hm 5 3 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-9,-11] := hm 5 6 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-61] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-62] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-63] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-64] := hm 5 12 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-64] := hm 5 18 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-64] := hm 6 0 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-64] := hm 6 6 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-60] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-61] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-62] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-63] := hm 6 12 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-1,-21] := hm 6 15 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,19] := hm 6 17 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,17] := hm 6 20 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,13] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-9,-13] := hm 7 3 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,22,66,67,68,69] := hm 7 5 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-67] := hm 7 7 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-68] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-69] := hm 7 9 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,6,65,66,68,69] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,18,65,66,68,69] := hm 7 17 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,8,65,66,67,69] := hm 7 22 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,16,65,66,67,69] := hm 7 23 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,14,65,66,67,68] := hm 8 5 _ rfl

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-65] := hm 8 6 _ rfl

private theorem h201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-67] := hm 8 8 _ rfl

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-68] := hm 8 9 _ rfl

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-1,-23] := hm 8 12 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,19] := hm 8 17 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,17] := hm 8 20 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-9,-15] := hm 9 0 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,24,71,72,73,74] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-71] := hm 9 3 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-73] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-74] := hm 9 6 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,4,70,72,73,74] := hm 9 7 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,70,72,73,74] := hm 9 8 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,8,70,71,72,74] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,18,70,71,72,74] := hm 9 20 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,16,70,71,72,73] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-70] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-71] := hm 10 4 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-73] := hm 10 6 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-1,-25] := hm 10 9 _ rfl

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,19] := hm 10 17 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,17] := hm 10 20 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-9,-17] := hm 10 21 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,26,76,77,78,79] := hm 10 23 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-76] := hm 11 0 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-77] := hm 11 1 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-79] := hm 11 3 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,4,75,77,78,79] := hm 11 4 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,24,75,77,78,79] := hm 11 5 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,6,75,76,78,79] := hm 11 10 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,22,75,76,78,79] := hm 11 11 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,18,75,76,77,78] := hm 11 23 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-75] := hm 12 0 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-76] := hm 12 1 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-77] := hm 12 2 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-1,-27] := hm 12 6 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,19] := hm 12 17 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,28,81,82,83,84] := hm 12 20 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-81] := hm 12 21 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-82] := hm 12 22 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-83] := hm 12 23 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,4,80,82,83,84] := hm 13 1 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,26,80,82,83,84] := hm 13 2 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,6,80,81,83,84] := hm 13 7 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,24,80,81,83,84] := hm 13 8 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,8,80,81,82,84] := hm 13 13 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,22,80,81,82,84] := hm 13 14 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-1,-29] := hm 14 3 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-9,-21] := hm 14 15 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-86] := hm 14 18 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-87] := hm 14 19 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-88] := hm 14 20 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-89] := hm 14 21 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-85] := hm 15 18 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-86] := hm 15 19 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-87] := hm 15 20 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-88] := hm 15 21 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-1,-31] := hm 16 0 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-9,-23] := hm 16 12 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-91] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-92] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-93] := hm 16 17 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-94] := hm 16 18 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-90] := hm 17 15 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-91] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-92] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-93] := hm 17 18 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-1,-33] := hm 17 21 _ rfl

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-9,-25] := hm 18 9 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-96] := hm 18 12 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-97] := hm 18 13 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-98] := hm 18 14 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-99] := hm 18 15 _ rfl

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-95] := hm 19 12 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-96] := hm 19 13 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-97] := hm 19 14 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-98] := hm 19 15 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,35] := hm 19 17 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-1,-35] := hm 19 18 _ rfl

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-9,-27] := hm 20 6 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-101] := hm 20 9 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-102] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-103] := hm 20 11 _ rfl

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-104] := hm 20 12 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-100] := hm 21 9 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-101] := hm 21 10 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-102] := hm 21 11 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-103] := hm 21 12 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,37] := hm 21 14 _ rfl

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-1,-37] := hm 21 15 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,35] := hm 21 17 _ rfl

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-9,-29] := hm 22 3 _ rfl

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-106] := hm 22 6 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-107] := hm 22 7 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-108] := hm 22 8 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-109] := hm 22 9 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-105] := hm 23 6 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-106] := hm 23 7 _ rfl

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-107] := hm 23 8 _ rfl

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-108] := hm 23 9 _ rfl

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-1,-39] := hm 23 12 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,37] := hm 23 14 _ rfl

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,35] := hm 23 17 _ rfl

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-9,-31] := hm 24 0 _ rfl

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-111] := hm 24 3 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-112] := hm 24 4 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-113] := hm 24 5 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-114] := hm 24 6 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-110] := hm 25 3 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-111] := hm 25 4 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-112] := hm 25 5 _ rfl

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-113] := hm 25 6 _ rfl

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,41] := hm 25 8 _ rfl

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-1,-41] := hm 25 9 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,37] := hm 25 14 _ rfl

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,35] := hm 25 17 _ rfl

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-9,-33] := hm 25 21 _ rfl

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-116] := hm 26 0 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-117] := hm 26 1 _ rfl

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-118] := hm 26 2 _ rfl

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-119] := hm 26 3 _ rfl

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-115] := hm 27 0 _ rfl

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-116] := hm 27 1 _ rfl

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-117] := hm 27 2 _ rfl

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-118] := hm 27 3 _ rfl

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-1,-43] := hm 27 6 _ rfl

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-3,-41] := hm 27 9 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-5,-39] := hm 27 12 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-7,-37] := hm 27 15 _ rfl

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-9,-35] := hm 27 18 _ rfl

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-121] := hm 27 21 _ rfl

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-122] := hm 27 22 _ rfl

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-123] := hm 27 23 _ rfl

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-124] := hm 28 0 _ rfl

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-120] := hm 28 3 _ rfl

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-120] := hm 28 9 _ rfl

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-120] := hm 28 15 _ rfl

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,3] := hm 29 1 _ rfl

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-3,-43] := hm 29 3 _ rfl

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,5] := hm 29 4 _ rfl

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,41] := hm 29 5 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-5,-41] := hm 29 6 _ rfl

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,39] := hm 29 8 _ rfl

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-7,-39] := hm 29 9 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,37] := hm 29 11 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-9,-37] := hm 29 12 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-126] := hm 29 15 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-127] := hm 29 16 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-128] := hm 29 17 _ rfl

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,42,125,127,128] := hm 29 19 _ rfl

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,8,125,126,128] := hm 29 23 _ rfl

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-125] := hm 30 6 _ rfl

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-126] := hm 30 7 _ rfl

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-127] := hm 30 8 _ rfl

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,5] := hm 30 9 _ rfl

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-5,-43] := hm 30 11 _ rfl

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,41] := hm 30 13 _ rfl

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-7,-41] := hm 30 14 _ rfl

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,39] := hm 30 16 _ rfl

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-9,-39] := hm 30 17 _ rfl

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,6,130,131] := hm 30 18 _ rfl

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44,-130] := hm 30 20 _ rfl

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44,-131] := hm 30 21 _ rfl

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,8,129,131] := hm 30 22 _ rfl

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-129] := hm 31 4 _ rfl

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-130] := hm 31 5 _ rfl

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,7] := hm 31 6 _ rfl

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-7,-43] := hm 31 8 _ rfl

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,41] := hm 31 10 _ rfl

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-9,-41] := hm 31 11 _ rfl

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,8,133] := hm 31 12 _ rfl

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44,-133] := hm 31 14 _ rfl

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-42,-132] := hm 31 17 _ rfl

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-9,-43] := hm 31 20 _ rfl

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h8 hm _s0 v0

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h24 hm _s0 v0

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h28 hm v0 _s0

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h40 hm v0 _s0

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,47,48] := by
  intro v0 v1 v2
  have _s0 : ¬p 44 := fun arg => h772 hm arg
  have _s1 : ¬p 48 := fun arg => h773 hm arg
  exact h42 hm _s0 v0 v1 v2 _s1

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h770 hm arg)
  exact h45 hm v0 _s0 _s1

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h50 hm v0 _s0 v1

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h770 hm arg)
  exact h53 hm v0 v1 _s0

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h56 hm _s0 v0 v1

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-51] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h59 hm v0 _s0 v1

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h62 hm v0 _s0 v1

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h770 hm arg)
  exact h68 hm v0 v1 _s0

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h71 hm _s0 v0 v1

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h72 hm _s0 v0 v1

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-53] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h79 hm v0 _s0 v1

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-54] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h80 hm v0 _s0 v1

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h83 hm v0 _s0 v1

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h770 hm arg)
  exact h92 hm v0 v1 _s0

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h95 hm _s0 v0 v1

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h96 hm _s0 v0 v1

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h97 hm _s0 v0 v1

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-56] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-57] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-58] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h770 hm arg)
  exact h127 hm v0 _s0 _s1

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 63 := Classical.byContradiction (fun arg => h795 hm arg)
  exact h133 hm _s0 v0 _s1

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 63 := Classical.byContradiction (fun arg => h795 hm arg)
  exact h139 hm v0 v1 _s0

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 63 := Classical.byContradiction (fun arg => h795 hm arg)
  exact h145 hm v0 v1 _s0

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 63 := Classical.byContradiction (fun arg => h795 hm arg)
  exact h151 hm v0 v1 _s0

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h154 hm _s0 _s1 v0

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 59 := fun arg => h803 hm arg
  exact h794 hm _s0 v0

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h155 hm _s0 _s1 v0

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h156 hm _s0 _s1 v0

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h157 hm _s0 _s1 v0

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h804 hm arg
  exact h162 hm v0 _s0

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h172 hm v0 _s0 v1

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,22,67,68,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h809 hm arg
  exact h174 hm v0 v1 _s0 v2 v3 v4

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h176 hm _s0 v0 v1

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h177 hm _s0 v0 v1

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h178 hm _s0 v0 v1

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,6,65,68,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h809 hm arg
  exact h185 hm v0 v1 v2 _s0 v3 v4

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,18,65,68,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h809 hm arg
  exact h186 hm v0 v1 v2 _s0 v3 v4

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,8,65,67,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h809 hm arg
  exact h191 hm v0 v1 v2 _s0 v3 v4

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,16,65,67,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h809 hm arg
  exact h192 hm v0 v1 v2 _s0 v3 v4

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,14,65,67,68] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h809 hm arg
  exact h198 hm v0 v1 v2 _s0 v3 v4

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-65] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h199 hm _s0 v0 v1

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-67] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h201 hm _s0 v0 v1

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-68] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h202 hm _s0 v0 v1

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h205 hm v0 _s0 v1

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h804 hm arg
  exact h210 hm v0 _s0

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h217 hm v0 _s0 v1

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,24,71,73,74] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h824 hm arg
  exact h219 hm v0 v1 v2 _s0 v3 v4

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h220 hm _s0 v0 v1

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h222 hm _s0 v0 v1

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h223 hm _s0 v0 v1

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,4,70,73,74] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h824 hm arg
  exact h224 hm v0 v1 v2 _s0 v3 v4

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,70,73,74] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h824 hm arg
  exact h225 hm v0 v1 v2 _s0 v3 v4

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,8,70,71,74] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h824 hm arg
  exact h236 hm v0 v1 v2 v3 _s0 v4

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,18,70,71,74] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h824 hm arg
  exact h237 hm v0 v1 v2 v3 _s0 v4

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,16,70,71,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h824 hm arg
  exact h243 hm v0 v1 v2 v3 _s0 v4

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-70] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-71] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-73] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h250 hm v0 _s0 v1

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h804 hm arg
  exact h258 hm v0 _s0

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h262 hm v0 _s0 v1

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,26,76,77,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h839 hm arg
  exact h264 hm v0 v1 v2 v3 _s0 v4

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h265 hm _s0 v0 v1

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h266 hm _s0 v0 v1

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h268 hm _s0 v0 v1

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,4,75,77,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h839 hm arg
  exact h269 hm v0 v1 v2 v3 _s0 v4

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,24,75,77,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h839 hm arg
  exact h270 hm v0 v1 v2 v3 _s0 v4

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,6,75,76,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h839 hm arg
  exact h275 hm v0 v1 v2 v3 _s0 v4

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,22,75,76,79] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h839 hm arg
  exact h276 hm v0 v1 v2 v3 _s0 v4

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,18,75,76,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h839 hm arg
  exact h288 hm v0 v1 v2 v3 v4 _s0

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-75] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h289 hm _s0 v0 v1

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-76] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h290 hm _s0 v0 v1

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-77] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h291 hm _s0 v0 v1

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h295 hm v0 _s0 v1

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h804 hm arg
  exact h306 hm v0 _s0

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,28,81,82,83] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 83 := fun arg => h854 hm arg
  exact h309 hm v0 v1 v2 v3 v4 _s0

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h310 hm _s0 v0 v1

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h311 hm _s0 v0 v1

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h312 hm _s0 v0 v1

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,4,80,82,83] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 83 := fun arg => h854 hm arg
  exact h314 hm v0 v1 v2 v3 v4 _s0

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,26,80,82,83] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 83 := fun arg => h854 hm arg
  exact h315 hm v0 v1 v2 v3 v4 _s0

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,6,80,81,83] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 83 := fun arg => h854 hm arg
  exact h320 hm v0 v1 v2 v3 v4 _s0

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,24,80,81,83] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 83 := fun arg => h854 hm arg
  exact h321 hm v0 v1 v2 v3 v4 _s0

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,8,80,81,82] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 83 := fun arg => h854 hm arg
  exact h326 hm v0 v1 v2 v3 v4 _s0

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,22,80,81,82] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 83 := fun arg => h854 hm arg
  exact h327 hm v0 v1 v2 v3 v4 _s0

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h340 hm v0 _s0 v1

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h352 hm v0 _s0 v1

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h355 hm _s0 v0 v1

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h356 hm _s0 v0 v1

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h357 hm _s0 v0 v1

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h358 hm _s0 v0 v1

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-85] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h379 hm _s0 v0 v1

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-86] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h380 hm _s0 v0 v1

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-87] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h381 hm _s0 v0 v1

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-88] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h382 hm _s0 v0 v1

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h385 hm v0 _s0 v1

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h397 hm v0 _s0 v1

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h400 hm _s0 v0 v1

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h402 hm _s0 v0 v1

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h403 hm _s0 v0 v1

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-90] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h424 hm _s0 v0 v1

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-91] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-92] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-93] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h427 hm _s0 v0 v1

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h430 hm v0 _s0 v1

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-25] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h442 hm v0 _s0 v1

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h445 hm _s0 v0 v1

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h446 hm _s0 v0 v1

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h447 hm _s0 v0 v1

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h448 hm _s0 v0 v1

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-95] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h469 hm _s0 v0 v1

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-96] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h470 hm _s0 v0 v1

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-97] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h471 hm _s0 v0 v1

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-98] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h472 hm _s0 v0 v1

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h475 hm v0 _s0 v1

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-27] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h487 hm v0 _s0 v1

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h490 hm _s0 v0 v1

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h492 hm _s0 v0 v1

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h493 hm _s0 v0 v1

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-100] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h514 hm _s0 v0 v1

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-101] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h515 hm _s0 v0 v1

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-102] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h516 hm _s0 v0 v1

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-103] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h517 hm _s0 v0 v1

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h520 hm v0 _s0 v1

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-29] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h532 hm v0 _s0 v1

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h535 hm _s0 v0 v1

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h536 hm _s0 v0 v1

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-108] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h537 hm _s0 v0 v1

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h538 hm _s0 v0 v1

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-105] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h559 hm _s0 v0 v1

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-106] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h560 hm _s0 v0 v1

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-107] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h561 hm _s0 v0 v1

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-108] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h562 hm _s0 v0 v1

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h565 hm v0 _s0 v1

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-31] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h577 hm v0 _s0 v1

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-111] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h580 hm _s0 v0 v1

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-112] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h581 hm _s0 v0 v1

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-113] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h582 hm _s0 v0 v1

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-114] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h583 hm _s0 v0 v1

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-110] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h604 hm _s0 v0 v1

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-111] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h605 hm _s0 v0 v1

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-112] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h606 hm _s0 v0 v1

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-113] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h607 hm _s0 v0 v1

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-41] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  exact h610 hm v0 _s0 v1

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-33] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h622 hm v0 _s0 v1

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-116] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h625 hm _s0 v0 v1

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-117] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h626 hm _s0 v0 v1

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-118] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h627 hm _s0 v0 v1

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-119] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h628 hm _s0 v0 v1

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-115] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h649 hm _s0 v0 v1

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-116] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h650 hm _s0 v0 v1

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-117] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h651 hm _s0 v0 v1

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-118] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h652 hm _s0 v0 v1

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h768 hm arg)
  have _s1 : p 42 := Classical.byContradiction (fun arg => h771 hm arg)
  exact h655 hm v0 _s0 _s1

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-35] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h667 hm v0 _s0 v1

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h670 hm _s0 _s1 v0

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h671 hm _s0 _s1 v0

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h672 hm _s0 _s1 v0

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h673 hm _s0 _s1 v0

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 123 := fun arg => h940 hm arg
  exact h936 hm _s0 v0

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h941 hm arg
  exact h20 hm v0 _s0

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h941 hm arg
  exact h474 hm v0 _s0

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h941 hm arg
  exact h522 hm v0 _s0

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h941 hm arg
  exact h570 hm v0 _s0

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h941 hm arg
  exact h618 hm v0 _s0

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42] := by
  intro v0 v1
  have _s0 : p 119 := Classical.byContradiction (fun arg => h935 hm arg)
  exact h676 hm v0 v1 _s0

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40] := by
  intro v0 v1
  have _s0 : p 119 := Classical.byContradiction (fun arg => h935 hm arg)
  exact h682 hm v0 v1 _s0

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38] := by
  intro v0 v1
  have _s0 : p 119 := Classical.byContradiction (fun arg => h935 hm arg)
  exact h688 hm v0 v1 _s0

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-3] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h771 hm arg)
  exact h700 hm v0 v1 _s0

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-37] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h709 hm v0 _s0 v1

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-126] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h712 hm v0 _s0 v1

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-127] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h713 hm v0 _s0 v1

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-128] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h714 hm v0 _s0 v1

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-125] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h727 hm _s0 v0 v1

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-126] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h728 hm _s0 v0 v1

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-127] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h729 hm _s0 v0 v1

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-5] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h771 hm arg)
  exact h732 hm v0 v1 _s0

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-39] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h738 hm v0 _s0 v1

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-130] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h741 hm v0 _s0 v1

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-131] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h742 hm v0 _s0 v1

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-129] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h749 hm _s0 v0 v1

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-130] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h750 hm _s0 v0 v1

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-7] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h771 hm arg)
  exact h753 hm v0 v1 _s0

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-41] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  exact h756 hm v0 _s0 v1

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-133] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h759 hm v0 _s0 v1

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-132] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h762 hm _s0 v0 v1

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h769 hm arg)
  have _s1 : p 42 := Classical.byContradiction (fun arg => h771 hm arg)
  exact h765 hm v0 _s0 _s1

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-7,-133] := by
  intro v0 v1 v2
  have _s0 : ¬p 120 := fun arg => h937 hm arg
  have _s1 : ¬p 122 := fun arg => h939 hm arg
  have _s2 : ¬p 121 := fun arg => h938 hm arg
  have _s3 : ¬p 36 := fun arg => h664 hm _s1 v1 arg
  have _s4 : ¬p 127 := fun arg => h708 hm arg _s3
  have _s5 : p 40 := Classical.byContradiction (fun arg => h755 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h658 hm _s0 arg _s5
  have _s7 : ¬p 124 := fun arg => h698 hm arg _s6
  have _s8 : ¬p 7 := fun arg => h966 hm arg v2
  have _s9 : ¬p 4 := fun arg => h661 hm _s2 arg v0
  have _s10 : p 126 := Classical.byContradiction (fun arg => h706 hm arg v1 v0)
  have _s11 : ¬p 125 := fun arg => h701 hm arg _s9
  exact h720 hm _s10 _s8 _s7 _s11 _s4

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,-133] := by
  intro v0 v1
  have _s0 : ¬p 120 := fun arg => h937 hm arg
  have _s1 : ¬p 122 := fun arg => h939 hm arg
  have _s2 : p 40 := Classical.byContradiction (fun arg => h755 hm v1 arg)
  have _s3 : ¬p 2 := fun arg => h658 hm _s0 arg _s2
  have _s4 : ¬p 124 := fun arg => h698 hm arg _s3
  have _s5 : ¬p 7 := fun arg => h966 hm arg v1
  have _s6 : p 6 := Classical.byContradiction (fun arg => h751 hm v0 arg)
  have _s7 : ¬p 41 := fun arg => h967 hm arg v0
  have _s8 : ¬p 36 := fun arg => h664 hm _s1 _s6 arg
  have _s9 : p 129 := Classical.byContradiction (fun arg => h735 hm arg _s6 _s2)
  have _s10 : ¬p 127 := fun arg => h708 hm arg _s8
  have _s11 : ¬p 38 := fun arg => h969 hm arg _s6 v1
  have _s12 : ¬p 126 := fun arg => h705 hm arg _s11
  have _s13 : ¬p 130 := fun arg => h737 hm arg _s11
  have _s14 : ¬p 125 := fun arg => h716 hm arg _s7 _s4 _s12 _s10
  have _s15 : p 128 := Classical.byContradiction (fun arg => h743 hm _s9 _s5 arg _s13)
  have _s16 : ¬p 4 := fun arg => h703 hm _s14 arg _s2
  exact h730 hm _s15 _s16

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133] := by
  intro v0
  have _s0 : ¬p 120 := fun arg => h937 hm arg
  have _s1 : ¬p 61 := fun arg => h806 hm arg
  have _s2 : p 40 := Classical.byContradiction (fun arg => h755 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h658 hm _s0 arg _s2
  have _s4 : ¬p 45 := fun arg => h30 hm arg _s3
  have _s5 : ¬p 53 := fun arg => h63 hm arg _s3
  have _s6 : ¬p 131 := fun arg => h970 hm arg v0
  have _s7 : ¬p 6 := fun arg => h964 hm _s6 arg
  have _s8 : ¬p 47 := fun arg => h36 hm arg _s7
  have _s9 : p 46 := Classical.byContradiction (fun arg => h774 hm _s4 arg _s8)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h33 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h34 hm _s9 arg
  have _s12 : p 54 := Classical.byContradiction (fun arg => h781 hm arg _s10)
  have _s13 : ¬p 14 := fun arg => h121 hm _s1 _s10 arg
  have _s14 : p 52 := Classical.byContradiction (fun arg => h77 hm _s12 _s11 arg _s5)
  exact h61 hm _s14 _s13

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 132 := fun arg => h971 hm arg
  exact h965 hm _s0 v0

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h972 hm arg
  exact h23 hm v0 _s0

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h972 hm arg
  exact h609 hm v0 _s0

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h972 hm arg
  exact h702 hm v0 _s0

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h972 hm arg
  exact h734 hm v0 _s0

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,131] := by
  intro v0 v1
  have _s0 : ¬p 129 := fun arg => h976 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h34 hm v0 arg
  have _s3 : p 128 := Classical.byContradiction (fun arg => h958 hm arg _s1)
  exact h739 hm _s3 _s2 _s0 v1

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,7] := by
  intro v0 v1
  have _s0 : ¬p 60 := fun arg => h805 hm arg
  have _s1 : ¬p 58 := fun arg => h90 hm arg v1
  have _s2 : ¬p 47 := fun arg => h36 hm arg v1
  have _s3 : p 45 := Classical.byContradiction (fun arg => h774 hm arg v0 _s2)
  have _s4 : p 2 := Classical.byContradiction (fun arg => h30 hm _s3 arg)
  have _s5 : ¬p 3 := fun arg => h31 hm _s3 arg
  have _s6 : p 51 := Classical.byContradiction (fun arg => h777 hm arg _s4)
  have _s7 : ¬p 16 := fun arg => h118 hm _s0 _s4 arg
  have _s8 : p 50 := Classical.byContradiction (fun arg => h57 hm _s6 _s5 arg)
  have _s9 : ¬p 55 := fun arg => h82 hm arg _s7
  have _s10 : p 12 := Classical.byContradiction (fun arg => h49 hm _s8 arg)
  have _s11 : p 53 := Classical.byContradiction (fun arg => h65 hm arg _s4 _s10)
  have _s12 : ¬p 5 := fun arg => h785 hm arg _s11
  have _s13 : ¬p 4 := fun arg => h35 hm v0 arg _s12
  have _s14 : ¬p 54 := fun arg => h66 hm arg _s13
  have _s15 : ¬p 57 := fun arg => h87 hm arg _s13
  have _s16 : p 52 := Classical.byContradiction (fun arg => h73 hm _s11 _s5 arg _s14)
  have _s17 : ¬p 56 := fun arg => h98 hm arg _s5 _s9 _s15 _s1
  have _s18 : p 14 := Classical.byContradiction (fun arg => h61 hm _s16 arg)
  exact h86 hm _s17 _s4 _s18

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 121 := fun arg => h938 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s2 : p 130 := Classical.byContradiction (fun arg => h977 hm v0 arg)
  have _s3 : ¬p 38 := fun arg => h661 hm _s0 _s1 arg
  exact h737 hm _s2 _s3

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h979 hm arg
  exact h978 hm _s0 v0

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h980 hm arg)
  exact h787 hm v0 _s0

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h980 hm arg)
  have _s1 : ¬p 62 := fun arg => h807 hm arg
  exact h124 hm _s1 _s0 v0

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h980 hm arg)
  have _s1 : ¬p 122 := fun arg => h939 hm arg
  exact h664 hm _s1 _s0 v0

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h980 hm arg)
  exact h964 hm v0 _s0

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 58 := Classical.byContradiction (fun arg => h981 hm arg)
  exact h790 hm v0 _s0

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h982 hm arg
  exact h9 hm v0 _s0

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h982 hm arg
  exact h49 hm v0 _s0

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h982 hm arg
  exact h64 hm v0 _s0

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h982 hm arg
  exact h88 hm v0 _s0

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h982 hm arg
  exact h171 hm v0 _s0

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h983 hm arg
  exact h21 hm v0 _s0

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h983 hm arg
  exact h519 hm v0 _s0

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h983 hm arg
  exact h567 hm v0 _s0

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h983 hm arg
  exact h615 hm v0 _s0

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h983 hm arg
  exact h708 hm v0 _s0

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 131 := Classical.byContradiction (fun arg => h984 hm arg)
  have _s1 : ¬p 132 := fun arg => h971 hm arg
  exact h757 hm _s0 v0 _s1

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h996 hm arg)
  exact h37 hm v0 _s0

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h996 hm arg)
  exact h791 hm _s0 v0

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h996 hm arg)
  exact h792 hm _s0 v0

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : ¬p 47 := fun arg => h997 hm arg
  have _s1 : ¬p 46 := fun arg => h979 hm arg
  exact h774 hm v0 _s1 _s0

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 55 := fun arg => h998 hm arg
  exact h786 hm _s0 v0

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h30 hm _s0 v0

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h31 hm _s0 v0

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1001 hm arg
  exact h165 hm v0 _s0

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1001 hm arg
  exact h213 hm v0 _s0

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1001 hm arg
  exact h261 hm v0 _s0

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1002 hm arg)
  exact h777 hm v0 _s0

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1002 hm arg)
  exact h950 hm v0 _s0

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1002 hm arg)
  have _s1 : ¬p 56 := fun arg => h999 hm arg
  exact h86 hm _s1 _s0 v0

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 51 := Classical.byContradiction (fun arg => h1007 hm arg)
  have _s1 : ¬p 3 := fun arg => h1003 hm arg
  have _s2 : ¬p 50 := fun arg => h987 hm arg
  exact h57 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1010 hm)

theorem decoded : (numeric data).relabel (decode 4 16) = specification 4 16 [] := by rfl

theorem covered : (specification 4 16 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 16) unsat

#print axioms covered

end Green28R06.Pair04x16

