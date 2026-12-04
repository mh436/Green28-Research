import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x16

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
   [10]]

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
   [43,44,45,46],
   [-47,1],
   [-47,9],
   [47,-1,-9],
   [-47,2],
   [-47,10],
   [-48,1],
   [-48,11],
   [48,-1,-11],
   [-49,3],
   [-49,9]]

private def chunk2 : List (List Int) :=
  [[49,-3,-9],
   [-48,2,49],
   [-48,12,49],
   [-2,-12,-49],
   [-49,4,48],
   [-49,10,48],
   [-4,-10,-48],
   [-50,1],
   [-50,13],
   [50,-1,-13],
   [-51,3],
   [-51,11],
   [51,-3,-11],
   [-52,5],
   [-52,9],
   [52,-5,-9],
   [-50,2,51,52],
   [-50,14,51,52],
   [-2,-14,-51],
   [-2,-14,-52],
   [-51,4,50,52],
   [-51,12,50,52],
   [-4,-12,-50],
   [-4,-12,-52]]

private def chunk3 : List (List Int) :=
  [[-52,6,50,51],
   [-52,10,50,51],
   [-6,-10,-50],
   [-6,-10,-51],
   [-53,1],
   [-53,15],
   [53,-1,-15],
   [-54,3],
   [-54,13],
   [54,-3,-13],
   [-55,5],
   [-55,11],
   [55,-5,-11],
   [-56,7],
   [-56,9],
   [56,-7,-9],
   [-53,2,54,55,56],
   [-53,16,54,55,56],
   [-2,-16,-54],
   [-2,-16,-55],
   [-2,-16,-56],
   [-54,4,53,55,56],
   [-54,14,53,55,56],
   [-4,-14,-53]]

private def chunk4 : List (List Int) :=
  [[-4,-14,-55],
   [-4,-14,-56],
   [-55,6,53,54,56],
   [-55,12,53,54,56],
   [-6,-12,-53],
   [-6,-12,-54],
   [-6,-12,-56],
   [-56,8,53,54,55],
   [-56,10,53,54,55],
   [-8,-10,-53],
   [-8,-10,-54],
   [-8,-10,-55],
   [-57,1],
   [-57,17],
   [57,-1,-17],
   [-58,3],
   [-58,15],
   [58,-3,-15],
   [-59,5],
   [-59,13],
   [59,-5,-13],
   [-60,7],
   [-60,11],
   [60,-7,-11]]

private def chunk5 : List (List Int) :=
  [[-57,2,58,59,60],
   [-57,18,58,59,60],
   [-2,-18,-58],
   [-2,-18,-59],
   [-2,-18,-60],
   [-58,4,57,59,60],
   [-58,16,57,59,60],
   [-4,-16,-57],
   [-4,-16,-59],
   [-4,-16,-60],
   [-59,6,57,58,60],
   [-59,14,57,58,60],
   [-6,-14,-57],
   [-6,-14,-58],
   [-6,-14,-60],
   [-60,8,57,58,59],
   [-60,12,57,58,59],
   [-8,-12,-57],
   [-8,-12,-58],
   [-8,-12,-59],
   [-61,1],
   [-61,19],
   [61,-1,-19],
   [-62,3]]

private def chunk6 : List (List Int) :=
  [[-62,17],
   [62,-3,-17],
   [-63,5],
   [-63,15],
   [63,-5,-15],
   [-64,7],
   [-64,13],
   [64,-7,-13],
   [-61,2,62,63,64],
   [-61,20,62,63,64],
   [-2,-20,-62],
   [-2,-20,-63],
   [-2,-20,-64],
   [-62,4,61,63,64],
   [-62,18,61,63,64],
   [-4,-18,-61],
   [-4,-18,-63],
   [-4,-18,-64],
   [-63,6,61,62,64],
   [-63,16,61,62,64],
   [-6,-16,-61],
   [-6,-16,-62],
   [-6,-16,-64],
   [-64,8,61,62,63]]

private def chunk7 : List (List Int) :=
  [[-64,14,61,62,63],
   [-8,-14,-61],
   [-8,-14,-62],
   [-8,-14,-63],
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
   [-68,15],
   [68,-7,-15],
   [-65,2,66,67,68],
   [-65,22,66,67,68],
   [-2,-22,-66],
   [-2,-22,-67],
   [-2,-22,-68],
   [-66,4,65,67,68],
   [-66,20,65,67,68],
   [-4,-20,-65]]

private def chunk8 : List (List Int) :=
  [[-4,-20,-67],
   [-4,-20,-68],
   [-67,6,65,66,68],
   [-67,18,65,66,68],
   [-6,-18,-65],
   [-6,-18,-66],
   [-6,-18,-68],
   [-68,8,65,66,67],
   [-68,16,65,66,67],
   [-8,-16,-65],
   [-8,-16,-66],
   [-8,-16,-67],
   [-69,1],
   [-69,23],
   [69,-1,-23],
   [-70,3],
   [-70,21],
   [70,-3,-21],
   [-71,5],
   [-71,19],
   [71,-5,-19],
   [-72,7],
   [-72,17],
   [72,-7,-17]]

private def chunk9 : List (List Int) :=
  [[-69,2,70,71,72],
   [-69,24,70,71,72],
   [-2,-24,-70],
   [-2,-24,-71],
   [-2,-24,-72],
   [-70,4,69,71,72],
   [-70,22,69,71,72],
   [-4,-22,-69],
   [-4,-22,-71],
   [-4,-22,-72],
   [-71,6,69,70,72],
   [-71,20,69,70,72],
   [-6,-20,-69],
   [-6,-20,-70],
   [-6,-20,-72],
   [-72,8,69,70,71],
   [-72,18,69,70,71],
   [-8,-18,-69],
   [-8,-18,-70],
   [-8,-18,-71],
   [-73,1],
   [-73,25],
   [73,-1,-25],
   [-74,3]]

private def chunk10 : List (List Int) :=
  [[-74,23],
   [74,-3,-23],
   [-75,5],
   [-75,21],
   [75,-5,-21],
   [-76,7],
   [-76,19],
   [76,-7,-19],
   [-73,2,74,75,76],
   [-73,26,74,75,76],
   [-2,-26,-74],
   [-2,-26,-75],
   [-2,-26,-76],
   [-74,4,73,75,76],
   [-74,24,73,75,76],
   [-4,-24,-73],
   [-4,-24,-75],
   [-4,-24,-76],
   [-75,6,73,74,76],
   [-75,22,73,74,76],
   [-6,-22,-73],
   [-6,-22,-74],
   [-6,-22,-76],
   [-76,8,73,74,75]]

private def chunk11 : List (List Int) :=
  [[-76,20,73,74,75],
   [-8,-20,-73],
   [-8,-20,-74],
   [-8,-20,-75],
   [-77,1],
   [-77,27],
   [77,-1,-27],
   [-78,3],
   [-78,25],
   [78,-3,-25],
   [-79,5],
   [-79,23],
   [79,-5,-23],
   [-80,7],
   [-80,21],
   [80,-7,-21],
   [-77,2,78,79,80],
   [-77,28,78,79,80],
   [-2,-28,-78],
   [-2,-28,-79],
   [-2,-28,-80],
   [-78,4,77,79,80],
   [-78,26,77,79,80],
   [-4,-26,-77]]

private def chunk12 : List (List Int) :=
  [[-4,-26,-79],
   [-4,-26,-80],
   [-79,6,77,78,80],
   [-79,24,77,78,80],
   [-6,-24,-77],
   [-6,-24,-78],
   [-6,-24,-80],
   [-80,8,77,78,79],
   [-80,22,77,78,79],
   [-8,-22,-77],
   [-8,-22,-78],
   [-8,-22,-79],
   [-81,1],
   [-81,29],
   [81,-1,-29],
   [-82,3],
   [-82,27],
   [82,-3,-27],
   [-83,5],
   [-83,25],
   [83,-5,-25],
   [-84,7],
   [-84,23],
   [84,-7,-23]]

private def chunk13 : List (List Int) :=
  [[-81,2,82,83,84],
   [-81,30,82,83,84],
   [-2,-30,-82],
   [-2,-30,-83],
   [-2,-30,-84],
   [-82,4,81,83,84],
   [-82,28,81,83,84],
   [-4,-28,-81],
   [-4,-28,-83],
   [-4,-28,-84],
   [-83,6,81,82,84],
   [-83,26,81,82,84],
   [-6,-26,-81],
   [-6,-26,-82],
   [-6,-26,-84],
   [-84,8,81,82,83],
   [-84,24,81,82,83],
   [-8,-24,-81],
   [-8,-24,-82],
   [-8,-24,-83],
   [-85,1],
   [-85,31],
   [85,-1,-31],
   [-86,3]]

private def chunk14 : List (List Int) :=
  [[-86,29],
   [86,-3,-29],
   [-87,5],
   [-87,27],
   [87,-5,-27],
   [-88,7],
   [-88,25],
   [88,-7,-25],
   [-85,2,86,87,88],
   [-85,32,86,87,88],
   [-2,-32,-86],
   [-2,-32,-87],
   [-2,-32,-88],
   [-86,4,85,87,88],
   [-86,30,85,87,88],
   [-4,-30,-85],
   [-4,-30,-87],
   [-4,-30,-88],
   [-87,6,85,86,88],
   [-87,28,85,86,88],
   [-6,-28,-85],
   [-6,-28,-86],
   [-6,-28,-88],
   [-88,8,85,86,87]]

private def chunk15 : List (List Int) :=
  [[-88,26,85,86,87],
   [-8,-26,-85],
   [-8,-26,-86],
   [-8,-26,-87],
   [-89,1],
   [-89,33],
   [89,-1,-33],
   [-90,3],
   [-90,31],
   [90,-3,-31],
   [-91,5],
   [-91,29],
   [91,-5,-29],
   [-92,7],
   [-92,27],
   [92,-7,-27],
   [-89,2,90,91,92],
   [-89,34,90,91,92],
   [-2,-34,-90],
   [-2,-34,-91],
   [-2,-34,-92],
   [-90,4,89,91,92],
   [-90,32,89,91,92],
   [-4,-32,-89]]

private def chunk16 : List (List Int) :=
  [[-4,-32,-91],
   [-4,-32,-92],
   [-91,6,89,90,92],
   [-91,30,89,90,92],
   [-6,-30,-89],
   [-6,-30,-90],
   [-6,-30,-92],
   [-92,8,89,90,91],
   [-92,28,89,90,91],
   [-8,-28,-89],
   [-8,-28,-90],
   [-8,-28,-91],
   [-93,1],
   [-93,35],
   [93,-1,-35],
   [-94,3],
   [-94,33],
   [94,-3,-33],
   [-95,5],
   [-95,31],
   [95,-5,-31],
   [-96,7],
   [-96,29],
   [96,-7,-29]]

private def chunk17 : List (List Int) :=
  [[-93,2,94,95,96],
   [-93,36,94,95,96],
   [-2,-36,-94],
   [-2,-36,-95],
   [-2,-36,-96],
   [-94,4,93,95,96],
   [-94,34,93,95,96],
   [-4,-34,-93],
   [-4,-34,-95],
   [-4,-34,-96],
   [-95,6,93,94,96],
   [-95,32,93,94,96],
   [-6,-32,-93],
   [-6,-32,-94],
   [-6,-32,-96],
   [-96,8,93,94,95],
   [-96,30,93,94,95],
   [-8,-30,-93],
   [-8,-30,-94],
   [-8,-30,-95],
   [-97,1],
   [-97,37],
   [97,-1,-37],
   [-98,3]]

private def chunk18 : List (List Int) :=
  [[-98,35],
   [98,-3,-35],
   [-99,5],
   [-99,33],
   [99,-5,-33],
   [-100,7],
   [-100,31],
   [100,-7,-31],
   [-97,2,98,99,100],
   [-97,38,98,99,100],
   [-2,-38,-98],
   [-2,-38,-99],
   [-2,-38,-100],
   [-98,4,97,99,100],
   [-98,36,97,99,100],
   [-4,-36,-97],
   [-4,-36,-99],
   [-4,-36,-100],
   [-99,6,97,98,100],
   [-99,34,97,98,100],
   [-6,-34,-97],
   [-6,-34,-98],
   [-6,-34,-100],
   [-100,8,97,98,99]]

private def chunk19 : List (List Int) :=
  [[-100,32,97,98,99],
   [-8,-32,-97],
   [-8,-32,-98],
   [-8,-32,-99],
   [-101,1],
   [-101,39],
   [101,-1,-39],
   [-102,3],
   [-102,37],
   [102,-3,-37],
   [-103,5],
   [-103,35],
   [103,-5,-35],
   [-104,7],
   [-104,33],
   [104,-7,-33],
   [-101,2,102,103,104],
   [-101,40,102,103,104],
   [-2,-40,-102],
   [-2,-40,-103],
   [-2,-40,-104],
   [-102,4,101,103,104],
   [-102,38,101,103,104],
   [-4,-38,-101]]

private def chunk20 : List (List Int) :=
  [[-4,-38,-103],
   [-4,-38,-104],
   [-103,6,101,102,104],
   [-103,36,101,102,104],
   [-6,-36,-101],
   [-6,-36,-102],
   [-6,-36,-104],
   [-104,8,101,102,103],
   [-104,34,101,102,103],
   [-8,-34,-101],
   [-8,-34,-102],
   [-8,-34,-103],
   [-105,1],
   [-105,41],
   [105,-1,-41],
   [-106,3],
   [-106,39],
   [106,-3,-39],
   [-107,5],
   [-107,37],
   [107,-5,-37],
   [-108,7],
   [-108,35],
   [108,-7,-35]]

private def chunk21 : List (List Int) :=
  [[-105,2,106,107,108],
   [-105,42,106,107,108],
   [-2,-42,-106],
   [-2,-42,-107],
   [-2,-42,-108],
   [-106,4,105,107,108],
   [-106,40,105,107,108],
   [-4,-40,-105],
   [-4,-40,-107],
   [-4,-40,-108],
   [-107,6,105,106,108],
   [-107,38,105,106,108],
   [-6,-38,-105],
   [-6,-38,-106],
   [-6,-38,-108],
   [-108,8,105,106,107],
   [-108,36,105,106,107],
   [-8,-36,-105],
   [-8,-36,-106],
   [-8,-36,-107],
   [-109,3],
   [-109,41],
   [109,-3,-41],
   [-110,5]]

private def chunk22 : List (List Int) :=
  [[-110,39],
   [110,-5,-39],
   [-111,7],
   [-111,37],
   [111,-7,-37],
   [-109,4,110,111],
   [-109,42,110,111],
   [-4,-42,-110],
   [-4,-42,-111],
   [-110,6,109,111],
   [-110,40,109,111],
   [-6,-40,-109],
   [-6,-40,-111],
   [-111,8,109,110],
   [-111,38,109,110],
   [-8,-38,-109],
   [-8,-38,-110],
   [-112,5],
   [-112,41],
   [112,-5,-41],
   [-113,7],
   [-113,39],
   [113,-7,-39],
   [-112,6,113]]

private def chunk23 : List (List Int) :=
  [[-112,42,113],
   [-6,-42,-113],
   [-113,8,112],
   [-113,40,112],
   [-8,-40,-112],
   [-114,7],
   [-114,41],
   [114,-7,-41],
   [-114,8],
   [-114,42]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,41] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-2] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,3] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-4] := hm 1 5 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,5] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-6] := hm 1 8 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-8] := hm 1 11 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,44,45,46] := hm 1 13 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-9] := hm 1 16 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,11] := hm 1 20 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-11] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3,-9] := hm 2 0 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-49] := hm 2 3 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,4,48] := hm 2 4 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-48] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,13] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-13] := hm 2 9 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-11] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,5] := hm 2 13 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5,-9] := hm 2 15 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-51] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-52] := hm 2 19 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,12,50,52] := hm 2 21 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-50] := hm 3 2 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-51] := hm 3 3 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-15] := hm 3 6 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3,-13] := hm 3 9 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-5,-11] := hm 3 12 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-7,-9] := hm 3 15 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-54] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-55] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-56] := hm 3 20 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-56] := hm 4 1 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-56] := hm 4 6 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-53] := hm 4 9 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-54] := hm 4 10 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-55] := hm 4 11 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-17] := hm 4 14 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,15] := hm 4 16 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,5] := hm 4 18 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-7,-11] := hm 4 23 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,18,58,59,60] := hm 5 1 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-59] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-60] := hm 5 4 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,6,57,58,60] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,14,57,58,60] := hm 5 11 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,12,57,58,59] := hm 5 16 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-57] := hm 5 17 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-59] := hm 5 19 _ rfl

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-1,-19] := hm 5 22 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,15] := hm 6 3 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,13] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-7,-13] := hm 6 7 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,20,62,63,64] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-62] := hm 6 10 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-64] := hm 6 12 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,4,61,63,64] := hm 6 13 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,18,61,63,64] := hm 6 14 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,14,61,62,63] := hm 7 0 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-61] := hm 7 1 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-62] := hm 7 2 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-1,-21] := hm 7 6 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,5] := hm 7 10 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,15] := hm 7 14 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,22,66,67,68] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-66] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-67] := hm 7 19 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,4,65,67,68] := hm 7 21 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,20,65,67,68] := hm 7 22 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,6,65,66,68] := hm 8 2 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,18,65,66,68] := hm 8 3 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-1,-23] := hm 8 14 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,5] := hm 8 18 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-7,-17] := hm 8 23 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-70] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-71] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-72] := hm 9 4 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-69] := hm 9 17 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-70] := hm 9 18 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-71] := hm 9 19 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-1,-25] := hm 9 22 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,5] := hm 10 2 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-7,-19] := hm 10 7 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-74] := hm 10 10 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-75] := hm 10 11 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-76] := hm 10 12 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-73] := hm 11 1 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-74] := hm 11 2 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-75] := hm 11 3 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-1,-27] := hm 11 6 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,5] := hm 11 10 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-7,-21] := hm 11 15 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-78] := hm 11 18 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-79] := hm 11 19 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-80] := hm 11 20 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-77] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-78] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-79] := hm 12 11 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-1,-29] := hm 12 14 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,5] := hm 12 18 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-7,-23] := hm 12 23 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-82] := hm 13 2 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-83] := hm 13 3 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-84] := hm 13 4 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-81] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-82] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-83] := hm 13 19 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-1,-31] := hm 13 22 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,5] := hm 14 2 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-7,-25] := hm 14 7 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-86] := hm 14 10 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-87] := hm 14 11 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-88] := hm 14 12 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-85] := hm 15 1 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-86] := hm 15 2 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-87] := hm 15 3 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-1,-33] := hm 15 6 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,5] := hm 15 10 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-7,-27] := hm 15 15 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 15 18 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-91] := hm 15 19 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-92] := hm 15 20 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-89] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-90] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-91] := hm 16 11 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,35] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-1,-35] := hm 16 14 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,5] := hm 16 18 _ rfl

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-7,-29] := hm 16 23 _ rfl

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-94] := hm 17 2 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-95] := hm 17 3 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-96] := hm 17 4 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-93] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-94] := hm 17 18 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-95] := hm 17 19 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-1,-37] := hm 17 22 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,35] := hm 18 0 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,5] := hm 18 2 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-7,-31] := hm 18 7 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-98] := hm 18 10 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-99] := hm 18 11 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-100] := hm 18 12 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-97] := hm 19 1 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-98] := hm 19 2 _ rfl

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-99] := hm 19 3 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,39] := hm 19 5 _ rfl

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-1,-39] := hm 19 6 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,35] := hm 19 11 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-7,-33] := hm 19 15 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-102] := hm 19 18 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-103] := hm 19 19 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-104] := hm 19 20 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-101] := hm 20 9 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-102] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-103] := hm 20 11 _ rfl

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-1,-41] := hm 20 14 _ rfl

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-3,-39] := hm 20 17 _ rfl

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-5,-37] := hm 20 20 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-7,-35] := hm 20 23 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-106] := hm 21 2 _ rfl

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-107] := hm 21 3 _ rfl

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-108] := hm 21 4 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-105] := hm 21 7 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-105] := hm 21 12 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,3] := hm 21 20 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-3,-41] := hm 21 22 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,39] := hm 22 0 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-5,-39] := hm 22 1 _ rfl

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,37] := hm 22 3 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-7,-37] := hm 22 4 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,4,110,111] := hm 22 5 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-110] := hm 22 7 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-111] := hm 22 8 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,6,109,111] := hm 22 9 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-109] := hm 22 15 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-110] := hm 22 16 _ rfl

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,5] := hm 22 17 _ rfl

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-5,-41] := hm 22 19 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,39] := hm 22 21 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-7,-39] := hm 22 22 _ rfl

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,6,113] := hm 22 23 _ rfl

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-113] := hm 23 1 _ rfl

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-112] := hm 23 4 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-7,-41] := hm 23 7 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h7 hm _s0 v0

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h23 hm _s0 v0

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h27 hm v0 _s0

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h36 hm v0 _s0

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,45] := by
  intro v0 v1
  have _s0 : ¬p 42 := fun arg => h567 hm arg
  have _s1 : ¬p 45 := fun arg => h568 hm arg
  exact h38 hm _s0 v0 v1 _s1

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h565 hm arg)
  exact h41 hm v0 _s0 _s1

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h46 hm v0 _s0 v1

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h565 hm arg)
  exact h49 hm v0 v1 _s0

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h52 hm _s0 v0 v1

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-48] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h55 hm v0 _s0 v1

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h58 hm v0 _s0 v1

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h565 hm arg)
  exact h64 hm v0 v1 _s0

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h67 hm _s0 v0 v1

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h68 hm _s0 v0 v1

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-50] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h75 hm v0 _s0 v1

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-51] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h76 hm v0 _s0 v1

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h79 hm v0 _s0 v1

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h565 hm arg)
  exact h88 hm v0 _s0 _s1

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h91 hm _s0 v0 v1

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h92 hm _s0 v0 v1

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 55 := Classical.byContradiction (fun arg => h582 hm arg)
  exact h93 hm _s0 v0 _s1

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 55 := Classical.byContradiction (fun arg => h582 hm arg)
  exact h98 hm v0 v1 _s0

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 55 := Classical.byContradiction (fun arg => h582 hm arg)
  exact h103 hm v0 v1 _s0

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h106 hm _s0 _s1 v0

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 52 := fun arg => h588 hm arg
  exact h581 hm _s0 v0

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h107 hm _s0 _s1 v0

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h108 hm _s0 _s1 v0

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h589 hm arg
  exact h113 hm v0 _s0

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h120 hm v0 _s0 v1

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,18,59,60] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 57 := fun arg => h593 hm arg
  exact h122 hm v0 v1 _s0 v2 v3

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h124 hm _s0 v0 v1

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h125 hm _s0 v0 v1

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,6,57,60] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 57 := fun arg => h593 hm arg
  exact h131 hm v0 v1 v2 _s0 v3

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,14,57,60] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 57 := fun arg => h593 hm arg
  exact h132 hm v0 v1 v2 _s0 v3

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,12,57,59] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 57 := fun arg => h593 hm arg
  exact h137 hm v0 v1 v2 _s0 v3

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-57] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h138 hm _s0 v0 v1

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-59] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h140 hm _s0 v0 v1

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h143 hm v0 _s0 v1

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h589 hm arg
  exact h148 hm v0 _s0

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h152 hm v0 _s0 v1

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,20,62,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 62 := fun arg => h604 hm arg
  exact h154 hm v0 v1 v2 _s0 v3

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h155 hm _s0 v0 v1

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h157 hm _s0 v0 v1

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,4,61,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 62 := fun arg => h604 hm arg
  exact h158 hm v0 v1 v2 _s0 v3

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,18,61,64] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 62 := fun arg => h604 hm arg
  exact h159 hm v0 v1 v2 _s0 v3

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,14,61,62] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 62 := fun arg => h604 hm arg
  exact h169 hm v0 v1 v2 v3 _s0

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-61] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h170 hm _s0 v0 v1

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-62] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h171 hm _s0 v0 v1

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h175 hm v0 _s0 v1

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h589 hm arg
  exact h183 hm v0 _s0

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,22,66,67] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 67 := fun arg => h615 hm arg
  exact h186 hm v0 v1 v2 v3 _s0

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h187 hm _s0 v0 v1

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h188 hm _s0 v0 v1

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,4,65,67] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 67 := fun arg => h615 hm arg
  exact h190 hm v0 v1 v2 v3 _s0

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,20,65,67] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 67 := fun arg => h615 hm arg
  exact h191 hm v0 v1 v2 v3 _s0

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,6,65,66] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 67 := fun arg => h615 hm arg
  exact h195 hm v0 v1 v2 v3 _s0

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,18,65,66] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 67 := fun arg => h615 hm arg
  exact h196 hm v0 v1 v2 v3 _s0

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h207 hm v0 _s0 v1

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h216 hm v0 _s0 v1

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h219 hm _s0 v0 v1

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h220 hm _s0 v0 v1

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h221 hm _s0 v0 v1

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-69] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h234 hm _s0 v0 v1

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-70] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h235 hm _s0 v0 v1

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-71] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h236 hm _s0 v0 v1

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h239 hm v0 _s0 v1

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h248 hm v0 _s0 v1

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h251 hm _s0 v0 v1

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h252 hm _s0 v0 v1

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h253 hm _s0 v0 v1

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-73] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h266 hm _s0 v0 v1

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-74] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h267 hm _s0 v0 v1

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-75] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h268 hm _s0 v0 v1

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h271 hm v0 _s0 v1

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h280 hm v0 _s0 v1

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h283 hm _s0 v0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h284 hm _s0 v0 v1

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h285 hm _s0 v0 v1

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-77] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h298 hm _s0 v0 v1

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-78] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h299 hm _s0 v0 v1

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-79] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h300 hm _s0 v0 v1

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h303 hm v0 _s0 v1

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h312 hm v0 _s0 v1

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h315 hm _s0 v0 v1

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h316 hm _s0 v0 v1

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h317 hm _s0 v0 v1

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-81] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-82] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-83] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h335 hm v0 _s0 v1

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-25] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h344 hm v0 _s0 v1

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h347 hm _s0 v0 v1

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h348 hm _s0 v0 v1

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h349 hm _s0 v0 v1

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-85] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h362 hm _s0 v0 v1

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-86] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h363 hm _s0 v0 v1

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-87] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h364 hm _s0 v0 v1

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h367 hm v0 _s0 v1

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-27] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h376 hm v0 _s0 v1

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h379 hm _s0 v0 v1

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h380 hm _s0 v0 v1

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h381 hm _s0 v0 v1

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-89] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h394 hm _s0 v0 v1

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-90] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h395 hm _s0 v0 v1

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-91] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h396 hm _s0 v0 v1

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h399 hm v0 _s0 v1

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-29] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h408 hm v0 _s0 v1

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h411 hm _s0 v0 v1

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h412 hm _s0 v0 v1

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h413 hm _s0 v0 v1

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-93] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-94] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h427 hm _s0 v0 v1

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-95] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h428 hm _s0 v0 v1

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h431 hm v0 _s0 v1

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-31] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h440 hm v0 _s0 v1

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h443 hm _s0 v0 v1

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h444 hm _s0 v0 v1

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h445 hm _s0 v0 v1

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-97] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h458 hm _s0 v0 v1

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-98] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h459 hm _s0 v0 v1

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-99] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h460 hm _s0 v0 v1

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  exact h463 hm v0 _s0 v1

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-33] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h472 hm v0 _s0 v1

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h475 hm _s0 v0 v1

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h476 hm _s0 v0 v1

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h477 hm _s0 v0 v1

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-101] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h490 hm _s0 v0 v1

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-102] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-103] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h492 hm _s0 v0 v1

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h563 hm arg)
  have _s1 : p 40 := Classical.byContradiction (fun arg => h566 hm arg)
  exact h495 hm v0 _s0 _s1

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-35] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h504 hm v0 _s0 v1

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h507 hm _s0 _s1 v0

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h508 hm _s0 _s1 v0

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h509 hm _s0 _s1 v0

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 107 := fun arg => h699 hm arg
  exact h696 hm _s0 v0

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h700 hm arg
  exact h20 hm v0 _s0

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h700 hm arg
  exact h398 hm v0 _s0

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h700 hm arg
  exact h433 hm v0 _s0

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h700 hm arg
  exact h468 hm v0 _s0

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40] := by
  intro v0 v1
  have _s0 : p 104 := Classical.byContradiction (fun arg => h695 hm arg)
  exact h512 hm v0 v1 _s0

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38] := by
  intro v0 v1
  have _s0 : p 104 := Classical.byContradiction (fun arg => h695 hm arg)
  exact h517 hm v0 v1 _s0

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-3] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h566 hm arg)
  exact h527 hm v0 v1 _s0

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-37] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h533 hm v0 _s0 v1

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-110] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h536 hm v0 _s0 v1

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-111] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h537 hm v0 _s0 v1

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-109] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h544 hm _s0 v0 v1

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-110] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h545 hm _s0 v0 v1

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-5] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h566 hm arg)
  exact h548 hm v0 v1 _s0

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-39] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  exact h551 hm v0 _s0 v1

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-113] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h554 hm v0 _s0 v1

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-112] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h557 hm _s0 v0 v1

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h564 hm arg)
  have _s1 : p 40 := Classical.byContradiction (fun arg => h566 hm arg)
  exact h560 hm v0 _s0 _s1

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 105 := fun arg => h697 hm arg
  have _s1 : ¬p 106 := fun arg => h698 hm arg
  have _s2 : p 38 := Classical.byContradiction (fun arg => h550 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h715 hm arg v0
  have _s4 : ¬p 2 := fun arg => h498 hm _s0 arg _s2
  have _s5 : ¬p 43 := fun arg => h29 hm arg _s4
  have _s6 : ¬p 108 := fun arg => h525 hm arg _s4
  have _s7 : p 44 := Classical.byContradiction (fun arg => h569 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h32 hm _s7 arg)
  have _s9 : ¬p 36 := fun arg => h501 hm _s1 _s8 arg
  have _s10 : p 109 := Classical.byContradiction (fun arg => h530 hm arg _s8 _s2)
  have _s11 : ¬p 110 := fun arg => h532 hm arg _s9
  exact h538 hm _s10 _s3 _s6 _s11

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 112 := fun arg => h718 hm arg
  exact h714 hm _s0 v0

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h719 hm arg
  exact h22 hm v0 _s0

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h719 hm arg
  exact h462 hm v0 _s0

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h719 hm arg
  exact h529 hm v0 _s0

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 112 := fun arg => h718 hm arg
  have _s1 : ¬p 54 := fun arg => h591 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h546 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h552 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h85 hm _s1 _s2 arg
  have _s5 : ¬p 44 := fun arg => h33 hm arg _s3
  have _s6 : ¬p 47 := fun arg => h45 hm arg _s4
  have _s7 : p 43 := Classical.byContradiction (fun arg => h569 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h29 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h30 hm _s7 arg
  have _s10 : p 48 := Classical.byContradiction (fun arg => h572 hm arg _s8)
  exact h53 hm _s10 _s9 _s6

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 111 := fun arg => h723 hm arg
  exact h713 hm _s0 v0

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h3 hm v0 _s0

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h32 hm v0 _s0

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h62 hm v0 _s0

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h115 hm v0 _s0

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h179 hm v0 _s0

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h211 hm v0 _s0

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h243 hm v0 _s0

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h275 hm v0 _s0

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h307 hm v0 _s0

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h339 hm v0 _s0

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h371 hm v0 _s0

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h403 hm v0 _s0

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h724 hm arg
  exact h435 hm v0 _s0

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : ¬p 44 := fun arg => h726 hm arg
  exact h569 hm v0 _s0

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h738 hm arg)
  exact h29 hm _s0 v0

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h738 hm arg)
  exact h30 hm _s0 v0

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h739 hm arg)
  exact h572 hm v0 _s0

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h739 hm arg)
  have _s1 : ¬p 53 := fun arg => h590 hm arg
  exact h82 hm _s1 _s0 v0

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h739 hm arg)
  exact h707 hm v0 _s0

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h741 hm arg)
  exact h573 hm v0 _s0

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h741 hm arg)
  have _s1 : ¬p 3 := fun arg => h740 hm arg
  exact h53 hm _s0 _s1 v0

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h742 hm arg
  exact h9 hm v0 _s0

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h742 hm arg
  exact h57 hm v0 _s0

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h742 hm arg
  exact h151 hm v0 _s0

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : p 108 := Classical.byContradiction (fun arg => h743 hm arg)
  exact h711 hm v0 _s0

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111] := by
  intro v0
  have _s0 : p 108 := Classical.byContradiction (fun arg => h743 hm arg)
  have _s1 : ¬p 109 := fun arg => h722 hm arg
  have _s2 : ¬p 3 := fun arg => h740 hm arg
  exact h534 hm _s0 _s2 _s1 v0

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h744 hm arg
  have _s1 : ¬p 49 := fun arg => h747 hm arg
  have _s2 : ¬p 51 := fun arg => h727 hm arg
  exact h70 hm v0 _s0 _s1 _s2

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h745 hm arg)
  exact h45 hm _s0 v0

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 110 := Classical.byContradiction (fun arg => h750 hm arg)
  exact h532 hm _s0 v0

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 50 := fun arg => h751 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h752 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h739 hm arg)
  exact h61 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h754 hm)

theorem decoded : (numeric data).relabel (decode 3 16) = specification 3 16 [] := by rfl

theorem covered : (specification 3 16 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 16) unsat

#print axioms covered

end Green28R06.Pair03x16

