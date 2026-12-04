import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x11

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
   [14],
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
   [-41,9],
   [-41,-10],
   [41,-9,10],
   [-42,11],
   [-42,-12],
   [42,-11,12],
   [37,38,39,40,41,42],
   [-43,1],
   [-43,13],
   [43,-1,-13],
   [-43,2],
   [-43,14],
   [-44,1],
   [-44,15]]

private def chunk2 : List (List Int) :=
  [[44,-1,-15],
   [-45,3],
   [-45,13],
   [45,-3,-13],
   [-44,2,45],
   [-44,16,45],
   [-2,-16,-45],
   [-45,4,44],
   [-45,14,44],
   [-4,-14,-44],
   [-46,1],
   [-46,17],
   [46,-1,-17],
   [-47,3],
   [-47,15],
   [47,-3,-15],
   [-48,5],
   [-48,13],
   [48,-5,-13],
   [-46,2,47,48],
   [-46,18,47,48],
   [-2,-18,-47],
   [-2,-18,-48],
   [-47,4,46,48]]

private def chunk3 : List (List Int) :=
  [[-47,16,46,48],
   [-4,-16,-46],
   [-4,-16,-48],
   [-48,6,46,47],
   [-48,14,46,47],
   [-6,-14,-46],
   [-6,-14,-47],
   [-49,1],
   [-49,19],
   [49,-1,-19],
   [-50,3],
   [-50,17],
   [50,-3,-17],
   [-51,5],
   [-51,15],
   [51,-5,-15],
   [-52,7],
   [-52,13],
   [52,-7,-13],
   [-49,2,50,51,52],
   [-49,20,50,51,52],
   [-2,-20,-50],
   [-2,-20,-51],
   [-2,-20,-52]]

private def chunk4 : List (List Int) :=
  [[-50,4,49,51,52],
   [-50,18,49,51,52],
   [-4,-18,-49],
   [-4,-18,-51],
   [-4,-18,-52],
   [-51,6,49,50,52],
   [-51,16,49,50,52],
   [-6,-16,-49],
   [-6,-16,-50],
   [-6,-16,-52],
   [-52,8,49,50,51],
   [-52,14,49,50,51],
   [-8,-14,-49],
   [-8,-14,-50],
   [-8,-14,-51],
   [-53,1],
   [-53,21],
   [53,-1,-21],
   [-54,3],
   [-54,19],
   [54,-3,-19],
   [-55,5],
   [-55,17],
   [55,-5,-17]]

private def chunk5 : List (List Int) :=
  [[-56,7],
   [-56,15],
   [56,-7,-15],
   [-57,9],
   [-57,13],
   [57,-9,-13],
   [-53,2,54,55,56,57],
   [-53,22,54,55,56,57],
   [-2,-22,-54],
   [-2,-22,-55],
   [-2,-22,-56],
   [-2,-22,-57],
   [-54,4,53,55,56,57],
   [-54,20,53,55,56,57],
   [-4,-20,-53],
   [-4,-20,-55],
   [-4,-20,-56],
   [-4,-20,-57],
   [-55,6,53,54,56,57],
   [-55,18,53,54,56,57],
   [-6,-18,-53],
   [-6,-18,-54],
   [-6,-18,-56],
   [-6,-18,-57]]

private def chunk6 : List (List Int) :=
  [[-56,8,53,54,55,57],
   [-56,16,53,54,55,57],
   [-8,-16,-53],
   [-8,-16,-54],
   [-8,-16,-55],
   [-8,-16,-57],
   [-57,10,53,54,55,56],
   [-57,14,53,54,55,56],
   [-10,-14,-53],
   [-10,-14,-54],
   [-10,-14,-55],
   [-10,-14,-56],
   [-58,1],
   [-58,23],
   [58,-1,-23],
   [-59,3],
   [-59,21],
   [59,-3,-21],
   [-60,5],
   [-60,19],
   [60,-5,-19],
   [-61,7],
   [-61,17],
   [61,-7,-17]]

private def chunk7 : List (List Int) :=
  [[-62,9],
   [-62,15],
   [62,-9,-15],
   [-63,11],
   [-63,13],
   [63,-11,-13],
   [-58,2,59,60,61,62,63],
   [-58,24,59,60,61,62,63],
   [-2,-24,-59],
   [-2,-24,-60],
   [-2,-24,-61],
   [-2,-24,-62],
   [-2,-24,-63],
   [-59,4,58,60,61,62,63],
   [-59,22,58,60,61,62,63],
   [-4,-22,-58],
   [-4,-22,-60],
   [-4,-22,-61],
   [-4,-22,-62],
   [-4,-22,-63],
   [-60,6,58,59,61,62,63],
   [-60,20,58,59,61,62,63],
   [-6,-20,-58],
   [-6,-20,-59]]

private def chunk8 : List (List Int) :=
  [[-6,-20,-61],
   [-6,-20,-62],
   [-6,-20,-63],
   [-61,8,58,59,60,62,63],
   [-61,18,58,59,60,62,63],
   [-8,-18,-58],
   [-8,-18,-59],
   [-8,-18,-60],
   [-8,-18,-62],
   [-8,-18,-63],
   [-62,10,58,59,60,61,63],
   [-62,16,58,59,60,61,63],
   [-10,-16,-58],
   [-10,-16,-59],
   [-10,-16,-60],
   [-10,-16,-61],
   [-10,-16,-63],
   [-63,12,58,59,60,61,62],
   [-63,14,58,59,60,61,62],
   [-12,-14,-58],
   [-12,-14,-59],
   [-12,-14,-60],
   [-12,-14,-61],
   [-12,-14,-62]]

private def chunk9 : List (List Int) :=
  [[-64,1],
   [-64,25],
   [64,-1,-25],
   [-65,3],
   [-65,23],
   [65,-3,-23],
   [-66,5],
   [-66,21],
   [66,-5,-21],
   [-67,7],
   [-67,19],
   [67,-7,-19],
   [-68,9],
   [-68,17],
   [68,-9,-17],
   [-69,11],
   [-69,15],
   [69,-11,-15],
   [-64,2,65,66,67,68,69],
   [-64,26,65,66,67,68,69],
   [-2,-26,-65],
   [-2,-26,-66],
   [-2,-26,-67],
   [-2,-26,-68]]

private def chunk10 : List (List Int) :=
  [[-2,-26,-69],
   [-65,4,64,66,67,68,69],
   [-65,24,64,66,67,68,69],
   [-4,-24,-64],
   [-4,-24,-66],
   [-4,-24,-67],
   [-4,-24,-68],
   [-4,-24,-69],
   [-66,6,64,65,67,68,69],
   [-66,22,64,65,67,68,69],
   [-6,-22,-64],
   [-6,-22,-65],
   [-6,-22,-67],
   [-6,-22,-68],
   [-6,-22,-69],
   [-67,8,64,65,66,68,69],
   [-67,20,64,65,66,68,69],
   [-8,-20,-64],
   [-8,-20,-65],
   [-8,-20,-66],
   [-8,-20,-68],
   [-8,-20,-69],
   [-68,10,64,65,66,67,69],
   [-68,18,64,65,66,67,69]]

private def chunk11 : List (List Int) :=
  [[-10,-18,-64],
   [-10,-18,-65],
   [-10,-18,-66],
   [-10,-18,-67],
   [-10,-18,-69],
   [-69,12,64,65,66,67,68],
   [-69,16,64,65,66,67,68],
   [-12,-16,-64],
   [-12,-16,-65],
   [-12,-16,-66],
   [-12,-16,-67],
   [-12,-16,-68],
   [-70,1],
   [-70,27],
   [70,-1,-27],
   [-71,3],
   [-71,25],
   [71,-3,-25],
   [-72,5],
   [-72,23],
   [72,-5,-23],
   [-73,7],
   [-73,21],
   [73,-7,-21]]

private def chunk12 : List (List Int) :=
  [[-74,9],
   [-74,19],
   [74,-9,-19],
   [-75,11],
   [-75,17],
   [75,-11,-17],
   [-70,2,71,72,73,74,75],
   [-70,28,71,72,73,74,75],
   [-2,-28,-71],
   [-2,-28,-72],
   [-2,-28,-73],
   [-2,-28,-74],
   [-2,-28,-75],
   [-71,4,70,72,73,74,75],
   [-71,26,70,72,73,74,75],
   [-4,-26,-70],
   [-4,-26,-72],
   [-4,-26,-73],
   [-4,-26,-74],
   [-4,-26,-75],
   [-72,6,70,71,73,74,75],
   [-72,24,70,71,73,74,75],
   [-6,-24,-70],
   [-6,-24,-71]]

private def chunk13 : List (List Int) :=
  [[-6,-24,-73],
   [-6,-24,-74],
   [-6,-24,-75],
   [-73,8,70,71,72,74,75],
   [-73,22,70,71,72,74,75],
   [-8,-22,-70],
   [-8,-22,-71],
   [-8,-22,-72],
   [-8,-22,-74],
   [-8,-22,-75],
   [-74,10,70,71,72,73,75],
   [-74,20,70,71,72,73,75],
   [-10,-20,-70],
   [-10,-20,-71],
   [-10,-20,-72],
   [-10,-20,-73],
   [-10,-20,-75],
   [-75,12,70,71,72,73,74],
   [-75,18,70,71,72,73,74],
   [-12,-18,-70],
   [-12,-18,-71],
   [-12,-18,-72],
   [-12,-18,-73],
   [-12,-18,-74]]

private def chunk14 : List (List Int) :=
  [[-76,1],
   [-76,29],
   [76,-1,-29],
   [-77,3],
   [-77,27],
   [77,-3,-27],
   [-78,5],
   [-78,25],
   [78,-5,-25],
   [-79,7],
   [-79,23],
   [79,-7,-23],
   [-80,9],
   [-80,21],
   [80,-9,-21],
   [-81,11],
   [-81,19],
   [81,-11,-19],
   [-76,2,77,78,79,80,81],
   [-76,30,77,78,79,80,81],
   [-2,-30,-77],
   [-2,-30,-78],
   [-2,-30,-79],
   [-2,-30,-80]]

private def chunk15 : List (List Int) :=
  [[-2,-30,-81],
   [-77,4,76,78,79,80,81],
   [-77,28,76,78,79,80,81],
   [-4,-28,-76],
   [-4,-28,-78],
   [-4,-28,-79],
   [-4,-28,-80],
   [-4,-28,-81],
   [-78,6,76,77,79,80,81],
   [-78,26,76,77,79,80,81],
   [-6,-26,-76],
   [-6,-26,-77],
   [-6,-26,-79],
   [-6,-26,-80],
   [-6,-26,-81],
   [-79,8,76,77,78,80,81],
   [-79,24,76,77,78,80,81],
   [-8,-24,-76],
   [-8,-24,-77],
   [-8,-24,-78],
   [-8,-24,-80],
   [-8,-24,-81],
   [-80,10,76,77,78,79,81],
   [-80,22,76,77,78,79,81]]

private def chunk16 : List (List Int) :=
  [[-10,-22,-76],
   [-10,-22,-77],
   [-10,-22,-78],
   [-10,-22,-79],
   [-10,-22,-81],
   [-81,12,76,77,78,79,80],
   [-81,20,76,77,78,79,80],
   [-12,-20,-76],
   [-12,-20,-77],
   [-12,-20,-78],
   [-12,-20,-79],
   [-12,-20,-80],
   [-82,1],
   [-82,31],
   [82,-1,-31],
   [-83,3],
   [-83,29],
   [83,-3,-29],
   [-84,5],
   [-84,27],
   [84,-5,-27],
   [-85,7],
   [-85,25],
   [85,-7,-25]]

private def chunk17 : List (List Int) :=
  [[-86,9],
   [-86,23],
   [86,-9,-23],
   [-87,11],
   [-87,21],
   [87,-11,-21],
   [-82,2,83,84,85,86,87],
   [-82,32,83,84,85,86,87],
   [-2,-32,-83],
   [-2,-32,-84],
   [-2,-32,-85],
   [-2,-32,-86],
   [-2,-32,-87],
   [-83,4,82,84,85,86,87],
   [-83,30,82,84,85,86,87],
   [-4,-30,-82],
   [-4,-30,-84],
   [-4,-30,-85],
   [-4,-30,-86],
   [-4,-30,-87],
   [-84,6,82,83,85,86,87],
   [-84,28,82,83,85,86,87],
   [-6,-28,-82],
   [-6,-28,-83]]

private def chunk18 : List (List Int) :=
  [[-6,-28,-85],
   [-6,-28,-86],
   [-6,-28,-87],
   [-85,8,82,83,84,86,87],
   [-85,26,82,83,84,86,87],
   [-8,-26,-82],
   [-8,-26,-83],
   [-8,-26,-84],
   [-8,-26,-86],
   [-8,-26,-87],
   [-86,10,82,83,84,85,87],
   [-86,24,82,83,84,85,87],
   [-10,-24,-82],
   [-10,-24,-83],
   [-10,-24,-84],
   [-10,-24,-85],
   [-10,-24,-87],
   [-87,12,82,83,84,85,86],
   [-87,22,82,83,84,85,86],
   [-12,-22,-82],
   [-12,-22,-83],
   [-12,-22,-84],
   [-12,-22,-85],
   [-12,-22,-86]]

private def chunk19 : List (List Int) :=
  [[-88,1],
   [-88,33],
   [88,-1,-33],
   [-89,3],
   [-89,31],
   [89,-3,-31],
   [-90,5],
   [-90,29],
   [90,-5,-29],
   [-91,7],
   [-91,27],
   [91,-7,-27],
   [-92,9],
   [-92,25],
   [92,-9,-25],
   [-93,11],
   [-93,23],
   [93,-11,-23],
   [-88,2,89,90,91,92,93],
   [-88,34,89,90,91,92,93],
   [-2,-34,-89],
   [-2,-34,-90],
   [-2,-34,-91],
   [-2,-34,-92]]

private def chunk20 : List (List Int) :=
  [[-2,-34,-93],
   [-89,4,88,90,91,92,93],
   [-89,32,88,90,91,92,93],
   [-4,-32,-88],
   [-4,-32,-90],
   [-4,-32,-91],
   [-4,-32,-92],
   [-4,-32,-93],
   [-90,6,88,89,91,92,93],
   [-90,30,88,89,91,92,93],
   [-6,-30,-88],
   [-6,-30,-89],
   [-6,-30,-91],
   [-6,-30,-92],
   [-6,-30,-93],
   [-91,8,88,89,90,92,93],
   [-91,28,88,89,90,92,93],
   [-8,-28,-88],
   [-8,-28,-89],
   [-8,-28,-90],
   [-8,-28,-92],
   [-8,-28,-93],
   [-92,10,88,89,90,91,93],
   [-92,26,88,89,90,91,93]]

private def chunk21 : List (List Int) :=
  [[-10,-26,-88],
   [-10,-26,-89],
   [-10,-26,-90],
   [-10,-26,-91],
   [-10,-26,-93],
   [-93,12,88,89,90,91,92],
   [-93,24,88,89,90,91,92],
   [-12,-24,-88],
   [-12,-24,-89],
   [-12,-24,-90],
   [-12,-24,-91],
   [-12,-24,-92],
   [-94,1],
   [-94,35],
   [94,-1,-35],
   [-95,3],
   [-95,33],
   [95,-3,-33],
   [-96,5],
   [-96,31],
   [96,-5,-31],
   [-97,7],
   [-97,29],
   [97,-7,-29]]

private def chunk22 : List (List Int) :=
  [[-98,9],
   [-98,27],
   [98,-9,-27],
   [-99,11],
   [-99,25],
   [99,-11,-25],
   [-94,2,95,96,97,98,99],
   [-94,36,95,96,97,98,99],
   [-2,-36,-95],
   [-2,-36,-96],
   [-2,-36,-97],
   [-2,-36,-98],
   [-2,-36,-99],
   [-95,4,94,96,97,98,99],
   [-95,34,94,96,97,98,99],
   [-4,-34,-94],
   [-4,-34,-96],
   [-4,-34,-97],
   [-4,-34,-98],
   [-4,-34,-99],
   [-96,6,94,95,97,98,99],
   [-96,32,94,95,97,98,99],
   [-6,-32,-94],
   [-6,-32,-95]]

private def chunk23 : List (List Int) :=
  [[-6,-32,-97],
   [-6,-32,-98],
   [-6,-32,-99],
   [-97,8,94,95,96,98,99],
   [-97,30,94,95,96,98,99],
   [-8,-30,-94],
   [-8,-30,-95],
   [-8,-30,-96],
   [-8,-30,-98],
   [-8,-30,-99],
   [-98,10,94,95,96,97,99],
   [-98,28,94,95,96,97,99],
   [-10,-28,-94],
   [-10,-28,-95],
   [-10,-28,-96],
   [-10,-28,-97],
   [-10,-28,-99],
   [-99,12,94,95,96,97,98],
   [-99,26,94,95,96,97,98],
   [-12,-26,-94],
   [-12,-26,-95],
   [-12,-26,-96],
   [-12,-26,-97],
   [-12,-26,-98]]

private def chunk24 : List (List Int) :=
  [[-100,3],
   [-100,35],
   [100,-3,-35],
   [-101,5],
   [-101,33],
   [101,-5,-33],
   [-102,7],
   [-102,31],
   [102,-7,-31],
   [-103,9],
   [-103,29],
   [103,-9,-29],
   [-104,11],
   [-104,27],
   [104,-11,-27],
   [-100,4,101,102,103,104],
   [-100,36,101,102,103,104],
   [-4,-36,-101],
   [-4,-36,-102],
   [-4,-36,-103],
   [-4,-36,-104],
   [-101,6,100,102,103,104],
   [-101,34,100,102,103,104],
   [-6,-34,-100]]

private def chunk25 : List (List Int) :=
  [[-6,-34,-102],
   [-6,-34,-103],
   [-6,-34,-104],
   [-102,8,100,101,103,104],
   [-102,32,100,101,103,104],
   [-8,-32,-100],
   [-8,-32,-101],
   [-8,-32,-103],
   [-8,-32,-104],
   [-103,10,100,101,102,104],
   [-103,30,100,101,102,104],
   [-10,-30,-100],
   [-10,-30,-101],
   [-10,-30,-102],
   [-10,-30,-104],
   [-104,12,100,101,102,103],
   [-104,28,100,101,102,103],
   [-12,-28,-100],
   [-12,-28,-101],
   [-12,-28,-102],
   [-12,-28,-103],
   [-105,5],
   [-105,35],
   [105,-5,-35]]

private def chunk26 : List (List Int) :=
  [[-106,7],
   [-106,33],
   [106,-7,-33],
   [-107,9],
   [-107,31],
   [107,-9,-31],
   [-108,11],
   [-108,29],
   [108,-11,-29],
   [-105,6,106,107,108],
   [-105,36,106,107,108],
   [-6,-36,-106],
   [-6,-36,-107],
   [-6,-36,-108],
   [-106,8,105,107,108],
   [-106,34,105,107,108],
   [-8,-34,-105],
   [-8,-34,-107],
   [-8,-34,-108],
   [-107,10,105,106,108],
   [-107,32,105,106,108],
   [-10,-32,-105],
   [-10,-32,-106],
   [-10,-32,-108]]

private def chunk27 : List (List Int) :=
  [[-108,12,105,106,107],
   [-108,30,105,106,107],
   [-12,-30,-105],
   [-12,-30,-106],
   [-12,-30,-107],
   [-109,7],
   [-109,35],
   [109,-7,-35],
   [-110,9],
   [-110,33],
   [110,-9,-33],
   [-111,11],
   [-111,31],
   [111,-11,-31],
   [-109,8,110,111],
   [-109,36,110,111],
   [-8,-36,-110],
   [-8,-36,-111],
   [-110,10,109,111],
   [-110,34,109,111],
   [-10,-34,-109],
   [-10,-34,-111],
   [-111,12,109,110],
   [-111,32,109,110]]

private def chunk28 : List (List Int) :=
  [[-12,-32,-109],
   [-12,-32,-110],
   [-112,9],
   [-112,35],
   [112,-9,-35],
   [-113,11],
   [-113,33],
   [113,-11,-33],
   [-112,10,113],
   [-112,36,113],
   [-10,-36,-113],
   [-113,12,112],
   [-113,34,112],
   [-12,-34,-112],
   [-114,11],
   [-114,35],
   [114,-11,-35],
   [-114,12],
   [-114,36]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-2] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,3] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-4] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,5] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-6] := hm 1 5 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,7] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-8] := hm 1 8 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,9] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-10] := hm 1 11 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-12] := hm 1 14 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,38,39,40,41,42] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-13] := hm 1 19 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,15] := hm 1 23 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-15] := hm 2 0 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-3,-13] := hm 2 3 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-45] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,4,44] := hm 2 7 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-44] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,17] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-17] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,3] := hm 2 13 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-3,-15] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,5] := hm 2 16 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-5,-13] := hm 2 18 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-47] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-48] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,4,46,48] := hm 2 23 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,6,46,47] := hm 3 3 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-46] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-47] := hm 3 6 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,19] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-19] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,3] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,17] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3,-17] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,5] := hm 3 13 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-5,-15] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,7] := hm 3 16 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-7,-13] := hm 3 18 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-50] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-51] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-52] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49,51,52] := hm 4 0 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,8,49,50,51] := hm 4 10 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-49] := hm 4 12 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-50] := hm 4 13 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-51] := hm 4 14 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,21] := hm 4 16 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-21] := hm 4 17 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,5] := hm 4 21 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,7] := hm 5 0 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,9] := hm 5 3 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-9,-13] := hm 5 5 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-54] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-55] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-56] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-57] := hm 5 11 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-53] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-54] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-55] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-56] := hm 6 11 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-1,-23] := hm 6 14 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-3,-21] := hm 6 17 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-7,-17] := hm 6 23 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-9,-15] := hm 7 2 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-11,-13] := hm 7 5 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-59] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-60] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-61] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-62] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-63] := hm 7 12 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-63] := hm 7 19 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-63] := hm 8 2 _ rfl

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-63] := hm 8 9 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-63] := hm 8 16 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-58] := hm 8 19 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-59] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-60] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-61] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-62] := hm 8 23 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,25] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-1,-25] := hm 9 2 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,23] := hm 9 4 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,5] := hm 9 6 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,7] := hm 9 9 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,9] := hm 9 12 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-11,-15] := hm 9 17 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,26,65,66,67,68,69] := hm 9 19 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-66] := hm 9 21 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-67] := hm 9 22 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-68] := hm 9 23 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-69] := hm 10 0 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,6,64,65,67,68,69] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,22,64,65,67,68,69] := hm 10 9 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,8,64,65,66,68,69] := hm 10 15 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,20,64,65,66,68,69] := hm 10 16 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,10,64,65,66,67,69] := hm 10 22 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,18,64,65,66,67,69] := hm 10 23 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,16,64,65,66,67,68] := hm 11 6 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-64] := hm 11 7 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-66] := hm 11 9 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-67] := hm 11 10 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-68] := hm 11 11 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-1,-27] := hm 11 14 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,25] := hm 11 16 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,23] := hm 11 19 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,7] := hm 11 21 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,9] := hm 12 0 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-11,-17] := hm 12 5 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,28,71,72,73,74,75] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-71] := hm 12 8 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-73] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-74] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-75] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,4,70,72,73,74,75] := hm 12 13 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,26,70,72,73,74,75] := hm 12 14 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,8,70,71,72,74,75] := hm 13 3 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,22,70,71,72,74,75] := hm 13 4 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,10,70,71,72,73,75] := hm 13 10 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,20,70,71,72,73,75] := hm 13 11 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,18,70,71,72,73,74] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-70] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-71] := hm 13 20 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-73] := hm 13 22 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-74] := hm 13 23 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,29] := hm 14 1 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-1,-29] := hm 14 2 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,3] := hm 14 3 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,25] := hm 14 7 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,23] := hm 14 10 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,9] := hm 14 12 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,21] := hm 14 13 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-11,-19] := hm 14 17 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,30,77,78,79,80,81] := hm 14 19 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-77] := hm 14 20 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-78] := hm 14 21 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-80] := hm 14 23 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-81] := hm 15 0 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,4,76,78,79,80,81] := hm 15 1 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,28,76,78,79,80,81] := hm 15 2 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,6,76,77,79,80,81] := hm 15 8 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,26,76,77,79,80,81] := hm 15 9 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,10,76,77,78,79,81] := hm 15 22 _ rfl

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,22,76,77,78,79,81] := hm 15 23 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,20,76,77,78,79,80] := hm 16 6 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-76] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-77] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-78] := hm 16 9 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-80] := hm 16 11 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,31] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-1,-31] := hm 16 14 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,29] := hm 16 16 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,5] := hm 16 18 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,25] := hm 16 22 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,23] := hm 17 1 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,21] := hm 17 4 _ rfl

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-11,-21] := hm 17 5 _ rfl

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,32,83,84,85,86,87] := hm 17 7 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-83] := hm 17 8 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-84] := hm 17 9 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-85] := hm 17 10 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-87] := hm 17 12 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,4,82,84,85,86,87] := hm 17 13 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,30,82,84,85,86,87] := hm 17 14 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,6,82,83,85,86,87] := hm 17 20 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,28,82,83,85,86,87] := hm 17 21 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,8,82,83,84,86,87] := hm 18 3 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,26,82,83,84,86,87] := hm 18 4 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,22,82,83,84,85,86] := hm 18 18 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-82] := hm 18 19 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-83] := hm 18 20 _ rfl

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-84] := hm 18 21 _ rfl

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-85] := hm 18 22 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,33] := hm 19 1 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-1,-33] := hm 19 2 _ rfl

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,3] := hm 19 3 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,31] := hm 19 4 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-3,-31] := hm 19 5 _ rfl

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,5] := hm 19 6 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,29] := hm 19 7 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-5,-29] := hm 19 8 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,7] := hm 19 9 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,27] := hm 19 10 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,25] := hm 19 13 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,23] := hm 19 16 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,34,89,90,91,92,93] := hm 19 19 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-89] := hm 19 20 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-91] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-92] := hm 19 23 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,4,88,90,91,92,93] := hm 20 1 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,32,88,90,91,92,93] := hm 20 2 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,6,88,89,91,92,93] := hm 20 8 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,30,88,89,91,92,93] := hm 20 9 _ rfl

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,8,88,89,90,92,93] := hm 20 15 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,28,88,89,90,92,93] := hm 20 16 _ rfl

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,10,88,89,90,91,93] := hm 20 22 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,26,88,89,90,91,93] := hm 20 23 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-1,-35] := hm 21 14 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-3,-33] := hm 21 17 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-5,-31] := hm 21 20 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-7,-29] := hm 21 23 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-9,-27] := hm 22 2 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-11,-25] := hm 22 5 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-95] := hm 22 8 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-96] := hm 22 9 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-97] := hm 22 10 _ rfl

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 22 11 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-99] := hm 22 12 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-94] := hm 22 15 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-94] := hm 22 22 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-94] := hm 23 5 _ rfl

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-94] := hm 23 12 _ rfl

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-3,-35] := hm 24 2 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,33] := hm 24 4 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,7] := hm 24 6 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,9] := hm 24 9 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-11,-27] := hm 24 14 _ rfl

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-101] := hm 24 17 _ rfl

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-102] := hm 24 18 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-103] := hm 24 19 _ rfl

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-104] := hm 24 20 _ rfl

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-100] := hm 25 17 _ rfl

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-101] := hm 25 18 _ rfl

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-102] := hm 25 19 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-103] := hm 25 20 _ rfl

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,5] := hm 25 21 _ rfl

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-5,-35] := hm 25 23 _ rfl

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,7] := hm 26 0 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,33] := hm 26 1 _ rfl

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-7,-33] := hm 26 2 _ rfl

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,9] := hm 26 3 _ rfl

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,31] := hm 26 4 _ rfl

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-9,-31] := hm 26 5 _ rfl

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,29] := hm 26 7 _ rfl

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-11,-29] := hm 26 8 _ rfl

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,6,106,107,108] := hm 26 9 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-106] := hm 26 11 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-107] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-108] := hm 26 13 _ rfl

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,32,105,106,108] := hm 26 20 _ rfl

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-105] := hm 27 2 _ rfl

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-106] := hm 27 3 _ rfl

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-107] := hm 27 4 _ rfl

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,7] := hm 27 5 _ rfl

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-7,-35] := hm 27 7 _ rfl

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,33] := hm 27 9 _ rfl

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-9,-33] := hm 27 10 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,31] := hm 27 12 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-11,-31] := hm 27 13 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,8,110,111] := hm 27 14 _ rfl

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-110] := hm 27 16 _ rfl

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-111] := hm 27 17 _ rfl

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,10,109,111] := hm 27 18 _ rfl

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-109] := hm 28 0 _ rfl

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-110] := hm 28 1 _ rfl

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,9] := hm 28 2 _ rfl

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-9,-35] := hm 28 4 _ rfl

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,33] := hm 28 6 _ rfl

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-11,-33] := hm 28 7 _ rfl

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,10,113] := hm 28 8 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-113] := hm 28 10 _ rfl

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,34,112] := hm 28 12 _ rfl

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-112] := hm 28 13 _ rfl

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-11,-35] := hm 28 16 _ rfl

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h9 hm _s0 v0

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h20 hm _s0 v0

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h24 hm v0 _s0

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h39 hm v0 _s0

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,39,40,41] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 36 := fun arg => h696 hm arg
  have _s1 : ¬p 41 := fun arg => h697 hm arg
  exact h41 hm _s0 v0 v1 v2 v3 _s1

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h694 hm arg)
  exact h44 hm v0 _s0 _s1

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  exact h49 hm v0 _s0 v1

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h694 hm arg)
  exact h52 hm v0 v1 _s0

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h55 hm _s0 v0 v1

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h58 hm v0 _s0 v1

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  exact h61 hm v0 _s0 v1

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h694 hm arg)
  exact h67 hm v0 v1 _s0

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h70 hm _s0 v0 v1

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h71 hm _s0 v0 v1

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h78 hm v0 _s0 v1

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-47] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h79 hm v0 _s0 v1

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  exact h82 hm v0 _s0 v1

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h694 hm arg)
  exact h91 hm v0 v1 _s0

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h94 hm _s0 v0 v1

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h95 hm _s0 v0 v1

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h96 hm _s0 v0 v1

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-49] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-50] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-51] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h694 hm arg)
  exact h126 hm v0 v1 _s0

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-53] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h153 hm v0 _s0 v1

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-54] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h154 hm v0 _s0 v1

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-55] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h155 hm v0 _s0 v1

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-56] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h156 hm v0 _s0 v1

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h694 hm arg)
  exact h174 hm v0 _s0 _s1

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h177 hm _s0 v0 v1

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h178 hm _s0 v0 v1

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 62 := Classical.byContradiction (fun arg => h729 hm arg)
  exact h181 hm _s0 v0 _s1

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 62 := Classical.byContradiction (fun arg => h729 hm arg)
  exact h188 hm v0 v1 _s0

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 62 := Classical.byContradiction (fun arg => h729 hm arg)
  exact h195 hm v0 v1 _s0

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 62 := Classical.byContradiction (fun arg => h729 hm arg)
  exact h202 hm v0 v1 _s0

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 62 := Classical.byContradiction (fun arg => h729 hm arg)
  exact h209 hm v0 v1 _s0

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h212 hm _s0 _s1 v0

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 57 := fun arg => h739 hm arg
  exact h728 hm _s0 v0

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h213 hm _s0 _s1 v0

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h214 hm _s0 _s1 v0

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h215 hm _s0 _s1 v0

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h216 hm _s0 _s1 v0

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h740 hm arg
  exact h221 hm v0 _s0

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  exact h234 hm v0 _s0 v1

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,26,66,67,68,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 64 := fun arg => h746 hm arg
  exact h236 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h238 hm _s0 v0 v1

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h239 hm _s0 v0 v1

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h240 hm _s0 v0 v1

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h241 hm _s0 v0 v1

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,6,64,67,68,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 64 := fun arg => h746 hm arg
  exact h249 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,22,64,67,68,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 64 := fun arg => h746 hm arg
  exact h250 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,8,64,66,68,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 64 := fun arg => h746 hm arg
  exact h256 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,20,64,66,68,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 64 := fun arg => h746 hm arg
  exact h257 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,10,64,66,67,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 64 := fun arg => h746 hm arg
  exact h263 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,18,64,66,67,69] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 64 := fun arg => h746 hm arg
  exact h264 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,16,64,66,67,68] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 64 := fun arg => h746 hm arg
  exact h271 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-64] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h272 hm _s0 v0 v1

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-66] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h274 hm _s0 v0 v1

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-67] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h275 hm _s0 v0 v1

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-68] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h276 hm _s0 v0 v1

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  exact h279 hm v0 _s0 v1

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h740 hm arg
  exact h284 hm v0 _s0

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  exact h294 hm v0 _s0 v1

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,28,71,73,74,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 71 := fun arg => h765 hm arg
  exact h296 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h297 hm _s0 v0 v1

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h299 hm _s0 v0 v1

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h300 hm _s0 v0 v1

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h301 hm _s0 v0 v1

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,4,70,73,74,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 71 := fun arg => h765 hm arg
  exact h302 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,26,70,73,74,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 71 := fun arg => h765 hm arg
  exact h303 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,8,70,71,74,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 71 := fun arg => h765 hm arg
  exact h316 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,22,70,71,74,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 71 := fun arg => h765 hm arg
  exact h317 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,10,70,71,73,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 71 := fun arg => h765 hm arg
  exact h323 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,20,70,71,73,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 71 := fun arg => h765 hm arg
  exact h324 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,18,70,71,73,74] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 71 := fun arg => h765 hm arg
  exact h331 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-70] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-71] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h333 hm _s0 v0 v1

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-73] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h335 hm _s0 v0 v1

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-74] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h336 hm _s0 v0 v1

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  exact h339 hm v0 _s0 v1

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h740 hm arg
  exact h347 hm v0 _s0

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  exact h354 hm v0 _s0 v1

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,30,77,78,80,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h784 hm arg
  exact h356 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h357 hm _s0 v0 v1

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h358 hm _s0 v0 v1

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h360 hm _s0 v0 v1

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h361 hm _s0 v0 v1

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,4,76,78,80,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h784 hm arg
  exact h362 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,28,76,78,80,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h784 hm arg
  exact h363 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,6,76,77,80,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h784 hm arg
  exact h369 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,26,76,77,80,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h784 hm arg
  exact h370 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,10,76,77,78,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h784 hm arg
  exact h383 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,22,76,77,78,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h784 hm arg
  exact h384 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,20,76,77,78,80] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 78 := fun arg => h784 hm arg
  exact h391 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-76] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h392 hm _s0 v0 v1

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-77] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h393 hm _s0 v0 v1

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-78] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h394 hm _s0 v0 v1

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-80] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h396 hm _s0 v0 v1

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  exact h399 hm v0 _s0 v1

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h740 hm arg
  exact h410 hm v0 _s0

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  exact h414 hm v0 _s0 v1

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,32,83,84,85,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h803 hm arg
  exact h416 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h417 hm _s0 v0 v1

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h418 hm _s0 v0 v1

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h419 hm _s0 v0 v1

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h421 hm _s0 v0 v1

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,4,82,84,85,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h803 hm arg
  exact h422 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,30,82,84,85,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h803 hm arg
  exact h423 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,6,82,83,85,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h803 hm arg
  exact h429 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,28,82,83,85,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h803 hm arg
  exact h430 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,8,82,83,84,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h803 hm arg
  exact h436 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,26,82,83,84,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h803 hm arg
  exact h437 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,22,82,83,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 85 := fun arg => h803 hm arg
  exact h451 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-82] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h452 hm _s0 v0 v1

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-83] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h453 hm _s0 v0 v1

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-84] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h454 hm _s0 v0 v1

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-85] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h455 hm _s0 v0 v1

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  exact h459 hm v0 _s0 v1

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h740 hm arg
  exact h473 hm v0 _s0

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,34,89,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h822 hm arg
  exact h476 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h477 hm _s0 v0 v1

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h478 hm _s0 v0 v1

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h479 hm _s0 v0 v1

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h480 hm _s0 v0 v1

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,4,88,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h822 hm arg
  exact h482 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,32,88,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h822 hm arg
  exact h483 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,6,88,89,91,92] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h822 hm arg
  exact h489 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,30,88,89,91,92] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h822 hm arg
  exact h490 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,8,88,89,90,92] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h822 hm arg
  exact h496 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,28,88,89,90,92] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h822 hm arg
  exact h497 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,10,88,89,90,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h822 hm arg
  exact h503 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,26,88,89,90,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 92 := fun arg => h822 hm arg
  exact h504 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h692 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h695 hm arg)
  exact h519 hm v0 _s0 _s1

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  exact h534 hm v0 _s0 v1

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h537 hm _s0 _s1 v0

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h538 hm _s0 _s1 v0

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h539 hm _s0 _s1 v0

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h540 hm _s0 _s1 v0

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h541 hm _s0 _s1 v0

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : ¬p 98 := fun arg => h842 hm arg
  exact h837 hm _s0 v0

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h843 hm arg
  exact h15 hm v0 _s0

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h843 hm arg
  exact h218 hm v0 _s0

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h843 hm arg
  exact h281 hm v0 _s0

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h843 hm arg
  exact h344 hm v0 _s0

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h843 hm arg
  exact h407 hm v0 _s0

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h843 hm arg
  exact h470 hm v0 _s0

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h836 hm arg)
  exact h544 hm v0 v1 _s0

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h836 hm arg)
  exact h551 hm v0 v1 _s0

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h836 hm arg)
  exact h558 hm v0 v1 _s0

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28] := by
  intro v0 v1
  have _s0 : p 93 := Classical.byContradiction (fun arg => h836 hm arg)
  exact h565 hm v0 v1 _s0

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-3] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h695 hm arg)
  exact h579 hm v0 v1 _s0

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-27] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  exact h591 hm v0 _s0 v1

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-101] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h594 hm v0 _s0 v1

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-102] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h595 hm v0 _s0 v1

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-103] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h596 hm v0 _s0 v1

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-104] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h597 hm v0 _s0 v1

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-100] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h618 hm _s0 v0 v1

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-101] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h619 hm _s0 v0 v1

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-102] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h620 hm _s0 v0 v1

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-103] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h621 hm _s0 v0 v1

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-5] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h695 hm arg)
  exact h624 hm v0 v1 _s0

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-29] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  exact h633 hm v0 _s0 v1

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-106] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h636 hm v0 _s0 v1

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-107] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h637 hm v0 _s0 v1

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-108] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h638 hm v0 _s0 v1

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-105] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h651 hm _s0 v0 v1

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-106] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h652 hm _s0 v0 v1

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-107] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h653 hm _s0 v0 v1

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-7] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h695 hm arg)
  exact h656 hm v0 v1 _s0

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-31] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  exact h662 hm v0 _s0 v1

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-110] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h665 hm v0 _s0 v1

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-111] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h666 hm v0 _s0 v1

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-109] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h673 hm _s0 v0 v1

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-110] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h674 hm _s0 v0 v1

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-9] := by
  intro v0 v1
  have _s0 : p 34 := Classical.byContradiction (fun arg => h695 hm arg)
  exact h677 hm v0 v1 _s0

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-33] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  exact h680 hm v0 _s0 v1

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-113] := by
  intro v0 v1
  have _s0 : p 35 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h683 hm v0 _s0 v1

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-112] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h686 hm _s0 v0 v1

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h693 hm arg)
  have _s1 : p 34 := Classical.byContradiction (fun arg => h695 hm arg)
  exact h689 hm v0 _s0 _s1

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,-113] := by
  intro v0 v1
  have _s0 : ¬p 94 := fun arg => h838 hm arg
  have _s1 : ¬p 97 := fun arg => h841 hm arg
  have _s2 : ¬p 91 := fun arg => h849 hm arg
  have _s3 : ¬p 95 := fun arg => h839 hm arg
  have _s4 : ¬p 96 := fun arg => h840 hm arg
  have _s5 : p 32 := Classical.byContradiction (fun arg => h679 hm v1 arg)
  have _s6 : ¬p 2 := fun arg => h522 hm _s0 arg _s5
  have _s7 : ¬p 88 := fun arg => h460 hm arg _s6
  have _s8 : p 87 := Classical.byContradiction (fun arg => h821 hm arg _s5)
  have _s9 : ¬p 9 := fun arg => h880 hm arg v1
  have _s10 : p 8 := Classical.byContradiction (fun arg => h675 hm v0 arg)
  have _s11 : ¬p 33 := fun arg => h881 hm arg v0
  have _s12 : ¬p 26 := fun arg => h531 hm _s1 _s10 arg
  have _s13 : p 109 := Classical.byContradiction (fun arg => h659 hm arg _s10 _s5)
  have _s14 : ¬p 90 := fun arg => h467 hm arg _s12
  have _s15 : p 89 := Classical.byContradiction (fun arg => h823 hm _s8 _s11 _s7 arg _s14 _s2)
  have _s16 : p 4 := Classical.byContradiction (fun arg => h463 hm _s15 arg)
  have _s17 : p 28 := Classical.byContradiction (fun arg => h464 hm _s15 arg)
  have _s18 : ¬p 30 := fun arg => h525 hm _s3 _s16 arg
  have _s19 : ¬p 6 := fun arg => h528 hm _s4 arg _s17
  have _s20 : ¬p 110 := fun arg => h661 hm arg _s18
  have _s21 : ¬p 108 := fun arg => h654 hm arg _s19
  exact h667 hm _s13 _s9 _s21 _s20

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,-113] := by
  intro v0 v1
  have _s0 : ¬p 94 := fun arg => h838 hm arg
  have _s1 : ¬p 111 := fun arg => h883 hm arg v1
  have _s2 : p 33 := Classical.byContradiction (fun arg => h685 hm v1 arg _s1)
  have _s3 : ¬p 89 := fun arg => h825 hm _s2 arg
  have _s4 : ¬p 8 := fun arg => h878 hm _s1 arg
  have _s5 : ¬p 106 := fun arg => h628 hm arg _s4
  have _s6 : ¬p 40 := fun arg => h35 hm arg _s4
  have _s7 : p 32 := Classical.byContradiction (fun arg => h679 hm v1 arg)
  have _s8 : ¬p 2 := fun arg => h522 hm _s0 arg _s7
  have _s9 : ¬p 37 := fun arg => h26 hm arg _s8
  have _s10 : ¬p 39 := fun arg => h32 hm arg v0
  have _s11 : ¬p 105 := fun arg => h625 hm arg v0
  have _s12 : p 38 := Classical.byContradiction (fun arg => h698 hm _s9 arg _s10 _s6)
  have _s13 : p 4 := Classical.byContradiction (fun arg => h29 hm _s12 arg)
  have _s14 : ¬p 5 := fun arg => h30 hm _s12 arg
  have _s15 : p 104 := Classical.byContradiction (fun arg => h864 hm arg _s13)
  have _s16 : ¬p 28 := fun arg => h465 hm _s3 _s13 arg
  have _s17 : p 107 := Classical.byContradiction (fun arg => h634 hm _s15 _s14 _s11 _s5 arg)
  exact h632 hm _s17 _s16

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 94 := fun arg => h838 hm arg
  have _s1 : ¬p 60 := fun arg => h743 hm arg
  have _s2 : ¬p 96 := fun arg => h840 hm arg
  have _s3 : ¬p 77 := fun arg => h847 hm arg
  have _s4 : p 32 := Classical.byContradiction (fun arg => h679 hm v0 arg)
  have _s5 : ¬p 2 := fun arg => h522 hm _s0 arg _s4
  have _s6 : ¬p 37 := fun arg => h26 hm arg _s5
  have _s7 : ¬p 46 := fun arg => h62 hm arg _s5
  have _s8 : ¬p 49 := fun arg => h83 hm arg _s5
  have _s9 : ¬p 76 := fun arg => h340 hm arg _s5
  have _s10 : ¬p 111 := fun arg => h883 hm arg v0
  have _s11 : ¬p 8 := fun arg => h878 hm _s10 arg
  have _s12 : ¬p 40 := fun arg => h35 hm arg _s11
  have _s13 : ¬p 79 := fun arg => h349 hm arg _s11
  have _s14 : p 6 := Classical.byContradiction (fun arg => h884 hm arg v0)
  have _s15 : p 51 := Classical.byContradiction (fun arg => h711 hm arg _s14)
  have _s16 : ¬p 16 := fun arg => h168 hm _s1 _s14 arg
  have _s17 : ¬p 28 := fun arg => h528 hm _s2 _s14 arg
  have _s18 : p 105 := Classical.byContradiction (fun arg => h627 hm arg _s14 _s4)
  have _s19 : ¬p 19 := fun arg => h714 hm arg _s15
  have _s20 : ¬p 45 := fun arg => h60 hm arg _s16
  have _s21 : ¬p 75 := fun arg => h338 hm arg _s17
  have _s22 : ¬p 5 := fun arg => h866 hm arg _s18
  have _s23 : ¬p 80 := fun arg => h797 hm arg _s19 _s21 _s9 _s3 _s13
  have _s24 : ¬p 47 := fun arg => h76 hm arg _s22 _s20 _s7
  have _s25 : ¬p 18 := fun arg => h785 hm _s23 arg
  have _s26 : ¬p 4 := fun arg => h705 hm _s24 arg
  have _s27 : ¬p 38 := fun arg => h29 hm arg _s26
  have _s28 : ¬p 48 := fun arg => h81 hm arg _s25
  have _s29 : ¬p 50 := fun arg => h86 hm arg _s26
  have _s30 : p 39 := Classical.byContradiction (fun arg => h698 hm _s6 _s27 arg _s12)
  have _s31 : p 7 := Classical.byContradiction (fun arg => h107 hm _s15 arg _s28 _s8 _s29)
  exact h33 hm _s30 _s31

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 112 := fun arg => h885 hm arg
  exact h879 hm _s0 v0

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h886 hm arg
  exact h19 hm v0 _s0

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h886 hm arg
  exact h458 hm v0 _s0

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h886 hm arg
  exact h581 hm v0 _s0

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h886 hm arg
  exact h626 hm v0 _s0

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h886 hm arg
  exact h658 hm v0 _s0

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8,5,-109] := by
  intro v0 v1 v2
  have _s0 : ¬p 60 := fun arg => h743 hm arg
  have _s1 : ¬p 105 := fun arg => h890 hm arg
  have _s2 : ¬p 96 := fun arg => h840 hm arg
  have _s3 : ¬p 109 := fun arg => h891 hm arg
  have _s4 : ¬p 84 := fun arg => h848 hm arg
  have _s5 : ¬p 77 := fun arg => h847 hm arg
  have _s6 : ¬p 58 := fun arg => h741 hm arg
  have _s7 : ¬p 104 := fun arg => h622 hm arg v1
  have _s8 : ¬p 31 := fun arg => h876 hm arg v2
  have _s9 : p 6 := Classical.byContradiction (fun arg => h654 hm v2 arg)
  have _s10 : ¬p 28 := fun arg => h528 hm _s2 _s9 arg
  have _s11 : ¬p 107 := fun arg => h632 hm arg _s10
  have _s12 : ¬p 106 := fun arg => h645 hm arg _s8 _s7 _s1 _s11
  have _s13 : ¬p 83 := fun arg => h403 hm arg v1
  have _s14 : ¬p 50 := fun arg => h86 hm arg v1
  have _s15 : ¬p 82 := fun arg => h401 hm arg _s10
  have _s16 : ¬p 75 := fun arg => h338 hm arg _s10
  have _s17 : ¬p 16 := fun arg => h168 hm _s0 _s9 arg
  have _s18 : ¬p 49 := fun arg => h84 hm arg _s17
  have _s19 : p 51 := Classical.byContradiction (fun arg => h711 hm arg _s9)
  have _s20 : ¬p 19 := fun arg => h714 hm arg _s19
  have _s21 : p 110 := Classical.byContradiction (fun arg => h663 hm v2 v0 _s3 arg)
  have _s22 : p 48 := Classical.byContradiction (fun arg => h107 hm _s19 v0 arg _s18 _s14)
  have _s23 : p 30 := Classical.byContradiction (fun arg => h661 hm _s21 arg)
  have _s24 : p 18 := Classical.byContradiction (fun arg => h81 hm _s22 arg)
  have _s25 : p 81 := Classical.byContradiction (fun arg => h802 hm arg _s23)
  have _s26 : ¬p 8 := fun arg => h630 hm _s12 arg _s23
  have _s27 : p 80 := Classical.byContradiction (fun arg => h785 hm arg _s24)
  have _s28 : p 86 := Classical.byContradiction (fun arg => h805 hm _s25 _s8 _s15 _s13 _s4 arg)
  have _s29 : ¬p 79 := fun arg => h349 hm arg _s26
  have _s30 : p 76 := Classical.byContradiction (fun arg => h797 hm _s27 _s20 _s16 arg _s5 _s29)
  have _s31 : p 20 := Classical.byContradiction (fun arg => h413 hm _s28 arg)
  have _s32 : p 2 := Classical.byContradiction (fun arg => h340 hm _s30 arg)
  exact h162 hm _s6 _s32 _s31

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,48,46] := by
  intro v0 v1 v2
  have _s0 : p 2 := Classical.byContradiction (fun arg => h26 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h27 hm v0 arg
  have _s2 : p 44 := Classical.byContradiction (fun arg => h701 hm arg _s0)
  have _s3 : ¬p 46 := fun arg => h72 hm arg _s1 v2 v1
  have _s4 : p 43 := Classical.byContradiction (fun arg => h56 hm _s2 _s1 arg)
  have _s5 : ¬p 14 := fun arg => h64 hm _s3 _s0 arg
  exact h48 hm _s4 _s5

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 112 := fun arg => h885 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h35 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h36 hm v0 arg
  have _s3 : p 111 := Classical.byContradiction (fun arg => h878 hm arg _s1)
  exact h681 hm _s3 _s2 _s0

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,-109] := by
  intro v0 v1
  have _s0 : ¬p 60 := fun arg => h743 hm arg
  have _s1 : ¬p 40 := fun arg => h894 hm arg
  have _s2 : p 6 := Classical.byContradiction (fun arg => h654 hm v1 arg)
  have _s3 : ¬p 16 := fun arg => h168 hm _s0 _s2 arg
  have _s4 : ¬p 45 := fun arg => h60 hm arg _s3
  have _s5 : ¬p 38 := fun arg => h29 hm arg v0
  have _s6 : ¬p 47 := fun arg => h65 hm arg v0
  have _s7 : p 7 := Classical.byContradiction (fun arg => h892 hm arg v0 v1)
  have _s8 : ¬p 37 := fun arg => h893 hm arg _s6 _s4
  have _s9 : ¬p 39 := fun arg => h33 hm arg _s7
  exact h698 hm _s8 _s5 _s9 _s1

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109] := by
  intro v0
  have _s0 : ¬p 96 := fun arg => h840 hm arg
  have _s1 : ¬p 95 := fun arg => h839 hm arg
  have _s2 : ¬p 105 := fun arg => h890 hm arg
  have _s3 : ¬p 109 := fun arg => h891 hm arg
  have _s4 : ¬p 40 := fun arg => h894 hm arg
  have _s5 : p 6 := Classical.byContradiction (fun arg => h654 hm v0 arg)
  have _s6 : ¬p 28 := fun arg => h528 hm _s0 _s5 arg
  have _s7 : ¬p 107 := fun arg => h632 hm arg _s6
  have _s8 : p 4 := Classical.byContradiction (fun arg => h895 hm arg v0)
  have _s9 : ¬p 30 := fun arg => h525 hm _s1 _s8 arg
  have _s10 : p 104 := Classical.byContradiction (fun arg => h864 hm arg _s8)
  have _s11 : ¬p 106 := fun arg => h629 hm arg _s9
  have _s12 : ¬p 110 := fun arg => h661 hm arg _s9
  have _s13 : p 5 := Classical.byContradiction (fun arg => h634 hm _s10 arg _s2 _s11 _s7)
  have _s14 : p 7 := Classical.byContradiction (fun arg => h663 hm v0 arg _s3 _s12)
  have _s15 : ¬p 38 := fun arg => h30 hm arg _s13
  have _s16 : ¬p 39 := fun arg => h33 hm arg _s14
  have _s17 : ¬p 50 := fun arg => h717 hm _s14 arg
  have _s18 : p 37 := Classical.byContradiction (fun arg => h698 hm arg _s15 _s16 _s4)
  have _s19 : ¬p 14 := fun arg => h88 hm _s17 _s8 arg
  have _s20 : p 2 := Classical.byContradiction (fun arg => h26 hm _s18 arg)
  have _s21 : ¬p 3 := fun arg => h27 hm _s18 arg
  have _s22 : ¬p 43 := fun arg => h48 hm arg _s19
  have _s23 : p 44 := Classical.byContradiction (fun arg => h701 hm arg _s20)
  exact h56 hm _s23 _s21 _s22

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : ¬p 108 := fun arg => h896 hm arg
  exact h872 hm _s0 v0

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h897 hm arg
  exact h4 hm v0 _s0

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h897 hm arg
  exact h32 hm v0 _s0

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h897 hm arg
  exact h89 hm v0 _s0

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h897 hm arg
  exact h121 hm v0 _s0

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h897 hm arg
  exact h226 hm v0 _s0

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h897 hm arg
  exact h286 hm v0 _s0

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h897 hm arg
  exact h466 hm v0 _s0

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h897 hm arg
  exact h583 hm v0 _s0

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h894 hm arg
  have _s1 : ¬p 39 := fun arg => h899 hm arg
  have _s2 : ¬p 38 := fun arg => h30 hm arg v0
  have _s3 : ¬p 46 := fun arg => h709 hm v0 arg
  have _s4 : p 37 := Classical.byContradiction (fun arg => h698 hm arg _s2 _s1 _s0)
  have _s5 : p 2 := Classical.byContradiction (fun arg => h26 hm _s4 arg)
  have _s6 : ¬p 3 := fun arg => h27 hm _s4 arg
  have _s7 : p 44 := Classical.byContradiction (fun arg => h701 hm arg _s5)
  have _s8 : ¬p 14 := fun arg => h64 hm _s3 _s5 arg
  have _s9 : p 43 := Classical.byContradiction (fun arg => h56 hm _s7 _s6 arg)
  exact h48 hm _s9 _s8

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 95 := fun arg => h839 hm arg
  have _s1 : ¬p 91 := fun arg => h849 hm arg
  have _s2 : ¬p 90 := fun arg => h904 hm arg
  have _s3 : ¬p 87 := fun arg => h888 hm arg
  have _s4 : ¬p 5 := fun arg => h906 hm arg
  have _s5 : ¬p 105 := fun arg => h890 hm arg
  have _s6 : ¬p 30 := fun arg => h525 hm _s0 v0 arg
  have _s7 : p 104 := Classical.byContradiction (fun arg => h864 hm arg v0)
  have _s8 : ¬p 88 := fun arg => h461 hm arg _s6
  have _s9 : ¬p 106 := fun arg => h629 hm arg _s6
  have _s10 : ¬p 89 := fun arg => h830 hm arg _s4 _s3 _s8 _s2 _s1
  have _s11 : p 107 := Classical.byContradiction (fun arg => h634 hm _s7 _s4 _s5 _s9 arg)
  have _s12 : ¬p 28 := fun arg => h465 hm _s10 v0 arg
  exact h632 hm _s11 _s12

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h907 hm arg
  exact h29 hm v0 _s0

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h907 hm arg
  exact h65 hm v0 _s0

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h907 hm arg
  exact h86 hm v0 _s0

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h907 hm arg
  exact h118 hm v0 _s0

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h907 hm arg
  exact h223 hm v0 _s0

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h907 hm arg
  exact h403 hm v0 _s0

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h907 hm arg
  exact h463 hm v0 _s0

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h907 hm arg
  exact h622 hm v0 _s0

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h908 hm arg
  have _s1 : ¬p 39 := fun arg => h899 hm arg
  have _s2 : ¬p 40 := fun arg => h894 hm arg
  exact h698 hm v0 _s0 _s1 _s2

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h916 hm arg)
  exact h26 hm _s0 v0

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h916 hm arg)
  exact h27 hm _s0 v0

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h916 hm arg)
  have _s1 : ¬p 47 := fun arg => h909 hm arg
  exact h893 hm _s0 _s1 v0

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h917 hm arg)
  exact h701 hm v0 _s0

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h917 hm arg)
  have _s1 : ¬p 58 := fun arg => h741 hm arg
  exact h162 hm _s1 _s0 v0

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h917 hm arg)
  exact h854 hm v0 _s0

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 3 := fun arg => h918 hm arg
  have _s1 : ¬p 87 := fun arg => h888 hm arg
  have _s2 : ¬p 89 := fun arg => h914 hm arg
  have _s3 : ¬p 90 := fun arg => h904 hm arg
  have _s4 : ¬p 91 := fun arg => h849 hm arg
  exact h828 hm v0 _s0 _s1 _s2 _s3 _s4

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h919 hm arg)
  exact h60 hm _s0 v0

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h920 hm arg)
  exact h702 hm v0 _s0

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h920 hm arg)
  have _s1 : ¬p 3 := fun arg => h918 hm arg
  exact h56 hm _s0 _s1 v0

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h921 hm arg
  exact h13 hm v0 _s0

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h921 hm arg
  exact h113 hm v0 _s0

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h921 hm arg
  exact h350 hm v0 _s0

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h921 hm arg
  exact h413 hm v0 _s0

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 99 := Classical.byContradiction (fun arg => h922 hm arg)
  exact h860 hm v0 _s0

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 88 := fun arg => h923 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h917 hm arg)
  exact h462 hm _s0 _s1 v0

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h924 hm arg)
  exact h766 hm v0 _s0

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h924 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h917 hm arg)
  exact h85 hm v0 _s1 _s0

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h926 hm arg)
  exact h48 hm _s0 v0

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h932 hm arg
  exact h18 hm v0 _s0

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h932 hm arg
  exact h398 hm v0 _s0

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h932 hm arg
  exact h629 hm v0 _s0

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h932 hm arg
  exact h661 hm v0 _s0

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 49 := Classical.byContradiction (fun arg => h934 hm arg)
  exact h712 hm v0 _s0

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 49 := Classical.byContradiction (fun arg => h934 hm arg)
  have _s1 : ¬p 3 := fun arg => h918 hm arg
  have _s2 : ¬p 50 := fun arg => h910 hm arg
  have _s3 : ¬p 51 := fun arg => h900 hm arg
  exact h97 hm _s0 _s1 v0 _s2 _s3

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h935 hm arg)
  have _s1 : ¬p 61 := fun arg => h744 hm arg
  exact h171 hm _s1 v0 _s0

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h935 hm arg)
  exact h747 hm v0 _s0

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h935 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h917 hm arg)
  exact h64 hm v0 _s1 _s0

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 81 := fun arg => h937 hm arg
  have _s1 : ¬p 3 := fun arg => h918 hm arg
  have _s2 : ¬p 83 := fun arg => h913 hm arg
  have _s3 : ¬p 84 := fun arg => h848 hm arg
  have _s4 : ¬p 86 := fun arg => h930 hm arg
  exact h810 hm v0 _s1 _s0 _s2 _s3 _s4

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h941 hm arg)
  exact h81 hm _s0 v0

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h942 hm arg
  exact h5 hm v0 _s0

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h942 hm arg
  exact h124 hm v0 _s0

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h942 hm arg
  exact h229 hm v0 _s0

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h942 hm arg
  exact h289 hm v0 _s0

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h942 hm arg
  exact h586 hm v0 _s0

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h942 hm arg
  exact h675 hm v0 _s0

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 68 := Classical.byContradiction (fun arg => h943 hm arg)
  have _s1 : ¬p 67 := fun arg => h949 hm arg
  have _s2 : ¬p 63 := fun arg => h845 hm arg
  have _s3 : ¬p 66 := fun arg => h902 hm arg
  have _s4 : ¬p 65 := fun arg => h912 hm arg
  have _s5 : ¬p 15 := fun arg => h925 hm arg
  exact h759 hm _s0 _s5 _s2 _s4 _s3 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h953 hm)

theorem decoded : (numeric data).relabel (decode 5 11) = specification 5 11 [] := by rfl

theorem covered : (specification 5 11 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 11) unsat

#print axioms covered

end Green28R06.Pair05x11

