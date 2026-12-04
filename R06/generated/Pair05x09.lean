import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x09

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
   [14],
   [32],
   [-33,1],
   [-33,-2],
   [33,-1,2],
   [-34,3]]

private def chunk1 : List (List Int) :=
  [[-34,-4],
   [34,-3,4],
   [-35,5],
   [-35,-6],
   [35,-5,6],
   [-36,7],
   [-36,-8],
   [36,-7,8],
   [-37,9],
   [-37,-10],
   [37,-9,10],
   [-38,11],
   [-38,-12],
   [38,-11,12],
   [33,34,35,36,37,38],
   [-39,1],
   [-39,13],
   [39,-1,-13],
   [-39,2],
   [-39,14],
   [-40,1],
   [-40,15],
   [40,-1,-15],
   [-41,3]]

private def chunk2 : List (List Int) :=
  [[-41,13],
   [41,-3,-13],
   [-40,2,41],
   [-40,16,41],
   [-2,-16,-41],
   [-41,4,40],
   [-41,14,40],
   [-4,-14,-40],
   [-42,1],
   [-42,17],
   [42,-1,-17],
   [-43,3],
   [-43,15],
   [43,-3,-15],
   [-44,5],
   [-44,13],
   [44,-5,-13],
   [-42,2,43,44],
   [-42,18,43,44],
   [-2,-18,-43],
   [-2,-18,-44],
   [-43,4,42,44],
   [-43,16,42,44],
   [-4,-16,-42]]

private def chunk3 : List (List Int) :=
  [[-4,-16,-44],
   [-44,6,42,43],
   [-44,14,42,43],
   [-6,-14,-42],
   [-6,-14,-43],
   [-45,1],
   [-45,19],
   [45,-1,-19],
   [-46,3],
   [-46,17],
   [46,-3,-17],
   [-47,5],
   [-47,15],
   [47,-5,-15],
   [-48,7],
   [-48,13],
   [48,-7,-13],
   [-45,2,46,47,48],
   [-45,20,46,47,48],
   [-2,-20,-46],
   [-2,-20,-47],
   [-2,-20,-48],
   [-46,4,45,47,48],
   [-46,18,45,47,48]]

private def chunk4 : List (List Int) :=
  [[-4,-18,-45],
   [-4,-18,-47],
   [-4,-18,-48],
   [-47,6,45,46,48],
   [-47,16,45,46,48],
   [-6,-16,-45],
   [-6,-16,-46],
   [-6,-16,-48],
   [-48,8,45,46,47],
   [-48,14,45,46,47],
   [-8,-14,-45],
   [-8,-14,-46],
   [-8,-14,-47],
   [-49,1],
   [-49,21],
   [49,-1,-21],
   [-50,3],
   [-50,19],
   [50,-3,-19],
   [-51,5],
   [-51,17],
   [51,-5,-17],
   [-52,7],
   [-52,15]]

private def chunk5 : List (List Int) :=
  [[52,-7,-15],
   [-53,9],
   [-53,13],
   [53,-9,-13],
   [-49,2,50,51,52,53],
   [-49,22,50,51,52,53],
   [-2,-22,-50],
   [-2,-22,-51],
   [-2,-22,-52],
   [-2,-22,-53],
   [-50,4,49,51,52,53],
   [-50,20,49,51,52,53],
   [-4,-20,-49],
   [-4,-20,-51],
   [-4,-20,-52],
   [-4,-20,-53],
   [-51,6,49,50,52,53],
   [-51,18,49,50,52,53],
   [-6,-18,-49],
   [-6,-18,-50],
   [-6,-18,-52],
   [-6,-18,-53],
   [-52,8,49,50,51,53],
   [-52,16,49,50,51,53]]

private def chunk6 : List (List Int) :=
  [[-8,-16,-49],
   [-8,-16,-50],
   [-8,-16,-51],
   [-8,-16,-53],
   [-53,10,49,50,51,52],
   [-53,14,49,50,51,52],
   [-10,-14,-49],
   [-10,-14,-50],
   [-10,-14,-51],
   [-10,-14,-52],
   [-54,1],
   [-54,23],
   [54,-1,-23],
   [-55,3],
   [-55,21],
   [55,-3,-21],
   [-56,5],
   [-56,19],
   [56,-5,-19],
   [-57,7],
   [-57,17],
   [57,-7,-17],
   [-58,9],
   [-58,15]]

private def chunk7 : List (List Int) :=
  [[58,-9,-15],
   [-59,11],
   [-59,13],
   [59,-11,-13],
   [-54,2,55,56,57,58,59],
   [-54,24,55,56,57,58,59],
   [-2,-24,-55],
   [-2,-24,-56],
   [-2,-24,-57],
   [-2,-24,-58],
   [-2,-24,-59],
   [-55,4,54,56,57,58,59],
   [-55,22,54,56,57,58,59],
   [-4,-22,-54],
   [-4,-22,-56],
   [-4,-22,-57],
   [-4,-22,-58],
   [-4,-22,-59],
   [-56,6,54,55,57,58,59],
   [-56,20,54,55,57,58,59],
   [-6,-20,-54],
   [-6,-20,-55],
   [-6,-20,-57],
   [-6,-20,-58]]

private def chunk8 : List (List Int) :=
  [[-6,-20,-59],
   [-57,8,54,55,56,58,59],
   [-57,18,54,55,56,58,59],
   [-8,-18,-54],
   [-8,-18,-55],
   [-8,-18,-56],
   [-8,-18,-58],
   [-8,-18,-59],
   [-58,10,54,55,56,57,59],
   [-58,16,54,55,56,57,59],
   [-10,-16,-54],
   [-10,-16,-55],
   [-10,-16,-56],
   [-10,-16,-57],
   [-10,-16,-59],
   [-59,12,54,55,56,57,58],
   [-59,14,54,55,56,57,58],
   [-12,-14,-54],
   [-12,-14,-55],
   [-12,-14,-56],
   [-12,-14,-57],
   [-12,-14,-58],
   [-60,1],
   [-60,25]]

private def chunk9 : List (List Int) :=
  [[60,-1,-25],
   [-61,3],
   [-61,23],
   [61,-3,-23],
   [-62,5],
   [-62,21],
   [62,-5,-21],
   [-63,7],
   [-63,19],
   [63,-7,-19],
   [-64,9],
   [-64,17],
   [64,-9,-17],
   [-65,11],
   [-65,15],
   [65,-11,-15],
   [-60,2,61,62,63,64,65],
   [-60,26,61,62,63,64,65],
   [-2,-26,-61],
   [-2,-26,-62],
   [-2,-26,-63],
   [-2,-26,-64],
   [-2,-26,-65],
   [-61,4,60,62,63,64,65]]

private def chunk10 : List (List Int) :=
  [[-61,24,60,62,63,64,65],
   [-4,-24,-60],
   [-4,-24,-62],
   [-4,-24,-63],
   [-4,-24,-64],
   [-4,-24,-65],
   [-62,6,60,61,63,64,65],
   [-62,22,60,61,63,64,65],
   [-6,-22,-60],
   [-6,-22,-61],
   [-6,-22,-63],
   [-6,-22,-64],
   [-6,-22,-65],
   [-63,8,60,61,62,64,65],
   [-63,20,60,61,62,64,65],
   [-8,-20,-60],
   [-8,-20,-61],
   [-8,-20,-62],
   [-8,-20,-64],
   [-8,-20,-65],
   [-64,10,60,61,62,63,65],
   [-64,18,60,61,62,63,65],
   [-10,-18,-60],
   [-10,-18,-61]]

private def chunk11 : List (List Int) :=
  [[-10,-18,-62],
   [-10,-18,-63],
   [-10,-18,-65],
   [-65,12,60,61,62,63,64],
   [-65,16,60,61,62,63,64],
   [-12,-16,-60],
   [-12,-16,-61],
   [-12,-16,-62],
   [-12,-16,-63],
   [-12,-16,-64],
   [-66,1],
   [-66,27],
   [66,-1,-27],
   [-67,3],
   [-67,25],
   [67,-3,-25],
   [-68,5],
   [-68,23],
   [68,-5,-23],
   [-69,7],
   [-69,21],
   [69,-7,-21],
   [-70,9],
   [-70,19]]

private def chunk12 : List (List Int) :=
  [[70,-9,-19],
   [-71,11],
   [-71,17],
   [71,-11,-17],
   [-66,2,67,68,69,70,71],
   [-66,28,67,68,69,70,71],
   [-2,-28,-67],
   [-2,-28,-68],
   [-2,-28,-69],
   [-2,-28,-70],
   [-2,-28,-71],
   [-67,4,66,68,69,70,71],
   [-67,26,66,68,69,70,71],
   [-4,-26,-66],
   [-4,-26,-68],
   [-4,-26,-69],
   [-4,-26,-70],
   [-4,-26,-71],
   [-68,6,66,67,69,70,71],
   [-68,24,66,67,69,70,71],
   [-6,-24,-66],
   [-6,-24,-67],
   [-6,-24,-69],
   [-6,-24,-70]]

private def chunk13 : List (List Int) :=
  [[-6,-24,-71],
   [-69,8,66,67,68,70,71],
   [-69,22,66,67,68,70,71],
   [-8,-22,-66],
   [-8,-22,-67],
   [-8,-22,-68],
   [-8,-22,-70],
   [-8,-22,-71],
   [-70,10,66,67,68,69,71],
   [-70,20,66,67,68,69,71],
   [-10,-20,-66],
   [-10,-20,-67],
   [-10,-20,-68],
   [-10,-20,-69],
   [-10,-20,-71],
   [-71,12,66,67,68,69,70],
   [-71,18,66,67,68,69,70],
   [-12,-18,-66],
   [-12,-18,-67],
   [-12,-18,-68],
   [-12,-18,-69],
   [-12,-18,-70],
   [-72,1],
   [-72,29]]

private def chunk14 : List (List Int) :=
  [[72,-1,-29],
   [-73,3],
   [-73,27],
   [73,-3,-27],
   [-74,5],
   [-74,25],
   [74,-5,-25],
   [-75,7],
   [-75,23],
   [75,-7,-23],
   [-76,9],
   [-76,21],
   [76,-9,-21],
   [-77,11],
   [-77,19],
   [77,-11,-19],
   [-72,2,73,74,75,76,77],
   [-72,30,73,74,75,76,77],
   [-2,-30,-73],
   [-2,-30,-74],
   [-2,-30,-75],
   [-2,-30,-76],
   [-2,-30,-77],
   [-73,4,72,74,75,76,77]]

private def chunk15 : List (List Int) :=
  [[-73,28,72,74,75,76,77],
   [-4,-28,-72],
   [-4,-28,-74],
   [-4,-28,-75],
   [-4,-28,-76],
   [-4,-28,-77],
   [-74,6,72,73,75,76,77],
   [-74,26,72,73,75,76,77],
   [-6,-26,-72],
   [-6,-26,-73],
   [-6,-26,-75],
   [-6,-26,-76],
   [-6,-26,-77],
   [-75,8,72,73,74,76,77],
   [-75,24,72,73,74,76,77],
   [-8,-24,-72],
   [-8,-24,-73],
   [-8,-24,-74],
   [-8,-24,-76],
   [-8,-24,-77],
   [-76,10,72,73,74,75,77],
   [-76,22,72,73,74,75,77],
   [-10,-22,-72],
   [-10,-22,-73]]

private def chunk16 : List (List Int) :=
  [[-10,-22,-74],
   [-10,-22,-75],
   [-10,-22,-77],
   [-77,12,72,73,74,75,76],
   [-77,20,72,73,74,75,76],
   [-12,-20,-72],
   [-12,-20,-73],
   [-12,-20,-74],
   [-12,-20,-75],
   [-12,-20,-76],
   [-78,1],
   [-78,31],
   [78,-1,-31],
   [-79,3],
   [-79,29],
   [79,-3,-29],
   [-80,5],
   [-80,27],
   [80,-5,-27],
   [-81,7],
   [-81,25],
   [81,-7,-25],
   [-82,9],
   [-82,23]]

private def chunk17 : List (List Int) :=
  [[82,-9,-23],
   [-83,11],
   [-83,21],
   [83,-11,-21],
   [-78,2,79,80,81,82,83],
   [-78,32,79,80,81,82,83],
   [-2,-32,-79],
   [-2,-32,-80],
   [-2,-32,-81],
   [-2,-32,-82],
   [-2,-32,-83],
   [-79,4,78,80,81,82,83],
   [-79,30,78,80,81,82,83],
   [-4,-30,-78],
   [-4,-30,-80],
   [-4,-30,-81],
   [-4,-30,-82],
   [-4,-30,-83],
   [-80,6,78,79,81,82,83],
   [-80,28,78,79,81,82,83],
   [-6,-28,-78],
   [-6,-28,-79],
   [-6,-28,-81],
   [-6,-28,-82]]

private def chunk18 : List (List Int) :=
  [[-6,-28,-83],
   [-81,8,78,79,80,82,83],
   [-81,26,78,79,80,82,83],
   [-8,-26,-78],
   [-8,-26,-79],
   [-8,-26,-80],
   [-8,-26,-82],
   [-8,-26,-83],
   [-82,10,78,79,80,81,83],
   [-82,24,78,79,80,81,83],
   [-10,-24,-78],
   [-10,-24,-79],
   [-10,-24,-80],
   [-10,-24,-81],
   [-10,-24,-83],
   [-83,12,78,79,80,81,82],
   [-83,22,78,79,80,81,82],
   [-12,-22,-78],
   [-12,-22,-79],
   [-12,-22,-80],
   [-12,-22,-81],
   [-12,-22,-82],
   [-84,3],
   [-84,31]]

private def chunk19 : List (List Int) :=
  [[84,-3,-31],
   [-85,5],
   [-85,29],
   [85,-5,-29],
   [-86,7],
   [-86,27],
   [86,-7,-27],
   [-87,9],
   [-87,25],
   [87,-9,-25],
   [-88,11],
   [-88,23],
   [88,-11,-23],
   [-84,4,85,86,87,88],
   [-84,32,85,86,87,88],
   [-4,-32,-85],
   [-4,-32,-86],
   [-4,-32,-87],
   [-4,-32,-88],
   [-85,6,84,86,87,88],
   [-85,30,84,86,87,88],
   [-6,-30,-84],
   [-6,-30,-86],
   [-6,-30,-87]]

private def chunk20 : List (List Int) :=
  [[-6,-30,-88],
   [-86,8,84,85,87,88],
   [-86,28,84,85,87,88],
   [-8,-28,-84],
   [-8,-28,-85],
   [-8,-28,-87],
   [-8,-28,-88],
   [-87,10,84,85,86,88],
   [-87,26,84,85,86,88],
   [-10,-26,-84],
   [-10,-26,-85],
   [-10,-26,-86],
   [-10,-26,-88],
   [-88,12,84,85,86,87],
   [-88,24,84,85,86,87],
   [-12,-24,-84],
   [-12,-24,-85],
   [-12,-24,-86],
   [-12,-24,-87],
   [-89,5],
   [-89,31],
   [89,-5,-31],
   [-90,7],
   [-90,29]]

private def chunk21 : List (List Int) :=
  [[90,-7,-29],
   [-91,9],
   [-91,27],
   [91,-9,-27],
   [-92,11],
   [-92,25],
   [92,-11,-25],
   [-89,6,90,91,92],
   [-89,32,90,91,92],
   [-6,-32,-90],
   [-6,-32,-91],
   [-6,-32,-92],
   [-90,8,89,91,92],
   [-90,30,89,91,92],
   [-8,-30,-89],
   [-8,-30,-91],
   [-8,-30,-92],
   [-91,10,89,90,92],
   [-91,28,89,90,92],
   [-10,-28,-89],
   [-10,-28,-90],
   [-10,-28,-92],
   [-92,12,89,90,91],
   [-92,26,89,90,91]]

private def chunk22 : List (List Int) :=
  [[-12,-26,-89],
   [-12,-26,-90],
   [-12,-26,-91],
   [-93,7],
   [-93,31],
   [93,-7,-31],
   [-94,9],
   [-94,29],
   [94,-9,-29],
   [-95,11],
   [-95,27],
   [95,-11,-27],
   [-93,8,94,95],
   [-93,32,94,95],
   [-8,-32,-94],
   [-8,-32,-95],
   [-94,10,93,95],
   [-94,30,93,95],
   [-10,-30,-93],
   [-10,-30,-95],
   [-95,12,93,94],
   [-95,28,93,94],
   [-12,-28,-93],
   [-12,-28,-94]]

private def chunk23 : List (List Int) :=
  [[-96,9],
   [-96,31],
   [96,-9,-31],
   [-97,11],
   [-97,29],
   [97,-11,-29],
   [-96,10,97],
   [-96,32,97],
   [-10,-32,-97],
   [-97,12,96],
   [-97,30,96],
   [-12,-30,-96],
   [-98,11],
   [-98,31],
   [98,-11,-31],
   [-98,12],
   [-98,32]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-2] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,3] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-4] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,5] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-6] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,7] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-8] := hm 1 6 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,9] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-10] := hm 1 9 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-12] := hm 1 12 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,34,35,36,37,38] := hm 1 14 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-1,-13] := hm 1 17 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,15] := hm 1 21 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-1,-15] := hm 1 22 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-3,-13] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-41] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,4,40] := hm 2 5 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-40] := hm 2 7 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,17] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-17] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,3] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-3,-15] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,5] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-5,-13] := hm 2 16 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-43] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-44] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,4,42,44] := hm 2 21 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,6,42,43] := hm 3 1 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-42] := hm 3 3 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-43] := hm 3 4 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,19] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-19] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,3] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,17] := hm 3 9 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,5] := hm 3 11 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-7,-13] := hm 3 16 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-46] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-47] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-48] := hm 3 21 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,8,45,46,47] := hm 4 8 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-45] := hm 4 10 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-46] := hm 4 11 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-47] := hm 4 12 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,21] := hm 4 14 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-21] := hm 4 15 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,3] := hm 4 16 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,5] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,17] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-5,-17] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,7] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,15] := hm 4 23 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-9,-13] := hm 5 3 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-50] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-51] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-52] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-53] := hm 5 9 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,10,49,50,51,52] := hm 6 4 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-49] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-50] := hm 6 7 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-51] := hm 6 8 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-52] := hm 6 9 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-23] := hm 6 12 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-5,-19] := hm 6 18 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-7,-17] := hm 6 21 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-9,-15] := hm 7 0 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-11,-13] := hm 7 3 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-55] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-56] := hm 7 7 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-57] := hm 7 8 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-58] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-59] := hm 7 10 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-59] := hm 7 17 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-59] := hm 8 0 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-59] := hm 8 7 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-59] := hm 8 14 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-54] := hm 8 17 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-55] := hm 8 18 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-56] := hm 8 19 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-57] := hm 8 20 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-58] := hm 8 21 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,25] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-1,-25] := hm 9 0 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,23] := hm 9 2 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,21] := hm 9 5 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,17] := hm 9 11 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-11,-15] := hm 9 15 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,26,61,62,63,64,65] := hm 9 17 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-62] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-63] := hm 9 20 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-64] := hm 9 21 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-65] := hm 9 22 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,6,60,61,63,64,65] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,22,60,61,63,64,65] := hm 10 7 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,8,60,61,62,64,65] := hm 10 13 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,20,60,61,62,64,65] := hm 10 14 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,10,60,61,62,63,65] := hm 10 20 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,18,60,61,62,63,65] := hm 10 21 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,16,60,61,62,63,64] := hm 11 4 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-60] := hm 11 5 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-62] := hm 11 7 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-63] := hm 11 8 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-64] := hm 11 9 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,27] := hm 11 11 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-1,-27] := hm 11 12 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,3] := hm 11 13 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,25] := hm 11 14 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,23] := hm 11 17 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,21] := hm 11 20 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,9] := hm 11 22 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,19] := hm 11 23 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,17] := hm 12 2 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-11,-17] := hm 12 3 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,28,67,68,69,70,71] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 12 6 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-69] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-70] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-71] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,4,66,68,69,70,71] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,26,66,68,69,70,71] := hm 12 12 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,66,67,68,70,71] := hm 13 1 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,22,66,67,68,70,71] := hm 13 2 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,10,66,67,68,69,71] := hm 13 8 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,20,66,67,68,69,71] := hm 13 9 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,18,66,67,68,69,70] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-66] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-67] := hm 13 18 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-69] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-70] := hm 13 21 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,29] := hm 13 23 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-1,-29] := hm 14 0 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,27] := hm 14 2 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,5] := hm 14 4 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-5,-25] := hm 14 6 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,23] := hm 14 8 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,21] := hm 14 11 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,19] := hm 14 14 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-11,-19] := hm 14 15 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,30,73,74,75,76,77] := hm 14 17 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-73] := hm 14 18 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 14 19 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-76] := hm 14 21 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-77] := hm 14 22 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,72,74,75,76,77] := hm 14 23 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,28,72,74,75,76,77] := hm 15 0 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,6,72,73,75,76,77] := hm 15 6 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,26,72,73,75,76,77] := hm 15 7 _ rfl

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,10,72,73,74,75,77] := hm 15 20 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,22,72,73,74,75,77] := hm 15 21 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,20,72,73,74,75,76] := hm 16 4 _ rfl

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-72] := hm 16 5 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-73] := hm 16 6 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-74] := hm 16 7 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-76] := hm 16 9 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-1,-31] := hm 16 12 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-3,-29] := hm 16 15 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-5,-27] := hm 16 18 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-7,-25] := hm 16 21 _ rfl

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,23] := hm 16 23 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-11,-21] := hm 17 3 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-79] := hm 17 6 _ rfl

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-80] := hm 17 7 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-81] := hm 17 8 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-83] := hm 17 10 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-78] := hm 17 13 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-78] := hm 17 20 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-78] := hm 18 3 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-3,-31] := hm 19 0 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,29] := hm 19 2 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,7] := hm 19 4 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,27] := hm 19 5 _ rfl

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-7,-27] := hm 19 6 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,9] := hm 19 7 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,25] := hm 19 8 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,23] := hm 19 11 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,4,85,86,87,88] := hm 19 13 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-85] := hm 19 15 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-86] := hm 19 16 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-87] := hm 19 17 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,6,84,86,87,88] := hm 19 19 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,30,84,86,87,88] := hm 19 20 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,8,84,85,87,88] := hm 20 1 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,28,84,85,87,88] := hm 20 2 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,10,84,85,86,88] := hm 20 7 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,26,84,85,86,88] := hm 20 8 _ rfl

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,5] := hm 20 19 _ rfl

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-5,-31] := hm 20 21 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,29] := hm 20 23 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-7,-29] := hm 21 0 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,27] := hm 21 2 _ rfl

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-9,-27] := hm 21 3 _ rfl

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,25] := hm 21 5 _ rfl

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-11,-25] := hm 21 6 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,6,90,91,92] := hm 21 7 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-90] := hm 21 9 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-91] := hm 21 10 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-92] := hm 21 11 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,28,89,90,92] := hm 21 18 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-89] := hm 22 0 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-90] := hm 22 1 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-91] := hm 22 2 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-7,-31] := hm 22 5 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,29] := hm 22 7 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,27] := hm 22 10 _ rfl

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-11,-27] := hm 22 11 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,8,94,95] := hm 22 12 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-94] := hm 22 14 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-95] := hm 22 15 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-93] := hm 22 22 _ rfl

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-94] := hm 22 23 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,9] := hm 23 0 _ rfl

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-9,-31] := hm 23 2 _ rfl

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,29] := hm 23 4 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-11,-29] := hm 23 5 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,10,97] := hm 23 6 _ rfl

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-97] := hm 23 8 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,30,96] := hm 23 10 _ rfl

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-96] := hm 23 11 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-11,-31] := hm 23 14 _ rfl

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h9 hm _s0 v0

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h18 hm _s0 v0

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h22 hm v0 _s0

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h37 hm v0 _s0

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,35,36,37] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 32 := fun arg => h574 hm arg
  have _s1 : ¬p 37 := fun arg => h575 hm arg
  exact h39 hm _s0 v0 v1 v2 v3 _s1

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h570 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h572 hm arg)
  exact h42 hm v0 _s0 _s1

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h570 hm arg)
  exact h47 hm v0 _s0 v1

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h572 hm arg)
  exact h50 hm v0 v1 _s0

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h53 hm _s0 v0 v1

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h56 hm v0 _s0 v1

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h570 hm arg)
  exact h59 hm v0 _s0 v1

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h572 hm arg)
  exact h65 hm v0 v1 _s0

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h68 hm _s0 v0 v1

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h69 hm _s0 v0 v1

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h76 hm v0 _s0 v1

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-43] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h77 hm v0 _s0 v1

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h570 hm arg)
  exact h80 hm v0 _s0 v1

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h572 hm arg)
  exact h89 hm v0 v1 _s0

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h92 hm _s0 v0 v1

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h93 hm _s0 v0 v1

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h94 hm _s0 v0 v1

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-45] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h107 hm v0 _s0 v1

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-46] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h108 hm v0 _s0 v1

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-47] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h109 hm v0 _s0 v1

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h570 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h572 hm arg)
  exact h124 hm v0 v1 _s0

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h127 hm _s0 v0 v1

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h128 hm _s0 v0 v1

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h129 hm _s0 v0 v1

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-49] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h151 hm v0 _s0 v1

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-50] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h152 hm v0 _s0 v1

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-51] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h153 hm v0 _s0 v1

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-52] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h154 hm v0 _s0 v1

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h570 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h571 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h572 hm arg)
  exact h172 hm v0 _s0 _s1

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h175 hm _s0 v0 v1

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h176 hm _s0 v0 v1

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h177 hm _s0 v0 v1

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h178 hm _s0 v0 v1

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 58 := Classical.byContradiction (fun arg => h607 hm arg)
  exact h179 hm _s0 v0 _s1

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 58 := Classical.byContradiction (fun arg => h607 hm arg)
  exact h186 hm v0 v1 _s0

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 58 := Classical.byContradiction (fun arg => h607 hm arg)
  exact h193 hm v0 v1 _s0

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 58 := Classical.byContradiction (fun arg => h607 hm arg)
  exact h200 hm v0 v1 _s0

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 58 := Classical.byContradiction (fun arg => h607 hm arg)
  exact h207 hm v0 v1 _s0

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h210 hm _s0 _s1 v0

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 53 := fun arg => h617 hm arg
  exact h606 hm _s0 v0

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h211 hm _s0 _s1 v0

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h212 hm _s0 _s1 v0

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h213 hm _s0 _s1 v0

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h214 hm _s0 _s1 v0

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h570 hm arg)
  exact h217 hm v0 _s0 v1

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h618 hm arg
  exact h219 hm v0 _s0

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h571 hm arg)
  exact h232 hm v0 _s0 v1

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,26,62,63,64,65] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 60 := fun arg => h624 hm arg
  exact h234 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h236 hm _s0 v0 v1

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h237 hm _s0 v0 v1

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h238 hm _s0 v0 v1

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h239 hm _s0 v0 v1

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,6,60,63,64,65] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 60 := fun arg => h624 hm arg
  exact h247 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,22,60,63,64,65] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 60 := fun arg => h624 hm arg
  exact h248 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,8,60,62,64,65] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 60 := fun arg => h624 hm arg
  exact h254 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,20,60,62,64,65] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 60 := fun arg => h624 hm arg
  exact h255 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,10,60,62,63,65] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 60 := fun arg => h624 hm arg
  exact h261 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,18,60,62,63,65] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 60 := fun arg => h624 hm arg
  exact h262 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,16,60,62,63,64] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 60 := fun arg => h624 hm arg
  exact h269 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-60] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h270 hm _s0 v0 v1

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-62] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h272 hm _s0 v0 v1

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-63] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h273 hm _s0 v0 v1

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-64] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h274 hm _s0 v0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h570 hm arg)
  exact h277 hm v0 _s0 v1

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h618 hm arg
  exact h282 hm v0 _s0

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h571 hm arg)
  exact h292 hm v0 _s0 v1

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,28,67,69,70,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 67 := fun arg => h643 hm arg
  exact h294 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h295 hm _s0 v0 v1

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h297 hm _s0 v0 v1

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h298 hm _s0 v0 v1

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h299 hm _s0 v0 v1

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,4,66,69,70,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 67 := fun arg => h643 hm arg
  exact h300 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,26,66,69,70,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 67 := fun arg => h643 hm arg
  exact h301 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,8,66,67,70,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 67 := fun arg => h643 hm arg
  exact h314 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,22,66,67,70,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 67 := fun arg => h643 hm arg
  exact h315 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,10,66,67,69,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 67 := fun arg => h643 hm arg
  exact h321 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,20,66,67,69,71] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 67 := fun arg => h643 hm arg
  exact h322 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,18,66,67,69,70] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 67 := fun arg => h643 hm arg
  exact h329 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-66] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-67] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-69] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h333 hm _s0 v0 v1

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-70] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h334 hm _s0 v0 v1

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h570 hm arg)
  exact h337 hm v0 _s0 v1

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h618 hm arg
  exact h345 hm v0 _s0

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h571 hm arg)
  exact h352 hm v0 _s0 v1

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,30,73,74,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h662 hm arg
  exact h354 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h355 hm _s0 v0 v1

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h356 hm _s0 v0 v1

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h358 hm _s0 v0 v1

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h359 hm _s0 v0 v1

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,4,72,74,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h662 hm arg
  exact h360 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,28,72,74,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h662 hm arg
  exact h361 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,6,72,73,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h662 hm arg
  exact h367 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,26,72,73,76,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h662 hm arg
  exact h368 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,10,72,73,74,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h662 hm arg
  exact h381 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,22,72,73,74,77] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h662 hm arg
  exact h382 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,20,72,73,74,76] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h662 hm arg
  exact h389 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-72] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h390 hm _s0 v0 v1

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-73] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h391 hm _s0 v0 v1

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-74] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h392 hm _s0 v0 v1

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-76] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h394 hm _s0 v0 v1

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h570 hm arg)
  have _s1 : p 30 := Classical.byContradiction (fun arg => h573 hm arg)
  exact h397 hm v0 _s0 _s1

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h618 hm arg
  exact h408 hm v0 _s0

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h571 hm arg)
  exact h412 hm v0 _s0 v1

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h415 hm _s0 _s1 v0

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h416 hm _s0 _s1 v0

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h417 hm _s0 _s1 v0

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h419 hm _s0 _s1 v0

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : ¬p 82 := fun arg => h686 hm arg
  exact h682 hm _s0 v0

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h687 hm arg
  exact h13 hm v0 _s0

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h687 hm arg
  exact h111 hm v0 _s0

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h687 hm arg
  exact h222 hm v0 _s0

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h687 hm arg
  exact h285 hm v0 _s0

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h687 hm arg
  exact h348 hm v0 _s0

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h680 hm arg)
  exact h422 hm v0 v1 _s0

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h680 hm arg)
  exact h429 hm v0 v1 _s0

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26] := by
  intro v0 v1
  have _s0 : p 77 := Classical.byContradiction (fun arg => h680 hm arg)
  exact h436 hm v0 v1 _s0

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-3] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h573 hm arg)
  exact h457 hm v0 v1 _s0

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h618 hm arg
  exact h468 hm v0 _s0

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,4,85,86,87] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 87 := fun arg => h697 hm arg
  exact h470 hm v0 v1 v2 v3 v4 _s0

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-85] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h472 hm v0 _s0 v1

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-86] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h473 hm v0 _s0 v1

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-87] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h474 hm v0 _s0 v1

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,6,84,86,87] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 87 := fun arg => h697 hm arg
  exact h476 hm v0 v1 v2 v3 v4 _s0

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,30,84,86,87] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 87 := fun arg => h697 hm arg
  exact h477 hm v0 v1 v2 v3 v4 _s0

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,8,84,85,87] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 87 := fun arg => h697 hm arg
  exact h482 hm v0 v1 v2 v3 v4 _s0

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,28,84,85,87] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 87 := fun arg => h697 hm arg
  exact h483 hm v0 v1 v2 v3 v4 _s0

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,10,84,85,86] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 87 := fun arg => h697 hm arg
  exact h488 hm v0 v1 v2 v3 v4 _s0

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,26,84,85,86] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 87 := fun arg => h697 hm arg
  exact h489 hm v0 v1 v2 v3 v4 _s0

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-5] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h573 hm arg)
  exact h502 hm v0 v1 _s0

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h571 hm arg)
  exact h511 hm v0 _s0 v1

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-90] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h514 hm v0 _s0 v1

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-91] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h515 hm v0 _s0 v1

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-92] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h516 hm v0 _s0 v1

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-89] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h529 hm _s0 v0 v1

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-90] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h530 hm _s0 v0 v1

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-91] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h531 hm _s0 v0 v1

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-7] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h573 hm arg)
  exact h534 hm v0 v1 _s0

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-27] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h571 hm arg)
  exact h540 hm v0 _s0 v1

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-94] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h543 hm v0 _s0 v1

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-95] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h544 hm v0 _s0 v1

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-93] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h551 hm _s0 v0 v1

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-94] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h552 hm _s0 v0 v1

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-9] := by
  intro v0 v1
  have _s0 : p 30 := Classical.byContradiction (fun arg => h573 hm arg)
  exact h555 hm v0 v1 _s0

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-29] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h571 hm arg)
  exact h558 hm v0 _s0 v1

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-97] := by
  intro v0 v1
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h561 hm v0 _s0 v1

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-96] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h564 hm _s0 v0 v1

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h571 hm arg)
  have _s1 : p 30 := Classical.byContradiction (fun arg => h573 hm arg)
  exact h567 hm v0 _s0 _s1

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,67] := by
  intro v0 v1
  have _s0 : ¬p 55 := fun arg => h620 hm arg
  have _s1 : ¬p 79 := fun arg => h684 hm arg
  have _s2 : ¬p 68 := fun arg => h691 hm arg
  have _s3 : p 4 := Classical.byContradiction (fun arg => h116 hm v0 arg)
  have _s4 : p 16 := Classical.byContradiction (fun arg => h117 hm v0 arg)
  have _s5 : p 43 := Classical.byContradiction (fun arg => h583 hm arg _s3)
  have _s6 : ¬p 18 := fun arg => h163 hm _s0 _s3 arg
  have _s7 : ¬p 26 := fun arg => h403 hm _s1 _s3 arg
  have _s8 : p 70 := Classical.byContradiction (fun arg => h644 hm arg _s4)
  have _s9 : ¬p 17 := fun arg => h585 hm arg _s5
  have _s10 : ¬p 69 := fun arg => h288 hm arg _s6
  have _s11 : ¬p 65 := fun arg => h276 hm arg _s7
  exact h656 hm _s8 _s9 _s11 v1 _s2 _s10

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17,-97] := by
  intro v0 v1
  have _s0 : ¬p 78 := fun arg => h683 hm arg
  have _s1 : ¬p 56 := fun arg => h621 hm arg
  have _s2 : ¬p 48 := fun arg => h689 hm arg
  have _s3 : p 28 := Classical.byContradiction (fun arg => h557 hm v1 arg)
  have _s4 : ¬p 2 := fun arg => h400 hm _s0 arg _s3
  have _s5 : ¬p 66 := fun arg => h278 hm arg _s4
  have _s6 : ¬p 50 := fun arg => h727 hm arg _s5
  have _s7 : ¬p 49 := fun arg => h113 hm arg _s4
  have _s8 : ¬p 33 := fun arg => h24 hm arg _s4
  have _s9 : ¬p 9 := fun arg => h724 hm arg v1
  have _s10 : ¬p 6 := fun arg => h166 hm _s1 arg v0
  have _s11 : ¬p 4 := fun arg => h118 hm _s6 arg v0
  have _s12 : ¬p 35 := fun arg => h30 hm arg _s10
  have _s13 : ¬p 51 := fun arg => h119 hm arg _s10
  have _s14 : ¬p 34 := fun arg => h27 hm arg _s11
  have _s15 : p 36 := Classical.byContradiction (fun arg => h576 hm _s8 _s14 _s12 arg)
  have _s16 : ¬p 52 := fun arg => h149 hm arg _s9 _s2 _s7 _s6 _s13
  have _s17 : p 8 := Classical.byContradiction (fun arg => h33 hm _s15 arg)
  exact h597 hm _s16 _s17

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,45,37,3] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 45 := fun arg => h81 hm arg v3
  have _s1 : ¬p 33 := fun arg => h24 hm arg v3
  have _s2 : ¬p 34 := fun arg => h27 hm arg v0
  have _s3 : ¬p 46 := fun arg => h84 hm arg v0
  have _s4 : p 35 := Classical.byContradiction (fun arg => h576 hm _s1 _s2 arg v2)
  have _s5 : p 6 := Classical.byContradiction (fun arg => h30 hm _s4 arg)
  have _s6 : ¬p 7 := fun arg => h31 hm _s4 arg
  have _s7 : p 47 := Classical.byContradiction (fun arg => h589 hm arg _s5)
  exact h105 hm _s7 _s6 v1 _s0 _s3

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9,-97] := by
  intro v0 v1
  have _s0 : ¬p 78 := fun arg => h683 hm arg
  have _s1 : ¬p 16 := fun arg => h728 hm arg v1
  have _s2 : ¬p 41 := fun arg => h58 hm arg _s1
  have _s3 : p 28 := Classical.byContradiction (fun arg => h557 hm v1 arg)
  have _s4 : ¬p 2 := fun arg => h400 hm _s0 arg _s3
  have _s5 : ¬p 42 := fun arg => h60 hm arg _s4
  have _s6 : ¬p 33 := fun arg => h24 hm arg _s4
  have _s7 : ¬p 36 := fun arg => h33 hm arg v0
  have _s8 : ¬p 95 := fun arg => h553 hm arg v0
  have _s9 : p 29 := Classical.byContradiction (fun arg => h563 hm v1 arg _s8)
  have _s10 : ¬p 76 := fun arg => h668 hm _s9 arg
  have _s11 : ¬p 18 := fun arg => h663 hm _s10 arg
  have _s12 : ¬p 44 := fun arg => h79 hm arg _s11
  have _s13 : p 4 := Classical.byContradiction (fun arg => h729 hm arg _s12 _s7 _s4)
  have _s14 : p 43 := Classical.byContradiction (fun arg => h583 hm arg _s13)
  have _s15 : p 5 := Classical.byContradiction (fun arg => h74 hm _s14 arg _s2 _s5)
  have _s16 : ¬p 34 := fun arg => h28 hm arg _s15
  have _s17 : ¬p 89 := fun arg => h710 hm _s15 arg
  have _s18 : p 35 := Classical.byContradiction (fun arg => h576 hm _s6 _s16 arg _s7)
  have _s19 : ¬p 6 := fun arg => h505 hm _s17 arg _s3
  exact h30 hm _s18 _s19

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 78 := fun arg => h683 hm arg
  have _s1 : ¬p 57 := fun arg => h622 hm arg
  have _s2 : ¬p 48 := fun arg => h689 hm arg
  have _s3 : p 28 := Classical.byContradiction (fun arg => h557 hm v0 arg)
  have _s4 : ¬p 9 := fun arg => h724 hm arg v0
  have _s5 : ¬p 2 := fun arg => h400 hm _s0 arg _s3
  have _s6 : ¬p 49 := fun arg => h113 hm arg _s5
  have _s7 : ¬p 66 := fun arg => h278 hm arg _s5
  have _s8 : ¬p 50 := fun arg => h727 hm arg _s7
  have _s9 : p 8 := Classical.byContradiction (fun arg => h730 hm arg v0)
  have _s10 : p 52 := Classical.byContradiction (fun arg => h597 hm arg _s9)
  have _s11 : ¬p 14 := fun arg => h169 hm _s1 _s9 arg
  have _s12 : p 51 := Classical.byContradiction (fun arg => h149 hm _s10 _s4 _s2 _s6 _s8 arg)
  exact h120 hm _s12 _s11

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 96 := fun arg => h731 hm arg
  exact h723 hm _s0 v0

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h732 hm arg
  exact h17 hm v0 _s0

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h732 hm arg
  exact h336 hm v0 _s0

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h732 hm arg
  exact h459 hm v0 _s0

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h732 hm arg
  exact h504 hm v0 _s0

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h732 hm arg
  exact h536 hm v0 _s0

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 96 := fun arg => h731 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h34 hm v0 arg
  have _s3 : p 95 := Classical.byContradiction (fun arg => h722 hm arg _s1)
  exact h559 hm _s3 _s2 _s0

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,95] := by
  intro v0 v1
  have _s0 : ¬p 93 := fun arg => h737 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s2 : ¬p 7 := fun arg => h31 hm v0 arg
  have _s3 : p 92 := Classical.byContradiction (fun arg => h716 hm arg _s1)
  exact h541 hm _s3 _s2 _s0 v1

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 55 := fun arg => h620 hm arg
  have _s1 : ¬p 79 := fun arg => h684 hm arg
  have _s2 : ¬p 75 := fun arg => h692 hm arg
  have _s3 : ¬p 71 := fun arg => h734 hm arg
  have _s4 : ¬p 89 := fun arg => h736 hm arg
  have _s5 : ¬p 36 := fun arg => h738 hm arg
  have _s6 : ¬p 84 := fun arg => h735 hm arg
  have _s7 : ¬p 18 := fun arg => h163 hm _s0 v0 arg
  have _s8 : ¬p 26 := fun arg => h403 hm _s1 v0 arg
  have _s9 : p 88 := Classical.byContradiction (fun arg => h708 hm arg v0)
  have _s10 : ¬p 76 := fun arg => h351 hm arg _s7
  have _s11 : ¬p 72 := fun arg => h339 hm arg _s8
  have _s12 : ¬p 85 := fun arg => h462 hm arg _s8
  have _s13 : ¬p 90 := fun arg => h507 hm arg _s8
  have _s14 : ¬p 94 := fun arg => h539 hm arg _s8
  have _s15 : ¬p 25 := fun arg => h713 hm arg _s9
  have _s16 : ¬p 73 := fun arg => h672 hm arg _s15 _s3 _s11 _s2 _s10
  have _s17 : ¬p 24 := fun arg => h343 hm _s16 v0 arg
  have _s18 : ¬p 86 := fun arg => h465 hm arg _s17
  have _s19 : ¬p 91 := fun arg => h510 hm arg _s17
  have _s20 : p 5 := Classical.byContradiction (fun arg => h512 hm _s9 arg _s4 _s13 _s19)
  have _s21 : ¬p 34 := fun arg => h28 hm arg _s20
  have _s22 : ¬p 35 := fun arg => h739 hm arg _s14
  have _s23 : p 33 := Classical.byContradiction (fun arg => h576 hm arg _s21 _s22 _s5)
  have _s24 : p 2 := Classical.byContradiction (fun arg => h24 hm _s23 arg)
  have _s25 : ¬p 3 := fun arg => h25 hm _s23 arg
  have _s26 : p 83 := Classical.byContradiction (fun arg => h696 hm arg _s24)
  exact h698 hm _s26 _s25 _s6 _s12 _s18

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h740 hm arg
  exact h3 hm v0 _s0

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h740 hm arg
  exact h27 hm v0 _s0

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h740 hm arg
  exact h63 hm v0 _s0

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h740 hm arg
  exact h84 hm v0 _s0

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h740 hm arg
  exact h116 hm v0 _s0

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h740 hm arg
  exact h341 hm v0 _s0

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h740 hm arg
  exact h500 hm v0 _s0

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 57 := fun arg => h622 hm arg
  have _s1 : ¬p 43 := fun arg => h743 hm arg
  have _s2 : ¬p 84 := fun arg => h735 hm arg
  have _s3 : ¬p 56 := fun arg => h621 hm arg
  have _s4 : p 2 := Classical.byContradiction (fun arg => h24 hm v0 arg)
  have _s5 : ¬p 3 := fun arg => h25 hm v0 arg
  have _s6 : p 40 := Classical.byContradiction (fun arg => h579 hm arg _s4)
  have _s7 : p 83 := Classical.byContradiction (fun arg => h696 hm arg _s4)
  have _s8 : p 39 := Classical.byContradiction (fun arg => h54 hm _s6 _s5 arg)
  have _s9 : p 14 := Classical.byContradiction (fun arg => h46 hm _s8 arg)
  have _s10 : ¬p 8 := fun arg => h169 hm _s0 arg _s9
  have _s11 : p 42 := Classical.byContradiction (fun arg => h62 hm arg _s4 _s9)
  have _s12 : ¬p 86 := fun arg => h464 hm arg _s10
  have _s13 : p 41 := Classical.byContradiction (fun arg => h70 hm _s11 _s5 arg _s1)
  have _s14 : p 85 := Classical.byContradiction (fun arg => h698 hm _s7 _s5 _s2 arg _s12)
  have _s15 : p 16 := Classical.byContradiction (fun arg => h58 hm _s13 arg)
  have _s16 : p 6 := Classical.byContradiction (fun arg => h461 hm _s14 arg)
  exact h166 hm _s3 _s16 _s15

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36] := by
  intro v0
  have _s0 : ¬p 33 := fun arg => h748 hm arg
  have _s1 : ¬p 36 := fun arg => h738 hm arg
  have _s2 : ¬p 34 := fun arg => h742 hm arg
  exact h576 hm _s0 _s2 v0 _s1

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h749 hm arg)
  exact h30 hm _s0 v0

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h749 hm arg)
  exact h31 hm _s0 v0

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95] := by
  intro v0
  have _s0 : p 35 := Classical.byContradiction (fun arg => h749 hm arg)
  exact h739 hm _s0 v0

private theorem h753 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h750 hm arg)
  exact h589 hm v0 _s0

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h750 hm arg)
  have _s1 : ¬p 56 := fun arg => h621 hm arg
  exact h166 hm _s1 _s0 v0

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h750 hm arg)
  have _s1 : ¬p 80 := fun arg => h685 hm arg
  exact h406 hm _s1 _s0 v0

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h750 hm arg)
  exact h716 hm v0 _s0

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 94 := Classical.byContradiction (fun arg => h752 hm arg)
  exact h539 hm _s0 v0

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h753 hm arg)
  exact h592 hm v0 _s0

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h754 hm arg
  exact h11 hm v0 _s0

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h754 hm arg
  exact h58 hm v0 _s0

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h754 hm arg
  exact h82 hm v0 _s0

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h754 hm arg
  exact h228 hm v0 _s0

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h754 hm arg
  exact h291 hm v0 _s0

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h755 hm arg
  exact h15 hm v0 _s0

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h755 hm arg
  exact h216 hm v0 _s0

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h755 hm arg
  exact h279 hm v0 _s0

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h755 hm arg
  exact h465 hm v0 _s0

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h755 hm arg
  exact h510 hm v0 _s0

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 92 := Classical.byContradiction (fun arg => h756 hm arg)
  exact h720 hm v0 _s0

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66] := by
  intro v0
  have _s0 : p 26 := Classical.byContradiction (fun arg => h757 hm arg)
  exact h642 hm v0 _s0

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86] := by
  intro v0
  have _s0 : p 26 := Classical.byContradiction (fun arg => h757 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h750 hm arg)
  exact h463 hm v0 _s1 _s0

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : ¬p 45 := fun arg => h761 hm arg
  have _s1 : ¬p 7 := fun arg => h751 hm arg
  have _s2 : p 47 := Classical.byContradiction (fun arg => h753 hm arg)
  have _s3 : ¬p 46 := fun arg => h744 hm arg
  exact h105 hm _s2 _s1 v0 _s0 _s3

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 91 := fun arg => h768 hm arg
  have _s1 : ¬p 27 := fun arg => h769 hm arg
  have _s2 : ¬p 88 := fun arg => h747 hm arg
  have _s3 : ¬p 89 := fun arg => h736 hm arg
  exact h523 hm v0 _s1 _s2 _s3 _s0

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70] := by
  intro v0
  have _s0 : p 65 := Classical.byContradiction (fun arg => h770 hm arg)
  have _s1 : ¬p 66 := fun arg => h766 hm arg
  have _s2 : ¬p 68 := fun arg => h691 hm arg
  have _s3 : ¬p 27 := fun arg => h769 hm arg
  have _s4 : ¬p 70 := fun arg => h763 hm arg
  exact h645 hm _s0 _s3 _s1 _s2 v0 _s4

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 85 := Classical.byContradiction (fun arg => h771 hm arg)
  exact h700 hm v0 _s0

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84] := by
  intro v0
  have _s0 : p 85 := Classical.byContradiction (fun arg => h771 hm arg)
  have _s1 : ¬p 7 := fun arg => h751 hm arg
  have _s2 : ¬p 84 := fun arg => h735 hm arg
  have _s3 : ¬p 86 := fun arg => h767 hm arg
  exact h704 hm _s0 _s1 v0 _s2 _s3

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h772 hm arg)
  exact h79 hm _s0 v0

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : ¬p 90 := fun arg => h773 hm arg
  have _s1 : p 26 := Classical.byContradiction (fun arg => h757 hm arg)
  exact h508 hm _s0 v0 _s1

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 69 := Classical.byContradiction (fun arg => h774 hm arg)
  have _s1 : ¬p 8 := fun arg => h778 hm arg
  exact h287 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h779 hm)

theorem decoded : (numeric data).relabel (decode 5 9) = specification 5 9 [] := by rfl

theorem covered : (specification 5 9 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 9) unsat

#print axioms covered

end Green28R06.Pair05x09

