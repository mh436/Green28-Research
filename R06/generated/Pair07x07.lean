import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair07x07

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
   [18],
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
   [-39,13],
   [-39,-14],
   [39,-13,14],
   [-40,15],
   [-40,-16],
   [40,-15,16],
   [33,34,35,36,37,38,39,40],
   [-41,1],
   [-41,17],
   [41,-1,-17]]

private def chunk2 : List (List Int) :=
  [[-41,2],
   [-41,18],
   [-42,1],
   [-42,19],
   [42,-1,-19],
   [-43,3],
   [-43,17],
   [43,-3,-17],
   [-42,2,43],
   [-42,20,43],
   [-2,-20,-43],
   [-43,4,42],
   [-43,18,42],
   [-4,-18,-42],
   [-44,1],
   [-44,21],
   [44,-1,-21],
   [-45,3],
   [-45,19],
   [45,-3,-19],
   [-46,5],
   [-46,17],
   [46,-5,-17],
   [-44,2,45,46]]

private def chunk3 : List (List Int) :=
  [[-44,22,45,46],
   [-2,-22,-45],
   [-2,-22,-46],
   [-45,4,44,46],
   [-45,20,44,46],
   [-4,-20,-44],
   [-4,-20,-46],
   [-46,6,44,45],
   [-46,18,44,45],
   [-6,-18,-44],
   [-6,-18,-45],
   [-47,1],
   [-47,23],
   [47,-1,-23],
   [-48,3],
   [-48,21],
   [48,-3,-21],
   [-49,5],
   [-49,19],
   [49,-5,-19],
   [-50,7],
   [-50,17],
   [50,-7,-17],
   [-47,2,48,49,50]]

private def chunk4 : List (List Int) :=
  [[-47,24,48,49,50],
   [-2,-24,-48],
   [-2,-24,-49],
   [-2,-24,-50],
   [-48,4,47,49,50],
   [-48,22,47,49,50],
   [-4,-22,-47],
   [-4,-22,-49],
   [-4,-22,-50],
   [-49,6,47,48,50],
   [-49,20,47,48,50],
   [-6,-20,-47],
   [-6,-20,-48],
   [-6,-20,-50],
   [-50,8,47,48,49],
   [-50,18,47,48,49],
   [-8,-18,-47],
   [-8,-18,-48],
   [-8,-18,-49],
   [-51,1],
   [-51,25],
   [51,-1,-25],
   [-52,3],
   [-52,23]]

private def chunk5 : List (List Int) :=
  [[52,-3,-23],
   [-53,5],
   [-53,21],
   [53,-5,-21],
   [-54,7],
   [-54,19],
   [54,-7,-19],
   [-55,9],
   [-55,17],
   [55,-9,-17],
   [-51,2,52,53,54,55],
   [-51,26,52,53,54,55],
   [-2,-26,-52],
   [-2,-26,-53],
   [-2,-26,-54],
   [-2,-26,-55],
   [-52,4,51,53,54,55],
   [-52,24,51,53,54,55],
   [-4,-24,-51],
   [-4,-24,-53],
   [-4,-24,-54],
   [-4,-24,-55],
   [-53,6,51,52,54,55],
   [-53,22,51,52,54,55]]

private def chunk6 : List (List Int) :=
  [[-6,-22,-51],
   [-6,-22,-52],
   [-6,-22,-54],
   [-6,-22,-55],
   [-54,8,51,52,53,55],
   [-54,20,51,52,53,55],
   [-8,-20,-51],
   [-8,-20,-52],
   [-8,-20,-53],
   [-8,-20,-55],
   [-55,10,51,52,53,54],
   [-55,18,51,52,53,54],
   [-10,-18,-51],
   [-10,-18,-52],
   [-10,-18,-53],
   [-10,-18,-54],
   [-56,1],
   [-56,27],
   [56,-1,-27],
   [-57,3],
   [-57,25],
   [57,-3,-25],
   [-58,5],
   [-58,23]]

private def chunk7 : List (List Int) :=
  [[58,-5,-23],
   [-59,7],
   [-59,21],
   [59,-7,-21],
   [-60,9],
   [-60,19],
   [60,-9,-19],
   [-61,11],
   [-61,17],
   [61,-11,-17],
   [-56,2,57,58,59,60,61],
   [-56,28,57,58,59,60,61],
   [-2,-28,-57],
   [-2,-28,-58],
   [-2,-28,-59],
   [-2,-28,-60],
   [-2,-28,-61],
   [-57,4,56,58,59,60,61],
   [-57,26,56,58,59,60,61],
   [-4,-26,-56],
   [-4,-26,-58],
   [-4,-26,-59],
   [-4,-26,-60],
   [-4,-26,-61]]

private def chunk8 : List (List Int) :=
  [[-58,6,56,57,59,60,61],
   [-58,24,56,57,59,60,61],
   [-6,-24,-56],
   [-6,-24,-57],
   [-6,-24,-59],
   [-6,-24,-60],
   [-6,-24,-61],
   [-59,8,56,57,58,60,61],
   [-59,22,56,57,58,60,61],
   [-8,-22,-56],
   [-8,-22,-57],
   [-8,-22,-58],
   [-8,-22,-60],
   [-8,-22,-61],
   [-60,10,56,57,58,59,61],
   [-60,20,56,57,58,59,61],
   [-10,-20,-56],
   [-10,-20,-57],
   [-10,-20,-58],
   [-10,-20,-59],
   [-10,-20,-61],
   [-61,12,56,57,58,59,60],
   [-61,18,56,57,58,59,60],
   [-12,-18,-56]]

private def chunk9 : List (List Int) :=
  [[-12,-18,-57],
   [-12,-18,-58],
   [-12,-18,-59],
   [-12,-18,-60],
   [-62,1],
   [-62,29],
   [62,-1,-29],
   [-63,3],
   [-63,27],
   [63,-3,-27],
   [-64,5],
   [-64,25],
   [64,-5,-25],
   [-65,7],
   [-65,23],
   [65,-7,-23],
   [-66,9],
   [-66,21],
   [66,-9,-21],
   [-67,11],
   [-67,19],
   [67,-11,-19],
   [-68,13],
   [-68,17]]

private def chunk10 : List (List Int) :=
  [[68,-13,-17],
   [-62,2,63,64,65,66,67,68],
   [-62,30,63,64,65,66,67,68],
   [-2,-30,-63],
   [-2,-30,-64],
   [-2,-30,-65],
   [-2,-30,-66],
   [-2,-30,-67],
   [-2,-30,-68],
   [-63,4,62,64,65,66,67,68],
   [-63,28,62,64,65,66,67,68],
   [-4,-28,-62],
   [-4,-28,-64],
   [-4,-28,-65],
   [-4,-28,-66],
   [-4,-28,-67],
   [-4,-28,-68],
   [-64,6,62,63,65,66,67,68],
   [-64,26,62,63,65,66,67,68],
   [-6,-26,-62],
   [-6,-26,-63],
   [-6,-26,-65],
   [-6,-26,-66],
   [-6,-26,-67]]

private def chunk11 : List (List Int) :=
  [[-6,-26,-68],
   [-65,8,62,63,64,66,67,68],
   [-65,24,62,63,64,66,67,68],
   [-8,-24,-62],
   [-8,-24,-63],
   [-8,-24,-64],
   [-8,-24,-66],
   [-8,-24,-67],
   [-8,-24,-68],
   [-66,10,62,63,64,65,67,68],
   [-66,22,62,63,64,65,67,68],
   [-10,-22,-62],
   [-10,-22,-63],
   [-10,-22,-64],
   [-10,-22,-65],
   [-10,-22,-67],
   [-10,-22,-68],
   [-67,12,62,63,64,65,66,68],
   [-67,20,62,63,64,65,66,68],
   [-12,-20,-62],
   [-12,-20,-63],
   [-12,-20,-64],
   [-12,-20,-65],
   [-12,-20,-66]]

private def chunk12 : List (List Int) :=
  [[-12,-20,-68],
   [-68,14,62,63,64,65,66,67],
   [-68,18,62,63,64,65,66,67],
   [-14,-18,-62],
   [-14,-18,-63],
   [-14,-18,-64],
   [-14,-18,-65],
   [-14,-18,-66],
   [-14,-18,-67],
   [-69,1],
   [-69,31],
   [69,-1,-31],
   [-70,3],
   [-70,29],
   [70,-3,-29],
   [-71,5],
   [-71,27],
   [71,-5,-27],
   [-72,7],
   [-72,25],
   [72,-7,-25],
   [-73,9],
   [-73,23],
   [73,-9,-23]]

private def chunk13 : List (List Int) :=
  [[-74,11],
   [-74,21],
   [74,-11,-21],
   [-75,13],
   [-75,19],
   [75,-13,-19],
   [-76,15],
   [-76,17],
   [76,-15,-17],
   [-69,2,70,71,72,73,74,75,76],
   [-69,32,70,71,72,73,74,75,76],
   [-2,-32,-70],
   [-2,-32,-71],
   [-2,-32,-72],
   [-2,-32,-73],
   [-2,-32,-74],
   [-2,-32,-75],
   [-2,-32,-76],
   [-70,4,69,71,72,73,74,75,76],
   [-70,30,69,71,72,73,74,75,76],
   [-4,-30,-69],
   [-4,-30,-71],
   [-4,-30,-72],
   [-4,-30,-73]]

private def chunk14 : List (List Int) :=
  [[-4,-30,-74],
   [-4,-30,-75],
   [-4,-30,-76],
   [-71,6,69,70,72,73,74,75,76],
   [-71,28,69,70,72,73,74,75,76],
   [-6,-28,-69],
   [-6,-28,-70],
   [-6,-28,-72],
   [-6,-28,-73],
   [-6,-28,-74],
   [-6,-28,-75],
   [-6,-28,-76],
   [-72,8,69,70,71,73,74,75,76],
   [-72,26,69,70,71,73,74,75,76],
   [-8,-26,-69],
   [-8,-26,-70],
   [-8,-26,-71],
   [-8,-26,-73],
   [-8,-26,-74],
   [-8,-26,-75],
   [-8,-26,-76],
   [-73,10,69,70,71,72,74,75,76],
   [-73,24,69,70,71,72,74,75,76],
   [-10,-24,-69]]

private def chunk15 : List (List Int) :=
  [[-10,-24,-70],
   [-10,-24,-71],
   [-10,-24,-72],
   [-10,-24,-74],
   [-10,-24,-75],
   [-10,-24,-76],
   [-74,12,69,70,71,72,73,75,76],
   [-74,22,69,70,71,72,73,75,76],
   [-12,-22,-69],
   [-12,-22,-70],
   [-12,-22,-71],
   [-12,-22,-72],
   [-12,-22,-73],
   [-12,-22,-75],
   [-12,-22,-76],
   [-75,14,69,70,71,72,73,74,76],
   [-75,20,69,70,71,72,73,74,76],
   [-14,-20,-69],
   [-14,-20,-70],
   [-14,-20,-71],
   [-14,-20,-72],
   [-14,-20,-73],
   [-14,-20,-74],
   [-14,-20,-76]]

private def chunk16 : List (List Int) :=
  [[-76,16,69,70,71,72,73,74,75],
   [-76,18,69,70,71,72,73,74,75],
   [-16,-18,-69],
   [-16,-18,-70],
   [-16,-18,-71],
   [-16,-18,-72],
   [-16,-18,-73],
   [-16,-18,-74],
   [-16,-18,-75],
   [-77,3],
   [-77,31],
   [77,-3,-31],
   [-78,5],
   [-78,29],
   [78,-5,-29],
   [-79,7],
   [-79,27],
   [79,-7,-27],
   [-80,9],
   [-80,25],
   [80,-9,-25],
   [-81,11],
   [-81,23],
   [81,-11,-23]]

private def chunk17 : List (List Int) :=
  [[-82,13],
   [-82,21],
   [82,-13,-21],
   [-83,15],
   [-83,19],
   [83,-15,-19],
   [-77,4,78,79,80,81,82,83],
   [-77,32,78,79,80,81,82,83],
   [-4,-32,-78],
   [-4,-32,-79],
   [-4,-32,-80],
   [-4,-32,-81],
   [-4,-32,-82],
   [-4,-32,-83],
   [-78,6,77,79,80,81,82,83],
   [-78,30,77,79,80,81,82,83],
   [-6,-30,-77],
   [-6,-30,-79],
   [-6,-30,-80],
   [-6,-30,-81],
   [-6,-30,-82],
   [-6,-30,-83],
   [-79,8,77,78,80,81,82,83],
   [-79,28,77,78,80,81,82,83]]

private def chunk18 : List (List Int) :=
  [[-8,-28,-77],
   [-8,-28,-78],
   [-8,-28,-80],
   [-8,-28,-81],
   [-8,-28,-82],
   [-8,-28,-83],
   [-80,10,77,78,79,81,82,83],
   [-80,26,77,78,79,81,82,83],
   [-10,-26,-77],
   [-10,-26,-78],
   [-10,-26,-79],
   [-10,-26,-81],
   [-10,-26,-82],
   [-10,-26,-83],
   [-81,12,77,78,79,80,82,83],
   [-81,24,77,78,79,80,82,83],
   [-12,-24,-77],
   [-12,-24,-78],
   [-12,-24,-79],
   [-12,-24,-80],
   [-12,-24,-82],
   [-12,-24,-83],
   [-82,14,77,78,79,80,81,83],
   [-82,22,77,78,79,80,81,83]]

private def chunk19 : List (List Int) :=
  [[-14,-22,-77],
   [-14,-22,-78],
   [-14,-22,-79],
   [-14,-22,-80],
   [-14,-22,-81],
   [-14,-22,-83],
   [-83,16,77,78,79,80,81,82],
   [-83,20,77,78,79,80,81,82],
   [-16,-20,-77],
   [-16,-20,-78],
   [-16,-20,-79],
   [-16,-20,-80],
   [-16,-20,-81],
   [-16,-20,-82],
   [-84,5],
   [-84,31],
   [84,-5,-31],
   [-85,7],
   [-85,29],
   [85,-7,-29],
   [-86,9],
   [-86,27],
   [86,-9,-27],
   [-87,11]]

private def chunk20 : List (List Int) :=
  [[-87,25],
   [87,-11,-25],
   [-88,13],
   [-88,23],
   [88,-13,-23],
   [-89,15],
   [-89,21],
   [89,-15,-21],
   [-84,6,85,86,87,88,89],
   [-84,32,85,86,87,88,89],
   [-6,-32,-85],
   [-6,-32,-86],
   [-6,-32,-87],
   [-6,-32,-88],
   [-6,-32,-89],
   [-85,8,84,86,87,88,89],
   [-85,30,84,86,87,88,89],
   [-8,-30,-84],
   [-8,-30,-86],
   [-8,-30,-87],
   [-8,-30,-88],
   [-8,-30,-89],
   [-86,10,84,85,87,88,89],
   [-86,28,84,85,87,88,89]]

private def chunk21 : List (List Int) :=
  [[-10,-28,-84],
   [-10,-28,-85],
   [-10,-28,-87],
   [-10,-28,-88],
   [-10,-28,-89],
   [-87,12,84,85,86,88,89],
   [-87,26,84,85,86,88,89],
   [-12,-26,-84],
   [-12,-26,-85],
   [-12,-26,-86],
   [-12,-26,-88],
   [-12,-26,-89],
   [-88,14,84,85,86,87,89],
   [-88,24,84,85,86,87,89],
   [-14,-24,-84],
   [-14,-24,-85],
   [-14,-24,-86],
   [-14,-24,-87],
   [-14,-24,-89],
   [-89,16,84,85,86,87,88],
   [-89,22,84,85,86,87,88],
   [-16,-22,-84],
   [-16,-22,-85],
   [-16,-22,-86]]

private def chunk22 : List (List Int) :=
  [[-16,-22,-87],
   [-16,-22,-88],
   [-90,7],
   [-90,31],
   [90,-7,-31],
   [-91,9],
   [-91,29],
   [91,-9,-29],
   [-92,11],
   [-92,27],
   [92,-11,-27],
   [-93,13],
   [-93,25],
   [93,-13,-25],
   [-94,15],
   [-94,23],
   [94,-15,-23],
   [-90,8,91,92,93,94],
   [-90,32,91,92,93,94],
   [-8,-32,-91],
   [-8,-32,-92],
   [-8,-32,-93],
   [-8,-32,-94],
   [-91,10,90,92,93,94]]

private def chunk23 : List (List Int) :=
  [[-91,30,90,92,93,94],
   [-10,-30,-90],
   [-10,-30,-92],
   [-10,-30,-93],
   [-10,-30,-94],
   [-92,12,90,91,93,94],
   [-92,28,90,91,93,94],
   [-12,-28,-90],
   [-12,-28,-91],
   [-12,-28,-93],
   [-12,-28,-94],
   [-93,14,90,91,92,94],
   [-93,26,90,91,92,94],
   [-14,-26,-90],
   [-14,-26,-91],
   [-14,-26,-92],
   [-14,-26,-94],
   [-94,16,90,91,92,93],
   [-94,24,90,91,92,93],
   [-16,-24,-90],
   [-16,-24,-91],
   [-16,-24,-92],
   [-16,-24,-93],
   [-95,9]]

private def chunk24 : List (List Int) :=
  [[-95,31],
   [95,-9,-31],
   [-96,11],
   [-96,29],
   [96,-11,-29],
   [-97,13],
   [-97,27],
   [97,-13,-27],
   [-98,15],
   [-98,25],
   [98,-15,-25],
   [-95,10,96,97,98],
   [-95,32,96,97,98],
   [-10,-32,-96],
   [-10,-32,-97],
   [-10,-32,-98],
   [-96,12,95,97,98],
   [-96,30,95,97,98],
   [-12,-30,-95],
   [-12,-30,-97],
   [-12,-30,-98],
   [-97,14,95,96,98],
   [-97,28,95,96,98],
   [-14,-28,-95]]

private def chunk25 : List (List Int) :=
  [[-14,-28,-96],
   [-14,-28,-98],
   [-98,16,95,96,97],
   [-98,26,95,96,97],
   [-16,-26,-95],
   [-16,-26,-96],
   [-16,-26,-97],
   [-99,11],
   [-99,31],
   [99,-11,-31],
   [-100,13],
   [-100,29],
   [100,-13,-29],
   [-101,15],
   [-101,27],
   [101,-15,-27],
   [-99,12,100,101],
   [-99,32,100,101],
   [-12,-32,-100],
   [-12,-32,-101],
   [-100,14,99,101],
   [-100,30,99,101],
   [-14,-30,-99],
   [-14,-30,-101]]

private def chunk26 : List (List Int) :=
  [[-101,16,99,100],
   [-101,28,99,100],
   [-16,-28,-99],
   [-16,-28,-100],
   [-102,13],
   [-102,31],
   [102,-13,-31],
   [-103,15],
   [-103,29],
   [103,-15,-29],
   [-102,14,103],
   [-102,32,103],
   [-14,-32,-103],
   [-103,16,102],
   [-103,30,102],
   [-16,-30,-102],
   [-104,15],
   [-104,31],
   [104,-15,-31],
   [-104,16],
   [-104,32]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 18 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-2] := hm 0 21 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-16] := hm 1 18 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,34,35,36,37,38,39,40] := hm 1 20 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-17] := hm 1 23 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-1,-19] := hm 2 4 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-3,-17] := hm 2 7 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-43] := hm 2 10 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-42] := hm 2 13 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-1,-21] := hm 2 16 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-5,-17] := hm 2 22 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-45] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-46] := hm 3 2 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-44] := hm 3 9 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-45] := hm 3 10 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-23] := hm 3 13 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-7,-17] := hm 3 22 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-48] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-49] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-50] := hm 4 3 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-47] := hm 4 16 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-48] := hm 4 17 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-49] := hm 4 18 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-25] := hm 4 21 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-9,-17] := hm 5 9 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-52] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-53] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-54] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-55] := hm 5 15 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-51] := hm 6 12 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-52] := hm 6 13 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-53] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-54] := hm 6 15 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-27] := hm 6 18 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-11,-17] := hm 7 9 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-57] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-58] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-59] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-60] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-61] := hm 7 16 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-56] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-57] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-58] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-59] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-60] := hm 9 3 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-1,-29] := hm 9 6 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-13,-17] := hm 10 0 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-63] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-64] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-65] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-66] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-67] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-68] := hm 10 8 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-62] := hm 12 3 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-63] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-64] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-65] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-66] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-67] := hm 12 8 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-1,-31] := hm 12 11 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-15,-17] := hm 13 8 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-70] := hm 13 11 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-71] := hm 13 12 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-72] := hm 13 13 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-73] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-74] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-75] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-76] := hm 13 17 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1 hm _s0 v0

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h8 hm _s0 v0

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h11 hm _s0 v0

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h18 hm _s0 v0

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h22 hm v0 _s0

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h43 hm v0 _s0

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,35,36,37,38,39] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 32 := fun arg => h650 hm arg
  have _s1 : ¬p 39 := fun arg => h651 hm arg
  exact h45 hm _s0 v0 v1 v2 v3 v4 v5 _s1

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h646 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h48 hm v0 _s0 _s1

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h646 hm arg)
  exact h53 hm v0 _s0 v1

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-3] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h56 hm v0 v1 _s0

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h59 hm _s0 v0 v1

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h62 hm v0 _s0 v1

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h646 hm arg)
  exact h65 hm v0 _s0 v1

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-5] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h71 hm v0 v1 _s0

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-45] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h74 hm _s0 v0 v1

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h75 hm _s0 v0 v1

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h82 hm v0 _s0 v1

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-45] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h83 hm v0 _s0 v1

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h646 hm arg)
  exact h86 hm v0 _s0 v1

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-7] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h95 hm v0 v1 _s0

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h98 hm _s0 v0 v1

private theorem h667 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h99 hm _s0 v0 v1

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h100 hm _s0 v0 v1

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-47] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h670 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-48] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h671 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-49] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h646 hm arg)
  exact h118 hm v0 _s0 v1

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-9] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h130 hm v0 v1 _s0

private theorem h674 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h675 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-51] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-52] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-53] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-54] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h646 hm arg)
  exact h163 hm v0 _s0 v1

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-11] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h178 hm v0 v1 _s0

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-56] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h216 hm v0 _s0 v1

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-57] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h217 hm v0 _s0 v1

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-58] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-59] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-60] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h646 hm arg)
  exact h223 hm v0 _s0 v1

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-13] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h241 hm v0 v1 _s0

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-62] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h292 hm v0 _s0 v1

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-63] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h293 hm v0 _s0 v1

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-64] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h294 hm v0 _s0 v1

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-65] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h295 hm v0 _s0 v1

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-66] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h296 hm v0 _s0 v1

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-67] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h19 hm arg)
  exact h297 hm v0 _s0 v1

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h646 hm arg)
  have _s1 : p 30 := Classical.byContradiction (fun arg => h649 hm arg)
  exact h300 hm v0 _s0 _s1

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h647 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h648 hm arg)
  exact h321 hm v0 _s0 _s1

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h324 hm _s0 _s1 v0

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h325 hm _s0 _s1 v0

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h326 hm _s0 _s1 v0

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h327 hm _s0 _s1 v0

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h328 hm _s0 _s1 v0

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  exact h329 hm _s0 _s1 v0

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 31 := Classical.byContradiction (fun arg => h20 hm arg)
  have _s2 : p 75 := Classical.byContradiction (fun arg => h709 hm arg)
  exact h330 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h716 hm)

theorem decoded : (numeric data).relabel (decode 7 7) = specification 7 7 [] := by rfl

theorem covered : (specification 7 7 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 7 7) unsat

#print axioms covered

end Green28R06.Pair07x07

