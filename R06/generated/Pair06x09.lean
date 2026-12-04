import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair06x09

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [-14,13],
   [2],
   [14],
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
   [16],
   [34],
   [-35,1],
   [-35,-2],
   [35,-1,2]]

private def chunk1 : List (List Int) :=
  [[-36,3],
   [-36,-4],
   [36,-3,4],
   [-37,5],
   [-37,-6],
   [37,-5,6],
   [-38,7],
   [-38,-8],
   [38,-7,8],
   [-39,9],
   [-39,-10],
   [39,-9,10],
   [-40,11],
   [-40,-12],
   [40,-11,12],
   [-41,13],
   [-41,-14],
   [41,-13,14],
   [35,36,37,38,39,40,41],
   [-42,1],
   [-42,15],
   [42,-1,-15],
   [-42,2],
   [-42,16]]

private def chunk2 : List (List Int) :=
  [[-43,1],
   [-43,17],
   [43,-1,-17],
   [-44,3],
   [-44,15],
   [44,-3,-15],
   [-43,2,44],
   [-43,18,44],
   [-2,-18,-44],
   [-44,4,43],
   [-44,16,43],
   [-4,-16,-43],
   [-45,1],
   [-45,19],
   [45,-1,-19],
   [-46,3],
   [-46,17],
   [46,-3,-17],
   [-47,5],
   [-47,15],
   [47,-5,-15],
   [-45,2,46,47],
   [-45,20,46,47],
   [-2,-20,-46]]

private def chunk3 : List (List Int) :=
  [[-2,-20,-47],
   [-46,4,45,47],
   [-46,18,45,47],
   [-4,-18,-45],
   [-4,-18,-47],
   [-47,6,45,46],
   [-47,16,45,46],
   [-6,-16,-45],
   [-6,-16,-46],
   [-48,1],
   [-48,21],
   [48,-1,-21],
   [-49,3],
   [-49,19],
   [49,-3,-19],
   [-50,5],
   [-50,17],
   [50,-5,-17],
   [-51,7],
   [-51,15],
   [51,-7,-15],
   [-48,2,49,50,51],
   [-48,22,49,50,51],
   [-2,-22,-49]]

private def chunk4 : List (List Int) :=
  [[-2,-22,-50],
   [-2,-22,-51],
   [-49,4,48,50,51],
   [-49,20,48,50,51],
   [-4,-20,-48],
   [-4,-20,-50],
   [-4,-20,-51],
   [-50,6,48,49,51],
   [-50,18,48,49,51],
   [-6,-18,-48],
   [-6,-18,-49],
   [-6,-18,-51],
   [-51,8,48,49,50],
   [-51,16,48,49,50],
   [-8,-16,-48],
   [-8,-16,-49],
   [-8,-16,-50],
   [-52,1],
   [-52,23],
   [52,-1,-23],
   [-53,3],
   [-53,21],
   [53,-3,-21],
   [-54,5]]

private def chunk5 : List (List Int) :=
  [[-54,19],
   [54,-5,-19],
   [-55,7],
   [-55,17],
   [55,-7,-17],
   [-56,9],
   [-56,15],
   [56,-9,-15],
   [-52,2,53,54,55,56],
   [-52,24,53,54,55,56],
   [-2,-24,-53],
   [-2,-24,-54],
   [-2,-24,-55],
   [-2,-24,-56],
   [-53,4,52,54,55,56],
   [-53,22,52,54,55,56],
   [-4,-22,-52],
   [-4,-22,-54],
   [-4,-22,-55],
   [-4,-22,-56],
   [-54,6,52,53,55,56],
   [-54,20,52,53,55,56],
   [-6,-20,-52],
   [-6,-20,-53]]

private def chunk6 : List (List Int) :=
  [[-6,-20,-55],
   [-6,-20,-56],
   [-55,8,52,53,54,56],
   [-55,18,52,53,54,56],
   [-8,-18,-52],
   [-8,-18,-53],
   [-8,-18,-54],
   [-8,-18,-56],
   [-56,10,52,53,54,55],
   [-56,16,52,53,54,55],
   [-10,-16,-52],
   [-10,-16,-53],
   [-10,-16,-54],
   [-10,-16,-55],
   [-57,1],
   [-57,25],
   [57,-1,-25],
   [-58,3],
   [-58,23],
   [58,-3,-23],
   [-59,5],
   [-59,21],
   [59,-5,-21],
   [-60,7]]

private def chunk7 : List (List Int) :=
  [[-60,19],
   [60,-7,-19],
   [-61,9],
   [-61,17],
   [61,-9,-17],
   [-62,11],
   [-62,15],
   [62,-11,-15],
   [-57,2,58,59,60,61,62],
   [-57,26,58,59,60,61,62],
   [-2,-26,-58],
   [-2,-26,-59],
   [-2,-26,-60],
   [-2,-26,-61],
   [-2,-26,-62],
   [-58,4,57,59,60,61,62],
   [-58,24,57,59,60,61,62],
   [-4,-24,-57],
   [-4,-24,-59],
   [-4,-24,-60],
   [-4,-24,-61],
   [-4,-24,-62],
   [-59,6,57,58,60,61,62],
   [-59,22,57,58,60,61,62]]

private def chunk8 : List (List Int) :=
  [[-6,-22,-57],
   [-6,-22,-58],
   [-6,-22,-60],
   [-6,-22,-61],
   [-6,-22,-62],
   [-60,8,57,58,59,61,62],
   [-60,20,57,58,59,61,62],
   [-8,-20,-57],
   [-8,-20,-58],
   [-8,-20,-59],
   [-8,-20,-61],
   [-8,-20,-62],
   [-61,10,57,58,59,60,62],
   [-61,18,57,58,59,60,62],
   [-10,-18,-57],
   [-10,-18,-58],
   [-10,-18,-59],
   [-10,-18,-60],
   [-10,-18,-62],
   [-62,12,57,58,59,60,61],
   [-62,16,57,58,59,60,61],
   [-12,-16,-57],
   [-12,-16,-58],
   [-12,-16,-59]]

private def chunk9 : List (List Int) :=
  [[-12,-16,-60],
   [-12,-16,-61],
   [-63,1],
   [-63,27],
   [63,-1,-27],
   [-64,3],
   [-64,25],
   [64,-3,-25],
   [-65,5],
   [-65,23],
   [65,-5,-23],
   [-66,7],
   [-66,21],
   [66,-7,-21],
   [-67,9],
   [-67,19],
   [67,-9,-19],
   [-68,11],
   [-68,17],
   [68,-11,-17],
   [-69,13],
   [-69,15],
   [69,-13,-15],
   [-63,2,64,65,66,67,68,69]]

private def chunk10 : List (List Int) :=
  [[-63,28,64,65,66,67,68,69],
   [-2,-28,-64],
   [-2,-28,-65],
   [-2,-28,-66],
   [-2,-28,-67],
   [-2,-28,-68],
   [-2,-28,-69],
   [-64,4,63,65,66,67,68,69],
   [-64,26,63,65,66,67,68,69],
   [-4,-26,-63],
   [-4,-26,-65],
   [-4,-26,-66],
   [-4,-26,-67],
   [-4,-26,-68],
   [-4,-26,-69],
   [-65,6,63,64,66,67,68,69],
   [-65,24,63,64,66,67,68,69],
   [-6,-24,-63],
   [-6,-24,-64],
   [-6,-24,-66],
   [-6,-24,-67],
   [-6,-24,-68],
   [-6,-24,-69],
   [-66,8,63,64,65,67,68,69]]

private def chunk11 : List (List Int) :=
  [[-66,22,63,64,65,67,68,69],
   [-8,-22,-63],
   [-8,-22,-64],
   [-8,-22,-65],
   [-8,-22,-67],
   [-8,-22,-68],
   [-8,-22,-69],
   [-67,10,63,64,65,66,68,69],
   [-67,20,63,64,65,66,68,69],
   [-10,-20,-63],
   [-10,-20,-64],
   [-10,-20,-65],
   [-10,-20,-66],
   [-10,-20,-68],
   [-10,-20,-69],
   [-68,12,63,64,65,66,67,69],
   [-68,18,63,64,65,66,67,69],
   [-12,-18,-63],
   [-12,-18,-64],
   [-12,-18,-65],
   [-12,-18,-66],
   [-12,-18,-67],
   [-12,-18,-69],
   [-69,14,63,64,65,66,67,68]]

private def chunk12 : List (List Int) :=
  [[-69,16,63,64,65,66,67,68],
   [-14,-16,-63],
   [-14,-16,-64],
   [-14,-16,-65],
   [-14,-16,-66],
   [-14,-16,-67],
   [-14,-16,-68],
   [-70,1],
   [-70,29],
   [70,-1,-29],
   [-71,3],
   [-71,27],
   [71,-3,-27],
   [-72,5],
   [-72,25],
   [72,-5,-25],
   [-73,7],
   [-73,23],
   [73,-7,-23],
   [-74,9],
   [-74,21],
   [74,-9,-21],
   [-75,11],
   [-75,19]]

private def chunk13 : List (List Int) :=
  [[75,-11,-19],
   [-76,13],
   [-76,17],
   [76,-13,-17],
   [-70,2,71,72,73,74,75,76],
   [-70,30,71,72,73,74,75,76],
   [-2,-30,-71],
   [-2,-30,-72],
   [-2,-30,-73],
   [-2,-30,-74],
   [-2,-30,-75],
   [-2,-30,-76],
   [-71,4,70,72,73,74,75,76],
   [-71,28,70,72,73,74,75,76],
   [-4,-28,-70],
   [-4,-28,-72],
   [-4,-28,-73],
   [-4,-28,-74],
   [-4,-28,-75],
   [-4,-28,-76],
   [-72,6,70,71,73,74,75,76],
   [-72,26,70,71,73,74,75,76],
   [-6,-26,-70],
   [-6,-26,-71]]

private def chunk14 : List (List Int) :=
  [[-6,-26,-73],
   [-6,-26,-74],
   [-6,-26,-75],
   [-6,-26,-76],
   [-73,8,70,71,72,74,75,76],
   [-73,24,70,71,72,74,75,76],
   [-8,-24,-70],
   [-8,-24,-71],
   [-8,-24,-72],
   [-8,-24,-74],
   [-8,-24,-75],
   [-8,-24,-76],
   [-74,10,70,71,72,73,75,76],
   [-74,22,70,71,72,73,75,76],
   [-10,-22,-70],
   [-10,-22,-71],
   [-10,-22,-72],
   [-10,-22,-73],
   [-10,-22,-75],
   [-10,-22,-76],
   [-75,12,70,71,72,73,74,76],
   [-75,20,70,71,72,73,74,76],
   [-12,-20,-70],
   [-12,-20,-71]]

private def chunk15 : List (List Int) :=
  [[-12,-20,-72],
   [-12,-20,-73],
   [-12,-20,-74],
   [-12,-20,-76],
   [-76,14,70,71,72,73,74,75],
   [-76,18,70,71,72,73,74,75],
   [-14,-18,-70],
   [-14,-18,-71],
   [-14,-18,-72],
   [-14,-18,-73],
   [-14,-18,-74],
   [-14,-18,-75],
   [-77,1],
   [-77,31],
   [77,-1,-31],
   [-78,3],
   [-78,29],
   [78,-3,-29],
   [-79,5],
   [-79,27],
   [79,-5,-27],
   [-80,7],
   [-80,25],
   [80,-7,-25]]

private def chunk16 : List (List Int) :=
  [[-81,9],
   [-81,23],
   [81,-9,-23],
   [-82,11],
   [-82,21],
   [82,-11,-21],
   [-83,13],
   [-83,19],
   [83,-13,-19],
   [-77,2,78,79,80,81,82,83],
   [-77,32,78,79,80,81,82,83],
   [-2,-32,-78],
   [-2,-32,-79],
   [-2,-32,-80],
   [-2,-32,-81],
   [-2,-32,-82],
   [-2,-32,-83],
   [-78,4,77,79,80,81,82,83],
   [-78,30,77,79,80,81,82,83],
   [-4,-30,-77],
   [-4,-30,-79],
   [-4,-30,-80],
   [-4,-30,-81],
   [-4,-30,-82]]

private def chunk17 : List (List Int) :=
  [[-4,-30,-83],
   [-79,6,77,78,80,81,82,83],
   [-79,28,77,78,80,81,82,83],
   [-6,-28,-77],
   [-6,-28,-78],
   [-6,-28,-80],
   [-6,-28,-81],
   [-6,-28,-82],
   [-6,-28,-83],
   [-80,8,77,78,79,81,82,83],
   [-80,26,77,78,79,81,82,83],
   [-8,-26,-77],
   [-8,-26,-78],
   [-8,-26,-79],
   [-8,-26,-81],
   [-8,-26,-82],
   [-8,-26,-83],
   [-81,10,77,78,79,80,82,83],
   [-81,24,77,78,79,80,82,83],
   [-10,-24,-77],
   [-10,-24,-78],
   [-10,-24,-79],
   [-10,-24,-80],
   [-10,-24,-82]]

private def chunk18 : List (List Int) :=
  [[-10,-24,-83],
   [-82,12,77,78,79,80,81,83],
   [-82,22,77,78,79,80,81,83],
   [-12,-22,-77],
   [-12,-22,-78],
   [-12,-22,-79],
   [-12,-22,-80],
   [-12,-22,-81],
   [-12,-22,-83],
   [-83,14,77,78,79,80,81,82],
   [-83,20,77,78,79,80,81,82],
   [-14,-20,-77],
   [-14,-20,-78],
   [-14,-20,-79],
   [-14,-20,-80],
   [-14,-20,-81],
   [-14,-20,-82],
   [-84,1],
   [-84,33],
   [84,-1,-33],
   [-85,3],
   [-85,31],
   [85,-3,-31],
   [-86,5]]

private def chunk19 : List (List Int) :=
  [[-86,29],
   [86,-5,-29],
   [-87,7],
   [-87,27],
   [87,-7,-27],
   [-88,9],
   [-88,25],
   [88,-9,-25],
   [-89,11],
   [-89,23],
   [89,-11,-23],
   [-90,13],
   [-90,21],
   [90,-13,-21],
   [-84,2,85,86,87,88,89,90],
   [-84,34,85,86,87,88,89,90],
   [-2,-34,-85],
   [-2,-34,-86],
   [-2,-34,-87],
   [-2,-34,-88],
   [-2,-34,-89],
   [-2,-34,-90],
   [-85,4,84,86,87,88,89,90],
   [-85,32,84,86,87,88,89,90]]

private def chunk20 : List (List Int) :=
  [[-4,-32,-84],
   [-4,-32,-86],
   [-4,-32,-87],
   [-4,-32,-88],
   [-4,-32,-89],
   [-4,-32,-90],
   [-86,6,84,85,87,88,89,90],
   [-86,30,84,85,87,88,89,90],
   [-6,-30,-84],
   [-6,-30,-85],
   [-6,-30,-87],
   [-6,-30,-88],
   [-6,-30,-89],
   [-6,-30,-90],
   [-87,8,84,85,86,88,89,90],
   [-87,28,84,85,86,88,89,90],
   [-8,-28,-84],
   [-8,-28,-85],
   [-8,-28,-86],
   [-8,-28,-88],
   [-8,-28,-89],
   [-8,-28,-90],
   [-88,10,84,85,86,87,89,90],
   [-88,26,84,85,86,87,89,90]]

private def chunk21 : List (List Int) :=
  [[-10,-26,-84],
   [-10,-26,-85],
   [-10,-26,-86],
   [-10,-26,-87],
   [-10,-26,-89],
   [-10,-26,-90],
   [-89,12,84,85,86,87,88,90],
   [-89,24,84,85,86,87,88,90],
   [-12,-24,-84],
   [-12,-24,-85],
   [-12,-24,-86],
   [-12,-24,-87],
   [-12,-24,-88],
   [-12,-24,-90],
   [-90,14,84,85,86,87,88,89],
   [-90,22,84,85,86,87,88,89],
   [-14,-22,-84],
   [-14,-22,-85],
   [-14,-22,-86],
   [-14,-22,-87],
   [-14,-22,-88],
   [-14,-22,-89],
   [-91,3],
   [-91,33]]

private def chunk22 : List (List Int) :=
  [[91,-3,-33],
   [-92,5],
   [-92,31],
   [92,-5,-31],
   [-93,7],
   [-93,29],
   [93,-7,-29],
   [-94,9],
   [-94,27],
   [94,-9,-27],
   [-95,11],
   [-95,25],
   [95,-11,-25],
   [-96,13],
   [-96,23],
   [96,-13,-23],
   [-91,4,92,93,94,95,96],
   [-91,34,92,93,94,95,96],
   [-4,-34,-92],
   [-4,-34,-93],
   [-4,-34,-94],
   [-4,-34,-95],
   [-4,-34,-96],
   [-92,6,91,93,94,95,96]]

private def chunk23 : List (List Int) :=
  [[-92,32,91,93,94,95,96],
   [-6,-32,-91],
   [-6,-32,-93],
   [-6,-32,-94],
   [-6,-32,-95],
   [-6,-32,-96],
   [-93,8,91,92,94,95,96],
   [-93,30,91,92,94,95,96],
   [-8,-30,-91],
   [-8,-30,-92],
   [-8,-30,-94],
   [-8,-30,-95],
   [-8,-30,-96],
   [-94,10,91,92,93,95,96],
   [-94,28,91,92,93,95,96],
   [-10,-28,-91],
   [-10,-28,-92],
   [-10,-28,-93],
   [-10,-28,-95],
   [-10,-28,-96],
   [-95,12,91,92,93,94,96],
   [-95,26,91,92,93,94,96],
   [-12,-26,-91],
   [-12,-26,-92]]

private def chunk24 : List (List Int) :=
  [[-12,-26,-93],
   [-12,-26,-94],
   [-12,-26,-96],
   [-96,14,91,92,93,94,95],
   [-96,24,91,92,93,94,95],
   [-14,-24,-91],
   [-14,-24,-92],
   [-14,-24,-93],
   [-14,-24,-94],
   [-14,-24,-95],
   [-97,5],
   [-97,33],
   [97,-5,-33],
   [-98,7],
   [-98,31],
   [98,-7,-31],
   [-99,9],
   [-99,29],
   [99,-9,-29],
   [-100,11],
   [-100,27],
   [100,-11,-27],
   [-101,13],
   [-101,25]]

private def chunk25 : List (List Int) :=
  [[101,-13,-25],
   [-97,6,98,99,100,101],
   [-97,34,98,99,100,101],
   [-6,-34,-98],
   [-6,-34,-99],
   [-6,-34,-100],
   [-6,-34,-101],
   [-98,8,97,99,100,101],
   [-98,32,97,99,100,101],
   [-8,-32,-97],
   [-8,-32,-99],
   [-8,-32,-100],
   [-8,-32,-101],
   [-99,10,97,98,100,101],
   [-99,30,97,98,100,101],
   [-10,-30,-97],
   [-10,-30,-98],
   [-10,-30,-100],
   [-10,-30,-101],
   [-100,12,97,98,99,101],
   [-100,28,97,98,99,101],
   [-12,-28,-97],
   [-12,-28,-98],
   [-12,-28,-99]]

private def chunk26 : List (List Int) :=
  [[-12,-28,-101],
   [-101,14,97,98,99,100],
   [-101,26,97,98,99,100],
   [-14,-26,-97],
   [-14,-26,-98],
   [-14,-26,-99],
   [-14,-26,-100],
   [-102,7],
   [-102,33],
   [102,-7,-33],
   [-103,9],
   [-103,31],
   [103,-9,-31],
   [-104,11],
   [-104,29],
   [104,-11,-29],
   [-105,13],
   [-105,27],
   [105,-13,-27],
   [-102,8,103,104,105],
   [-102,34,103,104,105],
   [-8,-34,-103],
   [-8,-34,-104],
   [-8,-34,-105]]

private def chunk27 : List (List Int) :=
  [[-103,10,102,104,105],
   [-103,32,102,104,105],
   [-10,-32,-102],
   [-10,-32,-104],
   [-10,-32,-105],
   [-104,12,102,103,105],
   [-104,30,102,103,105],
   [-12,-30,-102],
   [-12,-30,-103],
   [-12,-30,-105],
   [-105,14,102,103,104],
   [-105,28,102,103,104],
   [-14,-28,-102],
   [-14,-28,-103],
   [-14,-28,-104],
   [-106,9],
   [-106,33],
   [106,-9,-33],
   [-107,11],
   [-107,31],
   [107,-11,-31],
   [-108,13],
   [-108,29],
   [108,-13,-29]]

private def chunk28 : List (List Int) :=
  [[-106,10,107,108],
   [-106,34,107,108],
   [-10,-34,-107],
   [-10,-34,-108],
   [-107,12,106,108],
   [-107,32,106,108],
   [-12,-32,-106],
   [-12,-32,-108],
   [-108,14,106,107],
   [-108,30,106,107],
   [-14,-30,-106],
   [-14,-30,-107],
   [-109,11],
   [-109,33],
   [109,-11,-33],
   [-110,13],
   [-110,31],
   [110,-13,-31],
   [-109,12,110],
   [-109,34,110],
   [-12,-34,-110],
   [-110,14,109],
   [-110,32,109],
   [-14,-32,-109]]

private def chunk29 : List (List Int) :=
  [[-111,13],
   [-111,33],
   [111,-13,-33],
   [-111,14],
   [-111,34]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-2] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,3] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-4] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,5] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-6] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-5,6] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,7] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-8] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-7,8] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,9] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-10] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-9,10] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,11] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-12] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-11,12] := hm 1 14 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-14] := hm 1 16 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,36,37,38,39,40,41] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-15] := hm 1 21 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,17] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-17] := hm 2 2 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,3] := hm 2 3 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-3,-15] := hm 2 5 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,18,44] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-44] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,4,43] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-16,-43] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,19] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-19] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,3] := hm 2 15 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-3,-17] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,5] := hm 2 18 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-5,-15] := hm 2 20 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,20,46,47] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-46] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-47] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,4,45,47] := hm 3 1 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,6,45,46] := hm 3 5 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-45] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-46] := hm 3 8 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,21] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-21] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,3] := hm 3 12 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3,-19] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,5] := hm 3 15 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,7] := hm 3 18 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-7,-15] := hm 3 20 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-49] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-50] := hm 4 0 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-51] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,4,48,50,51] := hm 4 2 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,8,48,49,50] := hm 4 12 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-48] := hm 4 14 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-49] := hm 4 15 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-50] := hm 4 16 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,23] := hm 4 18 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-23] := hm 4 19 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,21] := hm 4 21 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,19] := hm 5 0 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,17] := hm 5 3 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-9,-15] := hm 5 7 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-53] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-54] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-55] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-56] := hm 5 13 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,10,52,53,54,55] := hm 6 8 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-52] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-53] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-54] := hm 6 12 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-55] := hm 6 13 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-25] := hm 6 16 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,21] := hm 6 21 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-11,-15] := hm 7 7 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-58] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-59] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-60] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-61] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-62] := hm 7 14 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-57] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-58] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-59] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-60] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-61] := hm 9 1 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-27] := hm 9 4 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-3,-25] := hm 9 7 _ rfl

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-5,-23] := hm 9 10 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-9,-19] := hm 9 16 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-11,-17] := hm 9 19 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-13,-15] := hm 9 22 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-64] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-65] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-66] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-68] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-69] := hm 10 6 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-69] := hm 10 14 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-69] := hm 10 22 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-69] := hm 11 6 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-69] := hm 11 14 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-69] := hm 11 22 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-63] := hm 12 1 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-64] := hm 12 2 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-65] := hm 12 3 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-66] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-67] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-68] := hm 12 6 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,29] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-1,-29] := hm 12 9 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,27] := hm 12 11 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,5] := hm 12 13 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-5,-25] := hm 12 15 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,23] := hm 12 17 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,21] := hm 12 20 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,11] := hm 12 22 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,19] := hm 12 23 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,17] := hm 13 2 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-13,-17] := hm 13 3 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,30,71,72,73,74,75,76] := hm 13 5 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-72] := hm 13 7 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-73] := hm 13 8 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 13 9 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-75] := hm 13 10 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-76] := hm 13 11 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,6,70,71,73,74,75,76] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,26,70,71,73,74,75,76] := hm 13 21 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,8,70,71,72,74,75,76] := hm 14 4 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,24,70,71,72,74,75,76] := hm 14 5 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,10,70,71,72,73,75,76] := hm 14 12 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,22,70,71,72,73,75,76] := hm 14 13 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,12,70,71,72,73,74,76] := hm 14 20 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,20,70,71,72,73,74,76] := hm 14 21 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,18,70,71,72,73,74,75] := hm 15 5 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-70] := hm 15 6 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-72] := hm 15 8 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-73] := hm 15 9 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-74] := hm 15 10 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-75] := hm 15 11 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,31] := hm 15 13 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-1,-31] := hm 15 14 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,27] := hm 15 19 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,21] := hm 16 4 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-13,-19] := hm 16 8 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,32,78,79,80,81,82,83] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-78] := hm 16 11 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-80] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-81] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-82] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-83] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,4,77,79,80,81,82,83] := hm 16 17 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,30,77,79,80,81,82,83] := hm 16 18 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,8,77,78,79,81,82,83] := hm 17 9 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,26,77,78,79,81,82,83] := hm 17 10 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,10,77,78,79,80,82,83] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,24,77,78,79,80,82,83] := hm 17 18 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,12,77,78,79,80,81,83] := hm 18 1 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,22,77,78,79,80,81,83] := hm 18 2 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,20,77,78,79,80,81,82] := hm 18 10 _ rfl

private theorem h444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-77] := hm 18 11 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-78] := hm 18 12 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-80] := hm 18 14 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-81] := hm 18 15 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-82] := hm 18 16 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-1,-33] := hm 18 19 _ rfl

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-3,-31] := hm 18 22 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-5,-29] := hm 19 1 _ rfl

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,27] := hm 19 3 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-9,-25] := hm 19 7 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-11,-23] := hm 19 10 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-13,-21] := hm 19 13 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-85] := hm 19 16 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-86] := hm 19 17 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-88] := hm 19 19 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-89] := hm 19 20 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 19 21 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-84] := hm 20 0 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-84] := hm 20 8 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-84] := hm 21 0 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-24,-84] := hm 21 8 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-3,-33] := hm 22 0 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,31] := hm 22 2 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,27] := hm 22 8 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-13,-23] := hm 22 15 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,92,93,94,95,96] := hm 22 16 _ rfl

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-92] := hm 22 18 _ rfl

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-93] := hm 22 19 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-95] := hm 22 21 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-96] := hm 22 22 _ rfl

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,91,93,94,95,96] := hm 22 23 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,32,91,93,94,95,96] := hm 23 0 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,8,91,92,94,95,96] := hm 23 6 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,30,91,92,94,95,96] := hm 23 7 _ rfl

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,12,91,92,93,94,96] := hm 23 20 _ rfl

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,26,91,92,93,94,96] := hm 23 21 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,24,91,92,93,94,95] := hm 24 4 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-91] := hm 24 5 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-92] := hm 24 6 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-93] := hm 24 7 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-95] := hm 24 9 _ rfl

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,5] := hm 24 10 _ rfl

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-5,-33] := hm 24 12 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,31] := hm 24 14 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-7,-31] := hm 24 15 _ rfl

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,29] := hm 24 17 _ rfl

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-9,-29] := hm 24 18 _ rfl

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,27] := hm 24 20 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,25] := hm 24 23 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-13,-25] := hm 25 0 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,6,98,99,100,101] := hm 25 1 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-98] := hm 25 3 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-99] := hm 25 4 _ rfl

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-101] := hm 25 6 _ rfl

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,8,97,99,100,101] := hm 25 7 _ rfl

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,32,97,99,100,101] := hm 25 8 _ rfl

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,10,97,98,100,101] := hm 25 13 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,30,97,98,100,101] := hm 25 14 _ rfl

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,26,97,98,99,100] := hm 26 2 _ rfl

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-97] := hm 26 3 _ rfl

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-98] := hm 26 4 _ rfl

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-99] := hm 26 5 _ rfl

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,7] := hm 26 7 _ rfl

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-7,-33] := hm 26 9 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,31] := hm 26 11 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-9,-31] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,11] := hm 26 13 _ rfl

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,29] := hm 26 14 _ rfl

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,27] := hm 26 17 _ rfl

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,8,103,104,105] := hm 26 19 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-103] := hm 26 21 _ rfl

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-104] := hm 26 22 _ rfl

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,10,102,104,105] := hm 27 0 _ rfl

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,32,102,104,105] := hm 27 1 _ rfl

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,12,102,103,105] := hm 27 5 _ rfl

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,30,102,103,105] := hm 27 6 _ rfl

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-102] := hm 27 7 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,9] := hm 27 15 _ rfl

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-9,-33] := hm 27 17 _ rfl

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,31] := hm 27 19 _ rfl

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-11,-31] := hm 27 20 _ rfl

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,29] := hm 27 22 _ rfl

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-13,-29] := hm 27 23 _ rfl

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,10,107,108] := hm 28 0 _ rfl

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-107] := hm 28 2 _ rfl

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-108] := hm 28 3 _ rfl

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,12,106,108] := hm 28 4 _ rfl

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,30,106,107] := hm 28 9 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-106] := hm 28 10 _ rfl

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-107] := hm 28 11 _ rfl

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,11] := hm 28 12 _ rfl

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-11,-33] := hm 28 14 _ rfl

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,31] := hm 28 16 _ rfl

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-13,-31] := hm 28 17 _ rfl

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,12,110] := hm 28 18 _ rfl

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-110] := hm 28 20 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,32,109] := hm 28 22 _ rfl

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-109] := hm 28 23 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-13,-33] := hm 29 2 _ rfl

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1 hm _s0 v0

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h7 hm _s0 v0

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h10 hm _s0 v0

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h19 hm _s0 v0

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h23 hm v0 _s0

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h41 hm v0 _s0

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,37,38,39,40] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 34 := fun arg => h706 hm arg
  have _s1 : ¬p 40 := fun arg => h707 hm arg
  exact h43 hm _s0 v0 v1 v2 v3 v4 _s1

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h702 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h704 hm arg)
  exact h46 hm v0 _s0 _s1

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h702 hm arg)
  exact h51 hm v0 _s0 v1

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-3] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h704 hm arg)
  exact h54 hm v0 v1 _s0

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h57 hm _s0 v0 v1

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-43] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h60 hm v0 _s0 v1

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h702 hm arg)
  exact h63 hm v0 _s0 v1

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-5] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h704 hm arg)
  exact h69 hm v0 v1 _s0

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h72 hm _s0 v0 v1

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h73 hm _s0 v0 v1

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-45] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h80 hm v0 _s0 v1

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h81 hm v0 _s0 v1

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h702 hm arg)
  exact h84 hm v0 _s0 v1

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-7] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h704 hm arg)
  exact h93 hm v0 v1 _s0

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h96 hm _s0 v0 v1

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h97 hm _s0 v0 v1

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h98 hm _s0 v0 v1

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-48] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-49] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-50] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h702 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-9] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h704 hm arg)
  exact h128 hm v0 v1 _s0

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-52] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h155 hm v0 _s0 v1

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-53] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h156 hm v0 _s0 v1

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-54] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-55] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h702 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-11] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h704 hm arg)
  exact h176 hm v0 v1 _s0

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-57] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h214 hm v0 _s0 v1

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-58] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h215 hm v0 _s0 v1

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-59] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h216 hm v0 _s0 v1

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-60] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h217 hm v0 _s0 v1

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-61] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h702 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h703 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h704 hm arg)
  exact h239 hm v0 _s0 _s1

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h242 hm _s0 v0 v1

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 68 := Classical.byContradiction (fun arg => h751 hm arg)
  exact h247 hm _s0 v0 _s1

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h751 hm arg)
  exact h255 hm v0 v1 _s0

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h751 hm arg)
  exact h263 hm v0 v1 _s0

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h751 hm arg)
  exact h271 hm v0 v1 _s0

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h751 hm arg)
  exact h279 hm v0 v1 _s0

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h751 hm arg)
  exact h287 hm v0 v1 _s0

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h290 hm _s0 _s1 v0

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 62 := fun arg => h763 hm arg
  exact h750 hm _s0 v0

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h291 hm _s0 _s1 v0

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h292 hm _s0 _s1 v0

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h293 hm _s0 _s1 v0

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h294 hm _s0 _s1 v0

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h295 hm _s0 _s1 v0

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h702 hm arg)
  exact h298 hm v0 _s0 v1

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h764 hm arg
  exact h300 hm v0 _s0

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-17] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h316 hm v0 _s0 v1

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,30,72,73,74,75,76] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 70 := fun arg => h771 hm arg
  exact h318 hm v0 v1 _s0 v2 v3 v4 v5 v6

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h320 hm _s0 v0 v1

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h321 hm _s0 v0 v1

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h322 hm _s0 v0 v1

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h323 hm _s0 v0 v1

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h324 hm _s0 v0 v1

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,6,70,73,74,75,76] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 70 := fun arg => h771 hm arg
  exact h333 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,26,70,73,74,75,76] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 70 := fun arg => h771 hm arg
  exact h334 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,8,70,72,74,75,76] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 70 := fun arg => h771 hm arg
  exact h341 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,24,70,72,74,75,76] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 70 := fun arg => h771 hm arg
  exact h342 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,10,70,72,73,75,76] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 70 := fun arg => h771 hm arg
  exact h349 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,22,70,72,73,75,76] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 70 := fun arg => h771 hm arg
  exact h350 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,12,70,72,73,74,76] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 70 := fun arg => h771 hm arg
  exact h357 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,20,70,72,73,74,76] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 70 := fun arg => h771 hm arg
  exact h358 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,18,70,72,73,74,75] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 70 := fun arg => h771 hm arg
  exact h366 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-70] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h367 hm _s0 v0 v1

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-72] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h369 hm _s0 v0 v1

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-73] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h370 hm _s0 v0 v1

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-74] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h371 hm _s0 v0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-75] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h372 hm _s0 v0 v1

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h702 hm arg)
  exact h375 hm v0 _s0 v1

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h764 hm arg
  exact h380 hm v0 _s0

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-19] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h393 hm v0 _s0 v1

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,32,78,80,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h794 hm arg
  exact h395 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h396 hm _s0 v0 v1

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h398 hm _s0 v0 v1

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h399 hm _s0 v0 v1

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h400 hm _s0 v0 v1

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,4,77,80,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h794 hm arg
  exact h402 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,30,77,80,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h794 hm arg
  exact h403 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,8,77,78,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h794 hm arg
  exact h418 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,26,77,78,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h794 hm arg
  exact h419 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,10,77,78,80,82,83] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h794 hm arg
  exact h426 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,24,77,78,80,82,83] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h794 hm arg
  exact h427 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,12,77,78,80,81,83] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h794 hm arg
  exact h434 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,22,77,78,80,81,83] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h794 hm arg
  exact h435 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,20,77,78,80,81,82] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 78 := fun arg => h794 hm arg
  exact h443 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-77] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h444 hm _s0 v0 v1

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-78] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h445 hm _s0 v0 v1

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-80] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h447 hm _s0 v0 v1

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-81] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h448 hm _s0 v0 v1

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-82] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h449 hm _s0 v0 v1

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h702 hm arg)
  have _s1 : p 32 := Classical.byContradiction (fun arg => h705 hm arg)
  exact h452 hm v0 _s0 _s1

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h764 hm arg
  exact h460 hm v0 _s0

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-21] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h470 hm v0 _s0 v1

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h473 hm _s0 _s1 v0

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h474 hm _s0 _s1 v0

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h476 hm _s0 _s1 v0

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h477 hm _s0 _s1 v0

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h478 hm _s0 _s1 v0

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : ¬p 89 := fun arg => h823 hm arg
  exact h818 hm _s0 v0

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h824 hm arg
  exact h13 hm v0 _s0

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h824 hm arg
  exact h83 hm v0 _s0

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h824 hm arg
  exact h118 hm v0 _s0

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h824 hm arg
  exact h166 hm v0 _s0

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h824 hm arg
  exact h309 hm v0 _s0

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h824 hm arg
  exact h389 hm v0 _s0

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32] := by
  intro v0 v1
  have _s0 : p 83 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h481 hm v0 v1 _s0

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30] := by
  intro v0 v1
  have _s0 : p 83 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h489 hm v0 v1 _s0

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26] := by
  intro v0 v1
  have _s0 : p 83 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h505 hm v0 v1 _s0

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-24] := by
  intro v0 v1
  have _s0 : p 83 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h513 hm v0 v1 _s0

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-3] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h705 hm arg)
  exact h529 hm v0 v1 _s0

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h764 hm arg
  exact h537 hm v0 _s0

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-23] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h544 hm v0 _s0 v1

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,92,93,95,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h836 hm arg
  exact h545 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-92] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h547 hm v0 _s0 v1

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-93] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h548 hm v0 _s0 v1

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-95] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h550 hm v0 _s0 v1

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-96] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h551 hm v0 _s0 v1

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,91,93,95,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h836 hm arg
  exact h552 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,32,91,93,95,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h836 hm arg
  exact h553 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,8,91,92,95,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h836 hm arg
  exact h559 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,30,91,92,95,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h836 hm arg
  exact h560 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,12,91,92,93,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h836 hm arg
  exact h573 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,26,91,92,93,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h836 hm arg
  exact h574 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,24,91,92,93,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 93 := fun arg => h836 hm arg
  exact h581 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-91] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h582 hm _s0 v0 v1

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-92] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h583 hm _s0 v0 v1

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-93] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h584 hm _s0 v0 v1

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-95] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h586 hm _s0 v0 v1

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-5] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h705 hm arg)
  exact h589 hm v0 v1 _s0

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h764 hm arg
  exact h597 hm v0 _s0

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-25] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h601 hm v0 _s0 v1

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,6,98,99,101] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 99 := fun arg => h855 hm arg
  exact h602 hm v0 v1 v2 v3 _s0 v4

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-98] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h604 hm v0 _s0 v1

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-99] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h605 hm v0 _s0 v1

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-101] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h607 hm v0 _s0 v1

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,8,97,99,101] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 99 := fun arg => h855 hm arg
  exact h608 hm v0 v1 v2 v3 _s0 v4

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,32,97,99,101] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 99 := fun arg => h855 hm arg
  exact h609 hm v0 v1 v2 v3 _s0 v4

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,10,97,98,101] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 99 := fun arg => h855 hm arg
  exact h614 hm v0 v1 v2 v3 _s0 v4

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,30,97,98,101] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 99 := fun arg => h855 hm arg
  exact h615 hm v0 v1 v2 v3 _s0 v4

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,26,97,98,99] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 99 := fun arg => h855 hm arg
  exact h627 hm v0 v1 v2 v3 v4 _s0

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-97] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h628 hm _s0 v0 v1

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-98] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h629 hm _s0 v0 v1

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-99] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h630 hm _s0 v0 v1

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-7] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h705 hm arg)
  exact h634 hm v0 v1 _s0

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h764 hm arg
  exact h642 hm v0 _s0

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,8,103,104] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 104 := fun arg => h870 hm arg
  exact h644 hm v0 v1 v2 v3 _s0

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-103] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h646 hm v0 _s0 v1

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-104] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h647 hm v0 _s0 v1

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,10,102,104] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 104 := fun arg => h870 hm arg
  exact h649 hm v0 v1 v2 v3 _s0

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,32,102,104] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 104 := fun arg => h870 hm arg
  exact h650 hm v0 v1 v2 v3 _s0

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,12,102,103] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 104 := fun arg => h870 hm arg
  exact h654 hm v0 v1 v2 v3 _s0

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,30,102,103] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 104 := fun arg => h870 hm arg
  exact h655 hm v0 v1 v2 v3 _s0

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-9] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h705 hm arg)
  exact h666 hm v0 v1 _s0

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-29] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h672 hm v0 _s0 v1

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-107] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h675 hm v0 _s0 v1

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-108] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h676 hm v0 _s0 v1

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-106] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h683 hm _s0 v0 v1

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-107] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h684 hm _s0 v0 v1

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-11] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h705 hm arg)
  exact h687 hm v0 v1 _s0

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-31] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h703 hm arg)
  exact h690 hm v0 _s0 v1

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-110] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h693 hm v0 _s0 v1

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-109] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h696 hm _s0 v0 v1

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h703 hm arg)
  have _s1 : p 32 := Classical.byContradiction (fun arg => h705 hm arg)
  exact h699 hm v0 _s0 _s1

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-11,-31] := by
  intro v0 v1 v2
  have _s0 : ¬p 84 := fun arg => h819 hm arg
  have _s1 : ¬p 67 := fun arg => h769 hm arg
  have _s2 : ¬p 88 := fun arg => h822 hm arg
  have _s3 : ¬p 85 := fun arg => h820 hm arg
  have _s4 : ¬p 73 := fun arg => h829 hm arg
  have _s5 : p 106 := Classical.byContradiction (fun arg => h669 hm arg v1 v2)
  have _s6 : ¬p 29 := fun arg => h883 hm arg _s5
  have _s7 : ¬p 22 := fun arg => h467 hm _s2 v1 arg
  have _s8 : ¬p 72 := fun arg => h306 hm arg _s7
  have _s9 : ¬p 16 := fun arg => h236 hm _s1 v1 arg
  have _s10 : ¬p 75 := fun arg => h315 hm arg _s9
  have _s11 : ¬p 2 := fun arg => h455 hm _s0 arg v2
  have _s12 : ¬p 45 := fun arg => h64 hm arg _s11
  have _s13 : p 76 := Classical.byContradiction (fun arg => h793 hm arg v2)
  have _s14 : ¬p 19 := fun arg => h811 hm arg _s13
  have _s15 : p 69 := Classical.byContradiction (fun arg => h770 hm arg v0)
  have _s16 : ¬p 4 := fun arg => h458 hm _s3 arg v0
  have _s17 : ¬p 46 := fun arg => h67 hm arg _s16
  have _s18 : ¬p 71 := fun arg => h302 hm arg _s16
  have _s19 : ¬p 44 := fun arg => h71 hm arg _s14 _s12 _s17
  have _s20 : p 74 := Classical.byContradiction (fun arg => h773 hm _s15 _s6 _s18 _s8 _s4 arg _s10)
  have _s21 : ¬p 18 := fun arg => h714 hm _s19 arg
  exact h312 hm _s20 _s21

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11,-110] := by
  intro v0 v1
  have _s0 : ¬p 67 := fun arg => h769 hm arg
  have _s1 : ¬p 88 := fun arg => h822 hm arg
  have _s2 : ¬p 66 := fun arg => h768 hm arg
  have _s3 : ¬p 52 := fun arg => h827 hm arg
  have _s4 : ¬p 11 := fun arg => h886 hm arg v1
  have _s5 : p 30 := Classical.byContradiction (fun arg => h689 hm v1 arg)
  have _s6 : ¬p 16 := fun arg => h236 hm _s0 v0 arg
  have _s7 : ¬p 22 := fun arg => h467 hm _s1 v0 arg
  have _s8 : p 106 := Classical.byContradiction (fun arg => h669 hm arg v0 _s5)
  have _s9 : ¬p 54 := fun arg => h124 hm arg _s6
  have _s10 : ¬p 51 := fun arg => h115 hm arg _s7
  have _s11 : ¬p 9 := fun arg => h880 hm arg _s8
  have _s12 : ¬p 28 := fun arg => h889 hm arg v0 _s5
  have _s13 : ¬p 107 := fun arg => h671 hm arg _s12
  have _s14 : p 105 := Classical.byContradiction (fun arg => h677 hm _s8 _s4 arg _s13)
  have _s15 : p 8 := Classical.byContradiction (fun arg => h664 hm _s14 arg)
  have _s16 : p 55 := Classical.byContradiction (fun arg => h729 hm arg _s15)
  have _s17 : ¬p 18 := fun arg => h233 hm _s2 _s15 arg
  have _s18 : p 53 := Classical.byContradiction (fun arg => h153 hm _s16 _s11 _s10 _s3 arg _s9)
  exact h121 hm _s18 _s17

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-110] := by
  intro v0 v1
  have _s0 : ¬p 84 := fun arg => h819 hm arg
  have _s1 : ¬p 10 := fun arg => h890 hm arg v1
  have _s2 : ¬p 108 := fun arg => h685 hm arg _s1
  have _s3 : p 31 := Classical.byContradiction (fun arg => h695 hm v1 arg _s2)
  have _s4 : ¬p 82 := fun arg => h801 hm _s3 arg
  have _s5 : ¬p 18 := fun arg => h795 hm _s4 arg
  have _s6 : ¬p 44 := fun arg => h62 hm arg _s5
  have _s7 : p 30 := Classical.byContradiction (fun arg => h689 hm v1 arg)
  have _s8 : ¬p 2 := fun arg => h455 hm _s0 arg _s7
  have _s9 : ¬p 45 := fun arg => h64 hm arg _s8
  have _s10 : p 4 := Classical.byContradiction (fun arg => h28 hm v0 arg)
  have _s11 : ¬p 5 := fun arg => h29 hm v0 arg
  have _s12 : p 46 := Classical.byContradiction (fun arg => h715 hm arg _s10)
  exact h78 hm _s12 _s11 _s6 _s9

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,108,107] := by
  intro v0 v1 v2
  have _s0 : p 8 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s1 : ¬p 9 := fun arg => h35 hm v0 arg
  have _s2 : p 105 := Classical.byContradiction (fun arg => h878 hm arg _s0)
  exact h673 hm _s2 _s1 v2 v1

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-110] := by
  intro v0 v1
  have _s0 : ¬p 84 := fun arg => h819 hm arg
  have _s1 : ¬p 47 := fun arg => h826 hm arg
  have _s2 : ¬p 36 := fun arg => h891 hm arg v1
  have _s3 : p 30 := Classical.byContradiction (fun arg => h689 hm v1 arg)
  have _s4 : ¬p 2 := fun arg => h455 hm _s0 arg _s3
  have _s5 : ¬p 48 := fun arg => h85 hm arg _s4
  have _s6 : p 6 := Classical.byContradiction (fun arg => h31 hm v0 arg)
  have _s7 : ¬p 7 := fun arg => h32 hm v0 arg
  have _s8 : p 50 := Classical.byContradiction (fun arg => h721 hm arg _s6)
  have _s9 : p 97 := Classical.byContradiction (fun arg => h592 hm arg _s6 _s3)
  have _s10 : p 49 := Classical.byContradiction (fun arg => h109 hm _s8 _s7 _s1 _s5 arg)
  have _s11 : ¬p 5 := fun arg => h858 hm arg _s9
  have _s12 : p 4 := Classical.byContradiction (fun arg => h88 hm _s10 arg)
  exact h30 hm _s2 _s12 _s11

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 84 := fun arg => h819 hm arg
  have _s1 : p 30 := Classical.byContradiction (fun arg => h689 hm v0 arg)
  have _s2 : ¬p 2 := fun arg => h455 hm _s0 arg _s1
  have _s3 : ¬p 35 := fun arg => h25 hm arg _s2
  have _s4 : ¬p 10 := fun arg => h890 hm arg v0
  have _s5 : ¬p 39 := fun arg => h37 hm arg _s4
  have _s6 : ¬p 103 := fun arg => h638 hm arg _s4
  have _s7 : ¬p 36 := fun arg => h891 hm arg v0
  have _s8 : ¬p 37 := fun arg => h893 hm arg v0
  have _s9 : p 38 := Classical.byContradiction (fun arg => h708 hm _s3 _s7 _s8 arg _s5)
  have _s10 : p 8 := Classical.byContradiction (fun arg => h34 hm _s9 arg)
  have _s11 : ¬p 9 := fun arg => h35 hm _s9 arg
  have _s12 : p 102 := Classical.byContradiction (fun arg => h637 hm arg _s10 _s1)
  have _s13 : ¬p 7 := fun arg => h872 hm arg _s12
  have _s14 : p 101 := Classical.byContradiction (fun arg => h874 hm _s12 _s11 arg _s6)
  have _s15 : ¬p 6 := fun arg => h33 hm _s8 arg _s13
  exact h632 hm _s14 _s15

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 109 := fun arg => h894 hm arg
  exact h885 hm _s0 v0

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h895 hm arg
  exact h18 hm v0 _s0

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h895 hm arg
  exact h374 hm v0 _s0

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h895 hm arg
  exact h531 hm v0 _s0

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h895 hm arg
  exact h591 hm v0 _s0

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h895 hm arg
  exact h636 hm v0 _s0

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h895 hm arg
  exact h668 hm v0 _s0

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 106 := fun arg => h901 hm arg
  have _s1 : ¬p 87 := fun arg => h821 hm arg
  have _s2 : ¬p 85 := fun arg => h820 hm arg
  have _s3 : ¬p 97 := fun arg => h899 hm arg
  have _s4 : p 8 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s5 : ¬p 9 := fun arg => h35 hm v0 arg
  have _s6 : p 107 := Classical.byContradiction (fun arg => h892 hm v0 arg _s0)
  have _s7 : ¬p 24 := fun arg => h464 hm _s1 _s4 arg
  have _s8 : p 28 := Classical.byContradiction (fun arg => h671 hm _s6 arg)
  have _s9 : ¬p 100 := fun arg => h600 hm arg _s7
  have _s10 : ¬p 4 := fun arg => h458 hm _s2 arg _s8
  have _s11 : p 98 := Classical.byContradiction (fun arg => h595 hm arg _s4 _s8)
  have _s12 : ¬p 96 := fun arg => h587 hm arg _s10
  exact h863 hm _s11 _s5 _s12 _s3 _s9

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,38,40] := by
  intro v0 v1 v2
  have _s0 : ¬p 47 := fun arg => h826 hm arg
  have _s1 : ¬p 38 := fun arg => h902 hm arg
  have _s2 : p 35 := Classical.byContradiction (fun arg => h708 hm arg v0 v1 _s1 v2)
  have _s3 : p 2 := Classical.byContradiction (fun arg => h25 hm _s2 arg)
  have _s4 : ¬p 3 := fun arg => h26 hm _s2 arg
  have _s5 : p 43 := Classical.byContradiction (fun arg => h711 hm arg _s3)
  have _s6 : p 42 := Classical.byContradiction (fun arg => h58 hm _s5 _s4 arg)
  have _s7 : p 16 := Classical.byContradiction (fun arg => h50 hm _s6 arg)
  have _s8 : p 45 := Classical.byContradiction (fun arg => h66 hm arg _s3 _s7)
  have _s9 : ¬p 5 := fun arg => h719 hm arg _s8
  have _s10 : ¬p 4 := fun arg => h30 hm v0 arg _s9
  have _s11 : ¬p 46 := fun arg => h67 hm arg _s10
  have _s12 : ¬p 49 := fun arg => h88 hm arg _s10
  have _s13 : p 44 := Classical.byContradiction (fun arg => h74 hm _s8 _s4 arg _s11)
  have _s14 : p 18 := Classical.byContradiction (fun arg => h62 hm _s13 arg)
  have _s15 : p 48 := Classical.byContradiction (fun arg => h87 hm arg _s3 _s14)
  have _s16 : p 50 := Classical.byContradiction (fun arg => h99 hm _s15 _s4 _s0 _s12 arg)
  have _s17 : ¬p 7 := fun arg => h726 hm arg _s15
  have _s18 : p 6 := Classical.byContradiction (fun arg => h91 hm _s16 arg)
  exact h33 hm v1 _s18 _s17

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,40] := by
  intro v0 v1
  have _s0 : ¬p 64 := fun arg => h766 hm arg
  have _s1 : ¬p 85 := fun arg => h820 hm arg
  have _s2 : ¬p 97 := fun arg => h899 hm arg
  have _s3 : ¬p 63 := fun arg => h765 hm arg
  have _s4 : ¬p 73 := fun arg => h829 hm arg
  have _s5 : p 4 := Classical.byContradiction (fun arg => h28 hm v0 arg)
  have _s6 : ¬p 5 := fun arg => h29 hm v0 arg
  have _s7 : ¬p 22 := fun arg => h227 hm _s0 _s5 arg
  have _s8 : ¬p 28 := fun arg => h458 hm _s1 _s5 arg
  have _s9 : p 96 := Classical.byContradiction (fun arg => h854 hm arg _s5)
  have _s10 : ¬p 72 := fun arg => h306 hm arg _s7
  have _s11 : ¬p 69 := fun arg => h297 hm arg _s8
  have _s12 : ¬p 98 := fun arg => h594 hm arg _s8
  have _s13 : p 100 := Classical.byContradiction (fun arg => h857 hm _s9 _s6 _s2 _s12 arg)
  have _s14 : p 24 := Classical.byContradiction (fun arg => h600 hm _s13 arg)
  have _s15 : p 56 := Classical.byContradiction (fun arg => h738 hm arg _s14)
  have _s16 : ¬p 2 := fun arg => h224 hm _s3 arg _s14
  have _s17 : p 71 := Classical.byContradiction (fun arg => h304 hm arg _s5 _s14)
  have _s18 : ¬p 11 := fun arg => h745 hm arg _s15
  have _s19 : ¬p 43 := fun arg => h52 hm arg _s16
  have _s20 : ¬p 17 := fun arg => h789 hm arg _s17
  have _s21 : ¬p 10 := fun arg => h39 hm v1 arg _s18
  have _s22 : ¬p 42 := fun arg => h56 hm arg _s20 _s19
  have _s23 : ¬p 74 := fun arg => h311 hm arg _s21
  have _s24 : ¬p 16 := fun arg => h710 hm _s22 arg
  have _s25 : p 75 := Classical.byContradiction (fun arg => h779 hm _s17 _s6 _s11 _s10 _s4 _s23 arg)
  exact h315 hm _s25 _s24

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,40] := by
  intro v0 v1
  have _s0 : ¬p 38 := fun arg => h902 hm arg
  have _s1 : ¬p 106 := fun arg => h901 hm arg
  have _s2 : ¬p 102 := fun arg => h900 hm arg
  have _s3 : p 37 := Classical.byContradiction (fun arg => h903 hm v0 arg v1)
  have _s4 : p 6 := Classical.byContradiction (fun arg => h31 hm _s3 arg)
  have _s5 : ¬p 7 := fun arg => h32 hm _s3 arg
  have _s6 : p 101 := Classical.byContradiction (fun arg => h869 hm arg _s4)
  have _s7 : p 103 := Classical.byContradiction (fun arg => h871 hm _s6 _s5 _s2 arg)
  have _s8 : p 10 := Classical.byContradiction (fun arg => h638 hm _s7 arg)
  have _s9 : p 28 := Classical.byContradiction (fun arg => h639 hm _s7 arg)
  have _s10 : p 11 := Classical.byContradiction (fun arg => h39 hm v1 _s8 arg)
  have _s11 : p 107 := Classical.byContradiction (fun arg => h879 hm arg _s9)
  have _s12 : ¬p 29 := fun arg => h656 hm _s10 arg _s6
  have _s13 : ¬p 9 := fun arg => h881 hm arg _s11
  have _s14 : p 105 := Classical.byContradiction (fun arg => h682 hm _s11 _s12 arg _s1)
  have _s15 : ¬p 8 := fun arg => h36 hm _s0 arg _s13
  exact h664 hm _s14 _s15

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h904 hm arg v0
  exact h905 hm _s0 v0

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h906 hm arg)
  exact h37 hm _s0 v0

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h906 hm arg)
  exact h38 hm _s0 v0

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h907 hm arg)
  exact h739 hm v0 _s0

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h907 hm arg)
  have _s1 : ¬p 67 := fun arg => h769 hm arg
  exact h236 hm _s1 _s0 v0

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h907 hm arg)
  have _s1 : ¬p 88 := fun arg => h822 hm arg
  exact h467 hm _s1 _s0 v0

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h907 hm arg)
  exact h884 hm v0 _s0

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 108 := Classical.byContradiction (fun arg => h912 hm arg)
  have _s1 : ¬p 11 := fun arg => h908 hm arg
  have _s2 : ¬p 109 := fun arg => h894 hm arg
  exact h691 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h913 hm)

theorem decoded : (numeric data).relabel (decode 6 9) = specification 6 9 [] := by rfl

theorem covered : (specification 6 9 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 6 9) unsat

#print axioms covered

end Green28R06.Pair06x09

