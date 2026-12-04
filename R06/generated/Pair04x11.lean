import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x11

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
   [12],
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
   [35,36,37,38,39],
   [-40,1],
   [-40,11],
   [40,-1,-11],
   [-40,2],
   [-40,12],
   [-41,1],
   [-41,13],
   [41,-1,-13],
   [-42,3],
   [-42,11],
   [42,-3,-11]]

private def chunk2 : List (List Int) :=
  [[-41,2,42],
   [-41,14,42],
   [-2,-14,-42],
   [-42,4,41],
   [-42,12,41],
   [-4,-12,-41],
   [-43,1],
   [-43,15],
   [43,-1,-15],
   [-44,3],
   [-44,13],
   [44,-3,-13],
   [-45,5],
   [-45,11],
   [45,-5,-11],
   [-43,2,44,45],
   [-43,16,44,45],
   [-2,-16,-44],
   [-2,-16,-45],
   [-44,4,43,45],
   [-44,14,43,45],
   [-4,-14,-43],
   [-4,-14,-45],
   [-45,6,43,44]]

private def chunk3 : List (List Int) :=
  [[-45,12,43,44],
   [-6,-12,-43],
   [-6,-12,-44],
   [-46,1],
   [-46,17],
   [46,-1,-17],
   [-47,3],
   [-47,15],
   [47,-3,-15],
   [-48,5],
   [-48,13],
   [48,-5,-13],
   [-49,7],
   [-49,11],
   [49,-7,-11],
   [-46,2,47,48,49],
   [-46,18,47,48,49],
   [-2,-18,-47],
   [-2,-18,-48],
   [-2,-18,-49],
   [-47,4,46,48,49],
   [-47,16,46,48,49],
   [-4,-16,-46],
   [-4,-16,-48]]

private def chunk4 : List (List Int) :=
  [[-4,-16,-49],
   [-48,6,46,47,49],
   [-48,14,46,47,49],
   [-6,-14,-46],
   [-6,-14,-47],
   [-6,-14,-49],
   [-49,8,46,47,48],
   [-49,12,46,47,48],
   [-8,-12,-46],
   [-8,-12,-47],
   [-8,-12,-48],
   [-50,1],
   [-50,19],
   [50,-1,-19],
   [-51,3],
   [-51,17],
   [51,-3,-17],
   [-52,5],
   [-52,15],
   [52,-5,-15],
   [-53,7],
   [-53,13],
   [53,-7,-13],
   [-54,9]]

private def chunk5 : List (List Int) :=
  [[-54,11],
   [54,-9,-11],
   [-50,2,51,52,53,54],
   [-50,20,51,52,53,54],
   [-2,-20,-51],
   [-2,-20,-52],
   [-2,-20,-53],
   [-2,-20,-54],
   [-51,4,50,52,53,54],
   [-51,18,50,52,53,54],
   [-4,-18,-50],
   [-4,-18,-52],
   [-4,-18,-53],
   [-4,-18,-54],
   [-52,6,50,51,53,54],
   [-52,16,50,51,53,54],
   [-6,-16,-50],
   [-6,-16,-51],
   [-6,-16,-53],
   [-6,-16,-54],
   [-53,8,50,51,52,54],
   [-53,14,50,51,52,54],
   [-8,-14,-50],
   [-8,-14,-51]]

private def chunk6 : List (List Int) :=
  [[-8,-14,-52],
   [-8,-14,-54],
   [-54,10,50,51,52,53],
   [-54,12,50,51,52,53],
   [-10,-12,-50],
   [-10,-12,-51],
   [-10,-12,-52],
   [-10,-12,-53],
   [-55,1],
   [-55,21],
   [55,-1,-21],
   [-56,3],
   [-56,19],
   [56,-3,-19],
   [-57,5],
   [-57,17],
   [57,-5,-17],
   [-58,7],
   [-58,15],
   [58,-7,-15],
   [-59,9],
   [-59,13],
   [59,-9,-13],
   [-55,2,56,57,58,59]]

private def chunk7 : List (List Int) :=
  [[-55,22,56,57,58,59],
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
   [-6,-18,-58],
   [-6,-18,-59],
   [-58,8,55,56,57,59],
   [-58,16,55,56,57,59],
   [-8,-16,-55],
   [-8,-16,-56],
   [-8,-16,-57],
   [-8,-16,-59],
   [-59,10,55,56,57,58]]

private def chunk8 : List (List Int) :=
  [[-59,14,55,56,57,58],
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
   [-63,17],
   [63,-7,-17],
   [-64,9],
   [-64,15],
   [64,-9,-15],
   [-60,2,61,62,63,64],
   [-60,24,61,62,63,64],
   [-2,-24,-61],
   [-2,-24,-62]]

private def chunk9 : List (List Int) :=
  [[-2,-24,-63],
   [-2,-24,-64],
   [-61,4,60,62,63,64],
   [-61,22,60,62,63,64],
   [-4,-22,-60],
   [-4,-22,-62],
   [-4,-22,-63],
   [-4,-22,-64],
   [-62,6,60,61,63,64],
   [-62,20,60,61,63,64],
   [-6,-20,-60],
   [-6,-20,-61],
   [-6,-20,-63],
   [-6,-20,-64],
   [-63,8,60,61,62,64],
   [-63,18,60,61,62,64],
   [-8,-18,-60],
   [-8,-18,-61],
   [-8,-18,-62],
   [-8,-18,-64],
   [-64,10,60,61,62,63],
   [-64,16,60,61,62,63],
   [-10,-16,-60],
   [-10,-16,-61]]

private def chunk10 : List (List Int) :=
  [[-10,-16,-62],
   [-10,-16,-63],
   [-65,1],
   [-65,25],
   [65,-1,-25],
   [-66,3],
   [-66,23],
   [66,-3,-23],
   [-67,5],
   [-67,21],
   [67,-5,-21],
   [-68,7],
   [-68,19],
   [68,-7,-19],
   [-69,9],
   [-69,17],
   [69,-9,-17],
   [-65,2,66,67,68,69],
   [-65,26,66,67,68,69],
   [-2,-26,-66],
   [-2,-26,-67],
   [-2,-26,-68],
   [-2,-26,-69],
   [-66,4,65,67,68,69]]

private def chunk11 : List (List Int) :=
  [[-66,24,65,67,68,69],
   [-4,-24,-65],
   [-4,-24,-67],
   [-4,-24,-68],
   [-4,-24,-69],
   [-67,6,65,66,68,69],
   [-67,22,65,66,68,69],
   [-6,-22,-65],
   [-6,-22,-66],
   [-6,-22,-68],
   [-6,-22,-69],
   [-68,8,65,66,67,69],
   [-68,20,65,66,67,69],
   [-8,-20,-65],
   [-8,-20,-66],
   [-8,-20,-67],
   [-8,-20,-69],
   [-69,10,65,66,67,68],
   [-69,18,65,66,67,68],
   [-10,-18,-65],
   [-10,-18,-66],
   [-10,-18,-67],
   [-10,-18,-68],
   [-70,1]]

private def chunk12 : List (List Int) :=
  [[-70,27],
   [70,-1,-27],
   [-71,3],
   [-71,25],
   [71,-3,-25],
   [-72,5],
   [-72,23],
   [72,-5,-23],
   [-73,7],
   [-73,21],
   [73,-7,-21],
   [-74,9],
   [-74,19],
   [74,-9,-19],
   [-70,2,71,72,73,74],
   [-70,28,71,72,73,74],
   [-2,-28,-71],
   [-2,-28,-72],
   [-2,-28,-73],
   [-2,-28,-74],
   [-71,4,70,72,73,74],
   [-71,26,70,72,73,74],
   [-4,-26,-70],
   [-4,-26,-72]]

private def chunk13 : List (List Int) :=
  [[-4,-26,-73],
   [-4,-26,-74],
   [-72,6,70,71,73,74],
   [-72,24,70,71,73,74],
   [-6,-24,-70],
   [-6,-24,-71],
   [-6,-24,-73],
   [-6,-24,-74],
   [-73,8,70,71,72,74],
   [-73,22,70,71,72,74],
   [-8,-22,-70],
   [-8,-22,-71],
   [-8,-22,-72],
   [-8,-22,-74],
   [-74,10,70,71,72,73],
   [-74,20,70,71,72,73],
   [-10,-20,-70],
   [-10,-20,-71],
   [-10,-20,-72],
   [-10,-20,-73],
   [-75,1],
   [-75,29],
   [75,-1,-29],
   [-76,3]]

private def chunk14 : List (List Int) :=
  [[-76,27],
   [76,-3,-27],
   [-77,5],
   [-77,25],
   [77,-5,-25],
   [-78,7],
   [-78,23],
   [78,-7,-23],
   [-79,9],
   [-79,21],
   [79,-9,-21],
   [-75,2,76,77,78,79],
   [-75,30,76,77,78,79],
   [-2,-30,-76],
   [-2,-30,-77],
   [-2,-30,-78],
   [-2,-30,-79],
   [-76,4,75,77,78,79],
   [-76,28,75,77,78,79],
   [-4,-28,-75],
   [-4,-28,-77],
   [-4,-28,-78],
   [-4,-28,-79],
   [-77,6,75,76,78,79]]

private def chunk15 : List (List Int) :=
  [[-77,26,75,76,78,79],
   [-6,-26,-75],
   [-6,-26,-76],
   [-6,-26,-78],
   [-6,-26,-79],
   [-78,8,75,76,77,79],
   [-78,24,75,76,77,79],
   [-8,-24,-75],
   [-8,-24,-76],
   [-8,-24,-77],
   [-8,-24,-79],
   [-79,10,75,76,77,78],
   [-79,22,75,76,77,78],
   [-10,-22,-75],
   [-10,-22,-76],
   [-10,-22,-77],
   [-10,-22,-78],
   [-80,1],
   [-80,31],
   [80,-1,-31],
   [-81,3],
   [-81,29],
   [81,-3,-29],
   [-82,5]]

private def chunk16 : List (List Int) :=
  [[-82,27],
   [82,-5,-27],
   [-83,7],
   [-83,25],
   [83,-7,-25],
   [-84,9],
   [-84,23],
   [84,-9,-23],
   [-80,2,81,82,83,84],
   [-80,32,81,82,83,84],
   [-2,-32,-81],
   [-2,-32,-82],
   [-2,-32,-83],
   [-2,-32,-84],
   [-81,4,80,82,83,84],
   [-81,30,80,82,83,84],
   [-4,-30,-80],
   [-4,-30,-82],
   [-4,-30,-83],
   [-4,-30,-84],
   [-82,6,80,81,83,84],
   [-82,28,80,81,83,84],
   [-6,-28,-80],
   [-6,-28,-81]]

private def chunk17 : List (List Int) :=
  [[-6,-28,-83],
   [-6,-28,-84],
   [-83,8,80,81,82,84],
   [-83,26,80,81,82,84],
   [-8,-26,-80],
   [-8,-26,-81],
   [-8,-26,-82],
   [-8,-26,-84],
   [-84,10,80,81,82,83],
   [-84,24,80,81,82,83],
   [-10,-24,-80],
   [-10,-24,-81],
   [-10,-24,-82],
   [-10,-24,-83],
   [-85,1],
   [-85,33],
   [85,-1,-33],
   [-86,3],
   [-86,31],
   [86,-3,-31],
   [-87,5],
   [-87,29],
   [87,-5,-29],
   [-88,7]]

private def chunk18 : List (List Int) :=
  [[-88,27],
   [88,-7,-27],
   [-89,9],
   [-89,25],
   [89,-9,-25],
   [-85,2,86,87,88,89],
   [-85,34,86,87,88,89],
   [-2,-34,-86],
   [-2,-34,-87],
   [-2,-34,-88],
   [-2,-34,-89],
   [-86,4,85,87,88,89],
   [-86,32,85,87,88,89],
   [-4,-32,-85],
   [-4,-32,-87],
   [-4,-32,-88],
   [-4,-32,-89],
   [-87,6,85,86,88,89],
   [-87,30,85,86,88,89],
   [-6,-30,-85],
   [-6,-30,-86],
   [-6,-30,-88],
   [-6,-30,-89],
   [-88,8,85,86,87,89]]

private def chunk19 : List (List Int) :=
  [[-88,28,85,86,87,89],
   [-8,-28,-85],
   [-8,-28,-86],
   [-8,-28,-87],
   [-8,-28,-89],
   [-89,10,85,86,87,88],
   [-89,26,85,86,87,88],
   [-10,-26,-85],
   [-10,-26,-86],
   [-10,-26,-87],
   [-10,-26,-88],
   [-90,3],
   [-90,33],
   [90,-3,-33],
   [-91,5],
   [-91,31],
   [91,-5,-31],
   [-92,7],
   [-92,29],
   [92,-7,-29],
   [-93,9],
   [-93,27],
   [93,-9,-27],
   [-90,4,91,92,93]]

private def chunk20 : List (List Int) :=
  [[-90,34,91,92,93],
   [-4,-34,-91],
   [-4,-34,-92],
   [-4,-34,-93],
   [-91,6,90,92,93],
   [-91,32,90,92,93],
   [-6,-32,-90],
   [-6,-32,-92],
   [-6,-32,-93],
   [-92,8,90,91,93],
   [-92,30,90,91,93],
   [-8,-30,-90],
   [-8,-30,-91],
   [-8,-30,-93],
   [-93,10,90,91,92],
   [-93,28,90,91,92],
   [-10,-28,-90],
   [-10,-28,-91],
   [-10,-28,-92],
   [-94,5],
   [-94,33],
   [94,-5,-33],
   [-95,7],
   [-95,31]]

private def chunk21 : List (List Int) :=
  [[95,-7,-31],
   [-96,9],
   [-96,29],
   [96,-9,-29],
   [-94,6,95,96],
   [-94,34,95,96],
   [-6,-34,-95],
   [-6,-34,-96],
   [-95,8,94,96],
   [-95,32,94,96],
   [-8,-32,-94],
   [-8,-32,-96],
   [-96,10,94,95],
   [-96,30,94,95],
   [-10,-30,-94],
   [-10,-30,-95],
   [-97,7],
   [-97,33],
   [97,-7,-33],
   [-98,9],
   [-98,31],
   [98,-9,-31],
   [-97,8,98],
   [-97,34,98]]

private def chunk22 : List (List Int) :=
  [[-8,-34,-98],
   [-98,10,97],
   [-98,32,97],
   [-10,-32,-97],
   [-99,9],
   [-99,33],
   [99,-9,-33],
   [-99,10],
   [-99,34]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,33] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-2] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,3] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-4] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,5] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-6] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,7] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-8] := hm 1 7 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-10] := hm 1 10 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,36,37,38,39] := hm 1 12 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-1,-11] := hm 1 15 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,13] := hm 1 19 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-13] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-3,-11] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-42] := hm 2 2 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,4,41] := hm 2 3 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-41] := hm 2 5 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,15] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-1,-15] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,3] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,13] := hm 2 10 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-5,-11] := hm 2 14 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-44] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-45] := hm 2 18 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,6,43,44] := hm 2 23 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-43] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-44] := hm 3 2 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,17] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-1,-17] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,3] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,15] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-3,-15] := hm 3 8 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,13] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-5,-13] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,7] := hm 3 12 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-7,-11] := hm 3 14 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-47] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-48] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-49] := hm 3 19 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,14,46,47,49] := hm 4 2 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,8,46,47,48] := hm 4 6 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-46] := hm 4 8 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-47] := hm 4 9 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-48] := hm 4 10 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-19] := hm 4 13 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-17] := hm 4 16 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5,-15] := hm 4 19 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-7,-13] := hm 4 22 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-9,-11] := hm 5 1 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-51] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-52] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-53] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-54] := hm 5 7 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-54] := hm 5 13 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-54] := hm 5 19 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-54] := hm 6 1 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-50] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-51] := hm 6 5 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-52] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-53] := hm 6 7 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-21] := hm 6 10 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,19] := hm 6 12 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,17] := hm 6 15 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,15] := hm 6 18 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,13] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-9,-13] := hm 6 22 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,22,56,57,58,59] := hm 7 0 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-57] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-58] := hm 7 3 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-59] := hm 7 4 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,6,55,56,58,59] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,18,55,56,58,59] := hm 7 12 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,8,55,56,57,59] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,16,55,56,57,59] := hm 7 18 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,14,55,56,57,58] := hm 8 0 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-55] := hm 8 1 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-57] := hm 8 3 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-58] := hm 8 4 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-1,-23] := hm 8 7 _ rfl

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,19] := hm 8 12 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,17] := hm 8 15 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,15] := hm 8 18 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-9,-15] := hm 8 19 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,24,61,62,63,64] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-61] := hm 8 22 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-63] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-64] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,4,60,62,63,64] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,22,60,62,63,64] := hm 9 3 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,8,60,61,62,64] := hm 9 14 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,18,60,61,62,64] := hm 9 15 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,16,60,61,62,63] := hm 9 21 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-60] := hm 9 22 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-61] := hm 9 23 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-63] := hm 10 1 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,25] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-1,-25] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,3] := hm 10 5 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,5] := hm 10 8 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,19] := hm 10 12 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,17] := hm 10 15 _ rfl

private theorem h257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-9,-17] := hm 10 16 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,26,66,67,68,69] := hm 10 18 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-66] := hm 10 19 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-67] := hm 10 20 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-69] := hm 10 22 _ rfl

private theorem h264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,4,65,67,68,69] := hm 10 23 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,24,65,67,68,69] := hm 11 0 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,6,65,66,68,69] := hm 11 5 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,65,66,68,69] := hm 11 6 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,65,66,67,68] := hm 11 18 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-65] := hm 11 19 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-66] := hm 11 20 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-67] := hm 11 21 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,27] := hm 12 0 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-1,-27] := hm 12 1 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,25] := hm 12 3 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,5] := hm 12 5 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,7] := hm 12 8 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,19] := hm 12 12 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,28,71,72,73,74] := hm 12 15 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-71] := hm 12 16 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-72] := hm 12 17 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-73] := hm 12 18 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,4,70,72,73,74] := hm 12 20 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,26,70,72,73,74] := hm 12 21 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,6,70,71,73,74] := hm 13 2 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,24,70,71,73,74] := hm 13 3 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,8,70,71,72,74] := hm 13 8 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,22,70,71,72,74] := hm 13 9 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,29] := hm 13 21 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-1,-29] := hm 13 22 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,27] := hm 14 0 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,25] := hm 14 3 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-9,-21] := hm 14 10 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-76] := hm 14 13 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-77] := hm 14 14 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-78] := hm 14 15 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-79] := hm 14 16 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-75] := hm 15 13 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-76] := hm 15 14 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-77] := hm 15 15 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-78] := hm 15 16 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,31] := hm 15 18 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-1,-31] := hm 15 19 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,29] := hm 15 21 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,27] := hm 16 0 _ rfl

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,25] := hm 16 3 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-9,-23] := hm 16 7 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-81] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-82] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-83] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-84] := hm 16 13 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-80] := hm 17 10 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-81] := hm 17 11 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-82] := hm 17 12 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-83] := hm 17 13 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-1,-33] := hm 17 16 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-3,-31] := hm 17 19 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-5,-29] := hm 17 22 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-7,-27] := hm 18 1 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-9,-25] := hm 18 4 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-86] := hm 18 7 _ rfl

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-87] := hm 18 8 _ rfl

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-88] := hm 18 9 _ rfl

private theorem h443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-89] := hm 18 10 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32,-85] := hm 18 13 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30,-85] := hm 18 19 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-85] := hm 19 1 _ rfl

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-3,-33] := hm 19 13 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,31] := hm 19 15 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,7] := hm 19 17 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-7,-29] := hm 19 19 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,27] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-9,-27] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,4,91,92,93] := hm 19 23 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-91] := hm 20 1 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-92] := hm 20 2 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-93] := hm 20 3 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-90] := hm 20 11 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-90] := hm 20 16 _ rfl

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-91] := hm 20 17 _ rfl

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-92] := hm 20 18 _ rfl

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-5,-33] := hm 20 21 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,31] := hm 20 23 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-7,-31] := hm 21 0 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,29] := hm 21 2 _ rfl

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-9,-29] := hm 21 3 _ rfl

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,6,95,96] := hm 21 4 _ rfl

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-95] := hm 21 6 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-96] := hm 21 7 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-94] := hm 21 14 _ rfl

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-95] := hm 21 15 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-7,-33] := hm 21 18 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,31] := hm 21 20 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-9,-31] := hm 21 21 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,8,98] := hm 21 22 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-98] := hm 22 0 _ rfl

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-97] := hm 22 3 _ rfl

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-9,-33] := hm 22 6 _ rfl

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h8 hm _s0 v0

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h19 hm _s0 v0

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h23 hm v0 _s0

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h35 hm v0 _s0

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,37,38] := by
  intro v0 v1 v2
  have _s0 : ¬p 34 := fun arg => h542 hm arg
  have _s1 : ¬p 38 := fun arg => h543 hm arg
  exact h37 hm _s0 v0 v1 v2 _s1

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h540 hm arg)
  exact h40 hm v0 _s0 _s1

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h45 hm v0 _s0 v1

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h540 hm arg)
  exact h48 hm v0 v1 _s0

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h51 hm _s0 v0 v1

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-41] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h54 hm v0 _s0 v1

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h57 hm v0 _s0 v1

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h540 hm arg)
  exact h63 hm v0 v1 _s0

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h66 hm _s0 v0 v1

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h67 hm _s0 v0 v1

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-43] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h74 hm v0 _s0 v1

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h75 hm v0 _s0 v1

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h78 hm v0 _s0 v1

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h540 hm arg)
  exact h87 hm v0 v1 _s0

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h90 hm _s0 v0 v1

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h91 hm _s0 v0 v1

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h92 hm _s0 v0 v1

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-46] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h105 hm v0 _s0 v1

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-47] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h106 hm v0 _s0 v1

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-48] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h107 hm v0 _s0 v1

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h540 hm arg)
  exact h122 hm v0 _s0 _s1

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h125 hm _s0 v0 v1

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h126 hm _s0 v0 v1

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h127 hm _s0 v0 v1

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 53 := Classical.byContradiction (fun arg => h565 hm arg)
  exact h128 hm _s0 v0 _s1

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 53 := Classical.byContradiction (fun arg => h565 hm arg)
  exact h134 hm v0 v1 _s0

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 53 := Classical.byContradiction (fun arg => h565 hm arg)
  exact h140 hm v0 v1 _s0

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 53 := Classical.byContradiction (fun arg => h565 hm arg)
  exact h146 hm v0 v1 _s0

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h149 hm _s0 _s1 v0

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 49 := fun arg => h573 hm arg
  exact h564 hm _s0 v0

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h150 hm _s0 _s1 v0

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h151 hm _s0 _s1 v0

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h152 hm _s0 _s1 v0

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h155 hm v0 _s0 v1

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h574 hm arg
  exact h157 hm v0 _s0

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  exact h167 hm v0 _s0 v1

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,22,57,58,59] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h579 hm arg
  exact h169 hm v0 v1 _s0 v2 v3 v4

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h171 hm _s0 v0 v1

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h172 hm _s0 v0 v1

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h173 hm _s0 v0 v1

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,6,55,58,59] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h579 hm arg
  exact h180 hm v0 v1 v2 _s0 v3 v4

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,18,55,58,59] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h579 hm arg
  exact h181 hm v0 v1 v2 _s0 v3 v4

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,8,55,57,59] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h579 hm arg
  exact h186 hm v0 v1 v2 _s0 v3 v4

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,16,55,57,59] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h579 hm arg
  exact h187 hm v0 v1 v2 _s0 v3 v4

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,14,55,57,58] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 55 := fun arg => h579 hm arg
  exact h193 hm v0 v1 v2 _s0 v3 v4

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-55] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h194 hm _s0 v0 v1

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-57] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h196 hm _s0 v0 v1

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-58] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h197 hm _s0 v0 v1

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h200 hm v0 _s0 v1

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h574 hm arg
  exact h205 hm v0 _s0

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  exact h212 hm v0 _s0 v1

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,24,61,63,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h594 hm arg
  exact h214 hm v0 v1 v2 _s0 v3 v4

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h215 hm _s0 v0 v1

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h217 hm _s0 v0 v1

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h218 hm _s0 v0 v1

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,4,60,63,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h594 hm arg
  exact h219 hm v0 v1 v2 _s0 v3 v4

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,22,60,63,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h594 hm arg
  exact h220 hm v0 v1 v2 _s0 v3 v4

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,8,60,61,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h594 hm arg
  exact h231 hm v0 v1 v2 v3 _s0 v4

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,18,60,61,64] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h594 hm arg
  exact h232 hm v0 v1 v2 v3 _s0 v4

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,16,60,61,63] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 61 := fun arg => h594 hm arg
  exact h238 hm v0 v1 v2 v3 _s0 v4

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-60] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h239 hm _s0 v0 v1

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-61] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h240 hm _s0 v0 v1

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-63] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h242 hm _s0 v0 v1

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h245 hm v0 _s0 v1

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h574 hm arg
  exact h253 hm v0 _s0

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  exact h257 hm v0 _s0 v1

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,26,66,67,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h609 hm arg
  exact h259 hm v0 v1 v2 v3 _s0 v4

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h260 hm _s0 v0 v1

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h261 hm _s0 v0 v1

private theorem h614 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h263 hm _s0 v0 v1

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,4,65,67,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h609 hm arg
  exact h264 hm v0 v1 v2 v3 _s0 v4

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,24,65,67,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h609 hm arg
  exact h265 hm v0 v1 v2 v3 _s0 v4

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,6,65,66,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h609 hm arg
  exact h270 hm v0 v1 v2 v3 _s0 v4

private theorem h618 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,65,66,69] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h609 hm arg
  exact h271 hm v0 v1 v2 v3 _s0 v4

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,18,65,66,67] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 67 := fun arg => h609 hm arg
  exact h283 hm v0 v1 v2 v3 v4 _s0

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-65] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h284 hm _s0 v0 v1

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-66] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h285 hm _s0 v0 v1

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-67] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h286 hm _s0 v0 v1

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h290 hm v0 _s0 v1

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h574 hm arg
  exact h301 hm v0 _s0

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,28,71,72,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h624 hm arg
  exact h304 hm v0 v1 v2 v3 v4 _s0

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h305 hm _s0 v0 v1

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h306 hm _s0 v0 v1

private theorem h628 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h307 hm _s0 v0 v1

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,4,70,72,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h624 hm arg
  exact h309 hm v0 v1 v2 v3 v4 _s0

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,26,70,72,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h624 hm arg
  exact h310 hm v0 v1 v2 v3 v4 _s0

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,6,70,71,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h624 hm arg
  exact h315 hm v0 v1 v2 v3 v4 _s0

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,24,70,71,73] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h624 hm arg
  exact h316 hm v0 v1 v2 v3 v4 _s0

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,8,70,71,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h624 hm arg
  exact h321 hm v0 v1 v2 v3 v4 _s0

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,22,70,71,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 73 := fun arg => h624 hm arg
  exact h322 hm v0 v1 v2 v3 v4 _s0

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h335 hm v0 _s0 v1

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  exact h347 hm v0 _s0 v1

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h350 hm _s0 v0 v1

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h351 hm _s0 v0 v1

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h352 hm _s0 v0 v1

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h353 hm _s0 v0 v1

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-75] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h374 hm _s0 v0 v1

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-76] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h375 hm _s0 v0 v1

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-77] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h376 hm _s0 v0 v1

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-78] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h377 hm _s0 v0 v1

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  exact h380 hm v0 _s0 v1

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-23] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  exact h392 hm v0 _s0 v1

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h395 hm _s0 v0 v1

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h396 hm _s0 v0 v1

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h397 hm _s0 v0 v1

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h398 hm _s0 v0 v1

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-80] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h419 hm _s0 v0 v1

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-81] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h420 hm _s0 v0 v1

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-82] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h421 hm _s0 v0 v1

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-83] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h422 hm _s0 v0 v1

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h538 hm arg)
  have _s1 : p 32 := Classical.byContradiction (fun arg => h541 hm arg)
  exact h425 hm v0 _s0 _s1

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-25] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  exact h437 hm v0 _s0 v1

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h440 hm _s0 _s1 v0

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h441 hm _s0 _s1 v0

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h442 hm _s0 _s1 v0

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h443 hm _s0 _s1 v0

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : ¬p 88 := fun arg => h660 hm arg
  exact h656 hm _s0 v0

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h661 hm arg
  exact h15 hm v0 _s0

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h661 hm arg
  exact h244 hm v0 _s0

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h661 hm arg
  exact h292 hm v0 _s0

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h661 hm arg
  exact h340 hm v0 _s0

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h661 hm arg
  exact h388 hm v0 _s0

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32] := by
  intro v0 v1
  have _s0 : p 84 := Classical.byContradiction (fun arg => h655 hm arg)
  exact h446 hm v0 v1 _s0

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-30] := by
  intro v0 v1
  have _s0 : p 84 := Classical.byContradiction (fun arg => h655 hm arg)
  exact h452 hm v0 v1 _s0

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28] := by
  intro v0 v1
  have _s0 : p 84 := Classical.byContradiction (fun arg => h655 hm arg)
  exact h458 hm v0 v1 _s0

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-3] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h541 hm arg)
  exact h470 hm v0 v1 _s0

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-27] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  exact h479 hm v0 _s0 v1

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-91] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h482 hm v0 _s0 v1

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-92] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h483 hm v0 _s0 v1

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-93] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h484 hm v0 _s0 v1

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-90] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h497 hm _s0 v0 v1

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-91] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h498 hm _s0 v0 v1

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-92] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h499 hm _s0 v0 v1

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-5] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h541 hm arg)
  exact h502 hm v0 v1 _s0

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-29] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  exact h508 hm v0 _s0 v1

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-95] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h511 hm v0 _s0 v1

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-96] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h512 hm v0 _s0 v1

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-94] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h519 hm _s0 v0 v1

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-95] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h520 hm _s0 v0 v1

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-7] := by
  intro v0 v1
  have _s0 : p 32 := Classical.byContradiction (fun arg => h541 hm arg)
  exact h523 hm v0 v1 _s0

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-31] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  exact h526 hm v0 _s0 v1

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-98] := by
  intro v0 v1
  have _s0 : p 33 := Classical.byContradiction (fun arg => h21 hm arg)
  exact h529 hm v0 _s0 v1

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-97] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h532 hm _s0 v0 v1

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h539 hm arg)
  have _s1 : p 32 := Classical.byContradiction (fun arg => h541 hm arg)
  exact h535 hm v0 _s0 _s1

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,-98] := by
  intro v0 v1
  have _s0 : ¬p 85 := fun arg => h657 hm arg
  have _s1 : ¬p 52 := fun arg => h577 hm arg
  have _s2 : ¬p 64 := fun arg => h663 hm arg
  have _s3 : ¬p 51 := fun arg => h576 hm arg
  have _s4 : p 30 := Classical.byContradiction (fun arg => h525 hm v1 arg)
  have _s5 : ¬p 2 := fun arg => h428 hm _s0 arg _s4
  have _s6 : ¬p 65 := fun arg => h246 hm arg _s5
  have _s7 : ¬p 46 := fun arg => h79 hm arg _s5
  have _s8 : ¬p 43 := fun arg => h58 hm arg _s5
  have _s9 : ¬p 7 := fun arg => h686 hm arg v1
  have _s10 : p 48 := Classical.byContradiction (fun arg => h557 hm arg v0)
  have _s11 : ¬p 12 := fun arg => h119 hm _s1 v0 arg
  have _s12 : p 94 := Classical.byContradiction (fun arg => h505 hm arg v0 _s4)
  have _s13 : ¬p 17 := fun arg => h560 hm arg _s10
  have _s14 : ¬p 47 := fun arg => h83 hm arg _s11
  have _s15 : ¬p 5 := fun arg => h680 hm arg _s12
  have _s16 : p 45 := Classical.byContradiction (fun arg => h103 hm _s10 _s9 arg _s7 _s14)
  have _s17 : p 16 := Classical.byContradiction (fun arg => h77 hm _s16 arg)
  have _s18 : p 68 := Classical.byContradiction (fun arg => h610 hm arg _s17)
  have _s19 : p 66 := Classical.byContradiction (fun arg => h619 hm _s18 _s13 _s2 _s6 arg)
  have _s20 : p 4 := Classical.byContradiction (fun arg => h249 hm _s19 arg)
  have _s21 : p 44 := Classical.byContradiction (fun arg => h551 hm arg _s20)
  have _s22 : ¬p 14 := fun arg => h116 hm _s3 _s20 arg
  have _s23 : p 42 := Classical.byContradiction (fun arg => h72 hm _s21 _s15 arg _s8)
  exact h56 hm _s23 _s22

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 85 := fun arg => h657 hm arg
  have _s1 : ¬p 51 := fun arg => h576 hm arg
  have _s2 : p 30 := Classical.byContradiction (fun arg => h525 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h428 hm _s0 arg _s2
  have _s4 : ¬p 35 := fun arg => h25 hm arg _s3
  have _s5 : ¬p 43 := fun arg => h58 hm arg _s3
  have _s6 : ¬p 6 := fun arg => h689 hm arg v0
  have _s7 : ¬p 37 := fun arg => h31 hm arg _s6
  have _s8 : p 36 := Classical.byContradiction (fun arg => h544 hm _s4 arg _s7)
  have _s9 : p 4 := Classical.byContradiction (fun arg => h28 hm _s8 arg)
  have _s10 : ¬p 5 := fun arg => h29 hm _s8 arg
  have _s11 : p 44 := Classical.byContradiction (fun arg => h551 hm arg _s9)
  have _s12 : ¬p 14 := fun arg => h116 hm _s1 _s9 arg
  have _s13 : p 42 := Classical.byContradiction (fun arg => h72 hm _s11 _s10 arg _s5)
  exact h56 hm _s13 _s12

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 97 := fun arg => h690 hm arg
  exact h685 hm _s0 v0

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h691 hm arg
  exact h18 hm v0 _s0

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h691 hm arg
  exact h379 hm v0 _s0

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h691 hm arg
  exact h472 hm v0 _s0

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h691 hm arg
  exact h504 hm v0 _s0

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3,38] := by
  intro v0 v1
  have _s0 : ¬p 51 := fun arg => h576 hm arg
  have _s1 : ¬p 35 := fun arg => h25 hm arg v0
  have _s2 : ¬p 43 := fun arg => h58 hm arg v0
  have _s3 : p 36 := Classical.byContradiction (fun arg => h544 hm _s1 arg v1)
  have _s4 : p 4 := Classical.byContradiction (fun arg => h28 hm _s3 arg)
  have _s5 : ¬p 5 := fun arg => h29 hm _s3 arg
  have _s6 : p 44 := Classical.byContradiction (fun arg => h551 hm arg _s4)
  have _s7 : ¬p 14 := fun arg => h116 hm _s0 _s4 arg
  have _s8 : p 42 := Classical.byContradiction (fun arg => h72 hm _s6 _s5 arg _s2)
  exact h56 hm _s8 _s7

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5,7] := by
  intro v0 v1
  have _s0 : ¬p 50 := fun arg => h575 hm arg
  have _s1 : ¬p 51 := fun arg => h576 hm arg
  have _s2 : ¬p 86 := fun arg => h658 hm arg
  have _s3 : ¬p 94 := fun arg => h695 hm arg
  have _s4 : ¬p 37 := fun arg => h31 hm arg v1
  have _s5 : p 2 := Classical.byContradiction (fun arg => h696 hm arg _s4)
  have _s6 : ¬p 16 := fun arg => h113 hm _s0 _s5 arg
  have _s7 : ¬p 45 := fun arg => h77 hm arg _s6
  have _s8 : p 41 := Classical.byContradiction (fun arg => h547 hm arg _s5)
  have _s9 : ¬p 13 := fun arg => h548 hm arg _s8
  have _s10 : ¬p 48 := fun arg => h85 hm arg v1
  have _s11 : ¬p 14 := fun arg => h116 hm _s1 v0 arg
  have _s12 : ¬p 28 := fun arg => h431 hm _s2 v0 arg
  have _s13 : p 93 := Classical.byContradiction (fun arg => h678 hm arg v0)
  have _s14 : ¬p 46 := fun arg => h80 hm arg _s11
  have _s15 : ¬p 95 := fun arg => h507 hm arg _s12
  have _s16 : ¬p 47 := fun arg => h99 hm arg _s9 _s7 _s14 _s10
  have _s17 : p 5 := Classical.byContradiction (fun arg => h509 hm _s13 arg _s3 _s15)
  have _s18 : ¬p 12 := fun arg => h84 hm _s16 v0 arg
  have _s19 : ¬p 36 := fun arg => h29 hm arg _s17
  have _s20 : ¬p 40 := fun arg => h44 hm arg _s18
  have _s21 : p 35 := Classical.byContradiction (fun arg => h544 hm arg _s19 _s4)
  have _s22 : p 3 := Classical.byContradiction (fun arg => h52 hm _s8 arg _s20)
  exact h26 hm _s21 _s22

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 70 := fun arg => h664 hm arg
  have _s1 : ¬p 90 := fun arg => h694 hm arg
  have _s2 : ¬p 37 := fun arg => h31 hm arg v0
  have _s3 : ¬p 72 := fun arg => h297 hm arg v0
  have _s4 : ¬p 91 := fun arg => h474 hm arg v0
  have _s5 : p 2 := Classical.byContradiction (fun arg => h696 hm arg _s2)
  have _s6 : p 89 := Classical.byContradiction (fun arg => h670 hm arg _s5)
  have _s7 : ¬p 27 := fun arg => h675 hm arg _s6
  have _s8 : ¬p 4 := fun arg => h697 hm arg v0
  have _s9 : ¬p 36 := fun arg => h28 hm arg _s8
  have _s10 : ¬p 71 := fun arg => h294 hm arg _s8
  have _s11 : p 35 := Classical.byContradiction (fun arg => h544 hm arg _s9 _s2)
  have _s12 : ¬p 69 := fun arg => h625 hm arg _s7 _s0 _s10 _s3
  have _s13 : ¬p 3 := fun arg => h26 hm _s11 arg
  have _s14 : ¬p 26 := fun arg => h623 hm _s12 arg
  have _s15 : p 92 := Classical.byContradiction (fun arg => h480 hm _s6 _s13 _s1 _s4 arg)
  exact h478 hm _s15 _s14

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h698 hm arg)
  exact h557 hm v0 _s0

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h698 hm arg)
  have _s1 : ¬p 52 := fun arg => h577 hm arg
  exact h119 hm _s1 _s0 v0

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h698 hm arg)
  have _s1 : ¬p 87 := fun arg => h659 hm arg
  exact h434 hm _s1 _s0 v0

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h698 hm arg)
  exact h684 hm v0 _s0

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h699 hm arg)
  exact h560 hm v0 _s0

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h700 hm arg
  exact h9 hm v0 _s0

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h700 hm arg
  exact h44 hm v0 _s0

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h700 hm arg
  exact h59 hm v0 _s0

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h700 hm arg
  exact h83 hm v0 _s0

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h700 hm arg
  exact h166 hm v0 _s0

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h701 hm arg
  exact h16 hm v0 _s0

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h701 hm arg
  exact h289 hm v0 _s0

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h701 hm arg
  exact h337 hm v0 _s0

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h701 hm arg
  exact h385 hm v0 _s0

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h701 hm arg
  exact h478 hm v0 _s0

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 96 := Classical.byContradiction (fun arg => h702 hm arg)
  have _s1 : ¬p 97 := fun arg => h690 hm arg
  exact h527 hm _s0 v0 _s1

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h714 hm arg)
  exact h32 hm v0 _s0

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h714 hm arg)
  exact h561 hm _s0 v0

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h714 hm arg)
  exact h562 hm _s0 v0

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : ¬p 37 := fun arg => h715 hm arg
  exact h696 hm v0 _s0

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 45 := fun arg => h716 hm arg
  exact h556 hm _s0 v0

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 46 := fun arg => h717 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h718 hm arg)
  exact h81 hm _s0 _s1 v0

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h718 hm arg)
  exact h547 hm v0 _s0

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h718 hm arg)
  exact h670 hm v0 _s0

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h719 hm arg
  exact h160 hm v0 _s0

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h719 hm arg
  exact h208 hm v0 _s0

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h719 hm arg
  exact h256 hm v0 _s0

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h720 hm arg
  exact h10 hm v0 _s0

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h720 hm arg
  exact h56 hm v0 _s0

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h720 hm arg
  exact h163 hm v0 _s0

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h720 hm arg
  exact h211 hm v0 _s0

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [4] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h721 hm arg)
  have _s1 : ¬p 40 := fun arg => h705 hm arg
  exact h52 hm _s0 v0 _s1

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 89 := Classical.byContradiction (fun arg => h722 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h714 hm arg)
  exact h492 hm _s1 v0 _s0

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h730 hm arg)
  exact h26 hm v0 _s0

private theorem h733 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : p 3 := Classical.byContradiction (fun arg => h730 hm arg)
  exact h673 hm _s0 v0

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : ¬p 35 := fun arg => h732 hm arg
  have _s1 : ¬p 37 := fun arg => h715 hm arg
  exact h544 hm _s0 v0 _s1

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 91 := fun arg => h733 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h698 hm arg)
  exact h476 hm _s0 _s1 v0

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 36 := Classical.byContradiction (fun arg => h734 hm arg)
  exact h28 hm _s0 v0

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : p 36 := Classical.byContradiction (fun arg => h734 hm arg)
  exact h29 hm _s0 v0

private theorem h738 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h735 hm arg
  exact h334 hm v0 _s0

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h735 hm arg
  exact h382 hm v0 _s0

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h735 hm arg
  exact h507 hm v0 _s0

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h736 hm arg)
  exact h551 hm v0 _s0

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h736 hm arg)
  exact h678 hm v0 _s0

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 5 := fun arg => h737 hm arg
  have _s1 : p 44 := Classical.byContradiction (fun arg => h741 hm arg)
  have _s2 : ¬p 42 := fun arg => h727 hm arg
  have _s3 : ¬p 43 := fun arg => h706 hm arg
  exact h72 hm _s1 _s0 _s2 _s3

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h743 hm)

theorem decoded : (numeric data).relabel (decode 4 11) = specification 4 11 [] := by rfl

theorem covered : (specification 4 11 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 11) unsat

#print axioms covered

end Green28R06.Pair04x11

