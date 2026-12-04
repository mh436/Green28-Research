import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x10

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
   [14],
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
   [35,36,37,38,39,40],
   [-41,1],
   [-41,13],
   [41,-1,-13],
   [-41,2],
   [-41,14],
   [-42,1],
   [-42,15],
   [42,-1,-15]]

private def chunk2 : List (List Int) :=
  [[-43,3],
   [-43,13],
   [43,-3,-13],
   [-42,2,43],
   [-42,16,43],
   [-2,-16,-43],
   [-43,4,42],
   [-43,14,42],
   [-4,-14,-42],
   [-44,1],
   [-44,17],
   [44,-1,-17],
   [-45,3],
   [-45,15],
   [45,-3,-15],
   [-46,5],
   [-46,13],
   [46,-5,-13],
   [-44,2,45,46],
   [-44,18,45,46],
   [-2,-18,-45],
   [-2,-18,-46],
   [-45,4,44,46],
   [-45,16,44,46]]

private def chunk3 : List (List Int) :=
  [[-4,-16,-44],
   [-4,-16,-46],
   [-46,6,44,45],
   [-46,14,44,45],
   [-6,-14,-44],
   [-6,-14,-45],
   [-47,1],
   [-47,19],
   [47,-1,-19],
   [-48,3],
   [-48,17],
   [48,-3,-17],
   [-49,5],
   [-49,15],
   [49,-5,-15],
   [-50,7],
   [-50,13],
   [50,-7,-13],
   [-47,2,48,49,50],
   [-47,20,48,49,50],
   [-2,-20,-48],
   [-2,-20,-49],
   [-2,-20,-50],
   [-48,4,47,49,50]]

private def chunk4 : List (List Int) :=
  [[-48,18,47,49,50],
   [-4,-18,-47],
   [-4,-18,-49],
   [-4,-18,-50],
   [-49,6,47,48,50],
   [-49,16,47,48,50],
   [-6,-16,-47],
   [-6,-16,-48],
   [-6,-16,-50],
   [-50,8,47,48,49],
   [-50,14,47,48,49],
   [-8,-14,-47],
   [-8,-14,-48],
   [-8,-14,-49],
   [-51,1],
   [-51,21],
   [51,-1,-21],
   [-52,3],
   [-52,19],
   [52,-3,-19],
   [-53,5],
   [-53,17],
   [53,-5,-17],
   [-54,7]]

private def chunk5 : List (List Int) :=
  [[-54,15],
   [54,-7,-15],
   [-55,9],
   [-55,13],
   [55,-9,-13],
   [-51,2,52,53,54,55],
   [-51,22,52,53,54,55],
   [-2,-22,-52],
   [-2,-22,-53],
   [-2,-22,-54],
   [-2,-22,-55],
   [-52,4,51,53,54,55],
   [-52,20,51,53,54,55],
   [-4,-20,-51],
   [-4,-20,-53],
   [-4,-20,-54],
   [-4,-20,-55],
   [-53,6,51,52,54,55],
   [-53,18,51,52,54,55],
   [-6,-18,-51],
   [-6,-18,-52],
   [-6,-18,-54],
   [-6,-18,-55],
   [-54,8,51,52,53,55]]

private def chunk6 : List (List Int) :=
  [[-54,16,51,52,53,55],
   [-8,-16,-51],
   [-8,-16,-52],
   [-8,-16,-53],
   [-8,-16,-55],
   [-55,10,51,52,53,54],
   [-55,14,51,52,53,54],
   [-10,-14,-51],
   [-10,-14,-52],
   [-10,-14,-53],
   [-10,-14,-54],
   [-56,1],
   [-56,23],
   [56,-1,-23],
   [-57,3],
   [-57,21],
   [57,-3,-21],
   [-58,5],
   [-58,19],
   [58,-5,-19],
   [-59,7],
   [-59,17],
   [59,-7,-17],
   [-60,9]]

private def chunk7 : List (List Int) :=
  [[-60,15],
   [60,-9,-15],
   [-61,11],
   [-61,13],
   [61,-11,-13],
   [-56,2,57,58,59,60,61],
   [-56,24,57,58,59,60,61],
   [-2,-24,-57],
   [-2,-24,-58],
   [-2,-24,-59],
   [-2,-24,-60],
   [-2,-24,-61],
   [-57,4,56,58,59,60,61],
   [-57,22,56,58,59,60,61],
   [-4,-22,-56],
   [-4,-22,-58],
   [-4,-22,-59],
   [-4,-22,-60],
   [-4,-22,-61],
   [-58,6,56,57,59,60,61],
   [-58,20,56,57,59,60,61],
   [-6,-20,-56],
   [-6,-20,-57],
   [-6,-20,-59]]

private def chunk8 : List (List Int) :=
  [[-6,-20,-60],
   [-6,-20,-61],
   [-59,8,56,57,58,60,61],
   [-59,18,56,57,58,60,61],
   [-8,-18,-56],
   [-8,-18,-57],
   [-8,-18,-58],
   [-8,-18,-60],
   [-8,-18,-61],
   [-60,10,56,57,58,59,61],
   [-60,16,56,57,58,59,61],
   [-10,-16,-56],
   [-10,-16,-57],
   [-10,-16,-58],
   [-10,-16,-59],
   [-10,-16,-61],
   [-61,12,56,57,58,59,60],
   [-61,14,56,57,58,59,60],
   [-12,-14,-56],
   [-12,-14,-57],
   [-12,-14,-58],
   [-12,-14,-59],
   [-12,-14,-60],
   [-62,1]]

private def chunk9 : List (List Int) :=
  [[-62,25],
   [62,-1,-25],
   [-63,3],
   [-63,23],
   [63,-3,-23],
   [-64,5],
   [-64,21],
   [64,-5,-21],
   [-65,7],
   [-65,19],
   [65,-7,-19],
   [-66,9],
   [-66,17],
   [66,-9,-17],
   [-67,11],
   [-67,15],
   [67,-11,-15],
   [-62,2,63,64,65,66,67],
   [-62,26,63,64,65,66,67],
   [-2,-26,-63],
   [-2,-26,-64],
   [-2,-26,-65],
   [-2,-26,-66],
   [-2,-26,-67]]

private def chunk10 : List (List Int) :=
  [[-63,4,62,64,65,66,67],
   [-63,24,62,64,65,66,67],
   [-4,-24,-62],
   [-4,-24,-64],
   [-4,-24,-65],
   [-4,-24,-66],
   [-4,-24,-67],
   [-64,6,62,63,65,66,67],
   [-64,22,62,63,65,66,67],
   [-6,-22,-62],
   [-6,-22,-63],
   [-6,-22,-65],
   [-6,-22,-66],
   [-6,-22,-67],
   [-65,8,62,63,64,66,67],
   [-65,20,62,63,64,66,67],
   [-8,-20,-62],
   [-8,-20,-63],
   [-8,-20,-64],
   [-8,-20,-66],
   [-8,-20,-67],
   [-66,10,62,63,64,65,67],
   [-66,18,62,63,64,65,67],
   [-10,-18,-62]]

private def chunk11 : List (List Int) :=
  [[-10,-18,-63],
   [-10,-18,-64],
   [-10,-18,-65],
   [-10,-18,-67],
   [-67,12,62,63,64,65,66],
   [-67,16,62,63,64,65,66],
   [-12,-16,-62],
   [-12,-16,-63],
   [-12,-16,-64],
   [-12,-16,-65],
   [-12,-16,-66],
   [-68,1],
   [-68,27],
   [68,-1,-27],
   [-69,3],
   [-69,25],
   [69,-3,-25],
   [-70,5],
   [-70,23],
   [70,-5,-23],
   [-71,7],
   [-71,21],
   [71,-7,-21],
   [-72,9]]

private def chunk12 : List (List Int) :=
  [[-72,19],
   [72,-9,-19],
   [-73,11],
   [-73,17],
   [73,-11,-17],
   [-68,2,69,70,71,72,73],
   [-68,28,69,70,71,72,73],
   [-2,-28,-69],
   [-2,-28,-70],
   [-2,-28,-71],
   [-2,-28,-72],
   [-2,-28,-73],
   [-69,4,68,70,71,72,73],
   [-69,26,68,70,71,72,73],
   [-4,-26,-68],
   [-4,-26,-70],
   [-4,-26,-71],
   [-4,-26,-72],
   [-4,-26,-73],
   [-70,6,68,69,71,72,73],
   [-70,24,68,69,71,72,73],
   [-6,-24,-68],
   [-6,-24,-69],
   [-6,-24,-71]]

private def chunk13 : List (List Int) :=
  [[-6,-24,-72],
   [-6,-24,-73],
   [-71,8,68,69,70,72,73],
   [-71,22,68,69,70,72,73],
   [-8,-22,-68],
   [-8,-22,-69],
   [-8,-22,-70],
   [-8,-22,-72],
   [-8,-22,-73],
   [-72,10,68,69,70,71,73],
   [-72,20,68,69,70,71,73],
   [-10,-20,-68],
   [-10,-20,-69],
   [-10,-20,-70],
   [-10,-20,-71],
   [-10,-20,-73],
   [-73,12,68,69,70,71,72],
   [-73,18,68,69,70,71,72],
   [-12,-18,-68],
   [-12,-18,-69],
   [-12,-18,-70],
   [-12,-18,-71],
   [-12,-18,-72],
   [-74,1]]

private def chunk14 : List (List Int) :=
  [[-74,29],
   [74,-1,-29],
   [-75,3],
   [-75,27],
   [75,-3,-27],
   [-76,5],
   [-76,25],
   [76,-5,-25],
   [-77,7],
   [-77,23],
   [77,-7,-23],
   [-78,9],
   [-78,21],
   [78,-9,-21],
   [-79,11],
   [-79,19],
   [79,-11,-19],
   [-74,2,75,76,77,78,79],
   [-74,30,75,76,77,78,79],
   [-2,-30,-75],
   [-2,-30,-76],
   [-2,-30,-77],
   [-2,-30,-78],
   [-2,-30,-79]]

private def chunk15 : List (List Int) :=
  [[-75,4,74,76,77,78,79],
   [-75,28,74,76,77,78,79],
   [-4,-28,-74],
   [-4,-28,-76],
   [-4,-28,-77],
   [-4,-28,-78],
   [-4,-28,-79],
   [-76,6,74,75,77,78,79],
   [-76,26,74,75,77,78,79],
   [-6,-26,-74],
   [-6,-26,-75],
   [-6,-26,-77],
   [-6,-26,-78],
   [-6,-26,-79],
   [-77,8,74,75,76,78,79],
   [-77,24,74,75,76,78,79],
   [-8,-24,-74],
   [-8,-24,-75],
   [-8,-24,-76],
   [-8,-24,-78],
   [-8,-24,-79],
   [-78,10,74,75,76,77,79],
   [-78,22,74,75,76,77,79],
   [-10,-22,-74]]

private def chunk16 : List (List Int) :=
  [[-10,-22,-75],
   [-10,-22,-76],
   [-10,-22,-77],
   [-10,-22,-79],
   [-79,12,74,75,76,77,78],
   [-79,20,74,75,76,77,78],
   [-12,-20,-74],
   [-12,-20,-75],
   [-12,-20,-76],
   [-12,-20,-77],
   [-12,-20,-78],
   [-80,1],
   [-80,31],
   [80,-1,-31],
   [-81,3],
   [-81,29],
   [81,-3,-29],
   [-82,5],
   [-82,27],
   [82,-5,-27],
   [-83,7],
   [-83,25],
   [83,-7,-25],
   [-84,9]]

private def chunk17 : List (List Int) :=
  [[-84,23],
   [84,-9,-23],
   [-85,11],
   [-85,21],
   [85,-11,-21],
   [-80,2,81,82,83,84,85],
   [-80,32,81,82,83,84,85],
   [-2,-32,-81],
   [-2,-32,-82],
   [-2,-32,-83],
   [-2,-32,-84],
   [-2,-32,-85],
   [-81,4,80,82,83,84,85],
   [-81,30,80,82,83,84,85],
   [-4,-30,-80],
   [-4,-30,-82],
   [-4,-30,-83],
   [-4,-30,-84],
   [-4,-30,-85],
   [-82,6,80,81,83,84,85],
   [-82,28,80,81,83,84,85],
   [-6,-28,-80],
   [-6,-28,-81],
   [-6,-28,-83]]

private def chunk18 : List (List Int) :=
  [[-6,-28,-84],
   [-6,-28,-85],
   [-83,8,80,81,82,84,85],
   [-83,26,80,81,82,84,85],
   [-8,-26,-80],
   [-8,-26,-81],
   [-8,-26,-82],
   [-8,-26,-84],
   [-8,-26,-85],
   [-84,10,80,81,82,83,85],
   [-84,24,80,81,82,83,85],
   [-10,-24,-80],
   [-10,-24,-81],
   [-10,-24,-82],
   [-10,-24,-83],
   [-10,-24,-85],
   [-85,12,80,81,82,83,84],
   [-85,22,80,81,82,83,84],
   [-12,-22,-80],
   [-12,-22,-81],
   [-12,-22,-82],
   [-12,-22,-83],
   [-12,-22,-84],
   [-86,1]]

private def chunk19 : List (List Int) :=
  [[-86,33],
   [86,-1,-33],
   [-87,3],
   [-87,31],
   [87,-3,-31],
   [-88,5],
   [-88,29],
   [88,-5,-29],
   [-89,7],
   [-89,27],
   [89,-7,-27],
   [-90,9],
   [-90,25],
   [90,-9,-25],
   [-91,11],
   [-91,23],
   [91,-11,-23],
   [-86,2,87,88,89,90,91],
   [-86,34,87,88,89,90,91],
   [-2,-34,-87],
   [-2,-34,-88],
   [-2,-34,-89],
   [-2,-34,-90],
   [-2,-34,-91]]

private def chunk20 : List (List Int) :=
  [[-87,4,86,88,89,90,91],
   [-87,32,86,88,89,90,91],
   [-4,-32,-86],
   [-4,-32,-88],
   [-4,-32,-89],
   [-4,-32,-90],
   [-4,-32,-91],
   [-88,6,86,87,89,90,91],
   [-88,30,86,87,89,90,91],
   [-6,-30,-86],
   [-6,-30,-87],
   [-6,-30,-89],
   [-6,-30,-90],
   [-6,-30,-91],
   [-89,8,86,87,88,90,91],
   [-89,28,86,87,88,90,91],
   [-8,-28,-86],
   [-8,-28,-87],
   [-8,-28,-88],
   [-8,-28,-90],
   [-8,-28,-91],
   [-90,10,86,87,88,89,91],
   [-90,26,86,87,88,89,91],
   [-10,-26,-86]]

private def chunk21 : List (List Int) :=
  [[-10,-26,-87],
   [-10,-26,-88],
   [-10,-26,-89],
   [-10,-26,-91],
   [-91,12,86,87,88,89,90],
   [-91,24,86,87,88,89,90],
   [-12,-24,-86],
   [-12,-24,-87],
   [-12,-24,-88],
   [-12,-24,-89],
   [-12,-24,-90],
   [-92,3],
   [-92,33],
   [92,-3,-33],
   [-93,5],
   [-93,31],
   [93,-5,-31],
   [-94,7],
   [-94,29],
   [94,-7,-29],
   [-95,9],
   [-95,27],
   [95,-9,-27],
   [-96,11]]

private def chunk22 : List (List Int) :=
  [[-96,25],
   [96,-11,-25],
   [-92,4,93,94,95,96],
   [-92,34,93,94,95,96],
   [-4,-34,-93],
   [-4,-34,-94],
   [-4,-34,-95],
   [-4,-34,-96],
   [-93,6,92,94,95,96],
   [-93,32,92,94,95,96],
   [-6,-32,-92],
   [-6,-32,-94],
   [-6,-32,-95],
   [-6,-32,-96],
   [-94,8,92,93,95,96],
   [-94,30,92,93,95,96],
   [-8,-30,-92],
   [-8,-30,-93],
   [-8,-30,-95],
   [-8,-30,-96],
   [-95,10,92,93,94,96],
   [-95,28,92,93,94,96],
   [-10,-28,-92],
   [-10,-28,-93]]

private def chunk23 : List (List Int) :=
  [[-10,-28,-94],
   [-10,-28,-96],
   [-96,12,92,93,94,95],
   [-96,26,92,93,94,95],
   [-12,-26,-92],
   [-12,-26,-93],
   [-12,-26,-94],
   [-12,-26,-95],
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
   [-97,6,98,99,100],
   [-97,34,98,99,100],
   [-6,-34,-98],
   [-6,-34,-99]]

private def chunk24 : List (List Int) :=
  [[-6,-34,-100],
   [-98,8,97,99,100],
   [-98,32,97,99,100],
   [-8,-32,-97],
   [-8,-32,-99],
   [-8,-32,-100],
   [-99,10,97,98,100],
   [-99,30,97,98,100],
   [-10,-30,-97],
   [-10,-30,-98],
   [-10,-30,-100],
   [-100,12,97,98,99],
   [-100,28,97,98,99],
   [-12,-28,-97],
   [-12,-28,-98],
   [-12,-28,-99],
   [-101,7],
   [-101,33],
   [101,-7,-33],
   [-102,9],
   [-102,31],
   [102,-9,-31],
   [-103,11],
   [-103,29]]

private def chunk25 : List (List Int) :=
  [[103,-11,-29],
   [-101,8,102,103],
   [-101,34,102,103],
   [-8,-34,-102],
   [-8,-34,-103],
   [-102,10,101,103],
   [-102,32,101,103],
   [-10,-32,-101],
   [-10,-32,-103],
   [-103,12,101,102],
   [-103,30,101,102],
   [-12,-30,-101],
   [-12,-30,-102],
   [-104,9],
   [-104,33],
   [104,-9,-33],
   [-105,11],
   [-105,31],
   [105,-11,-31],
   [-104,10,105],
   [-104,34,105],
   [-10,-34,-105],
   [-105,12,104],
   [-105,32,104]]

private def chunk26 : List (List Int) :=
  [[-12,-32,-104],
   [-106,11],
   [-106,33],
   [106,-11,-33],
   [-106,12],
   [-106,34]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 19 _ rfl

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

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-9,10] := hm 1 11 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-12] := hm 1 13 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,36,37,38,39,40] := hm 1 15 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-13] := hm 1 18 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,15] := hm 1 22 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-15] := hm 1 23 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,3] := hm 2 0 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-3,-13] := hm 2 2 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,16,43] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-43] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,4,42] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-42] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,17] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-17] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,3] := hm 2 12 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-3,-15] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,5] := hm 2 15 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-5,-13] := hm 2 17 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-45] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-46] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,4,44,46] := hm 2 22 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,6,44,45] := hm 3 2 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-44] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-45] := hm 3 5 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,19] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-19] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,3] := hm 3 9 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,-17] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,5] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,15] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-5,-15] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,7] := hm 3 15 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-7,-13] := hm 3 17 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-48] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-49] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-50] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,4,47,49,50] := hm 3 23 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,8,47,48,49] := hm 4 9 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-47] := hm 4 11 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-48] := hm 4 12 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-49] := hm 4 13 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,21] := hm 4 15 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-21] := hm 4 16 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-19] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,5] := hm 4 20 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,7] := hm 4 23 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,9] := hm 5 2 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-9,-13] := hm 5 4 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-52] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-53] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-54] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-55] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51,53,54,55] := hm 5 11 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-51] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-52] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-53] := hm 6 9 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-54] := hm 6 10 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-23] := hm 6 13 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-3,-21] := hm 6 16 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-5,-19] := hm 6 19 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-7,-17] := hm 6 22 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-9,-15] := hm 7 1 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-11,-13] := hm 7 4 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-57] := hm 7 7 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-58] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-59] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-60] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-61] := hm 7 11 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-61] := hm 7 18 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-61] := hm 8 1 _ rfl

private theorem h201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-61] := hm 8 8 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-61] := hm 8 15 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-56] := hm 8 18 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-57] := hm 8 19 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-58] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-59] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-60] := hm 8 22 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,25] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-1,-25] := hm 9 1 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,23] := hm 9 3 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,5] := hm 9 5 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-5,-21] := hm 9 7 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,7] := hm 9 8 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,9] := hm 9 11 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,15] := hm 9 15 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-11,-15] := hm 9 16 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,26,63,64,65,66,67] := hm 9 18 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-64] := hm 9 20 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-65] := hm 9 21 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-66] := hm 9 22 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-67] := hm 9 23 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,6,62,63,65,66,67] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,22,62,63,65,66,67] := hm 10 8 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,8,62,63,64,66,67] := hm 10 14 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,20,62,63,64,66,67] := hm 10 15 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,10,62,63,64,65,67] := hm 10 21 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,18,62,63,64,65,67] := hm 10 22 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,16,62,63,64,65,66] := hm 11 5 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-62] := hm 11 6 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-64] := hm 11 8 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-65] := hm 11 9 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-66] := hm 11 10 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,27] := hm 11 12 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-1,-27] := hm 11 13 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,3] := hm 11 14 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,23] := hm 11 18 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,7] := hm 11 20 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-7,-21] := hm 11 22 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,9] := hm 11 23 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,17] := hm 12 3 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-11,-17] := hm 12 4 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,28,69,70,71,72,73] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-69] := hm 12 7 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-71] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-72] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-73] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,4,68,70,71,72,73] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,26,68,70,71,72,73] := hm 12 13 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,68,69,70,72,73] := hm 13 2 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,68,69,70,72,73] := hm 13 3 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,10,68,69,70,71,73] := hm 13 9 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,20,68,69,70,71,73] := hm 13 10 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,18,68,69,70,71,72] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-68] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-69] := hm 13 19 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-71] := hm 13 21 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-72] := hm 13 22 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,29] := hm 14 0 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-1,-29] := hm 14 1 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,3] := hm 14 2 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,5] := hm 14 5 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-5,-25] := hm 14 7 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,23] := hm 14 9 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,9] := hm 14 11 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,21] := hm 14 12 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,19] := hm 14 15 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-11,-19] := hm 14 16 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,30,75,76,77,78,79] := hm 14 18 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-75] := hm 14 19 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-76] := hm 14 20 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-78] := hm 14 22 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-79] := hm 14 23 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,4,74,76,77,78,79] := hm 15 0 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,28,74,76,77,78,79] := hm 15 1 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,6,74,75,77,78,79] := hm 15 7 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,26,74,75,77,78,79] := hm 15 8 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,10,74,75,76,77,79] := hm 15 21 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,22,74,75,76,77,79] := hm 15 22 _ rfl

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,20,74,75,76,77,78] := hm 16 5 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-74] := hm 16 6 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-75] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-76] := hm 16 8 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-78] := hm 16 10 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,31] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-1,-31] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,3] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,29] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-3,-29] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,5] := hm 16 17 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,27] := hm 16 18 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-5,-27] := hm 16 19 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,7] := hm 16 20 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-7,-25] := hm 16 22 _ rfl

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,23] := hm 17 0 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,21] := hm 17 3 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-11,-21] := hm 17 4 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,32,81,82,83,84,85] := hm 17 6 _ rfl

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-81] := hm 17 7 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-82] := hm 17 8 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-83] := hm 17 9 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-85] := hm 17 11 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,4,80,82,83,84,85] := hm 17 12 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,30,80,82,83,84,85] := hm 17 13 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,6,80,81,83,84,85] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,28,80,81,83,84,85] := hm 17 20 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,8,80,81,82,84,85] := hm 18 2 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,26,80,81,82,84,85] := hm 18 3 _ rfl

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,22,80,81,82,83,84] := hm 18 17 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-80] := hm 18 18 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-81] := hm 18 19 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-82] := hm 18 20 _ rfl

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-83] := hm 18 21 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-1,-33] := hm 19 1 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-3,-31] := hm 19 4 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-5,-29] := hm 19 7 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-7,-27] := hm 19 10 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-9,-25] := hm 19 13 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,23] := hm 19 15 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-87] := hm 19 19 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-88] := hm 19 20 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-89] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 19 22 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-86] := hm 20 2 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-86] := hm 20 9 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-86] := hm 20 16 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26,-86] := hm 20 23 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,3] := hm 21 11 _ rfl

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-3,-33] := hm 21 13 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,5] := hm 21 14 _ rfl

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,31] := hm 21 15 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,7] := hm 21 17 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-7,-29] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,9] := hm 21 20 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,27] := hm 21 21 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-9,-27] := hm 21 22 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,25] := hm 22 0 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-11,-25] := hm 22 1 _ rfl

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-93] := hm 22 4 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-94] := hm 22 5 _ rfl

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-95] := hm 22 6 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-96] := hm 22 7 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,8,92,93,95,96] := hm 22 14 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,28,92,93,94,96] := hm 22 21 _ rfl

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-92] := hm 23 4 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-93] := hm 23 5 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-94] := hm 23 6 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-95] := hm 23 7 _ rfl

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,5] := hm 23 8 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-5,-33] := hm 23 10 _ rfl

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,7] := hm 23 11 _ rfl

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,31] := hm 23 12 _ rfl

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-7,-31] := hm 23 13 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,9] := hm 23 14 _ rfl

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,29] := hm 23 15 _ rfl

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-9,-29] := hm 23 16 _ rfl

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,27] := hm 23 18 _ rfl

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-11,-27] := hm 23 19 _ rfl

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,6,98,99,100] := hm 23 20 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-98] := hm 23 22 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-99] := hm 23 23 _ rfl

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-100] := hm 24 0 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,8,97,99,100] := hm 24 1 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,10,97,98,100] := hm 24 6 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,30,97,98,100] := hm 24 7 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-97] := hm 24 13 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-98] := hm 24 14 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-99] := hm 24 15 _ rfl

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,7] := hm 24 16 _ rfl

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-7,-33] := hm 24 18 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,9] := hm 24 19 _ rfl

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,31] := hm 24 20 _ rfl

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-9,-31] := hm 24 21 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,29] := hm 24 23 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-11,-29] := hm 25 0 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,8,102,103] := hm 25 1 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-102] := hm 25 3 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-103] := hm 25 4 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,10,101,103] := hm 25 5 _ rfl

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-101] := hm 25 11 _ rfl

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-102] := hm 25 12 _ rfl

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,9] := hm 25 13 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-9,-33] := hm 25 15 _ rfl

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,31] := hm 25 17 _ rfl

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-11,-31] := hm 25 18 _ rfl

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,10,105] := hm 25 19 _ rfl

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-105] := hm 25 21 _ rfl

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,32,104] := hm 25 23 _ rfl

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-104] := hm 26 0 _ rfl

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-11,-33] := hm 26 3 _ rfl

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h9 hm _s0 v0

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h19 hm _s0 v0

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h23 hm v0 _s0

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h38 hm v0 _s0

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,37,38,39] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 34 := fun arg => h635 hm arg
  have _s1 : ¬p 39 := fun arg => h636 hm arg
  exact h40 hm _s0 v0 v1 v2 v3 _s1

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h43 hm v0 _s0 _s1

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h48 hm v0 _s0 v1

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h51 hm v0 v1 _s0

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h54 hm _s0 v0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h57 hm v0 _s0 v1

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h60 hm v0 _s0 v1

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h66 hm v0 v1 _s0

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h69 hm _s0 v0 v1

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h70 hm _s0 v0 v1

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h77 hm v0 _s0 v1

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-45] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h78 hm v0 _s0 v1

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h81 hm v0 _s0 v1

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h90 hm v0 v1 _s0

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h93 hm _s0 v0 v1

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h94 hm _s0 v0 v1

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h95 hm _s0 v0 v1

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-47] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-48] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-49] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h125 hm v0 v1 _s0

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h128 hm _s0 v0 v1

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-51] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h152 hm v0 _s0 v1

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-52] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h153 hm v0 _s0 v1

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-53] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h154 hm v0 _s0 v1

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-54] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h155 hm v0 _s0 v1

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h633 hm arg)
  exact h173 hm v0 _s0 _s1

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h176 hm _s0 v0 v1

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h177 hm _s0 v0 v1

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h178 hm _s0 v0 v1

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 60 := Classical.byContradiction (fun arg => h668 hm arg)
  exact h180 hm _s0 v0 _s1

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 60 := Classical.byContradiction (fun arg => h668 hm arg)
  exact h187 hm v0 v1 _s0

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 60 := Classical.byContradiction (fun arg => h668 hm arg)
  exact h194 hm v0 v1 _s0

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 60 := Classical.byContradiction (fun arg => h668 hm arg)
  exact h201 hm v0 v1 _s0

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 60 := Classical.byContradiction (fun arg => h668 hm arg)
  exact h208 hm v0 v1 _s0

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h211 hm _s0 _s1 v0

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 55 := fun arg => h678 hm arg
  exact h667 hm _s0 v0

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h212 hm _s0 _s1 v0

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h213 hm _s0 _s1 v0

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h214 hm _s0 _s1 v0

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h215 hm _s0 _s1 v0

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h679 hm arg
  exact h220 hm v0 _s0

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h233 hm v0 _s0 v1

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,26,64,65,66,67] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 62 := fun arg => h685 hm arg
  exact h235 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h237 hm _s0 v0 v1

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h238 hm _s0 v0 v1

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h239 hm _s0 v0 v1

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h240 hm _s0 v0 v1

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,6,62,65,66,67] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 62 := fun arg => h685 hm arg
  exact h248 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,22,62,65,66,67] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 62 := fun arg => h685 hm arg
  exact h249 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,8,62,64,66,67] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 62 := fun arg => h685 hm arg
  exact h255 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,20,62,64,66,67] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 62 := fun arg => h685 hm arg
  exact h256 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,10,62,64,65,67] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 62 := fun arg => h685 hm arg
  exact h262 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,18,62,64,65,67] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 62 := fun arg => h685 hm arg
  exact h263 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,16,62,64,65,66] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 62 := fun arg => h685 hm arg
  exact h270 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-62] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h271 hm _s0 v0 v1

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-64] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h273 hm _s0 v0 v1

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-65] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h274 hm _s0 v0 v1

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-66] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h275 hm _s0 v0 v1

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h278 hm v0 _s0 v1

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h679 hm arg
  exact h283 hm v0 _s0

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h293 hm v0 _s0 v1

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,28,69,71,72,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 69 := fun arg => h704 hm arg
  exact h295 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h296 hm _s0 v0 v1

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h298 hm _s0 v0 v1

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h299 hm _s0 v0 v1

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h300 hm _s0 v0 v1

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,4,68,71,72,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 69 := fun arg => h704 hm arg
  exact h301 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,26,68,71,72,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 69 := fun arg => h704 hm arg
  exact h302 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,68,69,72,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 69 := fun arg => h704 hm arg
  exact h315 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,68,69,72,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 69 := fun arg => h704 hm arg
  exact h316 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,10,68,69,71,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 69 := fun arg => h704 hm arg
  exact h322 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,20,68,69,71,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 69 := fun arg => h704 hm arg
  exact h323 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,18,68,69,71,72] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 69 := fun arg => h704 hm arg
  exact h330 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-68] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-69] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-71] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h334 hm _s0 v0 v1

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-72] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h335 hm _s0 v0 v1

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h338 hm v0 _s0 v1

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h679 hm arg
  exact h346 hm v0 _s0

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h353 hm v0 _s0 v1

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,30,75,76,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 76 := fun arg => h723 hm arg
  exact h355 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h356 hm _s0 v0 v1

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h357 hm _s0 v0 v1

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h359 hm _s0 v0 v1

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h360 hm _s0 v0 v1

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,4,74,76,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 76 := fun arg => h723 hm arg
  exact h361 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,28,74,76,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 76 := fun arg => h723 hm arg
  exact h362 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,6,74,75,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 76 := fun arg => h723 hm arg
  exact h368 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,26,74,75,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 76 := fun arg => h723 hm arg
  exact h369 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,10,74,75,76,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 76 := fun arg => h723 hm arg
  exact h382 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,22,74,75,76,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 76 := fun arg => h723 hm arg
  exact h383 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,20,74,75,76,78] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 76 := fun arg => h723 hm arg
  exact h390 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-74] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h391 hm _s0 v0 v1

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-75] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h392 hm _s0 v0 v1

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-76] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h393 hm _s0 v0 v1

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-78] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h395 hm _s0 v0 v1

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  exact h398 hm v0 _s0 v1

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h679 hm arg
  exact h409 hm v0 _s0

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h413 hm v0 _s0 v1

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,32,81,82,83,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h742 hm arg
  exact h415 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h416 hm _s0 v0 v1

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h417 hm _s0 v0 v1

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h418 hm _s0 v0 v1

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h420 hm _s0 v0 v1

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,4,80,82,83,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h742 hm arg
  exact h421 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,30,80,82,83,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h742 hm arg
  exact h422 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,6,80,81,83,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h742 hm arg
  exact h428 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,28,80,81,83,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h742 hm arg
  exact h429 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,8,80,81,82,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h742 hm arg
  exact h435 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,26,80,81,82,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h742 hm arg
  exact h436 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,22,80,81,82,83] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 83 := fun arg => h742 hm arg
  exact h450 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-80] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h451 hm _s0 v0 v1

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-81] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h452 hm _s0 v0 v1

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-82] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h453 hm _s0 v0 v1

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-83] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h454 hm _s0 v0 v1

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h631 hm arg)
  have _s1 : p 32 := Classical.byContradiction (fun arg => h634 hm arg)
  exact h458 hm v0 _s0 _s1

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h679 hm arg
  exact h472 hm v0 _s0

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h476 hm _s0 _s1 v0

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h477 hm _s0 _s1 v0

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h478 hm _s0 _s1 v0

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h479 hm _s0 _s1 v0

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32] := by
  intro v0 v1
  have _s0 : p 85 := Classical.byContradiction (fun arg => h760 hm arg)
  exact h483 hm v0 v1 _s0

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30] := by
  intro v0 v1
  have _s0 : p 85 := Classical.byContradiction (fun arg => h760 hm arg)
  exact h490 hm v0 v1 _s0

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28] := by
  intro v0 v1
  have _s0 : p 85 := Classical.byContradiction (fun arg => h760 hm arg)
  exact h497 hm v0 v1 _s0

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-26] := by
  intro v0 v1
  have _s0 : p 85 := Classical.byContradiction (fun arg => h760 hm arg)
  exact h504 hm v0 v1 _s0

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-3] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h634 hm arg)
  exact h518 hm v0 v1 _s0

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h530 hm v0 _s0 v1

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-93] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h533 hm v0 _s0 v1

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-94] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h534 hm v0 _s0 v1

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-95] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h535 hm v0 _s0 v1

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-96] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h536 hm v0 _s0 v1

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-92] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h557 hm _s0 v0 v1

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-93] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h558 hm _s0 v0 v1

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-94] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h559 hm _s0 v0 v1

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-95] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h560 hm _s0 v0 v1

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-5] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h634 hm arg)
  exact h563 hm v0 v1 _s0

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-27] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h572 hm v0 _s0 v1

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-98] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h575 hm v0 _s0 v1

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-99] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h576 hm v0 _s0 v1

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-100] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h577 hm v0 _s0 v1

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-97] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h590 hm _s0 v0 v1

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-98] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h591 hm _s0 v0 v1

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-99] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h592 hm _s0 v0 v1

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-7] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h634 hm arg)
  exact h595 hm v0 v1 _s0

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-29] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h601 hm v0 _s0 v1

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-102] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h604 hm v0 _s0 v1

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-103] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h605 hm v0 _s0 v1

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-101] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h612 hm _s0 v0 v1

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-102] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h613 hm _s0 v0 v1

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-9] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h634 hm arg)
  exact h616 hm v0 v1 _s0

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-31] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  exact h619 hm v0 _s0 v1

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-105] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h622 hm v0 _s0 v1

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-104] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h625 hm _s0 v0 v1

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h632 hm arg)
  have _s1 : p 32 := Classical.byContradiction (fun arg => h634 hm arg)
  exact h628 hm v0 _s0 _s1

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,-29,8,96,92] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 87 := fun arg => h763 hm arg
  have _s1 : ¬p 88 := fun arg => h764 hm arg
  have _s2 : ¬p 4 := fun arg => h464 hm _s0 arg v1
  have _s3 : ¬p 92 := fun arg => h519 hm arg _s2
  have _s4 : ¬p 26 := fun arg => h467 hm _s1 v0 arg
  have _s5 : p 93 := Classical.byContradiction (fun arg => h524 hm arg v0 v1)
  have _s6 : ¬p 94 := fun arg => h526 hm arg _s4
  exact h543 hm _s5 v2 v4 _s3 _s6 v3

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-9,-105] := by
  intro v0 v1 v2
  have _s0 : ¬p 86 := fun arg => h762 hm arg
  have _s1 : ¬p 89 := fun arg => h765 hm arg
  have _s2 : ¬p 87 := fun arg => h763 hm arg
  have _s3 : p 30 := Classical.byContradiction (fun arg => h618 hm v2 arg)
  have _s4 : p 101 := Classical.byContradiction (fun arg => h598 hm arg v1 _s3)
  have _s5 : ¬p 7 := fun arg => h790 hm arg _s4
  have _s6 : ¬p 24 := fun arg => h470 hm _s1 v1 arg
  have _s7 : ¬p 95 := fun arg => h529 hm arg _s6
  have _s8 : ¬p 2 := fun arg => h461 hm _s0 arg _s3
  have _s9 : ¬p 91 := fun arg => h516 hm arg _s8
  have _s10 : ¬p 9 := fun arg => h796 hm arg v2
  have _s11 : ¬p 4 := fun arg => h464 hm _s2 arg v0
  have _s12 : p 98 := Classical.byContradiction (fun arg => h569 hm arg v1 v0)
  have _s13 : ¬p 92 := fun arg => h519 hm arg _s11
  have _s14 : ¬p 96 := fun arg => h561 hm arg _s11
  have _s15 : ¬p 27 := fun arg => h787 hm arg _s12
  have _s16 : ¬p 6 := fun arg => h799 hm arg v0 _s5 _s7 _s9
  have _s17 : ¬p 93 := fun arg => h522 hm arg _s16
  have _s18 : ¬p 97 := fun arg => h564 hm arg _s16
  have _s19 : ¬p 94 := fun arg => h550 hm arg _s15 _s9 _s13 _s17 _s7
  have _s20 : p 99 := Classical.byContradiction (fun arg => h583 hm _s12 _s10 _s14 _s18 arg)
  have _s21 : ¬p 26 := fun arg => h527 hm _s19 v1 arg
  exact h571 hm _s20 _s21

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-105] := by
  intro v0 v1
  have _s0 : ¬p 86 := fun arg => h762 hm arg
  have _s1 : ¬p 59 := fun arg => h683 hm arg
  have _s2 : ¬p 88 := fun arg => h764 hm arg
  have _s3 : ¬p 57 := fun arg => h681 hm arg
  have _s4 : p 30 := Classical.byContradiction (fun arg => h618 hm v1 arg)
  have _s5 : ¬p 2 := fun arg => h461 hm _s0 arg _s4
  have _s6 : ¬p 47 := fun arg => h82 hm arg _s5
  have _s7 : ¬p 9 := fun arg => h796 hm arg v1
  have _s8 : ¬p 14 := fun arg => h170 hm _s1 v0 arg
  have _s9 : p 101 := Classical.byContradiction (fun arg => h598 hm arg v0 _s4)
  have _s10 : ¬p 48 := fun arg => h86 hm arg _s8
  have _s11 : ¬p 7 := fun arg => h790 hm arg _s9
  have _s12 : ¬p 28 := fun arg => h800 hm arg v0 v1
  have _s13 : ¬p 98 := fun arg => h568 hm arg _s12
  have _s14 : ¬p 102 := fun arg => h600 hm arg _s12
  have _s15 : p 100 := Classical.byContradiction (fun arg => h606 hm _s9 _s7 arg _s14)
  have _s16 : p 6 := Classical.byContradiction (fun arg => h593 hm _s15 arg)
  have _s17 : p 49 := Classical.byContradiction (fun arg => h650 hm arg _s16)
  have _s18 : ¬p 26 := fun arg => h467 hm _s2 _s16 arg
  have _s19 : p 97 := Classical.byContradiction (fun arg => h566 hm arg _s16 _s4)
  have _s20 : p 46 := Classical.byContradiction (fun arg => h106 hm _s17 _s11 arg _s6 _s10)
  have _s21 : ¬p 99 := fun arg => h571 hm arg _s18
  have _s22 : p 96 := Classical.byContradiction (fun arg => h578 hm _s19 _s11 arg _s13 _s21)
  have _s23 : p 18 := Classical.byContradiction (fun arg => h80 hm _s20 arg)
  have _s24 : p 4 := Classical.byContradiction (fun arg => h561 hm _s22 arg)
  exact h164 hm _s3 _s24 _s23

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,100,-105] := by
  intro v0 v1 v2
  have _s0 : ¬p 86 := fun arg => h762 hm arg
  have _s1 : ¬p 8 := fun arg => h801 hm arg v2
  have _s2 : ¬p 98 := fun arg => h567 hm arg _s1
  have _s3 : ¬p 38 := fun arg => h34 hm arg _s1
  have _s4 : p 30 := Classical.byContradiction (fun arg => h618 hm v2 arg)
  have _s5 : ¬p 2 := fun arg => h461 hm _s0 arg _s4
  have _s6 : ¬p 35 := fun arg => h25 hm arg _s5
  have _s7 : ¬p 37 := fun arg => h31 hm arg v0
  have _s8 : ¬p 97 := fun arg => h564 hm arg v0
  have _s9 : p 36 := Classical.byContradiction (fun arg => h637 hm _s6 arg _s7 _s3)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h28 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h29 hm _s9 arg
  have _s12 : p 96 := Classical.byContradiction (fun arg => h780 hm arg _s10)
  exact h573 hm _s12 _s11 _s8 _s2 v1

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,103,-105] := by
  intro v0 v1 v2
  have _s0 : ¬p 86 := fun arg => h762 hm arg
  have _s1 : ¬p 58 := fun arg => h682 hm arg
  have _s2 : ¬p 8 := fun arg => h801 hm arg v2
  have _s3 : ¬p 101 := fun arg => h596 hm arg _s2
  have _s4 : ¬p 38 := fun arg => h34 hm arg _s2
  have _s5 : p 30 := Classical.byContradiction (fun arg => h618 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h461 hm _s0 arg _s5
  have _s7 : ¬p 44 := fun arg => h61 hm arg _s6
  have _s8 : ¬p 35 := fun arg => h25 hm arg _s6
  have _s9 : ¬p 16 := fun arg => h167 hm _s1 v0 arg
  have _s10 : p 97 := Classical.byContradiction (fun arg => h566 hm arg v0 _s5)
  have _s11 : p 100 := Classical.byContradiction (fun arg => h788 hm arg v0)
  have _s12 : ¬p 43 := fun arg => h59 hm arg _s9
  have _s13 : ¬p 5 := fun arg => h782 hm arg _s10
  have _s14 : p 7 := Classical.byContradiction (fun arg => h602 hm _s11 arg _s3 v1)
  have _s15 : ¬p 45 := fun arg => h75 hm arg _s13 _s12 _s7
  have _s16 : ¬p 37 := fun arg => h32 hm arg _s14
  have _s17 : ¬p 4 := fun arg => h644 hm _s15 arg
  have _s18 : p 36 := Classical.byContradiction (fun arg => h637 hm _s8 arg _s16 _s4)
  exact h28 hm _s18 _s17

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,-105] := by
  intro v0 v1
  have _s0 : ¬p 86 := fun arg => h762 hm arg
  have _s1 : ¬p 8 := fun arg => h801 hm arg v1
  have _s2 : ¬p 103 := fun arg => h614 hm arg _s1
  have _s3 : p 31 := Classical.byContradiction (fun arg => h624 hm v1 arg _s2)
  have _s4 : ¬p 81 := fun arg => h746 hm _s3 arg
  have _s5 : ¬p 38 := fun arg => h34 hm arg _s1
  have _s6 : p 30 := Classical.byContradiction (fun arg => h618 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h461 hm _s0 arg _s6
  have _s8 : ¬p 35 := fun arg => h25 hm arg _s7
  have _s9 : ¬p 37 := fun arg => h31 hm arg v0
  have _s10 : p 99 := Classical.byContradiction (fun arg => h802 hm v0 arg v1)
  have _s11 : p 36 := Classical.byContradiction (fun arg => h637 hm _s8 arg _s9 _s5)
  have _s12 : p 26 := Classical.byContradiction (fun arg => h571 hm _s10 arg)
  have _s13 : p 4 := Classical.byContradiction (fun arg => h28 hm _s11 arg)
  exact h404 hm _s4 _s13 _s12

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 86 := fun arg => h762 hm arg
  have _s1 : p 30 := Classical.byContradiction (fun arg => h618 hm v0 arg)
  have _s2 : ¬p 2 := fun arg => h461 hm _s0 arg _s1
  have _s3 : ¬p 91 := fun arg => h516 hm arg _s2
  have _s4 : ¬p 8 := fun arg => h801 hm arg v0
  have _s5 : ¬p 103 := fun arg => h614 hm arg _s4
  have _s6 : p 31 := Classical.byContradiction (fun arg => h624 hm v0 arg _s5)
  have _s7 : ¬p 82 := fun arg => h747 hm _s6 arg
  have _s8 : p 6 := Classical.byContradiction (fun arg => h804 hm arg v0)
  have _s9 : ¬p 24 := fun arg => h407 hm _s7 _s8 arg
  have _s10 : p 102 := Classical.byContradiction (fun arg => h803 hm _s8 arg v0)
  have _s11 : ¬p 95 := fun arg => h529 hm arg _s9
  have _s12 : p 28 := Classical.byContradiction (fun arg => h600 hm _s10 arg)
  have _s13 : ¬p 7 := fun arg => h791 hm arg _s10
  exact h799 hm _s8 _s12 _s13 _s11 _s3

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 104 := fun arg => h805 hm arg
  exact h795 hm _s0 v0

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h806 hm arg
  exact h18 hm v0 _s0

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h806 hm arg
  exact h397 hm v0 _s0

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h806 hm arg
  exact h520 hm v0 _s0

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h806 hm arg
  exact h565 hm v0 _s0

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h806 hm arg
  exact h597 hm v0 _s0

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,46,44] := by
  intro v0 v1 v2
  have _s0 : p 2 := Classical.byContradiction (fun arg => h25 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h26 hm v0 arg
  have _s2 : p 42 := Classical.byContradiction (fun arg => h640 hm arg _s0)
  have _s3 : ¬p 44 := fun arg => h71 hm arg _s1 v2 v1
  have _s4 : p 41 := Classical.byContradiction (fun arg => h55 hm _s2 _s1 arg)
  have _s5 : ¬p 14 := fun arg => h63 hm _s3 _s0 arg
  exact h47 hm _s4 _s5

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8,5,-7] := by
  intro v0 v1 v2
  have _s0 : ¬p 88 := fun arg => h764 hm arg
  have _s1 : ¬p 97 := fun arg => h810 hm arg
  have _s2 : ¬p 58 := fun arg => h682 hm arg
  have _s3 : ¬p 101 := fun arg => h811 hm arg
  have _s4 : ¬p 79 := fun arg => h808 hm arg
  have _s5 : ¬p 45 := fun arg => h64 hm arg v1
  have _s6 : ¬p 16 := fun arg => h167 hm _s2 v2 arg
  have _s7 : ¬p 43 := fun arg => h59 hm arg _s6
  have _s8 : ¬p 35 := fun arg => h812 hm arg _s5 _s7
  have _s9 : ¬p 96 := fun arg => h561 hm arg v1
  have _s10 : p 100 := Classical.byContradiction (fun arg => h788 hm arg v2)
  have _s11 : ¬p 29 := fun arg => h792 hm arg _s10
  have _s12 : ¬p 26 := fun arg => h467 hm _s0 v2 arg
  have _s13 : ¬p 99 := fun arg => h571 hm arg _s12
  have _s14 : ¬p 98 := fun arg => h584 hm arg _s11 _s9 _s1 _s13
  have _s15 : ¬p 81 := fun arg => h403 hm arg _s12
  have _s16 : ¬p 67 := fun arg => h277 hm arg _s12
  have _s17 : ¬p 72 := fun arg => h292 hm arg _s6
  have _s18 : p 102 := Classical.byContradiction (fun arg => h602 hm _s10 v0 _s3 arg)
  have _s19 : p 28 := Classical.byContradiction (fun arg => h600 hm _s18 arg)
  have _s20 : ¬p 8 := fun arg => h569 hm _s14 arg _s19
  have _s21 : p 93 := Classical.byContradiction (fun arg => h524 hm arg v2 _s19)
  have _s22 : ¬p 71 := fun arg => h288 hm arg _s20
  have _s23 : ¬p 3 := fun arg => h773 hm arg _s21
  have _s24 : ¬p 25 := fun arg => h778 hm arg _s21
  have _s25 : ¬p 2 := fun arg => h27 hm _s8 arg _s23
  have _s26 : ¬p 68 := fun arg => h279 hm arg _s25
  have _s27 : ¬p 80 := fun arg => h399 hm arg _s25
  have _s28 : ¬p 91 := fun arg => h516 hm arg _s25
  have _s29 : ¬p 70 := fun arg => h713 hm arg v0 _s16 _s26 _s22 _s17
  have _s30 : p 95 := Classical.byContradiction (fun arg => h799 hm v2 _s19 v0 arg _s28)
  have _s31 : ¬p 20 := fun arg => h287 hm _s29 v2 arg
  have _s32 : p 24 := Classical.byContradiction (fun arg => h529 hm _s30 arg)
  have _s33 : ¬p 84 := fun arg => h412 hm arg _s31
  have _s34 : p 82 := Classical.byContradiction (fun arg => h407 hm arg v2 _s32)
  exact h754 hm _s34 _s24 _s4 _s27 _s15 _s33

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 104 := fun arg => h805 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h35 hm v0 arg
  have _s3 : p 103 := Classical.byContradiction (fun arg => h794 hm arg _s1)
  exact h620 hm _s3 _s2 _s0

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,-7] := by
  intro v0 v1
  have _s0 : ¬p 58 := fun arg => h682 hm arg
  have _s1 : ¬p 38 := fun arg => h814 hm arg
  have _s2 : ¬p 16 := fun arg => h167 hm _s0 v1 arg
  have _s3 : ¬p 43 := fun arg => h59 hm arg _s2
  have _s4 : ¬p 36 := fun arg => h28 hm arg v0
  have _s5 : ¬p 45 := fun arg => h64 hm arg v0
  have _s6 : p 7 := Classical.byContradiction (fun arg => h813 hm arg v0 v1)
  have _s7 : ¬p 35 := fun arg => h812 hm arg _s5 _s3
  have _s8 : ¬p 37 := fun arg => h32 hm arg _s6
  exact h637 hm _s7 _s4 _s8 _s1

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : ¬p 88 := fun arg => h764 hm arg
  have _s1 : ¬p 87 := fun arg => h763 hm arg
  have _s2 : ¬p 97 := fun arg => h810 hm arg
  have _s3 : ¬p 101 := fun arg => h811 hm arg
  have _s4 : ¬p 38 := fun arg => h814 hm arg
  have _s5 : ¬p 26 := fun arg => h467 hm _s0 v0 arg
  have _s6 : p 100 := Classical.byContradiction (fun arg => h788 hm arg v0)
  have _s7 : ¬p 99 := fun arg => h571 hm arg _s5
  have _s8 : p 4 := Classical.byContradiction (fun arg => h815 hm arg v0)
  have _s9 : ¬p 28 := fun arg => h464 hm _s1 _s8 arg
  have _s10 : p 96 := Classical.byContradiction (fun arg => h780 hm arg _s8)
  have _s11 : ¬p 98 := fun arg => h568 hm arg _s9
  have _s12 : ¬p 102 := fun arg => h600 hm arg _s9
  have _s13 : p 5 := Classical.byContradiction (fun arg => h573 hm _s10 arg _s2 _s11 _s7)
  have _s14 : p 7 := Classical.byContradiction (fun arg => h602 hm _s6 arg _s3 _s12)
  have _s15 : ¬p 36 := fun arg => h29 hm arg _s13
  have _s16 : ¬p 37 := fun arg => h32 hm arg _s14
  have _s17 : ¬p 48 := fun arg => h656 hm _s14 arg
  have _s18 : p 35 := Classical.byContradiction (fun arg => h637 hm arg _s15 _s16 _s4)
  have _s19 : ¬p 14 := fun arg => h87 hm _s17 _s8 arg
  have _s20 : p 2 := Classical.byContradiction (fun arg => h25 hm _s18 arg)
  have _s21 : ¬p 3 := fun arg => h26 hm _s18 arg
  have _s22 : ¬p 41 := fun arg => h47 hm arg _s19
  have _s23 : p 42 := Classical.byContradiction (fun arg => h640 hm arg _s20)
  exact h55 hm _s23 _s21 _s22

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h816 hm arg
  exact h4 hm v0 _s0

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h816 hm arg
  exact h31 hm v0 _s0

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h816 hm arg
  exact h88 hm v0 _s0

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h816 hm arg
  exact h120 hm v0 _s0

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h816 hm arg
  exact h225 hm v0 _s0

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h816 hm arg
  exact h285 hm v0 _s0

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h816 hm arg
  exact h405 hm v0 _s0

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h816 hm arg
  exact h522 hm v0 _s0

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h816 hm arg
  exact h593 hm v0 _s0

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-5] := by
  intro v0 v1
  have _s0 : ¬p 87 := fun arg => h763 hm arg
  have _s1 : ¬p 56 := fun arg => h680 hm arg
  have _s2 : ¬p 82 := fun arg => h823 hm arg
  have _s3 : ¬p 79 := fun arg => h808 hm arg
  have _s4 : ¬p 97 := fun arg => h810 hm arg
  have _s5 : p 96 := Classical.byContradiction (fun arg => h780 hm arg v1)
  have _s6 : ¬p 27 := fun arg => h785 hm arg _s5
  have _s7 : ¬p 28 := fun arg => h464 hm _s0 v1 arg
  have _s8 : ¬p 98 := fun arg => h568 hm arg _s7
  have _s9 : ¬p 80 := fun arg => h400 hm arg _s7
  have _s10 : p 2 := Classical.byContradiction (fun arg => h25 hm v0 arg)
  have _s11 : ¬p 3 := fun arg => h26 hm v0 arg
  have _s12 : p 42 := Classical.byContradiction (fun arg => h640 hm arg _s10)
  have _s13 : ¬p 20 := fun arg => h161 hm _s1 _s10 arg
  have _s14 : p 41 := Classical.byContradiction (fun arg => h55 hm _s12 _s11 arg)
  have _s15 : ¬p 84 := fun arg => h412 hm arg _s13
  have _s16 : p 14 := Classical.byContradiction (fun arg => h47 hm _s14 arg)
  have _s17 : ¬p 81 := fun arg => h752 hm arg _s6 _s3 _s9 _s2 _s15
  have _s18 : p 44 := Classical.byContradiction (fun arg => h63 hm arg _s10 _s16)
  have _s19 : ¬p 26 := fun arg => h404 hm _s17 v1 arg
  have _s20 : ¬p 5 := fun arg => h648 hm arg _s18
  have _s21 : ¬p 99 := fun arg => h571 hm arg _s19
  exact h573 hm _s5 _s20 _s4 _s8 _s21

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 57 := fun arg => h681 hm arg
  have _s1 : ¬p 87 := fun arg => h763 hm arg
  have _s2 : ¬p 37 := fun arg => h818 hm arg
  have _s3 : ¬p 97 := fun arg => h810 hm arg
  have _s4 : ¬p 82 := fun arg => h823 hm arg
  have _s5 : ¬p 79 := fun arg => h808 hm arg
  have _s6 : ¬p 56 := fun arg => h680 hm arg
  have _s7 : ¬p 38 := fun arg => h814 hm arg
  have _s8 : ¬p 64 := fun arg => h821 hm arg
  have _s9 : ¬p 18 := fun arg => h164 hm _s0 v0 arg
  have _s10 : ¬p 28 := fun arg => h464 hm _s1 v0 arg
  have _s11 : p 96 := Classical.byContradiction (fun arg => h780 hm arg v0)
  have _s12 : ¬p 78 := fun arg => h352 hm arg _s9
  have _s13 : ¬p 73 := fun arg => h337 hm arg _s10
  have _s14 : ¬p 80 := fun arg => h400 hm arg _s10
  have _s15 : ¬p 98 := fun arg => h568 hm arg _s10
  have _s16 : ¬p 35 := fun arg => h826 hm arg v0
  have _s17 : p 36 := Classical.byContradiction (fun arg => h637 hm _s16 arg _s2 _s7)
  have _s18 : ¬p 5 := fun arg => h29 hm _s17 arg
  have _s19 : p 99 := Classical.byContradiction (fun arg => h573 hm _s11 _s18 _s3 _s15 arg)
  have _s20 : p 26 := Classical.byContradiction (fun arg => h571 hm _s19 arg)
  have _s21 : p 81 := Classical.byContradiction (fun arg => h404 hm arg v0 _s20)
  have _s22 : p 84 := Classical.byContradiction (fun arg => h751 hm _s21 _s18 _s5 _s14 _s4 arg)
  have _s23 : p 20 := Classical.byContradiction (fun arg => h412 hm _s22 arg)
  have _s24 : p 50 := Classical.byContradiction (fun arg => h657 hm arg _s23)
  have _s25 : ¬p 2 := fun arg => h161 hm _s6 arg _s23
  have _s26 : p 63 := Classical.byContradiction (fun arg => h224 hm arg v0 _s23)
  have _s27 : ¬p 9 := fun arg => h663 hm arg _s24
  have _s28 : ¬p 42 := fun arg => h49 hm arg _s25
  have _s29 : ¬p 74 := fun arg => h339 hm arg _s25
  have _s30 : ¬p 25 := fun arg => h688 hm arg _s26
  have _s31 : ¬p 15 := fun arg => h700 hm arg _s26
  have _s32 : ¬p 8 := fun arg => h36 hm _s7 arg _s27
  have _s33 : ¬p 41 := fun arg => h53 hm arg _s31 _s28
  have _s34 : ¬p 65 := fun arg => h228 hm arg _s32
  have _s35 : ¬p 77 := fun arg => h348 hm arg _s32
  have _s36 : ¬p 14 := fun arg => h639 hm _s33 arg
  have _s37 : ¬p 75 := fun arg => h733 hm arg _s30 _s13 _s29 _s35 _s12
  have _s38 : ¬p 66 := fun arg => h232 hm arg _s36
  have _s39 : ¬p 24 := fun arg => h344 hm _s37 v0 arg
  have _s40 : p 61 := Classical.byContradiction (fun arg => h692 hm _s26 _s18 arg _s8 _s34 _s38)
  exact h217 hm _s40 _s39

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h827 hm arg
  exact h3 hm v0 _s0

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h827 hm arg
  exact h28 hm v0 _s0

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h827 hm arg
  exact h64 hm v0 _s0

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h827 hm arg
  exact h85 hm v0 _s0

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h827 hm arg
  exact h117 hm v0 _s0

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h827 hm arg
  exact h222 hm v0 _s0

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h827 hm arg
  exact h342 hm v0 _s0

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h827 hm arg
  exact h402 hm v0 _s0

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h827 hm arg
  exact h561 hm v0 _s0

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h829 hm arg
  have _s1 : ¬p 37 := fun arg => h818 hm arg
  have _s2 : ¬p 38 := fun arg => h814 hm arg
  exact h637 hm v0 _s0 _s1 _s2

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h837 hm arg)
  exact h25 hm _s0 v0

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h837 hm arg)
  exact h26 hm _s0 v0

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h837 hm arg)
  have _s1 : ¬p 45 := fun arg => h830 hm arg
  exact h812 hm _s0 _s1 v0

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h838 hm arg)
  exact h640 hm v0 _s0

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h838 hm arg)
  have _s1 : ¬p 56 := fun arg => h680 hm arg
  exact h161 hm _s1 _s0 v0

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h838 hm arg)
  exact h770 hm v0 _s0

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h840 hm arg)
  exact h59 hm _s0 v0

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 42 := Classical.byContradiction (fun arg => h841 hm arg)
  exact h641 hm v0 _s0

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 42 := Classical.byContradiction (fun arg => h841 hm arg)
  have _s1 : ¬p 3 := fun arg => h839 hm arg
  exact h55 hm _s0 _s1 v0

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h842 hm arg
  exact h13 hm v0 _s0

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h842 hm arg
  exact h112 hm v0 _s0

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h842 hm arg
  exact h349 hm v0 _s0

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h842 hm arg
  exact h412 hm v0 _s0

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 91 := Classical.byContradiction (fun arg => h843 hm arg)
  exact h776 hm v0 _s0

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h844 hm arg)
  exact h705 hm v0 _s0

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h844 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h838 hm arg)
  exact h84 hm v0 _s1 _s0

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h846 hm arg)
  exact h47 hm _s0 v0

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 84 := fun arg => h850 hm arg
  have _s1 : ¬p 79 := fun arg => h808 hm arg
  have _s2 : ¬p 81 := fun arg => h835 hm arg
  have _s3 : ¬p 82 := fun arg => h823 hm arg
  have _s4 : ¬p 3 := fun arg => h839 hm arg
  exact h749 hm v0 _s4 _s1 _s2 _s3 _s0

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 72 := Classical.byContradiction (fun arg => h852 hm arg)
  exact h710 hm v0 _s0

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h853 hm arg)
  exact h651 hm v0 _s0

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h853 hm arg)
  have _s1 : ¬p 3 := fun arg => h839 hm arg
  have _s2 : ¬p 48 := fun arg => h831 hm arg
  have _s3 : ¬p 49 := fun arg => h819 hm arg
  exact h96 hm _s0 _s1 v0 _s2 _s3

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h854 hm arg)
  have _s1 : ¬p 59 := fun arg => h683 hm arg
  exact h170 hm _s1 v0 _s0

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h854 hm arg)
  exact h686 hm v0 _s0

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h854 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h838 hm arg)
  exact h63 hm v0 _s1 _s0

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 80 := fun arg => h855 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h838 hm arg)
  exact h401 hm _s0 _s1 v0

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 46 := Classical.byContradiction (fun arg => h858 hm arg)
  exact h80 hm _s0 v0

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h859 hm arg
  exact h5 hm v0 _s0

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h859 hm arg
  exact h123 hm v0 _s0

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h859 hm arg
  exact h228 hm v0 _s0

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h859 hm arg
  exact h288 hm v0 _s0

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h859 hm arg
  exact h525 hm v0 _s0

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h859 hm arg
  exact h567 hm v0 _s0

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h859 hm arg
  exact h614 hm v0 _s0

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62] := by
  intro v0
  have _s0 : p 66 := Classical.byContradiction (fun arg => h860 hm arg)
  have _s1 : ¬p 15 := fun arg => h845 hm arg
  have _s2 : ¬p 63 := fun arg => h833 hm arg
  have _s3 : ¬p 64 := fun arg => h821 hm arg
  have _s4 : ¬p 65 := fun arg => h866 hm arg
  exact h698 hm _s0 _s1 v0 _s2 _s3 _s4

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h861 hm arg)
  exact h645 hm v0 _s0

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h862 hm arg
  exact h17 hm v0 _s0

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h862 hm arg
  exact h337 hm v0 _s0

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h862 hm arg
  exact h600 hm v0 _s0

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h863 hm arg)
  exact h724 hm v0 _s0

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h863 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h838 hm arg)
  exact h116 hm v0 _s1 _s0

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 51 := Classical.byContradiction (fun arg => h877 hm arg)
  have _s1 : ¬p 54 := fun arg => h865 hm arg
  have _s2 : ¬p 3 := fun arg => h839 hm arg
  have _s3 : ¬p 52 := fun arg => h832 hm arg
  have _s4 : ¬p 53 := fun arg => h820 hm arg
  have _s5 : ¬p 50 := fun arg => h848 hm arg
  exact h132 hm _s0 _s2 _s5 _s3 _s4 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h878 hm)

theorem decoded : (numeric data).relabel (decode 5 10) = specification 5 10 [] := by rfl

theorem covered : (specification 5 10 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 10) unsat

#print axioms covered

end Green28R06.Pair05x10

