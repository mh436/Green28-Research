import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x12

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [2],
   [12],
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
   [14],
   [38],
   [-39,1]]

private def chunk1 : List (List Int) :=
  [[-39,-2],
   [39,-1,2],
   [-40,3],
   [-40,-4],
   [40,-3,4],
   [-41,5],
   [-41,-6],
   [41,-5,6],
   [-42,7],
   [-42,-8],
   [42,-7,8],
   [-43,9],
   [-43,-10],
   [43,-9,10],
   [-44,11],
   [-44,-12],
   [44,-11,12],
   [39,40,41,42,43,44],
   [-45,1],
   [-45,13],
   [45,-1,-13],
   [-45,2],
   [-45,14],
   [-46,1]]

private def chunk2 : List (List Int) :=
  [[-46,15],
   [46,-1,-15],
   [-47,3],
   [-47,13],
   [47,-3,-13],
   [-46,2,47],
   [-46,16,47],
   [-2,-16,-47],
   [-47,4,46],
   [-47,14,46],
   [-4,-14,-46],
   [-48,1],
   [-48,17],
   [48,-1,-17],
   [-49,3],
   [-49,15],
   [49,-3,-15],
   [-50,5],
   [-50,13],
   [50,-5,-13],
   [-48,2,49,50],
   [-48,18,49,50],
   [-2,-18,-49],
   [-2,-18,-50]]

private def chunk3 : List (List Int) :=
  [[-49,4,48,50],
   [-49,16,48,50],
   [-4,-16,-48],
   [-4,-16,-50],
   [-50,6,48,49],
   [-50,14,48,49],
   [-6,-14,-48],
   [-6,-14,-49],
   [-51,1],
   [-51,19],
   [51,-1,-19],
   [-52,3],
   [-52,17],
   [52,-3,-17],
   [-53,5],
   [-53,15],
   [53,-5,-15],
   [-54,7],
   [-54,13],
   [54,-7,-13],
   [-51,2,52,53,54],
   [-51,20,52,53,54],
   [-2,-20,-52],
   [-2,-20,-53]]

private def chunk4 : List (List Int) :=
  [[-2,-20,-54],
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
   [-55,1],
   [-55,21],
   [55,-1,-21],
   [-56,3],
   [-56,19],
   [56,-3,-19],
   [-57,5],
   [-57,17]]

private def chunk5 : List (List Int) :=
  [[57,-5,-17],
   [-58,7],
   [-58,15],
   [58,-7,-15],
   [-59,9],
   [-59,13],
   [59,-9,-13],
   [-55,2,56,57,58,59],
   [-55,22,56,57,58,59],
   [-2,-22,-56],
   [-2,-22,-57],
   [-2,-22,-58],
   [-2,-22,-59],
   [-56,4,55,57,58,59],
   [-56,20,55,57,58,59],
   [-4,-20,-55],
   [-4,-20,-57],
   [-4,-20,-58],
   [-4,-20,-59],
   [-57,6,55,56,58,59],
   [-57,18,55,56,58,59],
   [-6,-18,-55],
   [-6,-18,-56],
   [-6,-18,-58]]

private def chunk6 : List (List Int) :=
  [[-6,-18,-59],
   [-58,8,55,56,57,59],
   [-58,16,55,56,57,59],
   [-8,-16,-55],
   [-8,-16,-56],
   [-8,-16,-57],
   [-8,-16,-59],
   [-59,10,55,56,57,58],
   [-59,14,55,56,57,58],
   [-10,-14,-55],
   [-10,-14,-56],
   [-10,-14,-57],
   [-10,-14,-58],
   [-60,1],
   [-60,23],
   [60,-1,-23],
   [-61,3],
   [-61,21],
   [61,-3,-21],
   [-62,5],
   [-62,19],
   [62,-5,-19],
   [-63,7],
   [-63,17]]

private def chunk7 : List (List Int) :=
  [[63,-7,-17],
   [-64,9],
   [-64,15],
   [64,-9,-15],
   [-65,11],
   [-65,13],
   [65,-11,-13],
   [-60,2,61,62,63,64,65],
   [-60,24,61,62,63,64,65],
   [-2,-24,-61],
   [-2,-24,-62],
   [-2,-24,-63],
   [-2,-24,-64],
   [-2,-24,-65],
   [-61,4,60,62,63,64,65],
   [-61,22,60,62,63,64,65],
   [-4,-22,-60],
   [-4,-22,-62],
   [-4,-22,-63],
   [-4,-22,-64],
   [-4,-22,-65],
   [-62,6,60,61,63,64,65],
   [-62,20,60,61,63,64,65],
   [-6,-20,-60]]

private def chunk8 : List (List Int) :=
  [[-6,-20,-61],
   [-6,-20,-63],
   [-6,-20,-64],
   [-6,-20,-65],
   [-63,8,60,61,62,64,65],
   [-63,18,60,61,62,64,65],
   [-8,-18,-60],
   [-8,-18,-61],
   [-8,-18,-62],
   [-8,-18,-64],
   [-8,-18,-65],
   [-64,10,60,61,62,63,65],
   [-64,16,60,61,62,63,65],
   [-10,-16,-60],
   [-10,-16,-61],
   [-10,-16,-62],
   [-10,-16,-63],
   [-10,-16,-65],
   [-65,12,60,61,62,63,64],
   [-65,14,60,61,62,63,64],
   [-12,-14,-60],
   [-12,-14,-61],
   [-12,-14,-62],
   [-12,-14,-63]]

private def chunk9 : List (List Int) :=
  [[-12,-14,-64],
   [-66,1],
   [-66,25],
   [66,-1,-25],
   [-67,3],
   [-67,23],
   [67,-3,-23],
   [-68,5],
   [-68,21],
   [68,-5,-21],
   [-69,7],
   [-69,19],
   [69,-7,-19],
   [-70,9],
   [-70,17],
   [70,-9,-17],
   [-71,11],
   [-71,15],
   [71,-11,-15],
   [-66,2,67,68,69,70,71],
   [-66,26,67,68,69,70,71],
   [-2,-26,-67],
   [-2,-26,-68],
   [-2,-26,-69]]

private def chunk10 : List (List Int) :=
  [[-2,-26,-70],
   [-2,-26,-71],
   [-67,4,66,68,69,70,71],
   [-67,24,66,68,69,70,71],
   [-4,-24,-66],
   [-4,-24,-68],
   [-4,-24,-69],
   [-4,-24,-70],
   [-4,-24,-71],
   [-68,6,66,67,69,70,71],
   [-68,22,66,67,69,70,71],
   [-6,-22,-66],
   [-6,-22,-67],
   [-6,-22,-69],
   [-6,-22,-70],
   [-6,-22,-71],
   [-69,8,66,67,68,70,71],
   [-69,20,66,67,68,70,71],
   [-8,-20,-66],
   [-8,-20,-67],
   [-8,-20,-68],
   [-8,-20,-70],
   [-8,-20,-71],
   [-70,10,66,67,68,69,71]]

private def chunk11 : List (List Int) :=
  [[-70,18,66,67,68,69,71],
   [-10,-18,-66],
   [-10,-18,-67],
   [-10,-18,-68],
   [-10,-18,-69],
   [-10,-18,-71],
   [-71,12,66,67,68,69,70],
   [-71,16,66,67,68,69,70],
   [-12,-16,-66],
   [-12,-16,-67],
   [-12,-16,-68],
   [-12,-16,-69],
   [-12,-16,-70],
   [-72,1],
   [-72,27],
   [72,-1,-27],
   [-73,3],
   [-73,25],
   [73,-3,-25],
   [-74,5],
   [-74,23],
   [74,-5,-23],
   [-75,7],
   [-75,21]]

private def chunk12 : List (List Int) :=
  [[75,-7,-21],
   [-76,9],
   [-76,19],
   [76,-9,-19],
   [-77,11],
   [-77,17],
   [77,-11,-17],
   [-72,2,73,74,75,76,77],
   [-72,28,73,74,75,76,77],
   [-2,-28,-73],
   [-2,-28,-74],
   [-2,-28,-75],
   [-2,-28,-76],
   [-2,-28,-77],
   [-73,4,72,74,75,76,77],
   [-73,26,72,74,75,76,77],
   [-4,-26,-72],
   [-4,-26,-74],
   [-4,-26,-75],
   [-4,-26,-76],
   [-4,-26,-77],
   [-74,6,72,73,75,76,77],
   [-74,24,72,73,75,76,77],
   [-6,-24,-72]]

private def chunk13 : List (List Int) :=
  [[-6,-24,-73],
   [-6,-24,-75],
   [-6,-24,-76],
   [-6,-24,-77],
   [-75,8,72,73,74,76,77],
   [-75,22,72,73,74,76,77],
   [-8,-22,-72],
   [-8,-22,-73],
   [-8,-22,-74],
   [-8,-22,-76],
   [-8,-22,-77],
   [-76,10,72,73,74,75,77],
   [-76,20,72,73,74,75,77],
   [-10,-20,-72],
   [-10,-20,-73],
   [-10,-20,-74],
   [-10,-20,-75],
   [-10,-20,-77],
   [-77,12,72,73,74,75,76],
   [-77,18,72,73,74,75,76],
   [-12,-18,-72],
   [-12,-18,-73],
   [-12,-18,-74],
   [-12,-18,-75]]

private def chunk14 : List (List Int) :=
  [[-12,-18,-76],
   [-78,1],
   [-78,29],
   [78,-1,-29],
   [-79,3],
   [-79,27],
   [79,-3,-27],
   [-80,5],
   [-80,25],
   [80,-5,-25],
   [-81,7],
   [-81,23],
   [81,-7,-23],
   [-82,9],
   [-82,21],
   [82,-9,-21],
   [-83,11],
   [-83,19],
   [83,-11,-19],
   [-78,2,79,80,81,82,83],
   [-78,30,79,80,81,82,83],
   [-2,-30,-79],
   [-2,-30,-80],
   [-2,-30,-81]]

private def chunk15 : List (List Int) :=
  [[-2,-30,-82],
   [-2,-30,-83],
   [-79,4,78,80,81,82,83],
   [-79,28,78,80,81,82,83],
   [-4,-28,-78],
   [-4,-28,-80],
   [-4,-28,-81],
   [-4,-28,-82],
   [-4,-28,-83],
   [-80,6,78,79,81,82,83],
   [-80,26,78,79,81,82,83],
   [-6,-26,-78],
   [-6,-26,-79],
   [-6,-26,-81],
   [-6,-26,-82],
   [-6,-26,-83],
   [-81,8,78,79,80,82,83],
   [-81,24,78,79,80,82,83],
   [-8,-24,-78],
   [-8,-24,-79],
   [-8,-24,-80],
   [-8,-24,-82],
   [-8,-24,-83],
   [-82,10,78,79,80,81,83]]

private def chunk16 : List (List Int) :=
  [[-82,22,78,79,80,81,83],
   [-10,-22,-78],
   [-10,-22,-79],
   [-10,-22,-80],
   [-10,-22,-81],
   [-10,-22,-83],
   [-83,12,78,79,80,81,82],
   [-83,20,78,79,80,81,82],
   [-12,-20,-78],
   [-12,-20,-79],
   [-12,-20,-80],
   [-12,-20,-81],
   [-12,-20,-82],
   [-84,1],
   [-84,31],
   [84,-1,-31],
   [-85,3],
   [-85,29],
   [85,-3,-29],
   [-86,5],
   [-86,27],
   [86,-5,-27],
   [-87,7],
   [-87,25]]

private def chunk17 : List (List Int) :=
  [[87,-7,-25],
   [-88,9],
   [-88,23],
   [88,-9,-23],
   [-89,11],
   [-89,21],
   [89,-11,-21],
   [-84,2,85,86,87,88,89],
   [-84,32,85,86,87,88,89],
   [-2,-32,-85],
   [-2,-32,-86],
   [-2,-32,-87],
   [-2,-32,-88],
   [-2,-32,-89],
   [-85,4,84,86,87,88,89],
   [-85,30,84,86,87,88,89],
   [-4,-30,-84],
   [-4,-30,-86],
   [-4,-30,-87],
   [-4,-30,-88],
   [-4,-30,-89],
   [-86,6,84,85,87,88,89],
   [-86,28,84,85,87,88,89],
   [-6,-28,-84]]

private def chunk18 : List (List Int) :=
  [[-6,-28,-85],
   [-6,-28,-87],
   [-6,-28,-88],
   [-6,-28,-89],
   [-87,8,84,85,86,88,89],
   [-87,26,84,85,86,88,89],
   [-8,-26,-84],
   [-8,-26,-85],
   [-8,-26,-86],
   [-8,-26,-88],
   [-8,-26,-89],
   [-88,10,84,85,86,87,89],
   [-88,24,84,85,86,87,89],
   [-10,-24,-84],
   [-10,-24,-85],
   [-10,-24,-86],
   [-10,-24,-87],
   [-10,-24,-89],
   [-89,12,84,85,86,87,88],
   [-89,22,84,85,86,87,88],
   [-12,-22,-84],
   [-12,-22,-85],
   [-12,-22,-86],
   [-12,-22,-87]]

private def chunk19 : List (List Int) :=
  [[-12,-22,-88],
   [-90,1],
   [-90,33],
   [90,-1,-33],
   [-91,3],
   [-91,31],
   [91,-3,-31],
   [-92,5],
   [-92,29],
   [92,-5,-29],
   [-93,7],
   [-93,27],
   [93,-7,-27],
   [-94,9],
   [-94,25],
   [94,-9,-25],
   [-95,11],
   [-95,23],
   [95,-11,-23],
   [-90,2,91,92,93,94,95],
   [-90,34,91,92,93,94,95],
   [-2,-34,-91],
   [-2,-34,-92],
   [-2,-34,-93]]

private def chunk20 : List (List Int) :=
  [[-2,-34,-94],
   [-2,-34,-95],
   [-91,4,90,92,93,94,95],
   [-91,32,90,92,93,94,95],
   [-4,-32,-90],
   [-4,-32,-92],
   [-4,-32,-93],
   [-4,-32,-94],
   [-4,-32,-95],
   [-92,6,90,91,93,94,95],
   [-92,30,90,91,93,94,95],
   [-6,-30,-90],
   [-6,-30,-91],
   [-6,-30,-93],
   [-6,-30,-94],
   [-6,-30,-95],
   [-93,8,90,91,92,94,95],
   [-93,28,90,91,92,94,95],
   [-8,-28,-90],
   [-8,-28,-91],
   [-8,-28,-92],
   [-8,-28,-94],
   [-8,-28,-95],
   [-94,10,90,91,92,93,95]]

private def chunk21 : List (List Int) :=
  [[-94,26,90,91,92,93,95],
   [-10,-26,-90],
   [-10,-26,-91],
   [-10,-26,-92],
   [-10,-26,-93],
   [-10,-26,-95],
   [-95,12,90,91,92,93,94],
   [-95,24,90,91,92,93,94],
   [-12,-24,-90],
   [-12,-24,-91],
   [-12,-24,-92],
   [-12,-24,-93],
   [-12,-24,-94],
   [-96,1],
   [-96,35],
   [96,-1,-35],
   [-97,3],
   [-97,33],
   [97,-3,-33],
   [-98,5],
   [-98,31],
   [98,-5,-31],
   [-99,7],
   [-99,29]]

private def chunk22 : List (List Int) :=
  [[99,-7,-29],
   [-100,9],
   [-100,27],
   [100,-9,-27],
   [-101,11],
   [-101,25],
   [101,-11,-25],
   [-96,2,97,98,99,100,101],
   [-96,36,97,98,99,100,101],
   [-2,-36,-97],
   [-2,-36,-98],
   [-2,-36,-99],
   [-2,-36,-100],
   [-2,-36,-101],
   [-97,4,96,98,99,100,101],
   [-97,34,96,98,99,100,101],
   [-4,-34,-96],
   [-4,-34,-98],
   [-4,-34,-99],
   [-4,-34,-100],
   [-4,-34,-101],
   [-98,6,96,97,99,100,101],
   [-98,32,96,97,99,100,101],
   [-6,-32,-96]]

private def chunk23 : List (List Int) :=
  [[-6,-32,-97],
   [-6,-32,-99],
   [-6,-32,-100],
   [-6,-32,-101],
   [-99,8,96,97,98,100,101],
   [-99,30,96,97,98,100,101],
   [-8,-30,-96],
   [-8,-30,-97],
   [-8,-30,-98],
   [-8,-30,-100],
   [-8,-30,-101],
   [-100,10,96,97,98,99,101],
   [-100,28,96,97,98,99,101],
   [-10,-28,-96],
   [-10,-28,-97],
   [-10,-28,-98],
   [-10,-28,-99],
   [-10,-28,-101],
   [-101,12,96,97,98,99,100],
   [-101,26,96,97,98,99,100],
   [-12,-26,-96],
   [-12,-26,-97],
   [-12,-26,-98],
   [-12,-26,-99]]

private def chunk24 : List (List Int) :=
  [[-12,-26,-100],
   [-102,1],
   [-102,37],
   [102,-1,-37],
   [-103,3],
   [-103,35],
   [103,-3,-35],
   [-104,5],
   [-104,33],
   [104,-5,-33],
   [-105,7],
   [-105,31],
   [105,-7,-31],
   [-106,9],
   [-106,29],
   [106,-9,-29],
   [-107,11],
   [-107,27],
   [107,-11,-27],
   [-102,2,103,104,105,106,107],
   [-102,38,103,104,105,106,107],
   [-2,-38,-103],
   [-2,-38,-104],
   [-2,-38,-105]]

private def chunk25 : List (List Int) :=
  [[-2,-38,-106],
   [-2,-38,-107],
   [-103,4,102,104,105,106,107],
   [-103,36,102,104,105,106,107],
   [-4,-36,-102],
   [-4,-36,-104],
   [-4,-36,-105],
   [-4,-36,-106],
   [-4,-36,-107],
   [-104,6,102,103,105,106,107],
   [-104,34,102,103,105,106,107],
   [-6,-34,-102],
   [-6,-34,-103],
   [-6,-34,-105],
   [-6,-34,-106],
   [-6,-34,-107],
   [-105,8,102,103,104,106,107],
   [-105,32,102,103,104,106,107],
   [-8,-32,-102],
   [-8,-32,-103],
   [-8,-32,-104],
   [-8,-32,-106],
   [-8,-32,-107],
   [-106,10,102,103,104,105,107]]

private def chunk26 : List (List Int) :=
  [[-106,30,102,103,104,105,107],
   [-10,-30,-102],
   [-10,-30,-103],
   [-10,-30,-104],
   [-10,-30,-105],
   [-10,-30,-107],
   [-107,12,102,103,104,105,106],
   [-107,28,102,103,104,105,106],
   [-12,-28,-102],
   [-12,-28,-103],
   [-12,-28,-104],
   [-12,-28,-105],
   [-12,-28,-106],
   [-108,3],
   [-108,37],
   [108,-3,-37],
   [-109,5],
   [-109,35],
   [109,-5,-35],
   [-110,7],
   [-110,33],
   [110,-7,-33],
   [-111,9],
   [-111,31]]

private def chunk27 : List (List Int) :=
  [[111,-9,-31],
   [-112,11],
   [-112,29],
   [112,-11,-29],
   [-108,4,109,110,111,112],
   [-108,38,109,110,111,112],
   [-4,-38,-109],
   [-4,-38,-110],
   [-4,-38,-111],
   [-4,-38,-112],
   [-109,6,108,110,111,112],
   [-109,36,108,110,111,112],
   [-6,-36,-108],
   [-6,-36,-110],
   [-6,-36,-111],
   [-6,-36,-112],
   [-110,8,108,109,111,112],
   [-110,34,108,109,111,112],
   [-8,-34,-108],
   [-8,-34,-109],
   [-8,-34,-111],
   [-8,-34,-112],
   [-111,10,108,109,110,112],
   [-111,32,108,109,110,112]]

private def chunk28 : List (List Int) :=
  [[-10,-32,-108],
   [-10,-32,-109],
   [-10,-32,-110],
   [-10,-32,-112],
   [-112,12,108,109,110,111],
   [-112,30,108,109,110,111],
   [-12,-30,-108],
   [-12,-30,-109],
   [-12,-30,-110],
   [-12,-30,-111],
   [-113,5],
   [-113,37],
   [113,-5,-37],
   [-114,7],
   [-114,35],
   [114,-7,-35],
   [-115,9],
   [-115,33],
   [115,-9,-33],
   [-116,11],
   [-116,31],
   [116,-11,-31],
   [-113,6,114,115,116],
   [-113,38,114,115,116]]

private def chunk29 : List (List Int) :=
  [[-6,-38,-114],
   [-6,-38,-115],
   [-6,-38,-116],
   [-114,8,113,115,116],
   [-114,36,113,115,116],
   [-8,-36,-113],
   [-8,-36,-115],
   [-8,-36,-116],
   [-115,10,113,114,116],
   [-115,34,113,114,116],
   [-10,-34,-113],
   [-10,-34,-114],
   [-10,-34,-116],
   [-116,12,113,114,115],
   [-116,32,113,114,115],
   [-12,-32,-113],
   [-12,-32,-114],
   [-12,-32,-115],
   [-117,7],
   [-117,37],
   [117,-7,-37],
   [-118,9],
   [-118,35],
   [118,-9,-35]]

private def chunk30 : List (List Int) :=
  [[-119,11],
   [-119,33],
   [119,-11,-33],
   [-117,8,118,119],
   [-117,38,118,119],
   [-8,-38,-118],
   [-8,-38,-119],
   [-118,10,117,119],
   [-118,36,117,119],
   [-10,-36,-117],
   [-10,-36,-119],
   [-119,12,117,118],
   [-119,34,117,118],
   [-12,-34,-117],
   [-12,-34,-118],
   [-120,9],
   [-120,37],
   [120,-9,-37],
   [-121,11],
   [-121,35],
   [121,-11,-35],
   [-120,10,121],
   [-120,38,121],
   [-10,-38,-121]]

private def chunk31 : List (List Int) :=
  [[-121,12,120],
   [-121,36,120],
   [-12,-36,-120],
   [-122,11],
   [-122,37],
   [122,-11,-37],
   [-122,12],
   [-122,38]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-2] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,3] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-4] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-3,4] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,5] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-6] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-5,6] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,7] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-8] := hm 1 9 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,9] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-10] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-9,10] := hm 1 13 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-12] := hm 1 15 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,40,41,42,43,44] := hm 1 17 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-13] := hm 1 20 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,15] := hm 2 0 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-15] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-3,-13] := hm 2 4 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-47] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,4,46] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-46] := hm 2 10 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,17] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-17] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,3] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3,-15] := hm 2 16 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-5,-13] := hm 2 19 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-49] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-50] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,4,48,50] := hm 3 0 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,6,48,49] := hm 3 4 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-48] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-49] := hm 3 7 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-19] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,3] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,17] := hm 3 12 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,15] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5,-15] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,7] := hm 3 17 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-7,-13] := hm 3 19 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,20,52,53,54] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-52] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-53] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-54] := hm 4 0 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-51] := hm 4 13 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-52] := hm 4 14 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-53] := hm 4 15 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,21] := hm 4 17 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-21] := hm 4 18 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,3] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,19] := hm 4 20 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,5] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,17] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-5,-17] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,7] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,15] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-7,-15] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,9] := hm 5 4 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-9,-13] := hm 5 6 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-56] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-57] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-58] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-59] := hm 5 12 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,6,55,56,58,59] := hm 5 19 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,10,55,56,57,58] := hm 6 7 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-55] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-56] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-57] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-58] := hm 6 12 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-1,-23] := hm 6 15 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-3,-21] := hm 6 18 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-5,-19] := hm 6 21 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-7,-17] := hm 7 0 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-9,-15] := hm 7 3 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-11,-13] := hm 7 6 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-61] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-62] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-63] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-64] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-65] := hm 7 13 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-65] := hm 7 20 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-65] := hm 8 3 _ rfl

private theorem h203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-65] := hm 8 10 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-65] := hm 8 17 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-60] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-61] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-62] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-63] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-64] := hm 9 0 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-1,-25] := hm 9 3 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,23] := hm 9 5 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,21] := hm 9 8 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,19] := hm 9 11 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,17] := hm 9 14 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-11,-15] := hm 9 18 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,26,67,68,69,70,71] := hm 9 20 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-68] := hm 9 22 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-69] := hm 9 23 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-70] := hm 10 0 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-71] := hm 10 1 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,6,66,67,69,70,71] := hm 10 9 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,22,66,67,69,70,71] := hm 10 10 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,66,67,68,70,71] := hm 10 16 _ rfl

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,20,66,67,68,70,71] := hm 10 17 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,10,66,67,68,69,71] := hm 10 23 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,18,66,67,68,69,71] := hm 11 0 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,16,66,67,68,69,70] := hm 11 7 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-66] := hm 11 8 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-68] := hm 11 10 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-69] := hm 11 11 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-70] := hm 11 12 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,27] := hm 11 14 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-1,-27] := hm 11 15 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,3] := hm 11 16 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-3,-25] := hm 11 18 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,23] := hm 11 20 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,7] := hm 11 22 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,21] := hm 11 23 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,19] := hm 12 2 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,17] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-11,-17] := hm 12 6 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,28,73,74,75,76,77] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-73] := hm 12 9 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-75] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-76] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-77] := hm 12 13 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,72,74,75,76,77] := hm 12 14 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,26,72,74,75,76,77] := hm 12 15 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,72,73,74,76,77] := hm 13 4 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,22,72,73,74,76,77] := hm 13 5 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,10,72,73,74,75,77] := hm 13 11 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,20,72,73,74,75,77] := hm 13 12 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,18,72,73,74,75,76] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-72] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-73] := hm 13 21 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-75] := hm 13 23 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-76] := hm 14 0 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,29] := hm 14 2 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-1,-29] := hm 14 3 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,27] := hm 14 5 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,5] := hm 14 7 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-5,-25] := hm 14 9 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,23] := hm 14 11 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,21] := hm 14 14 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-9,-21] := hm 14 15 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,19] := hm 14 17 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-11,-19] := hm 14 18 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,30,79,80,81,82,83] := hm 14 20 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-79] := hm 14 21 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-80] := hm 14 22 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-82] := hm 15 0 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-83] := hm 15 1 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,4,78,80,81,82,83] := hm 15 2 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,28,78,80,81,82,83] := hm 15 3 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,6,78,79,81,82,83] := hm 15 9 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,26,78,79,81,82,83] := hm 15 10 _ rfl

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,10,78,79,80,81,83] := hm 15 23 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,22,78,79,80,81,83] := hm 16 0 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,20,78,79,80,81,82] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-78] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-79] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-80] := hm 16 10 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-82] := hm 16 12 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,31] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-1,-31] := hm 16 15 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-3,-29] := hm 16 18 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,27] := hm 16 20 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,7] := hm 16 22 _ rfl

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,23] := hm 17 2 _ rfl

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,21] := hm 17 5 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-11,-21] := hm 17 6 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,32,85,86,87,88,89] := hm 17 8 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-85] := hm 17 9 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-86] := hm 17 10 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-87] := hm 17 11 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-89] := hm 17 13 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,4,84,86,87,88,89] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,30,84,86,87,88,89] := hm 17 15 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,6,84,85,87,88,89] := hm 17 21 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,28,84,85,87,88,89] := hm 17 22 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,8,84,85,86,88,89] := hm 18 4 _ rfl

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,26,84,85,86,88,89] := hm 18 5 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-85] := hm 18 7 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,22,84,85,86,87,88] := hm 18 19 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-84] := hm 18 20 _ rfl

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-85] := hm 18 21 _ rfl

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-86] := hm 18 22 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-87] := hm 18 23 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,33] := hm 19 2 _ rfl

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-1,-33] := hm 19 3 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,3] := hm 19 4 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,31] := hm 19 5 _ rfl

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-3,-31] := hm 19 6 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,5] := hm 19 7 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,29] := hm 19 8 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,27] := hm 19 11 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,9] := hm 19 13 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-9,-25] := hm 19 15 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,23] := hm 19 17 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,34,91,92,93,94,95] := hm 19 20 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-91] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-92] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-93] := hm 19 23 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-94] := hm 20 0 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,90,92,93,94,95] := hm 20 2 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,32,90,92,93,94,95] := hm 20 3 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,90,91,93,94,95] := hm 20 9 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,30,90,91,93,94,95] := hm 20 10 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,8,90,91,92,94,95] := hm 20 16 _ rfl

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,28,90,91,92,94,95] := hm 20 17 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,10,90,91,92,93,95] := hm 20 23 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,26,90,91,92,93,95] := hm 21 0 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,35] := hm 21 14 _ rfl

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-1,-35] := hm 21 15 _ rfl

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,3] := hm 21 16 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,33] := hm 21 17 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,31] := hm 21 20 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-5,-31] := hm 21 21 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,7] := hm 21 22 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,29] := hm 21 23 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-7,-29] := hm 22 0 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,27] := hm 22 2 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,25] := hm 22 5 _ rfl

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-11,-25] := hm 22 6 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,36,97,98,99,100,101] := hm 22 8 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-97] := hm 22 9 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 22 10 _ rfl

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-99] := hm 22 11 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-100] := hm 22 12 _ rfl

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-101] := hm 22 13 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,6,96,97,99,100,101] := hm 22 21 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,30,96,97,98,100,101] := hm 23 5 _ rfl

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-96] := hm 23 20 _ rfl

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-97] := hm 23 21 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-98] := hm 23 22 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-99] := hm 23 23 _ rfl

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-100] := hm 24 0 _ rfl

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-1,-37] := hm 24 3 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-3,-35] := hm 24 6 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-5,-33] := hm 24 9 _ rfl

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-7,-31] := hm 24 12 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-9,-29] := hm 24 15 _ rfl

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-11,-27] := hm 24 18 _ rfl

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-103] := hm 24 21 _ rfl

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-104] := hm 24 22 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-105] := hm 24 23 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-106] := hm 25 0 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-107] := hm 25 1 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-102] := hm 25 4 _ rfl

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-102] := hm 25 11 _ rfl

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-102] := hm 25 18 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-102] := hm 26 1 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,3] := hm 26 13 _ rfl

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-3,-37] := hm 26 15 _ rfl

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,5] := hm 26 16 _ rfl

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,35] := hm 26 17 _ rfl

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,7] := hm 26 19 _ rfl

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,33] := hm 26 20 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-7,-33] := hm 26 21 _ rfl

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,31] := hm 26 23 _ rfl

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,29] := hm 27 2 _ rfl

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-11,-29] := hm 27 3 _ rfl

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,4,109,110,111,112] := hm 27 4 _ rfl

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-109] := hm 27 6 _ rfl

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-110] := hm 27 7 _ rfl

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-111] := hm 27 8 _ rfl

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-112] := hm 27 9 _ rfl

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,8,108,109,111,112] := hm 27 16 _ rfl

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-108] := hm 28 0 _ rfl

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-108] := hm 28 6 _ rfl

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-109] := hm 28 7 _ rfl

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-110] := hm 28 8 _ rfl

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-111] := hm 28 9 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,5] := hm 28 10 _ rfl

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-5,-37] := hm 28 12 _ rfl

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,7] := hm 28 13 _ rfl

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,35] := hm 28 14 _ rfl

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-7,-35] := hm 28 15 _ rfl

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,9] := hm 28 16 _ rfl

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,33] := hm 28 17 _ rfl

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-9,-33] := hm 28 18 _ rfl

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,31] := hm 28 20 _ rfl

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-11,-31] := hm 28 21 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,6,114,115,116] := hm 28 22 _ rfl

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-114] := hm 29 0 _ rfl

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-115] := hm 29 1 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-116] := hm 29 2 _ rfl

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,34,113,114,116] := hm 29 9 _ rfl

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,32,113,114,115] := hm 29 14 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-113] := hm 29 15 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-114] := hm 29 16 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-115] := hm 29 17 _ rfl

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,7] := hm 29 18 _ rfl

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-7,-37] := hm 29 20 _ rfl

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,9] := hm 29 21 _ rfl

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,35] := hm 29 22 _ rfl

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-9,-35] := hm 29 23 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,33] := hm 30 1 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-11,-33] := hm 30 2 _ rfl

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,8,118,119] := hm 30 3 _ rfl

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-118] := hm 30 5 _ rfl

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-119] := hm 30 6 _ rfl

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,10,117,119] := hm 30 7 _ rfl

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,34,117,118] := hm 30 12 _ rfl

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-117] := hm 30 13 _ rfl

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-118] := hm 30 14 _ rfl

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,9] := hm 30 15 _ rfl

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-9,-37] := hm 30 17 _ rfl

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,35] := hm 30 19 _ rfl

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-11,-35] := hm 30 20 _ rfl

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,10,121] := hm 30 21 _ rfl

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-121] := hm 30 23 _ rfl

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,36,120] := hm 31 1 _ rfl

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-120] := hm 31 2 _ rfl

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-11,-37] := hm 31 5 _ rfl

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h9 hm _s0 v0

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h21 hm _s0 v0

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h25 hm v0 _s0

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h40 hm v0 _s0

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,41,42,43] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 38 := fun arg => h757 hm arg
  have _s1 : ¬p 43 := fun arg => h758 hm arg
  exact h42 hm _s0 v0 v1 v2 v3 _s1

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h755 hm arg)
  exact h45 hm v0 _s0 _s1

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h50 hm v0 _s0 v1

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h755 hm arg)
  exact h53 hm v0 v1 _s0

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h56 hm _s0 v0 v1

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h59 hm v0 _s0 v1

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h62 hm v0 _s0 v1

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h755 hm arg)
  exact h68 hm v0 v1 _s0

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h71 hm _s0 v0 v1

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h72 hm _s0 v0 v1

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-48] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h79 hm v0 _s0 v1

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-49] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h80 hm v0 _s0 v1

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h83 hm v0 _s0 v1

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h755 hm arg)
  exact h92 hm v0 v1 _s0

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h95 hm _s0 v0 v1

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h96 hm _s0 v0 v1

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h97 hm _s0 v0 v1

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-51] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-52] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-53] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h755 hm arg)
  exact h127 hm v0 v1 _s0

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-55] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h154 hm v0 _s0 v1

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-56] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h155 hm v0 _s0 v1

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-57] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h156 hm v0 _s0 v1

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-58] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h755 hm arg)
  exact h175 hm v0 _s0 _s1

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h178 hm _s0 v0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 64 := Classical.byContradiction (fun arg => h790 hm arg)
  exact h182 hm _s0 v0 _s1

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 64 := Classical.byContradiction (fun arg => h790 hm arg)
  exact h189 hm v0 v1 _s0

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 64 := Classical.byContradiction (fun arg => h790 hm arg)
  exact h196 hm v0 v1 _s0

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 64 := Classical.byContradiction (fun arg => h790 hm arg)
  exact h203 hm v0 v1 _s0

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 64 := Classical.byContradiction (fun arg => h790 hm arg)
  exact h210 hm v0 v1 _s0

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h213 hm _s0 _s1 v0

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 59 := fun arg => h800 hm arg
  exact h789 hm _s0 v0

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h214 hm _s0 _s1 v0

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h215 hm _s0 _s1 v0

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h216 hm _s0 _s1 v0

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h217 hm _s0 _s1 v0

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h801 hm arg
  exact h222 hm v0 _s0

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  exact h235 hm v0 _s0 v1

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,26,68,69,70,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 66 := fun arg => h807 hm arg
  exact h237 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h239 hm _s0 v0 v1

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h240 hm _s0 v0 v1

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h241 hm _s0 v0 v1

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h242 hm _s0 v0 v1

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,6,66,69,70,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 66 := fun arg => h807 hm arg
  exact h250 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,22,66,69,70,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 66 := fun arg => h807 hm arg
  exact h251 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,66,68,70,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 66 := fun arg => h807 hm arg
  exact h257 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,20,66,68,70,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 66 := fun arg => h807 hm arg
  exact h258 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,10,66,68,69,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 66 := fun arg => h807 hm arg
  exact h264 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,18,66,68,69,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 66 := fun arg => h807 hm arg
  exact h265 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,16,66,68,69,70] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 66 := fun arg => h807 hm arg
  exact h272 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-66] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h273 hm _s0 v0 v1

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-68] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h275 hm _s0 v0 v1

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-69] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h276 hm _s0 v0 v1

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-70] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h277 hm _s0 v0 v1

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h280 hm v0 _s0 v1

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h801 hm arg
  exact h285 hm v0 _s0

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  exact h295 hm v0 _s0 v1

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,28,73,75,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h826 hm arg
  exact h297 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h298 hm _s0 v0 v1

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h300 hm _s0 v0 v1

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h301 hm _s0 v0 v1

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h302 hm _s0 v0 v1

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,72,75,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h826 hm arg
  exact h303 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,26,72,75,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h826 hm arg
  exact h304 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,8,72,73,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h826 hm arg
  exact h317 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,22,72,73,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h826 hm arg
  exact h318 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,10,72,73,75,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h826 hm arg
  exact h324 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,20,72,73,75,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h826 hm arg
  exact h325 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,18,72,73,75,76] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 73 := fun arg => h826 hm arg
  exact h332 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-72] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h333 hm _s0 v0 v1

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-73] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h334 hm _s0 v0 v1

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-75] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h336 hm _s0 v0 v1

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-76] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h337 hm _s0 v0 v1

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h340 hm v0 _s0 v1

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h801 hm arg
  exact h348 hm v0 _s0

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  exact h355 hm v0 _s0 v1

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,30,79,80,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 80 := fun arg => h845 hm arg
  exact h357 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h358 hm _s0 v0 v1

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h359 hm _s0 v0 v1

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h361 hm _s0 v0 v1

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h362 hm _s0 v0 v1

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,4,78,80,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 80 := fun arg => h845 hm arg
  exact h363 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,28,78,80,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 80 := fun arg => h845 hm arg
  exact h364 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,6,78,79,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 80 := fun arg => h845 hm arg
  exact h370 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,26,78,79,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 80 := fun arg => h845 hm arg
  exact h371 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,10,78,79,80,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 80 := fun arg => h845 hm arg
  exact h384 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,22,78,79,80,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 80 := fun arg => h845 hm arg
  exact h385 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,20,78,79,80,82] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 80 := fun arg => h845 hm arg
  exact h392 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-78] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h393 hm _s0 v0 v1

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-79] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h394 hm _s0 v0 v1

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-80] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h395 hm _s0 v0 v1

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-82] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h397 hm _s0 v0 v1

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h400 hm v0 _s0 v1

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h801 hm arg
  exact h411 hm v0 _s0

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  exact h415 hm v0 _s0 v1

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,32,85,86,87,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 87 := fun arg => h864 hm arg
  exact h417 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h418 hm _s0 v0 v1

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h419 hm _s0 v0 v1

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h420 hm _s0 v0 v1

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h422 hm _s0 v0 v1

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,4,84,86,87,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 87 := fun arg => h864 hm arg
  exact h423 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,30,84,86,87,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 87 := fun arg => h864 hm arg
  exact h424 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,6,84,85,87,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 87 := fun arg => h864 hm arg
  exact h430 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,28,84,85,87,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 87 := fun arg => h864 hm arg
  exact h431 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,8,84,85,86,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 87 := fun arg => h864 hm arg
  exact h437 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,26,84,85,86,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 87 := fun arg => h864 hm arg
  exact h438 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,22,84,85,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 87 := fun arg => h864 hm arg
  exact h452 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-84] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h453 hm _s0 v0 v1

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-85] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h454 hm _s0 v0 v1

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-86] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h455 hm _s0 v0 v1

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-87] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h456 hm _s0 v0 v1

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h460 hm v0 _s0 v1

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h801 hm arg
  exact h474 hm v0 _s0

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,34,91,92,93,94] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h883 hm arg
  exact h477 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h478 hm _s0 v0 v1

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h479 hm _s0 v0 v1

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h480 hm _s0 v0 v1

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h481 hm _s0 v0 v1

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,90,92,93,94] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h883 hm arg
  exact h483 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,32,90,92,93,94] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h883 hm arg
  exact h484 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,90,91,93,94] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h883 hm arg
  exact h490 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,30,90,91,93,94] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h883 hm arg
  exact h491 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,8,90,91,92,94] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h883 hm arg
  exact h497 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,28,90,91,92,94] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h883 hm arg
  exact h498 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,10,90,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h883 hm arg
  exact h504 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,26,90,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h883 hm arg
  exact h505 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h520 hm v0 _s0 v1

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  exact h535 hm v0 _s0 v1

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h538 hm _s0 v0 v1

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h539 hm _s0 v0 v1

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h540 hm _s0 v0 v1

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h541 hm _s0 v0 v1

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h542 hm _s0 v0 v1

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-96] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h573 hm _s0 v0 v1

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-97] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h574 hm _s0 v0 v1

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-98] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h575 hm _s0 v0 v1

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-99] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h576 hm _s0 v0 v1

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-100] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h577 hm _s0 v0 v1

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h753 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h756 hm arg)
  exact h580 hm v0 _s0 _s1

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-27] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  exact h595 hm v0 _s0 v1

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h598 hm _s0 _s1 v0

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h599 hm _s0 _s1 v0

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h600 hm _s0 _s1 v0

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h601 hm _s0 _s1 v0

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h602 hm _s0 _s1 v0

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 106 := fun arg => h915 hm arg
  exact h910 hm _s0 v0

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h916 hm arg
  exact h16 hm v0 _s0

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h916 hm arg
  exact h279 hm v0 _s0

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h916 hm arg
  exact h342 hm v0 _s0

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h916 hm arg
  exact h405 hm v0 _s0

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h916 hm arg
  exact h468 hm v0 _s0

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h916 hm arg
  exact h531 hm v0 _s0

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36] := by
  intro v0 v1
  have _s0 : p 101 := Classical.byContradiction (fun arg => h909 hm arg)
  exact h605 hm v0 v1 _s0

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34] := by
  intro v0 v1
  have _s0 : p 101 := Classical.byContradiction (fun arg => h909 hm arg)
  exact h612 hm v0 v1 _s0

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32] := by
  intro v0 v1
  have _s0 : p 101 := Classical.byContradiction (fun arg => h909 hm arg)
  exact h619 hm v0 v1 _s0

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30] := by
  intro v0 v1
  have _s0 : p 101 := Classical.byContradiction (fun arg => h909 hm arg)
  exact h626 hm v0 v1 _s0

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-3] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h756 hm arg)
  exact h640 hm v0 v1 _s0

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-29] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  exact h652 hm v0 _s0 v1

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-109] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h655 hm v0 _s0 v1

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-110] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h656 hm v0 _s0 v1

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-111] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h657 hm v0 _s0 v1

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-112] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h658 hm v0 _s0 v1

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-108] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h679 hm _s0 v0 v1

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-109] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h680 hm _s0 v0 v1

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-110] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h681 hm _s0 v0 v1

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-111] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h682 hm _s0 v0 v1

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-5] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h756 hm arg)
  exact h685 hm v0 v1 _s0

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-31] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  exact h694 hm v0 _s0 v1

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-114] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h697 hm v0 _s0 v1

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-115] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h698 hm v0 _s0 v1

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-116] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h699 hm v0 _s0 v1

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-113] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h712 hm _s0 v0 v1

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-114] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h713 hm _s0 v0 v1

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-115] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h714 hm _s0 v0 v1

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-7] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h756 hm arg)
  exact h717 hm v0 v1 _s0

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-33] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  exact h723 hm v0 _s0 v1

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-118] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h726 hm v0 _s0 v1

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-119] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h727 hm v0 _s0 v1

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-117] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h734 hm _s0 v0 v1

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-118] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h735 hm _s0 v0 v1

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-9] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h756 hm arg)
  exact h738 hm v0 v1 _s0

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-35] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  exact h741 hm v0 _s0 v1

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-121] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h744 hm v0 _s0 v1

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-120] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h747 hm _s0 v0 v1

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h754 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h756 hm arg)
  exact h750 hm v0 _s0 _s1

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-9,-121] := by
  intro v0 v1 v2
  have _s0 : ¬p 102 := fun arg => h911 hm arg
  have _s1 : ¬p 63 := fun arg => h805 hm arg
  have _s2 : ¬p 105 := fun arg => h914 hm arg
  have _s3 : ¬p 103 := fun arg => h912 hm arg
  have _s4 : ¬p 78 := fun arg => h919 hm arg
  have _s5 : ¬p 104 := fun arg => h913 hm arg
  have _s6 : p 34 := Classical.byContradiction (fun arg => h740 hm v2 arg)
  have _s7 : p 117 := Classical.byContradiction (fun arg => h720 hm arg v1 _s6)
  have _s8 : ¬p 7 := fun arg => h947 hm arg _s7
  have _s9 : ¬p 28 := fun arg => h592 hm _s2 v1 arg
  have _s10 : ¬p 111 := fun arg => h651 hm arg _s9
  have _s11 : ¬p 77 := fun arg => h339 hm arg _s9
  have _s12 : ¬p 14 := fun arg => h172 hm _s1 v1 arg
  have _s13 : ¬p 57 := fun arg => h123 hm arg _s12
  have _s14 : ¬p 52 := fun arg => h88 hm arg _s12
  have _s15 : p 58 := Classical.byContradiction (fun arg => h780 hm arg v1)
  have _s16 : ¬p 2 := fun arg => h583 hm _s0 arg _s6
  have _s17 : ¬p 107 := fun arg => h638 hm arg _s16
  have _s18 : ¬p 55 := fun arg => h116 hm arg _s16
  have _s19 : ¬p 51 := fun arg => h84 hm arg _s16
  have _s20 : ¬p 9 := fun arg => h953 hm arg v2
  have _s21 : ¬p 4 := fun arg => h586 hm _s3 arg v0
  have _s22 : ¬p 56 := fun arg => h119 hm arg _s21
  have _s23 : ¬p 79 := fun arg => h344 hm arg _s21
  have _s24 : ¬p 108 := fun arg => h641 hm arg _s21
  have _s25 : p 54 := Classical.byContradiction (fun arg => h152 hm _s15 _s20 arg _s18 _s22 _s13)
  have _s26 : p 20 := Classical.byContradiction (fun arg => h114 hm _s25 arg)
  have _s27 : p 81 := Classical.byContradiction (fun arg => h352 hm arg v1 _s26)
  have _s28 : p 82 := Classical.byContradiction (fun arg => h856 hm _s27 _s20 _s11 _s4 _s23 arg)
  have _s29 : ¬p 19 := fun arg => h862 hm arg _s27
  have _s30 : p 18 := Classical.byContradiction (fun arg => h354 hm _s28 arg)
  have _s31 : p 50 := Classical.byContradiction (fun arg => h771 hm arg _s30)
  have _s32 : p 53 := Classical.byContradiction (fun arg => h94 hm _s31 _s29 _s19 _s14 arg)
  have _s33 : p 6 := Classical.byContradiction (fun arg => h90 hm _s32 arg)
  have _s34 : ¬p 30 := fun arg => h589 hm _s5 _s33 arg
  have _s35 : p 109 := Classical.byContradiction (fun arg => h646 hm arg _s33 v0)
  have _s36 : ¬p 110 := fun arg => h648 hm arg _s34
  exact h665 hm _s35 _s8 _s17 _s24 _s36 _s10

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,-121] := by
  intro v0 v1
  have _s0 : ¬p 102 := fun arg => h911 hm arg
  have _s1 : ¬p 105 := fun arg => h914 hm arg
  have _s2 : ¬p 92 := fun arg => h921 hm arg
  have _s3 : ¬p 104 := fun arg => h913 hm arg
  have _s4 : ¬p 99 := fun arg => h922 hm arg
  have _s5 : p 34 := Classical.byContradiction (fun arg => h740 hm v1 arg)
  have _s6 : ¬p 2 := fun arg => h583 hm _s0 arg _s5
  have _s7 : ¬p 96 := fun arg => h521 hm arg _s6
  have _s8 : ¬p 90 := fun arg => h461 hm arg _s6
  have _s9 : p 95 := Classical.byContradiction (fun arg => h897 hm arg _s5)
  have _s10 : ¬p 9 := fun arg => h953 hm arg v1
  have _s11 : p 8 := Classical.byContradiction (fun arg => h736 hm v0 arg)
  have _s12 : ¬p 35 := fun arg => h954 hm arg v0
  have _s13 : ¬p 28 := fun arg => h592 hm _s1 _s11 arg
  have _s14 : p 117 := Classical.byContradiction (fun arg => h720 hm arg _s11 _s5)
  have _s15 : ¬p 91 := fun arg => h465 hm arg _s13
  have _s16 : ¬p 98 := fun arg => h528 hm arg _s13
  have _s17 : ¬p 32 := fun arg => h956 hm arg _s11 v1
  have _s18 : ¬p 89 := fun arg => h459 hm arg _s17
  have _s19 : ¬p 118 := fun arg => h722 hm arg _s17
  have _s20 : ¬p 93 := fun arg => h895 hm arg _s10 _s18 _s8 _s15 _s2
  have _s21 : p 116 := Classical.byContradiction (fun arg => h728 hm _s14 _s10 arg _s19)
  have _s22 : ¬p 24 := fun arg => h472 hm _s20 _s11 arg
  have _s23 : p 6 := Classical.byContradiction (fun arg => h715 hm _s21 arg)
  have _s24 : ¬p 100 := fun arg => h534 hm arg _s22
  have _s25 : ¬p 30 := fun arg => h589 hm _s3 _s23 arg
  have _s26 : p 97 := Classical.byContradiction (fun arg => h537 hm _s9 _s12 _s7 arg _s16 _s4 _s24)
  exact h525 hm _s26 _s25

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,119,-121] := by
  intro v0 v1 v2
  have _s0 : ¬p 102 := fun arg => h911 hm arg
  have _s1 : ¬p 62 := fun arg => h804 hm arg
  have _s2 : ¬p 119 := fun arg => h957 hm arg v2
  have _s3 : ¬p 8 := fun arg => h951 hm _s2 arg
  have _s4 : ¬p 117 := fun arg => h718 hm arg _s3
  have _s5 : ¬p 42 := fun arg => h36 hm arg _s3
  have _s6 : p 34 := Classical.byContradiction (fun arg => h740 hm v2 arg)
  have _s7 : ¬p 2 := fun arg => h583 hm _s0 arg _s6
  have _s8 : ¬p 48 := fun arg => h63 hm arg _s7
  have _s9 : ¬p 39 := fun arg => h27 hm arg _s7
  have _s10 : ¬p 16 := fun arg => h169 hm _s1 v0 arg
  have _s11 : p 113 := Classical.byContradiction (fun arg => h688 hm arg v0 _s6)
  have _s12 : p 116 := Classical.byContradiction (fun arg => h945 hm arg v0)
  have _s13 : ¬p 47 := fun arg => h61 hm arg _s10
  have _s14 : ¬p 5 := fun arg => h939 hm arg _s11
  have _s15 : p 7 := Classical.byContradiction (fun arg => h724 hm _s12 arg _s4 v1)
  have _s16 : ¬p 49 := fun arg => h77 hm arg _s14 _s13 _s8
  have _s17 : ¬p 41 := fun arg => h34 hm arg _s15
  have _s18 : ¬p 4 := fun arg => h766 hm _s16 arg
  have _s19 : p 40 := Classical.byContradiction (fun arg => h759 hm _s9 arg _s17 _s5)
  exact h30 hm _s19 _s18

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,-121] := by
  intro v0 v1
  have _s0 : ¬p 102 := fun arg => h911 hm arg
  have _s1 : ¬p 119 := fun arg => h957 hm arg v1
  have _s2 : p 35 := Classical.byContradiction (fun arg => h746 hm v1 arg _s1)
  have _s3 : ¬p 97 := fun arg => h900 hm _s2 arg
  have _s4 : ¬p 8 := fun arg => h951 hm _s1 arg
  have _s5 : ¬p 114 := fun arg => h689 hm arg _s4
  have _s6 : ¬p 42 := fun arg => h36 hm arg _s4
  have _s7 : p 34 := Classical.byContradiction (fun arg => h740 hm v1 arg)
  have _s8 : ¬p 2 := fun arg => h583 hm _s0 arg _s7
  have _s9 : ¬p 39 := fun arg => h27 hm arg _s8
  have _s10 : ¬p 41 := fun arg => h33 hm arg v0
  have _s11 : ¬p 113 := fun arg => h686 hm arg v0
  have _s12 : p 40 := Classical.byContradiction (fun arg => h759 hm _s9 arg _s10 _s6)
  have _s13 : p 4 := Classical.byContradiction (fun arg => h30 hm _s12 arg)
  have _s14 : ¬p 5 := fun arg => h31 hm _s12 arg
  have _s15 : p 112 := Classical.byContradiction (fun arg => h937 hm arg _s13)
  have _s16 : p 115 := Classical.byContradiction (fun arg => h695 hm _s15 _s14 _s11 _s5 arg)
  have _s17 : ¬p 30 := fun arg => h526 hm _s3 _s13 arg
  exact h693 hm _s16 _s17

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : ¬p 102 := fun arg => h911 hm arg
  have _s1 : ¬p 92 := fun arg => h921 hm arg
  have _s2 : p 34 := Classical.byContradiction (fun arg => h740 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h583 hm _s0 arg _s2
  have _s4 : ¬p 90 := fun arg => h461 hm arg _s3
  have _s5 : ¬p 119 := fun arg => h957 hm arg v0
  have _s6 : ¬p 8 := fun arg => h951 hm _s5 arg
  have _s7 : p 35 := Classical.byContradiction (fun arg => h746 hm v0 arg _s5)
  have _s8 : ¬p 93 := fun arg => h470 hm arg _s6
  have _s9 : ¬p 98 := fun arg => h901 hm _s7 arg
  have _s10 : p 6 := Classical.byContradiction (fun arg => h959 hm arg v0)
  have _s11 : p 116 := Classical.byContradiction (fun arg => h945 hm arg _s10)
  have _s12 : ¬p 28 := fun arg => h529 hm _s9 _s10 arg
  have _s13 : p 118 := Classical.byContradiction (fun arg => h958 hm _s10 arg v0)
  have _s14 : ¬p 33 := fun arg => h949 hm arg _s11
  have _s15 : ¬p 91 := fun arg => h465 hm arg _s12
  have _s16 : p 32 := Classical.byContradiction (fun arg => h722 hm _s13 arg)
  have _s17 : ¬p 89 := fun arg => h884 hm arg _s14 _s4 _s15 _s1 _s8
  exact h882 hm _s17 _s16

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 120 := fun arg => h960 hm arg
  exact h952 hm _s0 v0

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h961 hm arg
  exact h20 hm v0 _s0

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h961 hm arg
  exact h519 hm v0 _s0

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h961 hm arg
  exact h642 hm v0 _s0

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h961 hm arg
  exact h687 hm v0 _s0

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h961 hm arg
  exact h719 hm v0 _s0

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,-33] := by
  intro v0 v1
  have _s0 : ¬p 103 := fun arg => h912 hm arg
  have _s1 : ¬p 104 := fun arg => h913 hm arg
  have _s2 : ¬p 113 := fun arg => h965 hm arg
  have _s3 : ¬p 92 := fun arg => h921 hm arg
  have _s4 : ¬p 4 := fun arg => h586 hm _s0 arg v1
  have _s5 : ¬p 112 := fun arg => h683 hm arg _s4
  have _s6 : ¬p 91 := fun arg => h464 hm arg _s4
  have _s7 : p 89 := Classical.byContradiction (fun arg => h882 hm arg v1)
  have _s8 : ¬p 30 := fun arg => h589 hm _s1 v0 arg
  have _s9 : p 116 := Classical.byContradiction (fun arg => h945 hm arg v0)
  have _s10 : ¬p 90 := fun arg => h462 hm arg _s8
  have _s11 : ¬p 115 := fun arg => h693 hm arg _s8
  have _s12 : ¬p 33 := fun arg => h949 hm arg _s9
  have _s13 : ¬p 114 := fun arg => h706 hm arg _s12 _s5 _s2 _s11
  have _s14 : p 93 := Classical.byContradiction (fun arg => h884 hm _s7 _s12 _s10 _s6 _s3 arg)
  have _s15 : ¬p 8 := fun arg => h691 hm _s13 arg v1
  exact h470 hm _s14 _s15

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,31,7] := by
  intro v0 v1 v2
  have _s0 : ¬p 60 := fun arg => h802 hm arg
  have _s1 : ¬p 108 := fun arg => h964 hm arg
  have _s2 : ¬p 85 := fun arg => h920 hm arg
  have _s3 : ¬p 110 := fun arg => h648 hm arg v1
  have _s4 : ¬p 83 := fun arg => h399 hm arg v1
  have _s5 : ¬p 109 := fun arg => h644 hm arg v2
  have _s6 : ¬p 86 := fun arg => h407 hm arg v2
  have _s7 : p 2 := Classical.byContradiction (fun arg => h27 hm v0 arg)
  have _s8 : ¬p 3 := fun arg => h28 hm v0 arg
  have _s9 : ¬p 20 := fun arg => h163 hm _s0 _s7 arg
  have _s10 : p 107 := Classical.byContradiction (fun arg => h927 hm arg _s7)
  have _s11 : ¬p 88 := fun arg => h414 hm arg _s9
  have _s12 : p 111 := Classical.byContradiction (fun arg => h653 hm _s10 _s8 _s1 _s5 _s3 arg)
  have _s13 : ¬p 84 := fun arg => h871 hm arg _s8 _s4 _s2 _s6 _s11
  have _s14 : p 28 := Classical.byContradiction (fun arg => h651 hm _s12 arg)
  exact h403 hm _s13 _s7 _s14

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 120 := fun arg => h960 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h36 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h37 hm v0 arg
  have _s3 : p 119 := Classical.byContradiction (fun arg => h951 hm arg _s1)
  exact h742 hm _s3 _s2 _s0

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 103 := fun arg => h912 hm arg
  have _s1 : ¬p 117 := fun arg => h966 hm arg
  have _s2 : ¬p 42 := fun arg => h969 hm arg
  have _s3 : p 32 := Classical.byContradiction (fun arg => h722 hm v0 arg)
  have _s4 : ¬p 4 := fun arg => h586 hm _s0 arg _s3
  have _s5 : ¬p 40 := fun arg => h30 hm arg _s4
  have _s6 : ¬p 6 := fun arg => h967 hm arg _s3
  have _s7 : ¬p 41 := fun arg => h33 hm arg _s6
  have _s8 : ¬p 116 := fun arg => h715 hm arg _s6
  have _s9 : p 33 := Classical.byContradiction (fun arg => h733 hm v0 arg _s8 _s1)
  have _s10 : ¬p 90 := fun arg => h885 hm _s9 arg
  have _s11 : p 39 := Classical.byContradiction (fun arg => h759 hm arg _s5 _s7 _s2)
  have _s12 : p 2 := Classical.byContradiction (fun arg => h27 hm _s11 arg)
  have _s13 : p 30 := Classical.byContradiction (fun arg => h968 hm _s11 arg _s6)
  exact h463 hm _s10 _s12 _s13

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 118 := fun arg => h970 hm arg
  exact h946 hm _s0 v0

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h971 hm arg
  exact h19 hm v0 _s0

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h971 hm arg
  exact h459 hm v0 _s0

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h971 hm arg
  exact h522 hm v0 _s0

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h971 hm arg
  exact h645 hm v0 _s0

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h971 hm arg
  exact h690 hm v0 _s0

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-31,42] := by
  intro v0 v1 v2
  have _s0 : ¬p 114 := fun arg => h976 hm arg
  have _s1 : ¬p 113 := fun arg => h965 hm arg
  have _s2 : ¬p 92 := fun arg => h921 hm arg
  have _s3 : ¬p 89 := fun arg => h973 hm arg
  have _s4 : ¬p 42 := fun arg => h969 hm arg
  have _s5 : p 115 := Classical.byContradiction (fun arg => h938 hm arg v1)
  have _s6 : ¬p 5 := fun arg => h941 hm arg _s5
  have _s7 : ¬p 4 := fun arg => h32 hm v0 arg _s6
  have _s8 : p 39 := Classical.byContradiction (fun arg => h759 hm arg v0 v2 _s4)
  have _s9 : ¬p 91 := fun arg => h464 hm arg _s7
  have _s10 : ¬p 112 := fun arg => h683 hm arg _s7
  have _s11 : p 2 := Classical.byContradiction (fun arg => h27 hm _s8 arg)
  have _s12 : ¬p 3 := fun arg => h28 hm _s8 arg
  have _s13 : p 31 := Classical.byContradiction (fun arg => h711 hm _s5 arg _s10 _s1 _s0)
  have _s14 : p 107 := Classical.byContradiction (fun arg => h927 hm arg _s11)
  have _s15 : p 90 := Classical.byContradiction (fun arg => h463 hm arg _s11 v1)
  have _s16 : ¬p 9 := fun arg => h673 hm arg _s13 _s14
  have _s17 : p 93 := Classical.byContradiction (fun arg => h889 hm _s15 _s12 _s3 _s9 _s2 arg)
  have _s18 : ¬p 8 := fun arg => h38 hm _s4 arg _s16
  exact h470 hm _s17 _s18

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-31,7] := by
  intro v0 v1 v2
  have _s0 : ¬p 61 := fun arg => h803 hm arg
  have _s1 : ¬p 99 := fun arg => h922 hm arg
  have _s2 : ¬p 96 := fun arg => h974 hm arg
  have _s3 : ¬p 95 := fun arg => h963 hm arg
  have _s4 : ¬p 60 := fun arg => h802 hm arg
  have _s5 : ¬p 71 := fun arg => h918 hm arg
  have _s6 : ¬p 63 := fun arg => h805 hm arg
  have _s7 : ¬p 41 := fun arg => h33 hm arg v2
  have _s8 : p 40 := Classical.byContradiction (fun arg => h977 hm arg v1 _s7)
  have _s9 : p 4 := Classical.byContradiction (fun arg => h30 hm _s8 arg)
  have _s10 : p 97 := Classical.byContradiction (fun arg => h526 hm arg _s9 v1)
  have _s11 : ¬p 98 := fun arg => h527 hm arg v2
  have _s12 : p 115 := Classical.byContradiction (fun arg => h938 hm arg v1)
  have _s13 : ¬p 5 := fun arg => h941 hm arg _s12
  have _s14 : p 100 := Classical.byContradiction (fun arg => h550 hm _s10 _s13 _s3 _s2 _s11 _s1 arg)
  have _s15 : p 24 := Classical.byContradiction (fun arg => h534 hm _s14 arg)
  have _s16 : ¬p 18 := fun arg => h166 hm _s0 _s9 arg
  have _s17 : ¬p 75 := fun arg => h291 hm arg _s16
  have _s18 : ¬p 55 := fun arg => h117 hm arg _s16
  have _s19 : ¬p 74 := fun arg => h287 hm arg v2
  have _s20 : ¬p 57 := fun arg => h122 hm arg v2
  have _s21 : p 2 := Classical.byContradiction (fun arg => h27 hm v0 arg)
  have _s22 : ¬p 3 := fun arg => h28 hm v0 arg
  have _s23 : p 46 := Classical.byContradiction (fun arg => h762 hm arg _s21)
  have _s24 : ¬p 20 := fun arg => h163 hm _s4 _s21 arg
  have _s25 : p 72 := Classical.byContradiction (fun arg => h283 hm arg _s21 _s15)
  have _s26 : p 45 := Classical.byContradiction (fun arg => h57 hm _s23 _s22 arg)
  have _s27 : ¬p 54 := fun arg => h114 hm arg _s24
  have _s28 : p 76 := Classical.byContradiction (fun arg => h833 hm _s25 _s22 _s5 _s19 _s17 arg)
  have _s29 : p 14 := Classical.byContradiction (fun arg => h49 hm _s26 arg)
  have _s30 : p 16 := Classical.byContradiction (fun arg => h294 hm _s28 arg)
  have _s31 : ¬p 8 := fun arg => h172 hm _s6 arg _s29
  have _s32 : p 56 := Classical.byContradiction (fun arg => h121 hm arg _s9 _s30)
  have _s33 : ¬p 58 := fun arg => h125 hm arg _s31
  exact h140 hm _s32 _s13 _s27 _s18 _s20 _s33

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3,76,-50,6,75] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h918 hm arg
  have _s1 : ¬p 17 := fun arg => h768 hm arg v2
  have _s2 : ¬p 48 := fun arg => h63 hm arg v0
  have _s3 : ¬p 72 := fun arg => h281 hm arg v0
  have _s4 : p 47 := Classical.byContradiction (fun arg => h77 hm v2 v3 arg _s2)
  have _s5 : ¬p 76 := fun arg => h839 hm arg _s1 _s0 _s3 v4 v1
  have _s6 : p 16 := Classical.byContradiction (fun arg => h61 hm _s4 arg)
  exact h827 hm _s5 _s6

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,7] := by
  intro v0 v1
  have _s0 : ¬p 61 := fun arg => h803 hm arg
  have _s1 : ¬p 99 := fun arg => h922 hm arg
  have _s2 : ¬p 96 := fun arg => h974 hm arg
  have _s3 : ¬p 95 := fun arg => h963 hm arg
  have _s4 : ¬p 60 := fun arg => h802 hm arg
  have _s5 : ¬p 78 := fun arg => h919 hm arg
  have _s6 : ¬p 98 := fun arg => h527 hm arg v1
  have _s7 : ¬p 74 := fun arg => h287 hm arg v1
  have _s8 : ¬p 41 := fun arg => h33 hm arg v1
  have _s9 : p 115 := Classical.byContradiction (fun arg => h938 hm arg v0)
  have _s10 : ¬p 5 := fun arg => h941 hm arg _s9
  have _s11 : p 40 := Classical.byContradiction (fun arg => h977 hm arg v0 _s8)
  have _s12 : p 4 := Classical.byContradiction (fun arg => h30 hm _s11 arg)
  have _s13 : p 49 := Classical.byContradiction (fun arg => h766 hm arg _s12)
  have _s14 : ¬p 18 := fun arg => h166 hm _s0 _s12 arg
  have _s15 : p 97 := Classical.byContradiction (fun arg => h526 hm arg _s12 v0)
  have _s16 : ¬p 75 := fun arg => h291 hm arg _s14
  have _s17 : ¬p 82 := fun arg => h354 hm arg _s14
  have _s18 : p 100 := Classical.byContradiction (fun arg => h550 hm _s15 _s10 _s3 _s2 _s6 _s1 arg)
  have _s19 : p 24 := Classical.byContradiction (fun arg => h534 hm _s18 arg)
  have _s20 : p 79 := Classical.byContradiction (fun arg => h346 hm arg _s12 _s19)
  have _s21 : ¬p 39 := fun arg => h978 hm arg v0 v1
  have _s22 : p 2 := Classical.byContradiction (fun arg => h979 hm arg _s16 _s13 _s10 _s7)
  have _s23 : ¬p 20 := fun arg => h163 hm _s4 _s22 arg
  have _s24 : p 3 := Classical.byContradiction (fun arg => h29 hm _s21 _s22 arg)
  have _s25 : ¬p 81 := fun arg => h351 hm arg _s23
  have _s26 : ¬p 111 := fun arg => h932 hm _s24 arg
  have _s27 : p 77 := Classical.byContradiction (fun arg => h854 hm _s20 _s10 arg _s5 _s25 _s17)
  have _s28 : ¬p 28 := fun arg => h928 hm _s26 arg
  exact h339 hm _s27 _s28

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h969 hm arg
  have _s1 : ¬p 114 := fun arg => h976 hm arg
  have _s2 : ¬p 113 := fun arg => h965 hm arg
  have _s3 : ¬p 41 := fun arg => h33 hm arg v0
  have _s4 : ¬p 30 := fun arg => h980 hm arg v0
  have _s5 : ¬p 115 := fun arg => h693 hm arg _s4
  have _s6 : ¬p 39 := fun arg => h968 hm arg _s4 v0
  have _s7 : p 40 := Classical.byContradiction (fun arg => h759 hm _s6 arg _s3 _s0)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h30 hm _s7 arg)
  have _s9 : ¬p 5 := fun arg => h31 hm _s7 arg
  have _s10 : p 112 := Classical.byContradiction (fun arg => h937 hm arg _s8)
  exact h695 hm _s10 _s9 _s2 _s1 _s5

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h981 hm arg)
  exact h772 hm v0 _s0

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h981 hm arg)
  have _s1 : ¬p 62 := fun arg => h804 hm arg
  exact h169 hm _s1 _s0 v0

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h981 hm arg)
  have _s1 : ¬p 104 := fun arg => h913 hm arg
  exact h589 hm _s1 _s0 v0

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h981 hm arg)
  exact h945 hm v0 _s0

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 53 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h775 hm v0 _s0

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h983 hm arg
  exact h11 hm v0 _s0

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h983 hm arg
  exact h61 hm v0 _s0

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h983 hm arg
  exact h85 hm v0 _s0

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h983 hm arg
  exact h120 hm v0 _s0

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h983 hm arg
  exact h231 hm v0 _s0

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h983 hm arg
  exact h294 hm v0 _s0

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h984 hm arg
  exact h18 hm v0 _s0

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h984 hm arg
  exact h399 hm v0 _s0

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h984 hm arg
  exact h462 hm v0 _s0

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h984 hm arg
  exact h525 hm v0 _s0

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h984 hm arg
  exact h648 hm v0 _s0

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h984 hm arg
  exact h693 hm v0 _s0

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 116 := Classical.byContradiction (fun arg => h985 hm arg)
  have _s1 : ¬p 117 := fun arg => h966 hm arg
  have _s2 : ¬p 118 := fun arg => h970 hm arg
  exact h724 hm _s0 v0 _s1 _s2

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h999 hm arg)
  exact h34 hm v0 _s0

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h999 hm arg)
  exact h776 hm _s0 v0

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h999 hm arg)
  exact h778 hm _s0 v0

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 50 := fun arg => h1001 hm arg
  exact h771 hm _s0 v0

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h1003 hm arg
  exact h117 hm v0 _s0

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h1003 hm arg
  exact h228 hm v0 _s0

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h1003 hm arg
  exact h291 hm v0 _s0

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h1003 hm arg
  exact h354 hm v0 _s0

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 114 := fun arg => h976 hm arg
  have _s1 : ¬p 115 := fun arg => h998 hm arg
  have _s2 : ¬p 113 := fun arg => h965 hm arg
  have _s3 : p 4 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s4 : ¬p 5 := fun arg => h31 hm v0 arg
  have _s5 : p 112 := Classical.byContradiction (fun arg => h937 hm arg _s3)
  exact h695 hm _s5 _s4 _s2 _s0 _s1

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1008 hm arg
  have _s1 : ¬p 41 := fun arg => h1000 hm arg
  have _s2 : ¬p 42 := fun arg => h969 hm arg
  exact h759 hm v0 _s0 _s1 _s2

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h1009 hm arg)
  exact h27 hm _s0 v0

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h1009 hm arg)
  exact h28 hm _s0 v0

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1010 hm arg)
  exact h762 hm v0 _s0

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1010 hm arg)
  have _s1 : ¬p 60 := fun arg => h802 hm arg
  exact h163 hm _s1 _s0 v0

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1010 hm arg)
  exact h927 hm v0 _s0

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112] := by
  intro v0
  have _s0 : ¬p 3 := fun arg => h1011 hm arg
  have _s1 : ¬p 108 := fun arg => h964 hm arg
  have _s2 : ¬p 109 := fun arg => h975 hm arg
  have _s3 : p 107 := Classical.byContradiction (fun arg => h1014 hm arg)
  have _s4 : ¬p 110 := fun arg => h997 hm arg
  exact h653 hm _s3 _s0 _s1 _s2 _s4 v0

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 46 := Classical.byContradiction (fun arg => h1012 hm arg)
  exact h763 hm v0 _s0

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 46 := Classical.byContradiction (fun arg => h1012 hm arg)
  have _s1 : ¬p 3 := fun arg => h1011 hm arg
  exact h57 hm _s0 _s1 v0

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1013 hm arg
  exact h13 hm v0 _s0

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1013 hm arg
  exact h114 hm v0 _s0

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1013 hm arg
  exact h225 hm v0 _s0

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1013 hm arg
  exact h288 hm v0 _s0

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1013 hm arg
  exact h351 hm v0 _s0

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1013 hm arg
  exact h414 hm v0 _s0

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 107 := Classical.byContradiction (fun arg => h1014 hm arg)
  exact h933 hm v0 _s0

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 111 := Classical.byContradiction (fun arg => h1015 hm arg)
  exact h651 hm _s0 v0

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h1017 hm arg)
  exact h49 hm _s0 v0

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 74 := fun arg => h1021 hm arg
  have _s1 : ¬p 71 := fun arg => h918 hm arg
  have _s2 : ¬p 76 := fun arg => h992 hm arg
  have _s3 : ¬p 75 := fun arg => h1006 hm arg
  have _s4 : ¬p 3 := fun arg => h1011 hm arg
  exact h833 hm v0 _s4 _s1 _s0 _s3 _s2

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h1025 hm arg)
  exact h844 hm v0 _s0

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h1025 hm arg)
  have _s1 : ¬p 105 := fun arg => h914 hm arg
  exact h592 hm _s1 v0 _s0

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h1025 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1010 hm arg)
  exact h403 hm v0 _s1 _s0

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h1025 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h981 hm arg)
  exact h529 hm v0 _s1 _s0

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1026 hm arg)
  exact h808 hm v0 _s0

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1026 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1010 hm arg)
  exact h65 hm v0 _s1 _s0

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1026 hm arg)
  have _s1 : ¬p 52 := fun arg => h1002 hm arg
  exact h89 hm _s1 v0 _s0

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1026 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h981 hm arg)
  exact h124 hm v0 _s1 _s0

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : ¬p 72 := fun arg => h1027 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1010 hm arg)
  exact h283 hm _s0 _s1 v0

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80] := by
  intro v0
  have _s0 : p 77 := Classical.byContradiction (fun arg => h1028 hm arg)
  have _s1 : ¬p 78 := fun arg => h919 hm arg
  have _s2 : ¬p 82 := fun arg => h1007 hm arg
  have _s3 : ¬p 81 := fun arg => h1022 hm arg
  have _s4 : ¬p 29 := fun arg => h1024 hm arg
  exact h847 hm _s0 _s4 _s1 v0 _s3 _s2

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1029 hm arg
  exact h5 hm v0 _s0

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1029 hm arg
  exact h125 hm v0 _s0

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1029 hm arg
  exact h470 hm v0 _s0

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1029 hm arg
  exact h736 hm v0 _s0

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87] := by
  intro v0
  have _s0 : p 84 := Classical.byContradiction (fun arg => h1030 hm arg)
  have _s1 : ¬p 83 := fun arg => h994 hm arg
  have _s2 : ¬p 85 := fun arg => h920 hm arg
  have _s3 : ¬p 88 := fun arg => h1023 hm arg
  have _s4 : ¬p 3 := fun arg => h1011 hm arg
  exact h871 hm _s0 _s4 _s1 _s2 v0 _s3

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 84 := Classical.byContradiction (fun arg => h1030 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h999 hm arg)
  exact h440 hm _s1 v0 _s0

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101] := by
  intro v0
  have _s0 : p 98 := Classical.byContradiction (fun arg => h1031 hm arg)
  have _s1 : ¬p 95 := fun arg => h963 hm arg
  have _s2 : ¬p 29 := fun arg => h1024 hm arg
  have _s3 : ¬p 96 := fun arg => h974 hm arg
  have _s4 : ¬p 99 := fun arg => h922 hm arg
  have _s5 : ¬p 97 := fun arg => h996 hm arg
  exact h558 hm _s0 _s2 _s1 _s3 _s5 _s4 v0

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66] := by
  intro v0
  have _s0 : p 70 := Classical.byContradiction (fun arg => h1032 hm arg)
  have _s1 : ¬p 15 := fun arg => h1016 hm arg
  have _s2 : ¬p 67 := fun arg => h1020 hm arg
  have _s3 : ¬p 68 := fun arg => h1005 hm arg
  have _s4 : ¬p 69 := fun arg => h991 hm arg
  exact h820 hm _s0 _s1 v0 _s2 _s3 _s4

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h1033 hm arg)
  have _s1 : ¬p 47 := fun arg => h988 hm arg
  have _s2 : ¬p 3 := fun arg => h1011 hm arg
  exact h73 hm _s0 _s2 _s1 v0

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h1033 hm arg)
  exact h770 hm v0 _s0

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1034 hm arg
  exact h464 hm v0 _s0

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1034 hm arg
  exact h683 hm v0 _s0

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 79 := Classical.byContradiction (fun arg => h1037 hm arg)
  have _s1 : ¬p 4 := fun arg => h1034 hm arg
  exact h344 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1050 hm)

theorem decoded : (numeric data).relabel (decode 5 12) = specification 5 12 [] := by rfl

theorem covered : (specification 5 12 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 12) unsat

#print axioms covered

end Green28R06.Pair05x12

