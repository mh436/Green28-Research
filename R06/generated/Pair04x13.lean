import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x13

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
   [12],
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
   [39,40,41,42,43],
   [-44,1],
   [-44,11],
   [44,-1,-11],
   [-44,2],
   [-44,12],
   [-45,1],
   [-45,13],
   [45,-1,-13],
   [-46,3]]

private def chunk2 : List (List Int) :=
  [[-46,11],
   [46,-3,-11],
   [-45,2,46],
   [-45,14,46],
   [-2,-14,-46],
   [-46,4,45],
   [-46,12,45],
   [-4,-12,-45],
   [-47,1],
   [-47,15],
   [47,-1,-15],
   [-48,3],
   [-48,13],
   [48,-3,-13],
   [-49,5],
   [-49,11],
   [49,-5,-11],
   [-47,2,48,49],
   [-47,16,48,49],
   [-2,-16,-48],
   [-2,-16,-49],
   [-48,4,47,49],
   [-48,14,47,49],
   [-4,-14,-47]]

private def chunk3 : List (List Int) :=
  [[-4,-14,-49],
   [-49,6,47,48],
   [-49,12,47,48],
   [-6,-12,-47],
   [-6,-12,-48],
   [-50,1],
   [-50,17],
   [50,-1,-17],
   [-51,3],
   [-51,15],
   [51,-3,-15],
   [-52,5],
   [-52,13],
   [52,-5,-13],
   [-53,7],
   [-53,11],
   [53,-7,-11],
   [-50,2,51,52,53],
   [-50,18,51,52,53],
   [-2,-18,-51],
   [-2,-18,-52],
   [-2,-18,-53],
   [-51,4,50,52,53],
   [-51,16,50,52,53]]

private def chunk4 : List (List Int) :=
  [[-4,-16,-50],
   [-4,-16,-52],
   [-4,-16,-53],
   [-52,6,50,51,53],
   [-52,14,50,51,53],
   [-6,-14,-50],
   [-6,-14,-51],
   [-6,-14,-53],
   [-53,8,50,51,52],
   [-53,12,50,51,52],
   [-8,-12,-50],
   [-8,-12,-51],
   [-8,-12,-52],
   [-54,1],
   [-54,19],
   [54,-1,-19],
   [-55,3],
   [-55,17],
   [55,-3,-17],
   [-56,5],
   [-56,15],
   [56,-5,-15],
   [-57,7],
   [-57,13]]

private def chunk5 : List (List Int) :=
  [[57,-7,-13],
   [-58,9],
   [-58,11],
   [58,-9,-11],
   [-54,2,55,56,57,58],
   [-54,20,55,56,57,58],
   [-2,-20,-55],
   [-2,-20,-56],
   [-2,-20,-57],
   [-2,-20,-58],
   [-55,4,54,56,57,58],
   [-55,18,54,56,57,58],
   [-4,-18,-54],
   [-4,-18,-56],
   [-4,-18,-57],
   [-4,-18,-58],
   [-56,6,54,55,57,58],
   [-56,16,54,55,57,58],
   [-6,-16,-54],
   [-6,-16,-55],
   [-6,-16,-57],
   [-6,-16,-58],
   [-57,8,54,55,56,58],
   [-57,14,54,55,56,58]]

private def chunk6 : List (List Int) :=
  [[-8,-14,-54],
   [-8,-14,-55],
   [-8,-14,-56],
   [-8,-14,-58],
   [-58,10,54,55,56,57],
   [-58,12,54,55,56,57],
   [-10,-12,-54],
   [-10,-12,-55],
   [-10,-12,-56],
   [-10,-12,-57],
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
   [-63,9],
   [-63,13]]

private def chunk7 : List (List Int) :=
  [[63,-9,-13],
   [-59,2,60,61,62,63],
   [-59,22,60,61,62,63],
   [-2,-22,-60],
   [-2,-22,-61],
   [-2,-22,-62],
   [-2,-22,-63],
   [-60,4,59,61,62,63],
   [-60,20,59,61,62,63],
   [-4,-20,-59],
   [-4,-20,-61],
   [-4,-20,-62],
   [-4,-20,-63],
   [-61,6,59,60,62,63],
   [-61,18,59,60,62,63],
   [-6,-18,-59],
   [-6,-18,-60],
   [-6,-18,-62],
   [-6,-18,-63],
   [-62,8,59,60,61,63],
   [-62,16,59,60,61,63],
   [-8,-16,-59],
   [-8,-16,-60],
   [-8,-16,-61]]

private def chunk8 : List (List Int) :=
  [[-8,-16,-63],
   [-63,10,59,60,61,62],
   [-63,14,59,60,61,62],
   [-10,-14,-59],
   [-10,-14,-60],
   [-10,-14,-61],
   [-10,-14,-62],
   [-64,1],
   [-64,23],
   [64,-1,-23],
   [-65,3],
   [-65,21],
   [65,-3,-21],
   [-66,5],
   [-66,19],
   [66,-5,-19],
   [-67,7],
   [-67,17],
   [67,-7,-17],
   [-68,9],
   [-68,15],
   [68,-9,-15],
   [-64,2,65,66,67,68],
   [-64,24,65,66,67,68]]

private def chunk9 : List (List Int) :=
  [[-2,-24,-65],
   [-2,-24,-66],
   [-2,-24,-67],
   [-2,-24,-68],
   [-65,4,64,66,67,68],
   [-65,22,64,66,67,68],
   [-4,-22,-64],
   [-4,-22,-66],
   [-4,-22,-67],
   [-4,-22,-68],
   [-66,6,64,65,67,68],
   [-66,20,64,65,67,68],
   [-6,-20,-64],
   [-6,-20,-65],
   [-6,-20,-67],
   [-6,-20,-68],
   [-67,8,64,65,66,68],
   [-67,18,64,65,66,68],
   [-8,-18,-64],
   [-8,-18,-65],
   [-8,-18,-66],
   [-8,-18,-68],
   [-68,10,64,65,66,67],
   [-68,16,64,65,66,67]]

private def chunk10 : List (List Int) :=
  [[-10,-16,-64],
   [-10,-16,-65],
   [-10,-16,-66],
   [-10,-16,-67],
   [-69,1],
   [-69,25],
   [69,-1,-25],
   [-70,3],
   [-70,23],
   [70,-3,-23],
   [-71,5],
   [-71,21],
   [71,-5,-21],
   [-72,7],
   [-72,19],
   [72,-7,-19],
   [-73,9],
   [-73,17],
   [73,-9,-17],
   [-69,2,70,71,72,73],
   [-69,26,70,71,72,73],
   [-2,-26,-70],
   [-2,-26,-71],
   [-2,-26,-72]]

private def chunk11 : List (List Int) :=
  [[-2,-26,-73],
   [-70,4,69,71,72,73],
   [-70,24,69,71,72,73],
   [-4,-24,-69],
   [-4,-24,-71],
   [-4,-24,-72],
   [-4,-24,-73],
   [-71,6,69,70,72,73],
   [-71,22,69,70,72,73],
   [-6,-22,-69],
   [-6,-22,-70],
   [-6,-22,-72],
   [-6,-22,-73],
   [-72,8,69,70,71,73],
   [-72,20,69,70,71,73],
   [-8,-20,-69],
   [-8,-20,-70],
   [-8,-20,-71],
   [-8,-20,-73],
   [-73,10,69,70,71,72],
   [-73,18,69,70,71,72],
   [-10,-18,-69],
   [-10,-18,-70],
   [-10,-18,-71]]

private def chunk12 : List (List Int) :=
  [[-10,-18,-72],
   [-74,1],
   [-74,27],
   [74,-1,-27],
   [-75,3],
   [-75,25],
   [75,-3,-25],
   [-76,5],
   [-76,23],
   [76,-5,-23],
   [-77,7],
   [-77,21],
   [77,-7,-21],
   [-78,9],
   [-78,19],
   [78,-9,-19],
   [-74,2,75,76,77,78],
   [-74,28,75,76,77,78],
   [-2,-28,-75],
   [-2,-28,-76],
   [-2,-28,-77],
   [-2,-28,-78],
   [-75,4,74,76,77,78],
   [-75,26,74,76,77,78]]

private def chunk13 : List (List Int) :=
  [[-4,-26,-74],
   [-4,-26,-76],
   [-4,-26,-77],
   [-4,-26,-78],
   [-76,6,74,75,77,78],
   [-76,24,74,75,77,78],
   [-6,-24,-74],
   [-6,-24,-75],
   [-6,-24,-77],
   [-6,-24,-78],
   [-77,8,74,75,76,78],
   [-77,22,74,75,76,78],
   [-8,-22,-74],
   [-8,-22,-75],
   [-8,-22,-76],
   [-8,-22,-78],
   [-78,10,74,75,76,77],
   [-78,20,74,75,76,77],
   [-10,-20,-74],
   [-10,-20,-75],
   [-10,-20,-76],
   [-10,-20,-77],
   [-79,1],
   [-79,29]]

private def chunk14 : List (List Int) :=
  [[79,-1,-29],
   [-80,3],
   [-80,27],
   [80,-3,-27],
   [-81,5],
   [-81,25],
   [81,-5,-25],
   [-82,7],
   [-82,23],
   [82,-7,-23],
   [-83,9],
   [-83,21],
   [83,-9,-21],
   [-79,2,80,81,82,83],
   [-79,30,80,81,82,83],
   [-2,-30,-80],
   [-2,-30,-81],
   [-2,-30,-82],
   [-2,-30,-83],
   [-80,4,79,81,82,83],
   [-80,28,79,81,82,83],
   [-4,-28,-79],
   [-4,-28,-81],
   [-4,-28,-82]]

private def chunk15 : List (List Int) :=
  [[-4,-28,-83],
   [-81,6,79,80,82,83],
   [-81,26,79,80,82,83],
   [-6,-26,-79],
   [-6,-26,-80],
   [-6,-26,-82],
   [-6,-26,-83],
   [-82,8,79,80,81,83],
   [-82,24,79,80,81,83],
   [-8,-24,-79],
   [-8,-24,-80],
   [-8,-24,-81],
   [-8,-24,-83],
   [-83,10,79,80,81,82],
   [-83,22,79,80,81,82],
   [-10,-22,-79],
   [-10,-22,-80],
   [-10,-22,-81],
   [-10,-22,-82],
   [-84,1],
   [-84,31],
   [84,-1,-31],
   [-85,3],
   [-85,29]]

private def chunk16 : List (List Int) :=
  [[85,-3,-29],
   [-86,5],
   [-86,27],
   [86,-5,-27],
   [-87,7],
   [-87,25],
   [87,-7,-25],
   [-88,9],
   [-88,23],
   [88,-9,-23],
   [-84,2,85,86,87,88],
   [-84,32,85,86,87,88],
   [-2,-32,-85],
   [-2,-32,-86],
   [-2,-32,-87],
   [-2,-32,-88],
   [-85,4,84,86,87,88],
   [-85,30,84,86,87,88],
   [-4,-30,-84],
   [-4,-30,-86],
   [-4,-30,-87],
   [-4,-30,-88],
   [-86,6,84,85,87,88],
   [-86,28,84,85,87,88]]

private def chunk17 : List (List Int) :=
  [[-6,-28,-84],
   [-6,-28,-85],
   [-6,-28,-87],
   [-6,-28,-88],
   [-87,8,84,85,86,88],
   [-87,26,84,85,86,88],
   [-8,-26,-84],
   [-8,-26,-85],
   [-8,-26,-86],
   [-8,-26,-88],
   [-88,10,84,85,86,87],
   [-88,24,84,85,86,87],
   [-10,-24,-84],
   [-10,-24,-85],
   [-10,-24,-86],
   [-10,-24,-87],
   [-89,1],
   [-89,33],
   [89,-1,-33],
   [-90,3],
   [-90,31],
   [90,-3,-31],
   [-91,5],
   [-91,29]]

private def chunk18 : List (List Int) :=
  [[91,-5,-29],
   [-92,7],
   [-92,27],
   [92,-7,-27],
   [-93,9],
   [-93,25],
   [93,-9,-25],
   [-89,2,90,91,92,93],
   [-89,34,90,91,92,93],
   [-2,-34,-90],
   [-2,-34,-91],
   [-2,-34,-92],
   [-2,-34,-93],
   [-90,4,89,91,92,93],
   [-90,32,89,91,92,93],
   [-4,-32,-89],
   [-4,-32,-91],
   [-4,-32,-92],
   [-4,-32,-93],
   [-91,6,89,90,92,93],
   [-91,30,89,90,92,93],
   [-6,-30,-89],
   [-6,-30,-90],
   [-6,-30,-92]]

private def chunk19 : List (List Int) :=
  [[-6,-30,-93],
   [-92,8,89,90,91,93],
   [-92,28,89,90,91,93],
   [-8,-28,-89],
   [-8,-28,-90],
   [-8,-28,-91],
   [-8,-28,-93],
   [-93,10,89,90,91,92],
   [-93,26,89,90,91,92],
   [-10,-26,-89],
   [-10,-26,-90],
   [-10,-26,-91],
   [-10,-26,-92],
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
   [-97,29]]

private def chunk20 : List (List Int) :=
  [[97,-7,-29],
   [-98,9],
   [-98,27],
   [98,-9,-27],
   [-94,2,95,96,97,98],
   [-94,36,95,96,97,98],
   [-2,-36,-95],
   [-2,-36,-96],
   [-2,-36,-97],
   [-2,-36,-98],
   [-95,4,94,96,97,98],
   [-95,34,94,96,97,98],
   [-4,-34,-94],
   [-4,-34,-96],
   [-4,-34,-97],
   [-4,-34,-98],
   [-96,6,94,95,97,98],
   [-96,32,94,95,97,98],
   [-6,-32,-94],
   [-6,-32,-95],
   [-6,-32,-97],
   [-6,-32,-98],
   [-97,8,94,95,96,98],
   [-97,30,94,95,96,98]]

private def chunk21 : List (List Int) :=
  [[-8,-30,-94],
   [-8,-30,-95],
   [-8,-30,-96],
   [-8,-30,-98],
   [-98,10,94,95,96,97],
   [-98,28,94,95,96,97],
   [-10,-28,-94],
   [-10,-28,-95],
   [-10,-28,-96],
   [-10,-28,-97],
   [-99,1],
   [-99,37],
   [99,-1,-37],
   [-100,3],
   [-100,35],
   [100,-3,-35],
   [-101,5],
   [-101,33],
   [101,-5,-33],
   [-102,7],
   [-102,31],
   [102,-7,-31],
   [-103,9],
   [-103,29]]

private def chunk22 : List (List Int) :=
  [[103,-9,-29],
   [-99,2,100,101,102,103],
   [-99,38,100,101,102,103],
   [-2,-38,-100],
   [-2,-38,-101],
   [-2,-38,-102],
   [-2,-38,-103],
   [-100,4,99,101,102,103],
   [-100,36,99,101,102,103],
   [-4,-36,-99],
   [-4,-36,-101],
   [-4,-36,-102],
   [-4,-36,-103],
   [-101,6,99,100,102,103],
   [-101,34,99,100,102,103],
   [-6,-34,-99],
   [-6,-34,-100],
   [-6,-34,-102],
   [-6,-34,-103],
   [-102,8,99,100,101,103],
   [-102,32,99,100,101,103],
   [-8,-32,-99],
   [-8,-32,-100],
   [-8,-32,-101]]

private def chunk23 : List (List Int) :=
  [[-8,-32,-103],
   [-103,10,99,100,101,102],
   [-103,30,99,100,101,102],
   [-10,-30,-99],
   [-10,-30,-100],
   [-10,-30,-101],
   [-10,-30,-102],
   [-104,3],
   [-104,37],
   [104,-3,-37],
   [-105,5],
   [-105,35],
   [105,-5,-35],
   [-106,7],
   [-106,33],
   [106,-7,-33],
   [-107,9],
   [-107,31],
   [107,-9,-31],
   [-104,4,105,106,107],
   [-104,38,105,106,107],
   [-4,-38,-105],
   [-4,-38,-106],
   [-4,-38,-107]]

private def chunk24 : List (List Int) :=
  [[-105,6,104,106,107],
   [-105,36,104,106,107],
   [-6,-36,-104],
   [-6,-36,-106],
   [-6,-36,-107],
   [-106,8,104,105,107],
   [-106,34,104,105,107],
   [-8,-34,-104],
   [-8,-34,-105],
   [-8,-34,-107],
   [-107,10,104,105,106],
   [-107,32,104,105,106],
   [-10,-32,-104],
   [-10,-32,-105],
   [-10,-32,-106],
   [-108,5],
   [-108,37],
   [108,-5,-37],
   [-109,7],
   [-109,35],
   [109,-7,-35],
   [-110,9],
   [-110,33],
   [110,-9,-33]]

private def chunk25 : List (List Int) :=
  [[-108,6,109,110],
   [-108,38,109,110],
   [-6,-38,-109],
   [-6,-38,-110],
   [-109,8,108,110],
   [-109,36,108,110],
   [-8,-36,-108],
   [-8,-36,-110],
   [-110,10,108,109],
   [-110,34,108,109],
   [-10,-34,-108],
   [-10,-34,-109],
   [-111,7],
   [-111,37],
   [111,-7,-37],
   [-112,9],
   [-112,35],
   [112,-9,-35],
   [-111,8,112],
   [-111,38,112],
   [-8,-38,-112],
   [-112,10,111],
   [-112,36,111],
   [-10,-36,-111]]

private def chunk26 : List (List Int) :=
  [[-113,9],
   [-113,37],
   [113,-9,-37],
   [-113,10],
   [-113,38]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-2] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,3] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-4] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,5] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-6] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-5,6] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,7] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-8] := hm 1 9 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-10] := hm 1 12 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,40,41,42,43] := hm 1 14 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-11] := hm 1 17 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,13] := hm 1 21 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-13] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3,-11] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-46] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,4,45] := hm 2 5 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-45] := hm 2 7 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,15] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-15] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,3] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,13] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-13] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,5] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-5,-11] := hm 2 16 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-48] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-49] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,47,49] := hm 2 21 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,6,47,48] := hm 3 1 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-47] := hm 3 3 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-48] := hm 3 4 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,17] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-17] := hm 3 7 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-15] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,5] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,13] := hm 3 12 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,7] := hm 3 14 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-7,-11] := hm 3 16 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-51] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-52] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-53] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,4,50,52,53] := hm 3 22 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-50] := hm 4 10 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-51] := hm 4 11 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-52] := hm 4 12 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-19] := hm 4 15 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3,-17] := hm 4 18 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-5,-15] := hm 4 21 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-7,-13] := hm 5 0 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-9,-11] := hm 5 3 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-55] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-56] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-57] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-58] := hm 5 9 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-58] := hm 5 15 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-58] := hm 5 21 _ rfl

private theorem h148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-58] := hm 6 3 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-54] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-55] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-56] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-57] := hm 6 9 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-21] := hm 6 12 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,19] := hm 6 14 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,17] := hm 6 17 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,13] := hm 6 23 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-9,-13] := hm 7 0 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,22,60,61,62,63] := hm 7 2 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-61] := hm 7 4 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-62] := hm 7 5 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-63] := hm 7 6 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,6,59,60,62,63] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,18,59,60,62,63] := hm 7 14 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,8,59,60,61,63] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,16,59,60,61,63] := hm 7 20 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,14,59,60,61,62] := hm 8 2 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-59] := hm 8 3 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-61] := hm 8 5 _ rfl

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-62] := hm 8 6 _ rfl

private theorem h202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-1,-23] := hm 8 9 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,19] := hm 8 14 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,17] := hm 8 17 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-9,-15] := hm 8 21 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,24,65,66,67,68] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-65] := hm 9 0 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-67] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-68] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,4,64,66,67,68] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,22,64,66,67,68] := hm 9 5 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,8,64,65,66,68] := hm 9 16 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,18,64,65,66,68] := hm 9 17 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,16,64,65,66,67] := hm 9 23 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-64] := hm 10 0 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-65] := hm 10 1 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-67] := hm 10 3 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-1,-25] := hm 10 6 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,19] := hm 10 14 _ rfl

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,17] := hm 10 17 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-9,-17] := hm 10 18 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,26,70,71,72,73] := hm 10 20 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-70] := hm 10 21 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-71] := hm 10 22 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-73] := hm 11 0 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,4,69,71,72,73] := hm 11 1 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,24,69,71,72,73] := hm 11 2 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,6,69,70,72,73] := hm 11 7 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,69,70,72,73] := hm 11 8 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,18,69,70,71,72] := hm 11 20 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-69] := hm 11 21 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-70] := hm 11 22 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-71] := hm 11 23 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-1,-27] := hm 12 3 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,19] := hm 12 14 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,28,75,76,77,78] := hm 12 17 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-75] := hm 12 18 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-76] := hm 12 19 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-77] := hm 12 20 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,4,74,76,77,78] := hm 12 22 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,26,74,76,77,78] := hm 12 23 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,6,74,75,77,78] := hm 13 4 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,24,74,75,77,78] := hm 13 5 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,8,74,75,76,78] := hm 13 10 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,22,74,75,76,78] := hm 13 11 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,29] := hm 13 23 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-1,-29] := hm 14 0 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-9,-21] := hm 14 12 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-80] := hm 14 15 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-81] := hm 14 16 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-82] := hm 14 17 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-83] := hm 14 18 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-79] := hm 15 15 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-80] := hm 15 16 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-81] := hm 15 17 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-82] := hm 15 18 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,31] := hm 15 20 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-1,-31] := hm 15 21 _ rfl

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,29] := hm 15 23 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-9,-23] := hm 16 9 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-85] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-86] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-87] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-88] := hm 16 15 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-84] := hm 17 12 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-85] := hm 17 13 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-86] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-87] := hm 17 15 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-1,-33] := hm 17 18 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,31] := hm 17 20 _ rfl

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,29] := hm 17 23 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-9,-25] := hm 18 6 _ rfl

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 18 9 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-91] := hm 18 10 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-92] := hm 18 11 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-93] := hm 18 12 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-89] := hm 19 9 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-90] := hm 19 10 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-91] := hm 19 11 _ rfl

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-92] := hm 19 12 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,35] := hm 19 14 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-1,-35] := hm 19 15 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,31] := hm 19 20 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,29] := hm 19 23 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-9,-27] := hm 20 3 _ rfl

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-95] := hm 20 6 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-96] := hm 20 7 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-97] := hm 20 8 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 20 9 _ rfl

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-94] := hm 21 6 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-95] := hm 21 7 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-96] := hm 21 8 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-97] := hm 21 9 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-1,-37] := hm 21 12 _ rfl

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-3,-35] := hm 21 15 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-5,-33] := hm 21 18 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-7,-31] := hm 21 21 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-9,-29] := hm 22 0 _ rfl

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-100] := hm 22 3 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-101] := hm 22 4 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-102] := hm 22 5 _ rfl

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-103] := hm 22 6 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36,-99] := hm 22 9 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-99] := hm 22 15 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-99] := hm 22 21 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,3] := hm 23 7 _ rfl

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-3,-37] := hm 23 9 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,5] := hm 23 10 _ rfl

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,35] := hm 23 11 _ rfl

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-5,-35] := hm 23 12 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,33] := hm 23 14 _ rfl

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-7,-33] := hm 23 15 _ rfl

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,31] := hm 23 17 _ rfl

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-9,-31] := hm 23 18 _ rfl

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-105] := hm 23 21 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-106] := hm 23 22 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-107] := hm 23 23 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,36,104,106,107] := hm 24 1 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,8,104,105,107] := hm 24 5 _ rfl

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-104] := hm 24 12 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-105] := hm 24 13 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-106] := hm 24 14 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,5] := hm 24 15 _ rfl

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-5,-37] := hm 24 17 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,35] := hm 24 19 _ rfl

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-7,-35] := hm 24 20 _ rfl

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,33] := hm 24 22 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-9,-33] := hm 24 23 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,6,109,110] := hm 25 0 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-109] := hm 25 2 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-110] := hm 25 3 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,8,108,110] := hm 25 4 _ rfl

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-108] := hm 25 10 _ rfl

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-109] := hm 25 11 _ rfl

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,7] := hm 25 12 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-7,-37] := hm 25 14 _ rfl

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,35] := hm 25 16 _ rfl

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-9,-35] := hm 25 17 _ rfl

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,8,112] := hm 25 18 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-112] := hm 25 20 _ rfl

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-111] := hm 25 23 _ rfl

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-9,-37] := hm 26 2 _ rfl

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h8 hm _s0 v0

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h21 hm _s0 v0

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h25 hm v0 _s0

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h37 hm v0 _s0

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,41,42] := by
  intro v0 v1 v2
  have _s0 : ¬p 38 := fun arg => h634 hm arg
  have _s1 : ¬p 42 := fun arg => h635 hm arg
  exact h39 hm _s0 v0 v1 v2 _s1

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h42 hm v0 _s0 _s1

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h47 hm v0 _s0 v1

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h50 hm v0 v1 _s0

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h53 hm _s0 v0 v1

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-45] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h56 hm v0 _s0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h59 hm v0 _s0 v1

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h65 hm v0 v1 _s0

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h68 hm _s0 v0 v1

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h69 hm _s0 v0 v1

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-47] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h76 hm v0 _s0 v1

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-48] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h77 hm v0 _s0 v1

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h80 hm v0 _s0 v1

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h89 hm v0 v1 _s0

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h92 hm _s0 v0 v1

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h93 hm _s0 v0 v1

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h94 hm _s0 v0 v1

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-50] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h107 hm v0 _s0 v1

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-51] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-52] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h124 hm v0 _s0 _s1

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h127 hm _s0 v0 v1

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h128 hm _s0 v0 v1

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 57 := Classical.byContradiction (fun arg => h657 hm arg)
  exact h130 hm _s0 v0 _s1

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 57 := Classical.byContradiction (fun arg => h657 hm arg)
  exact h136 hm v0 v1 _s0

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 57 := Classical.byContradiction (fun arg => h657 hm arg)
  exact h142 hm v0 v1 _s0

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 57 := Classical.byContradiction (fun arg => h657 hm arg)
  exact h148 hm v0 v1 _s0

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h151 hm _s0 _s1 v0

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 53 := fun arg => h665 hm arg
  exact h656 hm _s0 v0

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h152 hm _s0 _s1 v0

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h153 hm _s0 _s1 v0

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h154 hm _s0 _s1 v0

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h666 hm arg
  exact h159 hm v0 _s0

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h169 hm v0 _s0 v1

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,22,61,62,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h671 hm arg
  exact h171 hm v0 v1 _s0 v2 v3 v4

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h173 hm _s0 v0 v1

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h174 hm _s0 v0 v1

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h175 hm _s0 v0 v1

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,6,59,62,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h671 hm arg
  exact h182 hm v0 v1 v2 _s0 v3 v4

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,18,59,62,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h671 hm arg
  exact h183 hm v0 v1 v2 _s0 v3 v4

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,8,59,61,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h671 hm arg
  exact h188 hm v0 v1 v2 _s0 v3 v4

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,16,59,61,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h671 hm arg
  exact h189 hm v0 v1 v2 _s0 v3 v4

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,14,59,61,62] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 59 := fun arg => h671 hm arg
  exact h195 hm v0 v1 v2 _s0 v3 v4

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-59] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h196 hm _s0 v0 v1

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-61] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h198 hm _s0 v0 v1

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-62] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h199 hm _s0 v0 v1

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h202 hm v0 _s0 v1

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h666 hm arg
  exact h207 hm v0 _s0

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h214 hm v0 _s0 v1

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,24,65,67,68] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h686 hm arg
  exact h216 hm v0 v1 v2 _s0 v3 v4

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h217 hm _s0 v0 v1

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h219 hm _s0 v0 v1

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h220 hm _s0 v0 v1

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,4,64,67,68] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h686 hm arg
  exact h221 hm v0 v1 v2 _s0 v3 v4

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,22,64,67,68] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h686 hm arg
  exact h222 hm v0 v1 v2 _s0 v3 v4

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,8,64,65,68] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h686 hm arg
  exact h233 hm v0 v1 v2 v3 _s0 v4

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,18,64,65,68] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h686 hm arg
  exact h234 hm v0 v1 v2 v3 _s0 v4

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,16,64,65,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 65 := fun arg => h686 hm arg
  exact h240 hm v0 v1 v2 v3 _s0 v4

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-64] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h241 hm _s0 v0 v1

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-65] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h242 hm _s0 v0 v1

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-67] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h247 hm v0 _s0 v1

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h666 hm arg
  exact h255 hm v0 _s0

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h259 hm v0 _s0 v1

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,26,70,71,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h701 hm arg
  exact h261 hm v0 v1 v2 v3 _s0 v4

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h262 hm _s0 v0 v1

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h263 hm _s0 v0 v1

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h265 hm _s0 v0 v1

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,4,69,71,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h701 hm arg
  exact h266 hm v0 v1 v2 v3 _s0 v4

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,24,69,71,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h701 hm arg
  exact h267 hm v0 v1 v2 v3 _s0 v4

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,6,69,70,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h701 hm arg
  exact h272 hm v0 v1 v2 v3 _s0 v4

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,69,70,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h701 hm arg
  exact h273 hm v0 v1 v2 v3 _s0 v4

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,18,69,70,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 71 := fun arg => h701 hm arg
  exact h285 hm v0 v1 v2 v3 v4 _s0

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-69] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h286 hm _s0 v0 v1

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-70] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h287 hm _s0 v0 v1

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-71] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h288 hm _s0 v0 v1

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h292 hm v0 _s0 v1

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h666 hm arg
  exact h303 hm v0 _s0

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,28,75,76,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h716 hm arg
  exact h306 hm v0 v1 v2 v3 v4 _s0

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h307 hm _s0 v0 v1

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h308 hm _s0 v0 v1

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h309 hm _s0 v0 v1

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,4,74,76,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h716 hm arg
  exact h311 hm v0 v1 v2 v3 v4 _s0

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,26,74,76,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h716 hm arg
  exact h312 hm v0 v1 v2 v3 v4 _s0

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,6,74,75,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h716 hm arg
  exact h317 hm v0 v1 v2 v3 v4 _s0

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,24,74,75,77] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h716 hm arg
  exact h318 hm v0 v1 v2 v3 v4 _s0

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,8,74,75,76] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h716 hm arg
  exact h323 hm v0 v1 v2 v3 v4 _s0

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,22,74,75,76] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h716 hm arg
  exact h324 hm v0 v1 v2 v3 v4 _s0

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h337 hm v0 _s0 v1

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h349 hm v0 _s0 v1

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h352 hm _s0 v0 v1

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h353 hm _s0 v0 v1

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h354 hm _s0 v0 v1

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h355 hm _s0 v0 v1

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-79] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h376 hm _s0 v0 v1

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-80] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h377 hm _s0 v0 v1

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-81] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h378 hm _s0 v0 v1

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-82] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h379 hm _s0 v0 v1

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h382 hm v0 _s0 v1

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h394 hm v0 _s0 v1

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h397 hm _s0 v0 v1

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h398 hm _s0 v0 v1

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h399 hm _s0 v0 v1

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h400 hm _s0 v0 v1

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-84] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h421 hm _s0 v0 v1

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-85] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h422 hm _s0 v0 v1

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-86] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h423 hm _s0 v0 v1

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-87] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h424 hm _s0 v0 v1

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h427 hm v0 _s0 v1

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-25] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h439 hm v0 _s0 v1

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h442 hm _s0 v0 v1

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h443 hm _s0 v0 v1

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h444 hm _s0 v0 v1

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h445 hm _s0 v0 v1

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-89] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h466 hm _s0 v0 v1

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-90] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h467 hm _s0 v0 v1

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-91] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h468 hm _s0 v0 v1

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-92] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h469 hm _s0 v0 v1

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  exact h472 hm v0 _s0 v1

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-27] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h484 hm v0 _s0 v1

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h487 hm _s0 v0 v1

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h488 hm _s0 v0 v1

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h489 hm _s0 v0 v1

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h490 hm _s0 v0 v1

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-94] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h511 hm _s0 v0 v1

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-95] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h512 hm _s0 v0 v1

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-96] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h513 hm _s0 v0 v1

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-97] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h514 hm _s0 v0 v1

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h630 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h517 hm v0 _s0 _s1

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-29] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h529 hm v0 _s0 v1

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h532 hm _s0 _s1 v0

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h533 hm _s0 _s1 v0

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h534 hm _s0 _s1 v0

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h535 hm _s0 _s1 v0

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 102 := fun arg => h772 hm arg
  exact h768 hm _s0 v0

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h773 hm arg
  exact h17 hm v0 _s0

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h773 hm arg
  exact h336 hm v0 _s0

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h773 hm arg
  exact h384 hm v0 _s0

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h773 hm arg
  exact h432 hm v0 _s0

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h773 hm arg
  exact h480 hm v0 _s0

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36] := by
  intro v0 v1
  have _s0 : p 98 := Classical.byContradiction (fun arg => h767 hm arg)
  exact h538 hm v0 v1 _s0

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34] := by
  intro v0 v1
  have _s0 : p 98 := Classical.byContradiction (fun arg => h767 hm arg)
  exact h544 hm v0 v1 _s0

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32] := by
  intro v0 v1
  have _s0 : p 98 := Classical.byContradiction (fun arg => h767 hm arg)
  exact h550 hm v0 v1 _s0

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-3] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h562 hm v0 v1 _s0

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-31] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h571 hm v0 _s0 v1

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-105] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h574 hm v0 _s0 v1

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-106] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h575 hm v0 _s0 v1

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-107] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h576 hm v0 _s0 v1

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-104] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h589 hm _s0 v0 v1

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-105] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h590 hm _s0 v0 v1

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-106] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h591 hm _s0 v0 v1

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-5] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h594 hm v0 v1 _s0

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-33] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h600 hm v0 _s0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-109] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h603 hm v0 _s0 v1

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-110] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h604 hm v0 _s0 v1

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-108] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h611 hm _s0 v0 v1

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-109] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h612 hm _s0 v0 v1

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-7] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h615 hm v0 v1 _s0

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-35] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h618 hm v0 _s0 v1

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-112] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h621 hm v0 _s0 v1

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-111] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h624 hm _s0 v0 v1

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h631 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h627 hm v0 _s0 _s1

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-7,-112] := by
  intro v0 v1 v2
  have _s0 : ¬p 99 := fun arg => h769 hm arg
  have _s1 : ¬p 101 := fun arg => h771 hm arg
  have _s2 : ¬p 100 := fun arg => h770 hm arg
  have _s3 : ¬p 30 := fun arg => h526 hm _s1 v1 arg
  have _s4 : ¬p 106 := fun arg => h570 hm arg _s3
  have _s5 : p 34 := Classical.byContradiction (fun arg => h617 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h520 hm _s0 arg _s5
  have _s7 : ¬p 103 := fun arg => h560 hm arg _s6
  have _s8 : ¬p 7 := fun arg => h798 hm arg v2
  have _s9 : ¬p 4 := fun arg => h523 hm _s2 arg v0
  have _s10 : p 105 := Classical.byContradiction (fun arg => h568 hm arg v1 v0)
  have _s11 : ¬p 104 := fun arg => h563 hm arg _s9
  exact h582 hm _s10 _s8 _s7 _s11 _s4

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,-112] := by
  intro v0 v1
  have _s0 : ¬p 99 := fun arg => h769 hm arg
  have _s1 : ¬p 101 := fun arg => h771 hm arg
  have _s2 : p 34 := Classical.byContradiction (fun arg => h617 hm v1 arg)
  have _s3 : ¬p 2 := fun arg => h520 hm _s0 arg _s2
  have _s4 : ¬p 103 := fun arg => h560 hm arg _s3
  have _s5 : ¬p 7 := fun arg => h798 hm arg v1
  have _s6 : p 6 := Classical.byContradiction (fun arg => h613 hm v0 arg)
  have _s7 : ¬p 35 := fun arg => h799 hm arg v0
  have _s8 : ¬p 30 := fun arg => h526 hm _s1 _s6 arg
  have _s9 : p 108 := Classical.byContradiction (fun arg => h597 hm arg _s6 _s2)
  have _s10 : ¬p 106 := fun arg => h570 hm arg _s8
  have _s11 : ¬p 32 := fun arg => h801 hm arg _s6 v1
  have _s12 : ¬p 105 := fun arg => h567 hm arg _s11
  have _s13 : ¬p 109 := fun arg => h599 hm arg _s11
  have _s14 : ¬p 104 := fun arg => h578 hm arg _s7 _s4 _s12 _s10
  have _s15 : p 107 := Classical.byContradiction (fun arg => h605 hm _s9 _s5 arg _s13)
  have _s16 : ¬p 4 := fun arg => h565 hm _s14 arg _s2
  exact h592 hm _s15 _s16

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 99 := fun arg => h769 hm arg
  have _s1 : ¬p 55 := fun arg => h668 hm arg
  have _s2 : p 34 := Classical.byContradiction (fun arg => h617 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h520 hm _s0 arg _s2
  have _s4 : ¬p 39 := fun arg => h27 hm arg _s3
  have _s5 : ¬p 47 := fun arg => h60 hm arg _s3
  have _s6 : ¬p 110 := fun arg => h802 hm arg v0
  have _s7 : ¬p 6 := fun arg => h796 hm _s6 arg
  have _s8 : ¬p 41 := fun arg => h33 hm arg _s7
  have _s9 : p 40 := Classical.byContradiction (fun arg => h636 hm _s4 arg _s8)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h30 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h31 hm _s9 arg
  have _s12 : p 48 := Classical.byContradiction (fun arg => h643 hm arg _s10)
  have _s13 : ¬p 14 := fun arg => h118 hm _s1 _s10 arg
  have _s14 : p 46 := Classical.byContradiction (fun arg => h74 hm _s12 _s11 arg _s5)
  exact h58 hm _s14 _s13

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 111 := fun arg => h803 hm arg
  exact h797 hm _s0 v0

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h804 hm arg
  exact h20 hm v0 _s0

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h804 hm arg
  exact h471 hm v0 _s0

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h804 hm arg
  exact h564 hm v0 _s0

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h804 hm arg
  exact h596 hm v0 _s0

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,110] := by
  intro v0 v1
  have _s0 : ¬p 108 := fun arg => h808 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h31 hm v0 arg
  have _s3 : p 107 := Classical.byContradiction (fun arg => h790 hm arg _s1)
  exact h601 hm _s3 _s2 _s0 v1

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,7] := by
  intro v0 v1
  have _s0 : ¬p 54 := fun arg => h667 hm arg
  have _s1 : ¬p 52 := fun arg => h87 hm arg v1
  have _s2 : ¬p 41 := fun arg => h33 hm arg v1
  have _s3 : p 39 := Classical.byContradiction (fun arg => h636 hm arg v0 _s2)
  have _s4 : p 2 := Classical.byContradiction (fun arg => h27 hm _s3 arg)
  have _s5 : ¬p 3 := fun arg => h28 hm _s3 arg
  have _s6 : p 45 := Classical.byContradiction (fun arg => h639 hm arg _s4)
  have _s7 : ¬p 16 := fun arg => h115 hm _s0 _s4 arg
  have _s8 : p 44 := Classical.byContradiction (fun arg => h54 hm _s6 _s5 arg)
  have _s9 : ¬p 49 := fun arg => h79 hm arg _s7
  have _s10 : p 12 := Classical.byContradiction (fun arg => h46 hm _s8 arg)
  have _s11 : p 47 := Classical.byContradiction (fun arg => h62 hm arg _s4 _s10)
  have _s12 : ¬p 5 := fun arg => h647 hm arg _s11
  have _s13 : ¬p 4 := fun arg => h32 hm v0 arg _s12
  have _s14 : ¬p 48 := fun arg => h63 hm arg _s13
  have _s15 : ¬p 51 := fun arg => h84 hm arg _s13
  have _s16 : p 46 := Classical.byContradiction (fun arg => h70 hm _s11 _s5 arg _s14)
  have _s17 : ¬p 50 := fun arg => h95 hm arg _s5 _s9 _s15 _s1
  have _s18 : p 14 := Classical.byContradiction (fun arg => h58 hm _s16 arg)
  exact h83 hm _s17 _s4 _s18

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 100 := fun arg => h770 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s2 : p 109 := Classical.byContradiction (fun arg => h809 hm v0 arg)
  have _s3 : ¬p 32 := fun arg => h523 hm _s0 _s1 arg
  exact h599 hm _s2 _s3

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h811 hm arg
  exact h810 hm _s0 v0

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h812 hm arg)
  exact h649 hm v0 _s0

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h812 hm arg)
  have _s1 : ¬p 56 := fun arg => h669 hm arg
  exact h121 hm _s1 _s0 v0

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h812 hm arg)
  have _s1 : ¬p 101 := fun arg => h771 hm arg
  exact h526 hm _s1 _s0 v0

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h812 hm arg)
  exact h796 hm v0 _s0

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 52 := Classical.byContradiction (fun arg => h813 hm arg)
  exact h652 hm v0 _s0

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h814 hm arg
  exact h9 hm v0 _s0

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h814 hm arg
  exact h46 hm v0 _s0

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h814 hm arg
  exact h61 hm v0 _s0

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h814 hm arg
  exact h85 hm v0 _s0

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h814 hm arg
  exact h168 hm v0 _s0

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h815 hm arg
  exact h18 hm v0 _s0

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h815 hm arg
  exact h381 hm v0 _s0

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h815 hm arg
  exact h429 hm v0 _s0

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h815 hm arg
  exact h477 hm v0 _s0

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h815 hm arg
  exact h570 hm v0 _s0

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 110 := Classical.byContradiction (fun arg => h816 hm arg)
  have _s1 : ¬p 111 := fun arg => h803 hm arg
  exact h619 hm _s0 v0 _s1

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h828 hm arg)
  exact h34 hm v0 _s0

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h828 hm arg)
  exact h653 hm _s0 v0

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h828 hm arg)
  exact h654 hm _s0 v0

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : ¬p 41 := fun arg => h829 hm arg
  have _s1 : ¬p 40 := fun arg => h811 hm arg
  exact h636 hm v0 _s1 _s0

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 49 := fun arg => h830 hm arg
  exact h648 hm _s0 v0

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h832 hm arg)
  exact h27 hm _s0 v0

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h832 hm arg)
  exact h28 hm _s0 v0

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h833 hm arg
  exact h162 hm v0 _s0

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h833 hm arg
  exact h210 hm v0 _s0

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h833 hm arg
  exact h258 hm v0 _s0

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h834 hm arg)
  exact h639 hm v0 _s0

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h834 hm arg)
  exact h782 hm v0 _s0

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h834 hm arg)
  have _s1 : ¬p 50 := fun arg => h831 hm arg
  exact h83 hm _s1 _s0 v0

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 45 := Classical.byContradiction (fun arg => h839 hm arg)
  have _s1 : ¬p 3 := fun arg => h835 hm arg
  have _s2 : ¬p 44 := fun arg => h819 hm arg
  exact h54 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h842 hm)

theorem decoded : (numeric data).relabel (decode 4 13) = specification 4 13 [] := by rfl

theorem covered : (specification 4 13 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 13) unsat

#print axioms covered

end Green28R06.Pair04x13

