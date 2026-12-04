import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair07x08

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [-14,13],
   [-16,15],
   [2],
   [16],
   [-18,17],
   [-20,19],
   [-22,21],
   [-24,23],
   [-26,25],
   [-28,27],
   [-30,29],
   [-32,31],
   [-34,33],
   [18],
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
   [-42,15],
   [-42,-16],
   [42,-15,16],
   [35,36,37,38,39,40,41,42],
   [-43,1],
   [-43,17]]

private def chunk2 : List (List Int) :=
  [[43,-1,-17],
   [-43,2],
   [-43,18],
   [-44,1],
   [-44,19],
   [44,-1,-19],
   [-45,3],
   [-45,17],
   [45,-3,-17],
   [-44,2,45],
   [-44,20,45],
   [-2,-20,-45],
   [-45,4,44],
   [-45,18,44],
   [-4,-18,-44],
   [-46,1],
   [-46,21],
   [46,-1,-21],
   [-47,3],
   [-47,19],
   [47,-3,-19],
   [-48,5],
   [-48,17],
   [48,-5,-17]]

private def chunk3 : List (List Int) :=
  [[-46,2,47,48],
   [-46,22,47,48],
   [-2,-22,-47],
   [-2,-22,-48],
   [-47,4,46,48],
   [-47,20,46,48],
   [-4,-20,-46],
   [-4,-20,-48],
   [-48,6,46,47],
   [-48,18,46,47],
   [-6,-18,-46],
   [-6,-18,-47],
   [-49,1],
   [-49,23],
   [49,-1,-23],
   [-50,3],
   [-50,21],
   [50,-3,-21],
   [-51,5],
   [-51,19],
   [51,-5,-19],
   [-52,7],
   [-52,17],
   [52,-7,-17]]

private def chunk4 : List (List Int) :=
  [[-49,2,50,51,52],
   [-49,24,50,51,52],
   [-2,-24,-50],
   [-2,-24,-51],
   [-2,-24,-52],
   [-50,4,49,51,52],
   [-50,22,49,51,52],
   [-4,-22,-49],
   [-4,-22,-51],
   [-4,-22,-52],
   [-51,6,49,50,52],
   [-51,20,49,50,52],
   [-6,-20,-49],
   [-6,-20,-50],
   [-6,-20,-52],
   [-52,8,49,50,51],
   [-52,18,49,50,51],
   [-8,-18,-49],
   [-8,-18,-50],
   [-8,-18,-51],
   [-53,1],
   [-53,25],
   [53,-1,-25],
   [-54,3]]

private def chunk5 : List (List Int) :=
  [[-54,23],
   [54,-3,-23],
   [-55,5],
   [-55,21],
   [55,-5,-21],
   [-56,7],
   [-56,19],
   [56,-7,-19],
   [-57,9],
   [-57,17],
   [57,-9,-17],
   [-53,2,54,55,56,57],
   [-53,26,54,55,56,57],
   [-2,-26,-54],
   [-2,-26,-55],
   [-2,-26,-56],
   [-2,-26,-57],
   [-54,4,53,55,56,57],
   [-54,24,53,55,56,57],
   [-4,-24,-53],
   [-4,-24,-55],
   [-4,-24,-56],
   [-4,-24,-57],
   [-55,6,53,54,56,57]]

private def chunk6 : List (List Int) :=
  [[-55,22,53,54,56,57],
   [-6,-22,-53],
   [-6,-22,-54],
   [-6,-22,-56],
   [-6,-22,-57],
   [-56,8,53,54,55,57],
   [-56,20,53,54,55,57],
   [-8,-20,-53],
   [-8,-20,-54],
   [-8,-20,-55],
   [-8,-20,-57],
   [-57,10,53,54,55,56],
   [-57,18,53,54,55,56],
   [-10,-18,-53],
   [-10,-18,-54],
   [-10,-18,-55],
   [-10,-18,-56],
   [-58,1],
   [-58,27],
   [58,-1,-27],
   [-59,3],
   [-59,25],
   [59,-3,-25],
   [-60,5]]

private def chunk7 : List (List Int) :=
  [[-60,23],
   [60,-5,-23],
   [-61,7],
   [-61,21],
   [61,-7,-21],
   [-62,9],
   [-62,19],
   [62,-9,-19],
   [-63,11],
   [-63,17],
   [63,-11,-17],
   [-58,2,59,60,61,62,63],
   [-58,28,59,60,61,62,63],
   [-2,-28,-59],
   [-2,-28,-60],
   [-2,-28,-61],
   [-2,-28,-62],
   [-2,-28,-63],
   [-59,4,58,60,61,62,63],
   [-59,26,58,60,61,62,63],
   [-4,-26,-58],
   [-4,-26,-60],
   [-4,-26,-61],
   [-4,-26,-62]]

private def chunk8 : List (List Int) :=
  [[-4,-26,-63],
   [-60,6,58,59,61,62,63],
   [-60,24,58,59,61,62,63],
   [-6,-24,-58],
   [-6,-24,-59],
   [-6,-24,-61],
   [-6,-24,-62],
   [-6,-24,-63],
   [-61,8,58,59,60,62,63],
   [-61,22,58,59,60,62,63],
   [-8,-22,-58],
   [-8,-22,-59],
   [-8,-22,-60],
   [-8,-22,-62],
   [-8,-22,-63],
   [-62,10,58,59,60,61,63],
   [-62,20,58,59,60,61,63],
   [-10,-20,-58],
   [-10,-20,-59],
   [-10,-20,-60],
   [-10,-20,-61],
   [-10,-20,-63],
   [-63,12,58,59,60,61,62],
   [-63,18,58,59,60,61,62]]

private def chunk9 : List (List Int) :=
  [[-12,-18,-58],
   [-12,-18,-59],
   [-12,-18,-60],
   [-12,-18,-61],
   [-12,-18,-62],
   [-64,1],
   [-64,29],
   [64,-1,-29],
   [-65,3],
   [-65,27],
   [65,-3,-27],
   [-66,5],
   [-66,25],
   [66,-5,-25],
   [-67,7],
   [-67,23],
   [67,-7,-23],
   [-68,9],
   [-68,21],
   [68,-9,-21],
   [-69,11],
   [-69,19],
   [69,-11,-19],
   [-70,13]]

private def chunk10 : List (List Int) :=
  [[-70,17],
   [70,-13,-17],
   [-64,2,65,66,67,68,69,70],
   [-64,30,65,66,67,68,69,70],
   [-2,-30,-65],
   [-2,-30,-66],
   [-2,-30,-67],
   [-2,-30,-68],
   [-2,-30,-69],
   [-2,-30,-70],
   [-65,4,64,66,67,68,69,70],
   [-65,28,64,66,67,68,69,70],
   [-4,-28,-64],
   [-4,-28,-66],
   [-4,-28,-67],
   [-4,-28,-68],
   [-4,-28,-69],
   [-4,-28,-70],
   [-66,6,64,65,67,68,69,70],
   [-66,26,64,65,67,68,69,70],
   [-6,-26,-64],
   [-6,-26,-65],
   [-6,-26,-67],
   [-6,-26,-68]]

private def chunk11 : List (List Int) :=
  [[-6,-26,-69],
   [-6,-26,-70],
   [-67,8,64,65,66,68,69,70],
   [-67,24,64,65,66,68,69,70],
   [-8,-24,-64],
   [-8,-24,-65],
   [-8,-24,-66],
   [-8,-24,-68],
   [-8,-24,-69],
   [-8,-24,-70],
   [-68,10,64,65,66,67,69,70],
   [-68,22,64,65,66,67,69,70],
   [-10,-22,-64],
   [-10,-22,-65],
   [-10,-22,-66],
   [-10,-22,-67],
   [-10,-22,-69],
   [-10,-22,-70],
   [-69,12,64,65,66,67,68,70],
   [-69,20,64,65,66,67,68,70],
   [-12,-20,-64],
   [-12,-20,-65],
   [-12,-20,-66],
   [-12,-20,-67]]

private def chunk12 : List (List Int) :=
  [[-12,-20,-68],
   [-12,-20,-70],
   [-70,14,64,65,66,67,68,69],
   [-70,18,64,65,66,67,68,69],
   [-14,-18,-64],
   [-14,-18,-65],
   [-14,-18,-66],
   [-14,-18,-67],
   [-14,-18,-68],
   [-14,-18,-69],
   [-71,1],
   [-71,31],
   [71,-1,-31],
   [-72,3],
   [-72,29],
   [72,-3,-29],
   [-73,5],
   [-73,27],
   [73,-5,-27],
   [-74,7],
   [-74,25],
   [74,-7,-25],
   [-75,9],
   [-75,23]]

private def chunk13 : List (List Int) :=
  [[75,-9,-23],
   [-76,11],
   [-76,21],
   [76,-11,-21],
   [-77,13],
   [-77,19],
   [77,-13,-19],
   [-78,15],
   [-78,17],
   [78,-15,-17],
   [-71,2,72,73,74,75,76,77,78],
   [-71,32,72,73,74,75,76,77,78],
   [-2,-32,-72],
   [-2,-32,-73],
   [-2,-32,-74],
   [-2,-32,-75],
   [-2,-32,-76],
   [-2,-32,-77],
   [-2,-32,-78],
   [-72,4,71,73,74,75,76,77,78],
   [-72,30,71,73,74,75,76,77,78],
   [-4,-30,-71],
   [-4,-30,-73],
   [-4,-30,-74]]

private def chunk14 : List (List Int) :=
  [[-4,-30,-75],
   [-4,-30,-76],
   [-4,-30,-77],
   [-4,-30,-78],
   [-73,6,71,72,74,75,76,77,78],
   [-73,28,71,72,74,75,76,77,78],
   [-6,-28,-71],
   [-6,-28,-72],
   [-6,-28,-74],
   [-6,-28,-75],
   [-6,-28,-76],
   [-6,-28,-77],
   [-6,-28,-78],
   [-74,8,71,72,73,75,76,77,78],
   [-74,26,71,72,73,75,76,77,78],
   [-8,-26,-71],
   [-8,-26,-72],
   [-8,-26,-73],
   [-8,-26,-75],
   [-8,-26,-76],
   [-8,-26,-77],
   [-8,-26,-78],
   [-75,10,71,72,73,74,76,77,78],
   [-75,24,71,72,73,74,76,77,78]]

private def chunk15 : List (List Int) :=
  [[-10,-24,-71],
   [-10,-24,-72],
   [-10,-24,-73],
   [-10,-24,-74],
   [-10,-24,-76],
   [-10,-24,-77],
   [-10,-24,-78],
   [-76,12,71,72,73,74,75,77,78],
   [-76,22,71,72,73,74,75,77,78],
   [-12,-22,-71],
   [-12,-22,-72],
   [-12,-22,-73],
   [-12,-22,-74],
   [-12,-22,-75],
   [-12,-22,-77],
   [-12,-22,-78],
   [-77,14,71,72,73,74,75,76,78],
   [-77,20,71,72,73,74,75,76,78],
   [-14,-20,-71],
   [-14,-20,-72],
   [-14,-20,-73],
   [-14,-20,-74],
   [-14,-20,-75],
   [-14,-20,-76]]

private def chunk16 : List (List Int) :=
  [[-14,-20,-78],
   [-78,16,71,72,73,74,75,76,77],
   [-78,18,71,72,73,74,75,76,77],
   [-16,-18,-71],
   [-16,-18,-72],
   [-16,-18,-73],
   [-16,-18,-74],
   [-16,-18,-75],
   [-16,-18,-76],
   [-16,-18,-77],
   [-79,1],
   [-79,33],
   [79,-1,-33],
   [-80,3],
   [-80,31],
   [80,-3,-31],
   [-81,5],
   [-81,29],
   [81,-5,-29],
   [-82,7],
   [-82,27],
   [82,-7,-27],
   [-83,9],
   [-83,25]]

private def chunk17 : List (List Int) :=
  [[83,-9,-25],
   [-84,11],
   [-84,23],
   [84,-11,-23],
   [-85,13],
   [-85,21],
   [85,-13,-21],
   [-86,15],
   [-86,19],
   [86,-15,-19],
   [-79,2,80,81,82,83,84,85,86],
   [-79,34,80,81,82,83,84,85,86],
   [-2,-34,-80],
   [-2,-34,-81],
   [-2,-34,-82],
   [-2,-34,-83],
   [-2,-34,-84],
   [-2,-34,-85],
   [-2,-34,-86],
   [-80,4,79,81,82,83,84,85,86],
   [-80,32,79,81,82,83,84,85,86],
   [-4,-32,-79],
   [-4,-32,-81],
   [-4,-32,-82]]

private def chunk18 : List (List Int) :=
  [[-4,-32,-83],
   [-4,-32,-84],
   [-4,-32,-85],
   [-4,-32,-86],
   [-81,6,79,80,82,83,84,85,86],
   [-81,30,79,80,82,83,84,85,86],
   [-6,-30,-79],
   [-6,-30,-80],
   [-6,-30,-82],
   [-6,-30,-83],
   [-6,-30,-84],
   [-6,-30,-85],
   [-6,-30,-86],
   [-82,8,79,80,81,83,84,85,86],
   [-82,28,79,80,81,83,84,85,86],
   [-8,-28,-79],
   [-8,-28,-80],
   [-8,-28,-81],
   [-8,-28,-83],
   [-8,-28,-84],
   [-8,-28,-85],
   [-8,-28,-86],
   [-83,10,79,80,81,82,84,85,86],
   [-83,26,79,80,81,82,84,85,86]]

private def chunk19 : List (List Int) :=
  [[-10,-26,-79],
   [-10,-26,-80],
   [-10,-26,-81],
   [-10,-26,-82],
   [-10,-26,-84],
   [-10,-26,-85],
   [-10,-26,-86],
   [-84,12,79,80,81,82,83,85,86],
   [-84,24,79,80,81,82,83,85,86],
   [-12,-24,-79],
   [-12,-24,-80],
   [-12,-24,-81],
   [-12,-24,-82],
   [-12,-24,-83],
   [-12,-24,-85],
   [-12,-24,-86],
   [-85,14,79,80,81,82,83,84,86],
   [-85,22,79,80,81,82,83,84,86],
   [-14,-22,-79],
   [-14,-22,-80],
   [-14,-22,-81],
   [-14,-22,-82],
   [-14,-22,-83],
   [-14,-22,-84]]

private def chunk20 : List (List Int) :=
  [[-14,-22,-86],
   [-86,16,79,80,81,82,83,84,85],
   [-86,20,79,80,81,82,83,84,85],
   [-16,-20,-79],
   [-16,-20,-80],
   [-16,-20,-81],
   [-16,-20,-82],
   [-16,-20,-83],
   [-16,-20,-84],
   [-16,-20,-85],
   [-87,3],
   [-87,33],
   [87,-3,-33],
   [-88,5],
   [-88,31],
   [88,-5,-31],
   [-89,7],
   [-89,29],
   [89,-7,-29],
   [-90,9],
   [-90,27],
   [90,-9,-27],
   [-91,11],
   [-91,25]]

private def chunk21 : List (List Int) :=
  [[91,-11,-25],
   [-92,13],
   [-92,23],
   [92,-13,-23],
   [-93,15],
   [-93,21],
   [93,-15,-21],
   [-87,4,88,89,90,91,92,93],
   [-87,34,88,89,90,91,92,93],
   [-4,-34,-88],
   [-4,-34,-89],
   [-4,-34,-90],
   [-4,-34,-91],
   [-4,-34,-92],
   [-4,-34,-93],
   [-88,6,87,89,90,91,92,93],
   [-88,32,87,89,90,91,92,93],
   [-6,-32,-87],
   [-6,-32,-89],
   [-6,-32,-90],
   [-6,-32,-91],
   [-6,-32,-92],
   [-6,-32,-93],
   [-89,8,87,88,90,91,92,93]]

private def chunk22 : List (List Int) :=
  [[-89,30,87,88,90,91,92,93],
   [-8,-30,-87],
   [-8,-30,-88],
   [-8,-30,-90],
   [-8,-30,-91],
   [-8,-30,-92],
   [-8,-30,-93],
   [-90,10,87,88,89,91,92,93],
   [-90,28,87,88,89,91,92,93],
   [-10,-28,-87],
   [-10,-28,-88],
   [-10,-28,-89],
   [-10,-28,-91],
   [-10,-28,-92],
   [-10,-28,-93],
   [-91,12,87,88,89,90,92,93],
   [-91,26,87,88,89,90,92,93],
   [-12,-26,-87],
   [-12,-26,-88],
   [-12,-26,-89],
   [-12,-26,-90],
   [-12,-26,-92],
   [-12,-26,-93],
   [-92,14,87,88,89,90,91,93]]

private def chunk23 : List (List Int) :=
  [[-92,24,87,88,89,90,91,93],
   [-14,-24,-87],
   [-14,-24,-88],
   [-14,-24,-89],
   [-14,-24,-90],
   [-14,-24,-91],
   [-14,-24,-93],
   [-93,16,87,88,89,90,91,92],
   [-93,22,87,88,89,90,91,92],
   [-16,-22,-87],
   [-16,-22,-88],
   [-16,-22,-89],
   [-16,-22,-90],
   [-16,-22,-91],
   [-16,-22,-92],
   [-94,5],
   [-94,33],
   [94,-5,-33],
   [-95,7],
   [-95,31],
   [95,-7,-31],
   [-96,9],
   [-96,29],
   [96,-9,-29]]

private def chunk24 : List (List Int) :=
  [[-97,11],
   [-97,27],
   [97,-11,-27],
   [-98,13],
   [-98,25],
   [98,-13,-25],
   [-99,15],
   [-99,23],
   [99,-15,-23],
   [-94,6,95,96,97,98,99],
   [-94,34,95,96,97,98,99],
   [-6,-34,-95],
   [-6,-34,-96],
   [-6,-34,-97],
   [-6,-34,-98],
   [-6,-34,-99],
   [-95,8,94,96,97,98,99],
   [-95,32,94,96,97,98,99],
   [-8,-32,-94],
   [-8,-32,-96],
   [-8,-32,-97],
   [-8,-32,-98],
   [-8,-32,-99],
   [-96,10,94,95,97,98,99]]

private def chunk25 : List (List Int) :=
  [[-96,30,94,95,97,98,99],
   [-10,-30,-94],
   [-10,-30,-95],
   [-10,-30,-97],
   [-10,-30,-98],
   [-10,-30,-99],
   [-97,12,94,95,96,98,99],
   [-97,28,94,95,96,98,99],
   [-12,-28,-94],
   [-12,-28,-95],
   [-12,-28,-96],
   [-12,-28,-98],
   [-12,-28,-99],
   [-98,14,94,95,96,97,99],
   [-98,26,94,95,96,97,99],
   [-14,-26,-94],
   [-14,-26,-95],
   [-14,-26,-96],
   [-14,-26,-97],
   [-14,-26,-99],
   [-99,16,94,95,96,97,98],
   [-99,24,94,95,96,97,98],
   [-16,-24,-94],
   [-16,-24,-95]]

private def chunk26 : List (List Int) :=
  [[-16,-24,-96],
   [-16,-24,-97],
   [-16,-24,-98],
   [-100,7],
   [-100,33],
   [100,-7,-33],
   [-101,9],
   [-101,31],
   [101,-9,-31],
   [-102,11],
   [-102,29],
   [102,-11,-29],
   [-103,13],
   [-103,27],
   [103,-13,-27],
   [-104,15],
   [-104,25],
   [104,-15,-25],
   [-100,8,101,102,103,104],
   [-100,34,101,102,103,104],
   [-8,-34,-101],
   [-8,-34,-102],
   [-8,-34,-103],
   [-8,-34,-104]]

private def chunk27 : List (List Int) :=
  [[-101,10,100,102,103,104],
   [-101,32,100,102,103,104],
   [-10,-32,-100],
   [-10,-32,-102],
   [-10,-32,-103],
   [-10,-32,-104],
   [-102,12,100,101,103,104],
   [-102,30,100,101,103,104],
   [-12,-30,-100],
   [-12,-30,-101],
   [-12,-30,-103],
   [-12,-30,-104],
   [-103,14,100,101,102,104],
   [-103,28,100,101,102,104],
   [-14,-28,-100],
   [-14,-28,-101],
   [-14,-28,-102],
   [-14,-28,-104],
   [-104,16,100,101,102,103],
   [-104,26,100,101,102,103],
   [-16,-26,-100],
   [-16,-26,-101],
   [-16,-26,-102],
   [-16,-26,-103]]

private def chunk28 : List (List Int) :=
  [[-105,9],
   [-105,33],
   [105,-9,-33],
   [-106,11],
   [-106,31],
   [106,-11,-31],
   [-107,13],
   [-107,29],
   [107,-13,-29],
   [-108,15],
   [-108,27],
   [108,-15,-27],
   [-105,10,106,107,108],
   [-105,34,106,107,108],
   [-10,-34,-106],
   [-10,-34,-107],
   [-10,-34,-108],
   [-106,12,105,107,108],
   [-106,32,105,107,108],
   [-12,-32,-105],
   [-12,-32,-107],
   [-12,-32,-108],
   [-107,14,105,106,108],
   [-107,30,105,106,108]]

private def chunk29 : List (List Int) :=
  [[-14,-30,-105],
   [-14,-30,-106],
   [-14,-30,-108],
   [-108,16,105,106,107],
   [-108,28,105,106,107],
   [-16,-28,-105],
   [-16,-28,-106],
   [-16,-28,-107],
   [-109,11],
   [-109,33],
   [109,-11,-33],
   [-110,13],
   [-110,31],
   [110,-13,-31],
   [-111,15],
   [-111,29],
   [111,-15,-29],
   [-109,12,110,111],
   [-109,34,110,111],
   [-12,-34,-110],
   [-12,-34,-111],
   [-110,14,109,111],
   [-110,32,109,111],
   [-14,-32,-109]]

private def chunk30 : List (List Int) :=
  [[-14,-32,-111],
   [-111,16,109,110],
   [-111,30,109,110],
   [-16,-30,-109],
   [-16,-30,-110],
   [-112,13],
   [-112,33],
   [112,-13,-33],
   [-113,15],
   [-113,31],
   [113,-15,-31],
   [-112,14,113],
   [-112,34,113],
   [-14,-34,-113],
   [-113,16,112],
   [-113,32,112],
   [-16,-32,-112],
   [-114,15],
   [-114,33],
   [114,-15,-33],
   [-114,16],
   [-114,34]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h2 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,3] := hm 0 1 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-2] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,3] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-4] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-3,4] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,5] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-6] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,7] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-8] := hm 1 7 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,9] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-10] := hm 1 10 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,11] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-12] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-11,12] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,13] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-14] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-16] := hm 1 19 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,36,37,38,39,40,41,42] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-17] := hm 2 0 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,19] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-19] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,3] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-3,-17] := hm 2 8 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-45] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,4,44] := hm 2 12 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-44] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,21] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-21] := hm 2 17 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,19] := hm 2 19 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,5] := hm 2 21 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-5,-17] := hm 2 23 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-47] := hm 3 2 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-48] := hm 3 3 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,6,46,47] := hm 3 8 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-46] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-47] := hm 3 11 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,23] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-23] := hm 3 14 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,21] := hm 3 16 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,19] := hm 3 19 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-7,-17] := hm 3 23 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-50] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-51] := hm 4 3 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-52] := hm 4 4 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,8,49,50,51] := hm 4 15 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-49] := hm 4 17 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-50] := hm 4 18 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-51] := hm 4 19 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,25] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-25] := hm 4 22 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,23] := hm 5 0 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,5] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,21] := hm 5 3 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,19] := hm 5 6 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-9,-17] := hm 5 10 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-54] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-55] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-56] := hm 5 15 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-57] := hm 5 16 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,10,53,54,55,56] := hm 6 11 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-53] := hm 6 13 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-54] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-55] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-56] := hm 6 16 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-1,-27] := hm 6 19 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,3] := hm 6 20 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,23] := hm 7 0 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,21] := hm 7 3 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,19] := hm 7 6 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-11,-17] := hm 7 10 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-59] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-60] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-61] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-62] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-63] := hm 7 17 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,12,58,59,60,61,62] := hm 8 22 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-58] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-59] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-60] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-61] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-62] := hm 9 4 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-1,-29] := hm 9 7 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,3] := hm 9 8 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,5] := hm 9 11 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,23] := hm 9 15 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-7,-23] := hm 9 16 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,21] := hm 9 18 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,19] := hm 9 21 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,13] := hm 9 23 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-13,-17] := hm 10 1 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,30,65,66,67,68,69,70] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-65] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-66] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-67] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-68] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-69] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-70] := hm 10 9 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-64] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-65] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-66] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-67] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-68] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-69] := hm 12 9 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-1,-31] := hm 12 12 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-3,-29] := hm 12 15 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-5,-27] := hm 12 18 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-7,-25] := hm 12 21 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-9,-23] := hm 13 0 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-11,-21] := hm 13 3 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-15,-17] := hm 13 9 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-72] := hm 13 12 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-73] := hm 13 13 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-74] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-75] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-76] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-77] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-78] := hm 13 18 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-78] := hm 14 3 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-78] := hm 14 12 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-78] := hm 14 21 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-78] := hm 15 6 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-78] := hm 15 15 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-78] := hm 16 0 _ rfl

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-71] := hm 16 3 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-72] := hm 16 4 _ rfl

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-73] := hm 16 5 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-74] := hm 16 6 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-75] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-76] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-77] := hm 16 9 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-1,-33] := hm 16 12 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,31] := hm 16 14 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-5,-29] := hm 16 18 _ rfl

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-9,-25] := hm 17 0 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-11,-23] := hm 17 3 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-13,-21] := hm 17 6 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-15,-19] := hm 17 9 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-81] := hm 17 13 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-82] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-83] := hm 17 15 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-84] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-85] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-86] := hm 17 18 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-79] := hm 18 6 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-79] := hm 18 15 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-79] := hm 19 0 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-24,-79] := hm 19 9 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-79] := hm 19 18 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,3] := hm 20 10 _ rfl

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-3,-33] := hm 20 12 _ rfl

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,31] := hm 20 14 _ rfl

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,29] := hm 20 17 _ rfl

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,27] := hm 20 20 _ rfl

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,11] := hm 20 22 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,13] := hm 21 1 _ rfl

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,21] := hm 21 5 _ rfl

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-15,-21] := hm 21 6 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,4,88,89,90,91,92,93] := hm 21 7 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-89] := hm 21 10 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-90] := hm 21 11 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-91] := hm 21 12 _ rfl

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-92] := hm 21 13 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-93] := hm 21 14 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,8,87,88,90,91,92,93] := hm 21 23 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,30,87,88,90,91,92,93] := hm 22 0 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,10,87,88,89,91,92,93] := hm 22 7 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,28,87,88,89,91,92,93] := hm 22 8 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,12,87,88,89,90,92,93] := hm 22 15 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,26,87,88,89,90,92,93] := hm 22 16 _ rfl

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,14,87,88,89,90,91,93] := hm 22 23 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,24,87,88,89,90,91,93] := hm 23 0 _ rfl

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,22,87,88,89,90,91,92] := hm 23 8 _ rfl

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-87] := hm 23 9 _ rfl

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-89] := hm 23 11 _ rfl

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-90] := hm 23 12 _ rfl

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-91] := hm 23 13 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-92] := hm 23 14 _ rfl

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,5] := hm 23 15 _ rfl

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-5,-33] := hm 23 17 _ rfl

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,31] := hm 23 19 _ rfl

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,13] := hm 24 3 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,23] := hm 24 7 _ rfl

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-15,-23] := hm 24 8 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,6,95,96,97,98,99] := hm 24 9 _ rfl

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-96] := hm 24 12 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-97] := hm 24 13 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-98] := hm 24 14 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-99] := hm 24 15 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,10,94,95,97,98,99] := hm 24 23 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,30,94,95,97,98,99] := hm 25 0 _ rfl

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,12,94,95,96,98,99] := hm 25 6 _ rfl

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,28,94,95,96,98,99] := hm 25 7 _ rfl

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,14,94,95,96,97,99] := hm 25 13 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,26,94,95,96,97,99] := hm 25 14 _ rfl

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,24,94,95,96,97,98] := hm 25 21 _ rfl

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-94] := hm 25 22 _ rfl

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-96] := hm 26 0 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-97] := hm 26 1 _ rfl

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-98] := hm 26 2 _ rfl

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-7,-33] := hm 26 5 _ rfl

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,31] := hm 26 7 _ rfl

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,11] := hm 26 9 _ rfl

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,29] := hm 26 10 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-11,-29] := hm 26 11 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,13] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,27] := hm 26 13 _ rfl

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,25] := hm 26 16 _ rfl

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-15,-25] := hm 26 17 _ rfl

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,8,101,102,103,104] := hm 26 18 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-102] := hm 26 21 _ rfl

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-103] := hm 26 22 _ rfl

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-104] := hm 26 23 _ rfl

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,12,100,101,103,104] := hm 27 6 _ rfl

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,30,100,101,103,104] := hm 27 7 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,14,100,101,102,104] := hm 27 12 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,28,100,101,102,104] := hm 27 13 _ rfl

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,26,100,101,102,103] := hm 27 19 _ rfl

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-100] := hm 27 20 _ rfl

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-102] := hm 27 22 _ rfl

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-26,-103] := hm 27 23 _ rfl

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,9] := hm 28 0 _ rfl

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-9,-33] := hm 28 2 _ rfl

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,31] := hm 28 4 _ rfl

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,13] := hm 28 6 _ rfl

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,29] := hm 28 7 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,27] := hm 28 10 _ rfl

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-15,-27] := hm 28 11 _ rfl

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,10,106,107,108] := hm 28 12 _ rfl

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-107] := hm 28 15 _ rfl

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-108] := hm 28 16 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,14,105,106,108] := hm 28 22 _ rfl

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,30,105,106,108] := hm 28 23 _ rfl

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,28,105,106,107] := hm 29 4 _ rfl

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-105] := hm 29 5 _ rfl

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-107] := hm 29 7 _ rfl

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,11] := hm 29 8 _ rfl

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-11,-33] := hm 29 10 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,31] := hm 29 12 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,29] := hm 29 15 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-15,-29] := hm 29 16 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,12,110,111] := hm 29 17 _ rfl

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-111] := hm 29 20 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,30,109,110] := hm 30 2 _ rfl

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30,-109] := hm 30 3 _ rfl

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,13] := hm 30 5 _ rfl

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-13,-33] := hm 30 7 _ rfl

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,31] := hm 30 9 _ rfl

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,14,113] := hm 30 11 _ rfl

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-15,-33] := hm 30 19 _ rfl

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1 hm _s0 v0

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h8 hm _s0 v0

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h11 hm _s0 v0

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h19 hm _s0 v0

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h23 hm v0 _s0

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h44 hm v0 _s0

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,37,38,39,40,41] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 34 := fun arg => h747 hm arg
  have _s1 : ¬p 41 := fun arg => h748 hm arg
  exact h46 hm _s0 v0 v1 v2 v3 v4 v5 _s1

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h743 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h745 hm arg)
  exact h49 hm v0 _s0 _s1

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h743 hm arg)
  exact h54 hm v0 _s0 v1

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-3] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h745 hm arg)
  exact h57 hm v0 v1 _s0

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h60 hm _s0 v0 v1

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h63 hm v0 _s0 v1

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h743 hm arg)
  exact h66 hm v0 _s0 v1

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-5] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h745 hm arg)
  exact h72 hm v0 v1 _s0

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h75 hm _s0 v0 v1

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h76 hm _s0 v0 v1

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h83 hm v0 _s0 v1

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-47] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h84 hm v0 _s0 v1

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h743 hm arg)
  exact h87 hm v0 _s0 v1

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-7] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h745 hm arg)
  exact h96 hm v0 v1 _s0

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h99 hm _s0 v0 v1

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h100 hm _s0 v0 v1

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h101 hm _s0 v0 v1

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-49] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-50] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-51] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h743 hm arg)
  exact h119 hm v0 _s0 v1

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-9] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h745 hm arg)
  exact h131 hm v0 v1 _s0

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-53] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-54] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-55] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-56] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h743 hm arg)
  exact h164 hm v0 _s0 v1

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-11] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h745 hm arg)
  exact h179 hm v0 v1 _s0

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-58] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h217 hm v0 _s0 v1

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-59] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-60] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-61] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-62] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h743 hm arg)
  exact h224 hm v0 _s0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-13] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h745 hm arg)
  exact h242 hm v0 v1 _s0

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-64] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h293 hm v0 _s0 v1

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-65] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h294 hm v0 _s0 v1

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-66] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h295 hm v0 _s0 v1

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-67] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h296 hm v0 _s0 v1

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-68] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h297 hm v0 _s0 v1

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-69] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h298 hm v0 _s0 v1

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h743 hm arg)
  exact h301 hm v0 _s0 v1

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h744 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h745 hm arg)
  exact h322 hm v0 _s0 _s1

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h325 hm _s0 v0 v1

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h326 hm _s0 v0 v1

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h327 hm _s0 v0 v1

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h328 hm _s0 v0 v1

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h329 hm _s0 v0 v1

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 77 := Classical.byContradiction (fun arg => h806 hm arg)
  exact h331 hm _s0 v0 _s1

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h806 hm arg)
  exact h340 hm v0 v1 _s0

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h806 hm arg)
  exact h349 hm v0 v1 _s0

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h806 hm arg)
  exact h358 hm v0 v1 _s0

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h806 hm arg)
  exact h367 hm v0 v1 _s0

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h806 hm arg)
  exact h376 hm v0 v1 _s0

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h806 hm arg)
  exact h385 hm v0 v1 _s0

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h388 hm _s0 _s1 v0

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 70 := fun arg => h820 hm arg
  exact h805 hm _s0 v0

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h389 hm _s0 _s1 v0

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h390 hm _s0 _s1 v0

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h391 hm _s0 _s1 v0

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h392 hm _s0 _s1 v0

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h393 hm _s0 _s1 v0

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h394 hm _s0 _s1 v0

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h743 hm arg)
  have _s1 : p 32 := Classical.byContradiction (fun arg => h746 hm arg)
  exact h397 hm v0 _s0 _s1

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h821 hm arg
  exact h399 hm v0 _s0

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-19] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h744 hm arg)
  exact h418 hm v0 _s0 v1

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h422 hm _s0 _s1 v0

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h423 hm _s0 _s1 v0

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h424 hm _s0 _s1 v0

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h425 hm _s0 _s1 v0

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h426 hm _s0 _s1 v0

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h427 hm _s0 _s1 v0

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 85 := fun arg => h836 hm arg
  exact h830 hm _s0 v0

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h837 hm arg
  exact h12 hm v0 _s0

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h837 hm arg
  exact h53 hm v0 _s0

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h837 hm arg
  exact h68 hm v0 _s0

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h837 hm arg
  exact h92 hm v0 _s0

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h837 hm arg
  exact h127 hm v0 _s0

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h837 hm arg
  exact h175 hm v0 _s0

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h837 hm arg
  exact h238 hm v0 _s0

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30] := by
  intro v0 v1
  have _s0 : p 78 := Classical.byContradiction (fun arg => h828 hm arg)
  exact h439 hm v0 v1 _s0

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28] := by
  intro v0 v1
  have _s0 : p 78 := Classical.byContradiction (fun arg => h828 hm arg)
  exact h448 hm v0 v1 _s0

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26] := by
  intro v0 v1
  have _s0 : p 78 := Classical.byContradiction (fun arg => h828 hm arg)
  exact h457 hm v0 v1 _s0

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-24] := by
  intro v0 v1
  have _s0 : p 78 := Classical.byContradiction (fun arg => h828 hm arg)
  exact h466 hm v0 v1 _s0

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22] := by
  intro v0 v1
  have _s0 : p 78 := Classical.byContradiction (fun arg => h828 hm arg)
  exact h475 hm v0 v1 _s0

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-3] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h746 hm arg)
  exact h493 hm v0 v1 _s0

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h821 hm arg
  exact h495 hm v0 _s0

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-21] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h744 hm arg)
  exact h511 hm v0 _s0 v1

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,4,89,90,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 87 := fun arg => h851 hm arg
  exact h512 hm v0 v1 _s0 v2 v3 v4 v5 v6

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-89] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h515 hm v0 _s0 v1

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-90] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h516 hm v0 _s0 v1

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-91] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h517 hm v0 _s0 v1

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-92] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h518 hm v0 _s0 v1

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-93] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h519 hm v0 _s0 v1

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,8,87,90,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 87 := fun arg => h851 hm arg
  exact h528 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,30,87,90,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 87 := fun arg => h851 hm arg
  exact h529 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,10,87,89,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 87 := fun arg => h851 hm arg
  exact h536 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,28,87,89,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 87 := fun arg => h851 hm arg
  exact h537 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,12,87,89,90,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 87 := fun arg => h851 hm arg
  exact h544 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,26,87,89,90,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 87 := fun arg => h851 hm arg
  exact h545 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,14,87,89,90,91,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 87 := fun arg => h851 hm arg
  exact h552 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,24,87,89,90,91,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 87 := fun arg => h851 hm arg
  exact h553 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,22,87,89,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 87 := fun arg => h851 hm arg
  exact h561 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-87] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h562 hm _s0 v0 v1

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-89] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h564 hm _s0 v0 v1

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-90] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h565 hm _s0 v0 v1

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-91] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h566 hm _s0 v0 v1

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-92] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h567 hm _s0 v0 v1

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-5] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h746 hm arg)
  exact h570 hm v0 v1 _s0

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h821 hm arg
  exact h572 hm v0 _s0

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-23] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h744 hm arg)
  exact h585 hm v0 _s0 v1

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,6,96,97,98,99] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h874 hm arg
  exact h586 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-96] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h589 hm v0 _s0 v1

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-97] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h590 hm v0 _s0 v1

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-98] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h591 hm v0 _s0 v1

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-99] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h592 hm v0 _s0 v1

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,10,94,97,98,99] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h874 hm arg
  exact h600 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,30,94,97,98,99] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h874 hm arg
  exact h601 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,12,94,96,98,99] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h874 hm arg
  exact h607 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,28,94,96,98,99] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h874 hm arg
  exact h608 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,14,94,96,97,99] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h874 hm arg
  exact h614 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,26,94,96,97,99] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h874 hm arg
  exact h615 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,24,94,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 94 := fun arg => h874 hm arg
  exact h622 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-94] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h623 hm _s0 v0 v1

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-96] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h625 hm _s0 v0 v1

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-97] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h626 hm _s0 v0 v1

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-98] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h627 hm _s0 v0 v1

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-7] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h746 hm arg)
  exact h630 hm v0 v1 _s0

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h821 hm arg
  exact h632 hm v0 _s0

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-25] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h744 hm arg)
  exact h642 hm v0 _s0 v1

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,8,102,103,104] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 100 := fun arg => h893 hm arg
  exact h643 hm v0 v1 _s0 v2 v3 v4

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-102] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h646 hm v0 _s0 v1

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-103] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h647 hm v0 _s0 v1

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-104] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h648 hm v0 _s0 v1

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,12,100,103,104] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 100 := fun arg => h893 hm arg
  exact h655 hm v0 v1 v2 _s0 v3 v4

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,30,100,103,104] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 100 := fun arg => h893 hm arg
  exact h656 hm v0 v1 v2 _s0 v3 v4

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,14,100,102,104] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 100 := fun arg => h893 hm arg
  exact h661 hm v0 v1 v2 _s0 v3 v4

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,28,100,102,104] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 100 := fun arg => h893 hm arg
  exact h662 hm v0 v1 v2 _s0 v3 v4

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,26,100,102,103] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 100 := fun arg => h893 hm arg
  exact h668 hm v0 v1 v2 _s0 v3 v4

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-100] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h669 hm _s0 v0 v1

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-102] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h671 hm _s0 v0 v1

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-103] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h672 hm _s0 v0 v1

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-9] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h746 hm arg)
  exact h675 hm v0 v1 _s0

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h821 hm arg
  exact h677 hm v0 _s0

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-27] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h744 hm arg)
  exact h684 hm v0 _s0 v1

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,10,107,108] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 105 := fun arg => h908 hm arg
  exact h685 hm v0 v1 _s0 v2 v3

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-107] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h688 hm v0 _s0 v1

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-108] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h689 hm v0 _s0 v1

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,14,105,108] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 105 := fun arg => h908 hm arg
  exact h695 hm v0 v1 v2 _s0 v3

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,30,105,108] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 105 := fun arg => h908 hm arg
  exact h696 hm v0 v1 v2 _s0 v3

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,28,105,107] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 105 := fun arg => h908 hm arg
  exact h701 hm v0 v1 v2 _s0 v3

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-105] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h702 hm _s0 v0 v1

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-107] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h704 hm _s0 v0 v1

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-11] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h746 hm arg)
  exact h707 hm v0 v1 _s0

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h821 hm arg
  exact h709 hm v0 _s0

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-29] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h744 hm arg)
  exact h713 hm v0 _s0 v1

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,12,111] := by
  intro v0 v1 v2
  have _s0 : ¬p 109 := fun arg => h919 hm arg
  exact h714 hm v0 v1 _s0 v2

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-111] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h717 hm v0 _s0 v1

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,30,109] := by
  intro v0 v1 v2
  have _s0 : ¬p 109 := fun arg => h919 hm arg
  exact h723 hm v0 v1 v2 _s0

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-109] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h724 hm _s0 v0 v1

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-13] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h746 hm arg)
  exact h728 hm v0 v1 _s0

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h821 hm arg
  exact h730 hm v0 _s0

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,14] := by
  intro v0 v1
  have _s0 : ¬p 112 := fun arg => h926 hm arg
  exact h732 hm v0 v1 _s0

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h744 hm arg)
  have _s1 : p 32 := Classical.byContradiction (fun arg => h746 hm arg)
  exact h740 hm v0 _s0 _s1

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 43 := fun arg => h839 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h25 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h26 hm v0 arg
  have _s3 : p 44 := Classical.byContradiction (fun arg => h752 hm arg _s1)
  exact h61 hm _s3 _s2 _s0

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,46] := by
  intro v0 v1
  have _s0 : ¬p 46 := fun arg => h840 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h28 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h29 hm v0 arg
  have _s3 : p 47 := Classical.byContradiction (fun arg => h756 hm arg _s1)
  exact h81 hm _s3 _s2 v1 _s0

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,-12,-112] := by
  intro v0 v1 v2
  have _s0 : ¬p 84 := fun arg => h835 hm arg
  have _s1 : ¬p 82 := fun arg => h833 hm arg
  have _s2 : ¬p 35 := fun arg => h929 hm arg
  have _s3 : ¬p 57 := fun arg => h786 hm v1 arg
  have _s4 : ¬p 26 := fun arg => h779 hm _s3 arg
  have _s5 : ¬p 107 := fun arg => h683 hm arg _s4
  have _s6 : ¬p 102 := fun arg => h638 hm arg _s4
  have _s7 : ¬p 39 := fun arg => h38 hm arg v1
  have _s8 : p 12 := Classical.byContradiction (fun arg => h726 hm v2 arg)
  have _s9 : ¬p 20 := fun arg => h415 hm _s0 _s8 arg
  have _s10 : ¬p 45 := fun arg => h65 hm arg _s9
  have _s11 : ¬p 36 := fun arg => h930 hm arg _s10
  have _s12 : p 13 := Classical.byContradiction (fun arg => h927 hm v2 arg)
  have _s13 : ¬p 63 := fun arg => h799 hm _s12 arg
  have _s14 : ¬p 28 := fun arg => h791 hm _s13 arg
  have _s15 : ¬p 106 := fun arg => h680 hm arg _s14
  have _s16 : ¬p 101 := fun arg => h635 hm arg _s14
  have _s17 : ¬p 40 := fun arg => h41 hm arg _s12
  have _s18 : p 8 := Classical.byContradiction (fun arg => h673 hm v0 arg)
  have _s19 : p 9 := Classical.byContradiction (fun arg => h910 hm v0 arg _s15 _s5)
  have _s20 : ¬p 24 := fun arg => h409 hm _s1 _s18 arg
  have _s21 : ¬p 38 := fun arg => h35 hm arg _s19
  have _s22 : ¬p 103 := fun arg => h641 hm arg _s20
  have _s23 : p 37 := Classical.byContradiction (fun arg => h749 hm _s2 _s11 arg _s21 _s7 _s17)
  have _s24 : p 6 := Classical.byContradiction (fun arg => h31 hm _s23 arg)
  have _s25 : ¬p 7 := fun arg => h32 hm _s23 arg
  have _s26 : p 99 := Classical.byContradiction (fun arg => h892 hm arg _s24)
  exact h895 hm _s26 _s25 _s16 _s6 _s22

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,-112] := by
  intro v0 v1
  have _s0 : ¬p 84 := fun arg => h835 hm arg
  have _s1 : ¬p 83 := fun arg => h834 hm arg
  have _s2 : ¬p 35 := fun arg => h929 hm arg
  have _s3 : ¬p 50 := fun arg => h841 hm arg
  have _s4 : p 12 := Classical.byContradiction (fun arg => h726 hm v1 arg)
  have _s5 : ¬p 20 := fun arg => h415 hm _s0 _s4 arg
  have _s6 : ¬p 45 := fun arg => h65 hm arg _s5
  have _s7 : ¬p 36 := fun arg => h930 hm arg _s6
  have _s8 : p 13 := Classical.byContradiction (fun arg => h927 hm v1 arg)
  have _s9 : ¬p 63 := fun arg => h799 hm _s8 arg
  have _s10 : ¬p 28 := fun arg => h791 hm _s9 arg
  have _s11 : ¬p 110 := fun arg => h712 hm arg _s10
  have _s12 : ¬p 49 := fun arg => h89 hm arg _s5
  have _s13 : ¬p 40 := fun arg => h41 hm arg _s8
  have _s14 : p 10 := Classical.byContradiction (fun arg => h705 hm v0 arg)
  have _s15 : p 11 := Classical.byContradiction (fun arg => h921 hm v0 arg _s11)
  have _s16 : ¬p 22 := fun arg => h412 hm _s1 _s14 arg
  have _s17 : ¬p 39 := fun arg => h38 hm arg _s15
  have _s18 : ¬p 48 := fun arg => h86 hm arg _s16
  have _s19 : ¬p 104 := fun arg => h931 hm arg _s15 v1
  have _s20 : ¬p 8 := fun arg => h907 hm _s19 arg
  have _s21 : ¬p 38 := fun arg => h34 hm arg _s20
  have _s22 : p 37 := Classical.byContradiction (fun arg => h749 hm _s2 _s7 arg _s21 _s17 _s13)
  have _s23 : p 6 := Classical.byContradiction (fun arg => h31 hm _s22 arg)
  have _s24 : ¬p 7 := fun arg => h32 hm _s22 arg
  have _s25 : p 51 := Classical.byContradiction (fun arg => h762 hm arg _s23)
  exact h112 hm _s25 _s24 _s18 _s12 _s3

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-112] := by
  intro v0 v1
  have _s0 : ¬p 84 := fun arg => h835 hm arg
  have _s1 : ¬p 50 := fun arg => h841 hm arg
  have _s2 : p 12 := Classical.byContradiction (fun arg => h726 hm v1 arg)
  have _s3 : ¬p 20 := fun arg => h415 hm _s0 _s2 arg
  have _s4 : ¬p 49 := fun arg => h89 hm arg _s3
  have _s5 : p 13 := Classical.byContradiction (fun arg => h927 hm v1 arg)
  have _s6 : ¬p 66 := fun arg => h802 hm _s5 arg
  have _s7 : p 6 := Classical.byContradiction (fun arg => h31 hm v0 arg)
  have _s8 : ¬p 7 := fun arg => h32 hm v0 arg
  have _s9 : p 51 := Classical.byContradiction (fun arg => h762 hm arg _s7)
  have _s10 : ¬p 22 := fun arg => h233 hm _s6 _s7 arg
  have _s11 : p 48 := Classical.byContradiction (fun arg => h112 hm _s9 _s8 arg _s4 _s1)
  exact h86 hm _s11 _s10

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 84 := fun arg => h835 hm arg
  have _s1 : ¬p 35 := fun arg => h929 hm arg
  have _s2 : ¬p 74 := fun arg => h825 hm arg
  have _s3 : ¬p 82 := fun arg => h833 hm arg
  have _s4 : ¬p 55 := fun arg => h842 hm arg
  have _s5 : p 12 := Classical.byContradiction (fun arg => h726 hm v0 arg)
  have _s6 : p 13 := Classical.byContradiction (fun arg => h927 hm v0 arg)
  have _s7 : ¬p 20 := fun arg => h415 hm _s0 _s5 arg
  have _s8 : ¬p 40 := fun arg => h41 hm arg _s6
  have _s9 : ¬p 45 := fun arg => h65 hm arg _s7
  have _s10 : ¬p 54 := fun arg => h124 hm arg _s7
  have _s11 : ¬p 36 := fun arg => h930 hm arg _s9
  have _s12 : ¬p 108 := fun arg => h932 hm arg v0
  have _s13 : ¬p 10 := fun arg => h918 hm _s12 arg
  have _s14 : ¬p 39 := fun arg => h37 hm arg _s13
  have _s15 : ¬p 37 := fun arg => h933 hm arg v0
  have _s16 : p 38 := Classical.byContradiction (fun arg => h749 hm _s1 _s11 _s15 arg _s14 _s8)
  have _s17 : p 8 := Classical.byContradiction (fun arg => h34 hm _s16 arg)
  have _s18 : ¬p 9 := fun arg => h35 hm _s16 arg
  have _s19 : p 56 := Classical.byContradiction (fun arg => h770 hm arg _s17)
  have _s20 : ¬p 22 := fun arg => h313 hm _s2 _s17 arg
  have _s21 : ¬p 24 := fun arg => h409 hm _s3 _s17 arg
  have _s22 : ¬p 53 := fun arg => h121 hm arg _s20
  have _s23 : ¬p 52 := fun arg => h118 hm arg _s21
  exact h156 hm _s19 _s18 _s23 _s22 _s10 _s4

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : ¬p 111 := fun arg => h934 hm arg
  exact h925 hm _s0 v0

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h935 hm arg
  exact h7 hm v0 _s0

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h935 hm arg
  exact h40 hm v0 _s0

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h935 hm arg
  exact h240 hm v0 _s0

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h935 hm arg
  exact h506 hm v0 _s0

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h935 hm arg
  exact h580 hm v0 _s0

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h935 hm arg
  exact h637 hm v0 _s0

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h935 hm arg
  exact h679 hm v0 _s0

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 74 := fun arg => h825 hm arg
  have _s1 : ¬p 82 := fun arg => h833 hm arg
  have _s2 : ¬p 106 := fun arg => h942 hm arg
  have _s3 : ¬p 55 := fun arg => h842 hm arg
  have _s4 : ¬p 72 := fun arg => h823 hm arg
  have _s5 : p 8 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s6 : ¬p 9 := fun arg => h35 hm v0 arg
  have _s7 : p 56 := Classical.byContradiction (fun arg => h770 hm arg _s5)
  have _s8 : ¬p 22 := fun arg => h313 hm _s0 _s5 arg
  have _s9 : ¬p 24 := fun arg => h409 hm _s1 _s5 arg
  have _s10 : p 104 := Classical.byContradiction (fun arg => h907 hm arg _s5)
  have _s11 : ¬p 53 := fun arg => h121 hm arg _s8
  have _s12 : ¬p 52 := fun arg => h118 hm arg _s9
  have _s13 : p 107 := Classical.byContradiction (fun arg => h910 hm _s10 _s6 _s2 arg)
  have _s14 : p 54 := Classical.byContradiction (fun arg => h156 hm _s7 _s6 _s12 _s11 arg _s3)
  have _s15 : p 26 := Classical.byContradiction (fun arg => h683 hm _s13 arg)
  have _s16 : p 4 := Classical.byContradiction (fun arg => h123 hm _s14 arg)
  exact h307 hm _s4 _s16 _s15

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 72 := fun arg => h823 hm arg
  have _s1 : ¬p 80 := fun arg => h831 hm arg
  have _s2 : ¬p 75 := fun arg => h826 hm arg
  have _s3 : ¬p 91 := fun arg => h939 hm arg
  have _s4 : ¬p 35 := fun arg => h929 hm arg
  have _s5 : p 4 := Classical.byContradiction (fun arg => h28 hm v0 arg)
  have _s6 : p 45 := Classical.byContradiction (fun arg => h930 hm v0 arg)
  have _s7 : p 47 := Classical.byContradiction (fun arg => h756 hm arg _s5)
  have _s8 : ¬p 26 := fun arg => h307 hm _s0 _s5 arg
  have _s9 : ¬p 28 := fun arg => h403 hm _s1 _s5 arg
  have _s10 : p 20 := Classical.byContradiction (fun arg => h65 hm _s6 arg)
  have _s11 : ¬p 21 := fun arg => h758 hm arg _s7
  have _s12 : ¬p 89 := fun arg => h501 hm arg _s8
  have _s13 : ¬p 88 := fun arg => h498 hm arg _s9
  have _s14 : ¬p 10 := fun arg => h316 hm _s2 arg _s10
  have _s15 : p 92 := Classical.byContradiction (fun arg => h852 hm arg _s10)
  have _s16 : ¬p 90 := fun arg => h503 hm arg _s14
  have _s17 : ¬p 3 := fun arg => h858 hm arg _s15
  have _s18 : p 86 := Classical.byContradiction (fun arg => h867 hm _s15 _s11 arg _s13 _s12 _s16 _s3)
  have _s19 : ¬p 2 := fun arg => h27 hm _s4 arg _s17
  exact h491 hm _s18 _s19

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h943 hm arg
  have _s1 : ¬p 35 := fun arg => h929 hm arg
  have _s2 : ¬p 40 := fun arg => h937 hm arg
  have _s3 : ¬p 36 := fun arg => h944 hm arg
  have _s4 : ¬p 73 := fun arg => h824 hm arg
  have _s5 : ¬p 102 := fun arg => h941 hm arg
  have _s6 : p 37 := Classical.byContradiction (fun arg => h749 hm _s1 _s3 arg _s0 v0 _s2)
  have _s7 : p 6 := Classical.byContradiction (fun arg => h31 hm _s6 arg)
  have _s8 : ¬p 7 := fun arg => h32 hm _s6 arg
  have _s9 : ¬p 24 := fun arg => h310 hm _s4 _s7 arg
  have _s10 : p 99 := Classical.byContradiction (fun arg => h892 hm arg _s7)
  have _s11 : ¬p 103 := fun arg => h641 hm arg _s9
  have _s12 : p 101 := Classical.byContradiction (fun arg => h895 hm _s10 _s8 arg _s5 _s11)
  have _s13 : p 10 := Classical.byContradiction (fun arg => h634 hm _s12 arg)
  have _s14 : p 28 := Classical.byContradiction (fun arg => h635 hm _s12 arg)
  have _s15 : p 11 := Classical.byContradiction (fun arg => h39 hm v0 _s13 arg)
  have _s16 : p 110 := Classical.byContradiction (fun arg => h920 hm arg _s14)
  exact h922 hm _s15 _s16

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h945 hm arg)
  exact h37 hm _s0 v0

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h945 hm arg)
  exact h38 hm _s0 v0

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h946 hm arg)
  exact h780 hm v0 _s0

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h946 hm arg)
  have _s1 : ¬p 75 := fun arg => h826 hm arg
  exact h316 hm _s1 _s0 v0

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h946 hm arg)
  have _s1 : ¬p 83 := fun arg => h834 hm arg
  exact h412 hm _s1 _s0 v0

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h946 hm arg)
  exact h918 hm v0 _s0

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 62 := Classical.byContradiction (fun arg => h948 hm arg)
  exact h785 hm v0 _s0

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h949 hm arg
  exact h13 hm v0 _s0

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h949 hm arg
  exact h65 hm v0 _s0

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h949 hm arg
  exact h89 hm v0 _s0

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h949 hm arg
  exact h124 hm v0 _s0

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h949 hm arg
  exact h172 hm v0 _s0

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h949 hm arg
  exact h235 hm v0 _s0

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h949 hm arg
  exact h510 hm v0 _s0

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h950 hm arg
  exact h14 hm v0 _s0

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h950 hm arg
  exact h86 hm v0 _s0

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h950 hm arg
  exact h121 hm v0 _s0

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h950 hm arg
  exact h169 hm v0 _s0

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h950 hm arg
  exact h232 hm v0 _s0

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h950 hm arg
  exact h584 hm v0 _s0

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111] := by
  intro v0
  have _s0 : p 108 := Classical.byContradiction (fun arg => h951 hm arg)
  have _s1 : ¬p 11 := fun arg => h947 hm arg
  exact h921 hm _s0 _s1 v0

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 108 := Classical.byContradiction (fun arg => h951 hm arg)
  exact h924 hm v0 _s0

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29] := by
  intro v0
  have _s0 : p 110 := Classical.byContradiction (fun arg => h966 hm arg)
  exact h712 hm _s0 v0

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h968 hm arg)
  exact h791 hm v0 _s0

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-3] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h968 hm arg)
  have _s1 : ¬p 71 := fun arg => h822 hm arg
  exact h304 hm _s1 v0 _s0

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h968 hm arg)
  have _s1 : ¬p 80 := fun arg => h831 hm arg
  exact h403 hm _s1 v0 _s0

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102] := by
  intro v0
  have _s0 : p 28 := Classical.byContradiction (fun arg => h968 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h946 hm arg)
  exact h636 hm v0 _s1 _s0

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : ¬p 2 := fun arg => h970 hm arg
  exact h2 hm v0 _s0

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 2 := fun arg => h970 hm arg
  exact h55 hm v0 _s0

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 2 := fun arg => h970 hm arg
  exact h165 hm v0 _s0

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 2 := fun arg => h970 hm arg
  exact h225 hm v0 _s0

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 2 := fun arg => h970 hm arg
  exact h491 hm v0 _s0

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h971 hm arg
  exact h3 hm v0 _s0

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h971 hm arg
  exact h70 hm v0 _s0

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h971 hm arg
  exact h228 hm v0 _s0

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h971 hm arg
  exact h568 hm v0 _s0

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : p 101 := Classical.byContradiction (fun arg => h972 hm arg)
  exact h896 hm v0 _s0

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 101 := Classical.byContradiction (fun arg => h972 hm arg)
  exact h905 hm v0 _s0

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58] := by
  intro v0
  have _s0 : ¬p 58 := fun arg => h975 hm arg
  have _s1 : ¬p 11 := fun arg => h947 hm arg
  have _s2 : p 62 := Classical.byContradiction (fun arg => h948 hm arg)
  have _s3 : ¬p 59 := fun arg => h963 hm arg
  have _s4 : ¬p 60 := fun arg => h957 hm arg
  have _s5 : ¬p 61 := fun arg => h843 hm arg
  exact h215 hm _s2 _s1 v0 _s0 _s3 _s4 _s5

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 64 := fun arg => h976 hm arg
  have _s1 : ¬p 65 := fun arg => h980 hm arg
  have _s2 : ¬p 67 := fun arg => h958 hm arg
  have _s3 : ¬p 29 := fun arg => h967 hm arg
  have _s4 : p 63 := Classical.byContradiction (fun arg => h969 hm arg)
  have _s5 : ¬p 66 := fun arg => h964 hm arg
  have _s6 : ¬p 68 := fun arg => h844 hm arg
  have _s7 : ¬p 69 := fun arg => h938 hm arg
  exact h244 hm _s4 _s3 _s0 _s1 _s5 _s2 _s6 _s7

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h985 hm)

theorem decoded : (numeric data).relabel (decode 7 8) = specification 7 8 [] := by rfl

theorem covered : (specification 7 8 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 7 8) unsat

#print axioms covered

end Green28R06.Pair07x08

