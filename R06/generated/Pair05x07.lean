import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x07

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
   [14],
   [28],
   [-29,1],
   [-29,-2],
   [29,-1,2],
   [-30,3],
   [-30,-4],
   [30,-3,4]]

private def chunk1 : List (List Int) :=
  [[-31,5],
   [-31,-6],
   [31,-5,6],
   [-32,7],
   [-32,-8],
   [32,-7,8],
   [-33,9],
   [-33,-10],
   [33,-9,10],
   [-34,11],
   [-34,-12],
   [34,-11,12],
   [29,30,31,32,33,34],
   [-35,1],
   [-35,13],
   [35,-1,-13],
   [-35,2],
   [-35,14],
   [-36,1],
   [-36,15],
   [36,-1,-15],
   [-37,3],
   [-37,13],
   [37,-3,-13]]

private def chunk2 : List (List Int) :=
  [[-36,2,37],
   [-36,16,37],
   [-2,-16,-37],
   [-37,4,36],
   [-37,14,36],
   [-4,-14,-36],
   [-38,1],
   [-38,17],
   [38,-1,-17],
   [-39,3],
   [-39,15],
   [39,-3,-15],
   [-40,5],
   [-40,13],
   [40,-5,-13],
   [-38,2,39,40],
   [-38,18,39,40],
   [-2,-18,-39],
   [-2,-18,-40],
   [-39,4,38,40],
   [-39,16,38,40],
   [-4,-16,-38],
   [-4,-16,-40],
   [-40,6,38,39]]

private def chunk3 : List (List Int) :=
  [[-40,14,38,39],
   [-6,-14,-38],
   [-6,-14,-39],
   [-41,1],
   [-41,19],
   [41,-1,-19],
   [-42,3],
   [-42,17],
   [42,-3,-17],
   [-43,5],
   [-43,15],
   [43,-5,-15],
   [-44,7],
   [-44,13],
   [44,-7,-13],
   [-41,2,42,43,44],
   [-41,20,42,43,44],
   [-2,-20,-42],
   [-2,-20,-43],
   [-2,-20,-44],
   [-42,4,41,43,44],
   [-42,18,41,43,44],
   [-4,-18,-41],
   [-4,-18,-43]]

private def chunk4 : List (List Int) :=
  [[-4,-18,-44],
   [-43,6,41,42,44],
   [-43,16,41,42,44],
   [-6,-16,-41],
   [-6,-16,-42],
   [-6,-16,-44],
   [-44,8,41,42,43],
   [-44,14,41,42,43],
   [-8,-14,-41],
   [-8,-14,-42],
   [-8,-14,-43],
   [-45,1],
   [-45,21],
   [45,-1,-21],
   [-46,3],
   [-46,19],
   [46,-3,-19],
   [-47,5],
   [-47,17],
   [47,-5,-17],
   [-48,7],
   [-48,15],
   [48,-7,-15],
   [-49,9]]

private def chunk5 : List (List Int) :=
  [[-49,13],
   [49,-9,-13],
   [-45,2,46,47,48,49],
   [-45,22,46,47,48,49],
   [-2,-22,-46],
   [-2,-22,-47],
   [-2,-22,-48],
   [-2,-22,-49],
   [-46,4,45,47,48,49],
   [-46,20,45,47,48,49],
   [-4,-20,-45],
   [-4,-20,-47],
   [-4,-20,-48],
   [-4,-20,-49],
   [-47,6,45,46,48,49],
   [-47,18,45,46,48,49],
   [-6,-18,-45],
   [-6,-18,-46],
   [-6,-18,-48],
   [-6,-18,-49],
   [-48,8,45,46,47,49],
   [-48,16,45,46,47,49],
   [-8,-16,-45],
   [-8,-16,-46]]

private def chunk6 : List (List Int) :=
  [[-8,-16,-47],
   [-8,-16,-49],
   [-49,10,45,46,47,48],
   [-49,14,45,46,47,48],
   [-10,-14,-45],
   [-10,-14,-46],
   [-10,-14,-47],
   [-10,-14,-48],
   [-50,1],
   [-50,23],
   [50,-1,-23],
   [-51,3],
   [-51,21],
   [51,-3,-21],
   [-52,5],
   [-52,19],
   [52,-5,-19],
   [-53,7],
   [-53,17],
   [53,-7,-17],
   [-54,9],
   [-54,15],
   [54,-9,-15],
   [-55,11]]

private def chunk7 : List (List Int) :=
  [[-55,13],
   [55,-11,-13],
   [-50,2,51,52,53,54,55],
   [-50,24,51,52,53,54,55],
   [-2,-24,-51],
   [-2,-24,-52],
   [-2,-24,-53],
   [-2,-24,-54],
   [-2,-24,-55],
   [-51,4,50,52,53,54,55],
   [-51,22,50,52,53,54,55],
   [-4,-22,-50],
   [-4,-22,-52],
   [-4,-22,-53],
   [-4,-22,-54],
   [-4,-22,-55],
   [-52,6,50,51,53,54,55],
   [-52,20,50,51,53,54,55],
   [-6,-20,-50],
   [-6,-20,-51],
   [-6,-20,-53],
   [-6,-20,-54],
   [-6,-20,-55],
   [-53,8,50,51,52,54,55]]

private def chunk8 : List (List Int) :=
  [[-53,18,50,51,52,54,55],
   [-8,-18,-50],
   [-8,-18,-51],
   [-8,-18,-52],
   [-8,-18,-54],
   [-8,-18,-55],
   [-54,10,50,51,52,53,55],
   [-54,16,50,51,52,53,55],
   [-10,-16,-50],
   [-10,-16,-51],
   [-10,-16,-52],
   [-10,-16,-53],
   [-10,-16,-55],
   [-55,12,50,51,52,53,54],
   [-55,14,50,51,52,53,54],
   [-12,-14,-50],
   [-12,-14,-51],
   [-12,-14,-52],
   [-12,-14,-53],
   [-12,-14,-54],
   [-56,1],
   [-56,25],
   [56,-1,-25],
   [-57,3]]

private def chunk9 : List (List Int) :=
  [[-57,23],
   [57,-3,-23],
   [-58,5],
   [-58,21],
   [58,-5,-21],
   [-59,7],
   [-59,19],
   [59,-7,-19],
   [-60,9],
   [-60,17],
   [60,-9,-17],
   [-61,11],
   [-61,15],
   [61,-11,-15],
   [-56,2,57,58,59,60,61],
   [-56,26,57,58,59,60,61],
   [-2,-26,-57],
   [-2,-26,-58],
   [-2,-26,-59],
   [-2,-26,-60],
   [-2,-26,-61],
   [-57,4,56,58,59,60,61],
   [-57,24,56,58,59,60,61],
   [-4,-24,-56]]

private def chunk10 : List (List Int) :=
  [[-4,-24,-58],
   [-4,-24,-59],
   [-4,-24,-60],
   [-4,-24,-61],
   [-58,6,56,57,59,60,61],
   [-58,22,56,57,59,60,61],
   [-6,-22,-56],
   [-6,-22,-57],
   [-6,-22,-59],
   [-6,-22,-60],
   [-6,-22,-61],
   [-59,8,56,57,58,60,61],
   [-59,20,56,57,58,60,61],
   [-8,-20,-56],
   [-8,-20,-57],
   [-8,-20,-58],
   [-8,-20,-60],
   [-8,-20,-61],
   [-60,10,56,57,58,59,61],
   [-60,18,56,57,58,59,61],
   [-10,-18,-56],
   [-10,-18,-57],
   [-10,-18,-58],
   [-10,-18,-59]]

private def chunk11 : List (List Int) :=
  [[-10,-18,-61],
   [-61,12,56,57,58,59,60],
   [-61,16,56,57,58,59,60],
   [-12,-16,-56],
   [-12,-16,-57],
   [-12,-16,-58],
   [-12,-16,-59],
   [-12,-16,-60],
   [-62,1],
   [-62,27],
   [62,-1,-27],
   [-63,3],
   [-63,25],
   [63,-3,-25],
   [-64,5],
   [-64,23],
   [64,-5,-23],
   [-65,7],
   [-65,21],
   [65,-7,-21],
   [-66,9],
   [-66,19],
   [66,-9,-19],
   [-67,11]]

private def chunk12 : List (List Int) :=
  [[-67,17],
   [67,-11,-17],
   [-62,2,63,64,65,66,67],
   [-62,28,63,64,65,66,67],
   [-2,-28,-63],
   [-2,-28,-64],
   [-2,-28,-65],
   [-2,-28,-66],
   [-2,-28,-67],
   [-63,4,62,64,65,66,67],
   [-63,26,62,64,65,66,67],
   [-4,-26,-62],
   [-4,-26,-64],
   [-4,-26,-65],
   [-4,-26,-66],
   [-4,-26,-67],
   [-64,6,62,63,65,66,67],
   [-64,24,62,63,65,66,67],
   [-6,-24,-62],
   [-6,-24,-63],
   [-6,-24,-65],
   [-6,-24,-66],
   [-6,-24,-67],
   [-65,8,62,63,64,66,67]]

private def chunk13 : List (List Int) :=
  [[-65,22,62,63,64,66,67],
   [-8,-22,-62],
   [-8,-22,-63],
   [-8,-22,-64],
   [-8,-22,-66],
   [-8,-22,-67],
   [-66,10,62,63,64,65,67],
   [-66,20,62,63,64,65,67],
   [-10,-20,-62],
   [-10,-20,-63],
   [-10,-20,-64],
   [-10,-20,-65],
   [-10,-20,-67],
   [-67,12,62,63,64,65,66],
   [-67,18,62,63,64,65,66],
   [-12,-18,-62],
   [-12,-18,-63],
   [-12,-18,-64],
   [-12,-18,-65],
   [-12,-18,-66],
   [-68,3],
   [-68,27],
   [68,-3,-27],
   [-69,5]]

private def chunk14 : List (List Int) :=
  [[-69,25],
   [69,-5,-25],
   [-70,7],
   [-70,23],
   [70,-7,-23],
   [-71,9],
   [-71,21],
   [71,-9,-21],
   [-72,11],
   [-72,19],
   [72,-11,-19],
   [-68,4,69,70,71,72],
   [-68,28,69,70,71,72],
   [-4,-28,-69],
   [-4,-28,-70],
   [-4,-28,-71],
   [-4,-28,-72],
   [-69,6,68,70,71,72],
   [-69,26,68,70,71,72],
   [-6,-26,-68],
   [-6,-26,-70],
   [-6,-26,-71],
   [-6,-26,-72],
   [-70,8,68,69,71,72]]

private def chunk15 : List (List Int) :=
  [[-70,24,68,69,71,72],
   [-8,-24,-68],
   [-8,-24,-69],
   [-8,-24,-71],
   [-8,-24,-72],
   [-71,10,68,69,70,72],
   [-71,22,68,69,70,72],
   [-10,-22,-68],
   [-10,-22,-69],
   [-10,-22,-70],
   [-10,-22,-72],
   [-72,12,68,69,70,71],
   [-72,20,68,69,70,71],
   [-12,-20,-68],
   [-12,-20,-69],
   [-12,-20,-70],
   [-12,-20,-71],
   [-73,5],
   [-73,27],
   [73,-5,-27],
   [-74,7],
   [-74,25],
   [74,-7,-25],
   [-75,9]]

private def chunk16 : List (List Int) :=
  [[-75,23],
   [75,-9,-23],
   [-76,11],
   [-76,21],
   [76,-11,-21],
   [-73,6,74,75,76],
   [-73,28,74,75,76],
   [-6,-28,-74],
   [-6,-28,-75],
   [-6,-28,-76],
   [-74,8,73,75,76],
   [-74,26,73,75,76],
   [-8,-26,-73],
   [-8,-26,-75],
   [-8,-26,-76],
   [-75,10,73,74,76],
   [-75,24,73,74,76],
   [-10,-24,-73],
   [-10,-24,-74],
   [-10,-24,-76],
   [-76,12,73,74,75],
   [-76,22,73,74,75],
   [-12,-22,-73],
   [-12,-22,-74]]

private def chunk17 : List (List Int) :=
  [[-12,-22,-75],
   [-77,7],
   [-77,27],
   [77,-7,-27],
   [-78,9],
   [-78,25],
   [78,-9,-25],
   [-79,11],
   [-79,23],
   [79,-11,-23],
   [-77,8,78,79],
   [-77,28,78,79],
   [-8,-28,-78],
   [-8,-28,-79],
   [-78,10,77,79],
   [-78,26,77,79],
   [-10,-26,-77],
   [-10,-26,-79],
   [-79,12,77,78],
   [-79,24,77,78],
   [-12,-24,-77],
   [-12,-24,-78],
   [-80,9],
   [-80,27]]

private def chunk18 : List (List Int) :=
  [[80,-9,-27],
   [-81,11],
   [-81,25],
   [81,-11,-25],
   [-80,10,81],
   [-80,28,81],
   [-10,-28,-81],
   [-81,12,80],
   [-81,26,80],
   [-12,-26,-80],
   [-82,11],
   [-82,27],
   [82,-11,-27],
   [-82,12],
   [-82,28]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,27] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 16 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-2] := hm 0 19 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,3] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-4] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,5] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,-6] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,7] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-8] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,9] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-10] := hm 1 7 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-12] := hm 1 10 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [29,30,31,32,33,34] := hm 1 12 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-1,-13] := hm 1 15 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,15] := hm 1 19 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-1,-15] := hm 1 20 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,3] := hm 1 21 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-3,-13] := hm 1 23 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,16,37] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-37] := hm 2 2 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,4,36] := hm 2 3 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-36] := hm 2 5 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,17] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-1,-17] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,3] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,15] := hm 2 10 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-5,-13] := hm 2 14 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-39] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-40] := hm 2 18 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,6,38,39] := hm 2 23 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-38] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-39] := hm 3 2 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,19] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-19] := hm 3 5 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,17] := hm 3 7 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5,-15] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,7] := hm 3 12 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-7,-13] := hm 3 14 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-42] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-43] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-44] := hm 3 19 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,6,41,42,44] := hm 4 1 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-41] := hm 4 8 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-42] := hm 4 9 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-43] := hm 4 10 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,21] := hm 4 12 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-21] := hm 4 13 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,3] := hm 4 14 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,19] := hm 4 15 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,17] := hm 4 18 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,15] := hm 4 21 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-9,-13] := hm 5 1 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-46] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-47] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-48] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-49] := hm 5 7 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,10,45,46,47,48] := hm 6 2 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-45] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-46] := hm 6 5 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-47] := hm 6 6 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-48] := hm 6 7 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-23] := hm 6 10 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-21] := hm 6 13 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5,-19] := hm 6 16 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-11,-13] := hm 7 1 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-51] := hm 7 4 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-52] := hm 7 5 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-53] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-54] := hm 7 7 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-55] := hm 7 8 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-55] := hm 7 15 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-55] := hm 7 22 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-55] := hm 8 5 _ rfl

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-55] := hm 8 12 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-50] := hm 8 15 _ rfl

private theorem h209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-51] := hm 8 16 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-52] := hm 8 17 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-53] := hm 8 18 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-54] := hm 8 19 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,25] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-25] := hm 8 22 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,23] := hm 9 0 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,21] := hm 9 3 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,7] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,19] := hm 9 6 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,17] := hm 9 9 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-11,-15] := hm 9 13 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,26,57,58,59,60,61] := hm 9 15 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-58] := hm 9 17 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-59] := hm 9 18 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-60] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-61] := hm 9 20 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,6,56,57,59,60,61] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,22,56,57,59,60,61] := hm 10 5 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,8,56,57,58,60,61] := hm 10 11 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,20,56,57,58,60,61] := hm 10 12 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,10,56,57,58,59,61] := hm 10 18 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,18,56,57,58,59,61] := hm 10 19 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,16,56,57,58,59,60] := hm 11 2 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-56] := hm 11 3 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-58] := hm 11 5 _ rfl

private theorem h271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-59] := hm 11 6 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-60] := hm 11 7 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-1,-27] := hm 11 10 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-3,-25] := hm 11 13 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,23] := hm 11 15 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-7,-21] := hm 11 19 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-11,-17] := hm 12 1 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-63] := hm 12 4 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-65] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-66] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 12 8 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-62] := hm 12 11 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-62] := hm 13 1 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-62] := hm 13 8 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-3,-27] := hm 13 22 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,25] := hm 14 0 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,23] := hm 14 3 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,21] := hm 14 6 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,19] := hm 14 9 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-11,-19] := hm 14 10 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,4,69,70,71,72] := hm 14 11 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-69] := hm 14 13 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-71] := hm 14 15 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-28,-72] := hm 14 16 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,6,68,70,71,72] := hm 14 17 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,26,68,70,71,72] := hm 14 18 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,10,68,69,70,72] := hm 15 5 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,68,69,70,72] := hm 15 6 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,20,68,69,70,71] := hm 15 12 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-68] := hm 15 13 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-69] := hm 15 14 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-71] := hm 15 16 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-5,-27] := hm 15 19 _ rfl

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,25] := hm 15 21 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,23] := hm 16 0 _ rfl

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,21] := hm 16 3 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-11,-21] := hm 16 4 _ rfl

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,6,74,75,76] := hm 16 5 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-74] := hm 16 7 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-76] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,8,73,75,76] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,26,73,75,76] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-73] := hm 16 12 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,22,73,74,75] := hm 16 21 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-73] := hm 16 22 _ rfl

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-74] := hm 16 23 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,7] := hm 17 1 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-7,-27] := hm 17 3 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,9] := hm 17 4 _ rfl

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,25] := hm 17 5 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-9,-25] := hm 17 6 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,23] := hm 17 8 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,8,78,79] := hm 17 10 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-28,-78] := hm 17 12 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,10,77,79] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,26,77,79] := hm 17 15 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,9] := hm 17 22 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-9,-27] := hm 18 0 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,25] := hm 18 2 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-11,-25] := hm 18 3 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,10,81] := hm 18 4 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-81] := hm 18 6 _ rfl

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,26,80] := hm 18 8 _ rfl

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-80] := hm 18 9 _ rfl

private theorem h445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-11,-27] := hm 18 12 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h9 hm _s0 v0

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h16 hm _s0 v0

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h20 hm v0 _s0

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h35 hm v0 _s0

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,31,32,33] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 28 := fun arg => h452 hm arg
  have _s1 : ¬p 33 := fun arg => h453 hm arg
  exact h37 hm _s0 v0 v1 v2 v3 _s1

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h448 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h40 hm v0 _s0 _s1

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h45 hm v0 _s0 v1

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h48 hm v0 v1 _s0

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-37] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h51 hm _s0 v0 v1

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-36] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h54 hm v0 _s0 v1

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h57 hm v0 _s0 v1

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h63 hm v0 v1 _s0

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h66 hm _s0 v0 v1

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-40] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h67 hm _s0 v0 v1

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h74 hm v0 _s0 v1

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-39] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h75 hm v0 _s0 v1

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h78 hm v0 _s0 v1

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h87 hm v0 v1 _s0

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h90 hm _s0 v0 v1

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h91 hm _s0 v0 v1

private theorem h470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h92 hm _s0 v0 v1

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-41] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h105 hm v0 _s0 v1

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h106 hm v0 _s0 v1

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-43] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h107 hm v0 _s0 v1

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h110 hm v0 _s0 v1

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h122 hm v0 v1 _s0

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h125 hm _s0 v0 v1

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h126 hm _s0 v0 v1

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h127 hm _s0 v0 v1

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h128 hm _s0 v0 v1

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-45] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h149 hm v0 _s0 v1

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-46] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h150 hm v0 _s0 v1

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-47] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h151 hm v0 _s0 v1

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-48] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h152 hm v0 _s0 v1

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h155 hm v0 _s0 v1

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h449 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h450 hm arg)
  exact h170 hm v0 _s0 _s1

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h173 hm _s0 v0 v1

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h174 hm _s0 v0 v1

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h175 hm _s0 v0 v1

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h176 hm _s0 v0 v1

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 54 := Classical.byContradiction (fun arg => h485 hm arg)
  exact h177 hm _s0 v0 _s1

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 54 := Classical.byContradiction (fun arg => h485 hm arg)
  exact h184 hm v0 v1 _s0

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 54 := Classical.byContradiction (fun arg => h485 hm arg)
  exact h191 hm v0 v1 _s0

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 54 := Classical.byContradiction (fun arg => h485 hm arg)
  exact h198 hm v0 v1 _s0

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 54 := Classical.byContradiction (fun arg => h485 hm arg)
  exact h205 hm v0 v1 _s0

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h208 hm _s0 _s1 v0

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 49 := fun arg => h495 hm arg
  exact h484 hm _s0 v0

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h209 hm _s0 _s1 v0

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h210 hm _s0 _s1 v0

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h211 hm _s0 _s1 v0

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h212 hm _s0 _s1 v0

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h448 hm arg)
  exact h215 hm v0 _s0 v1

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h496 hm arg
  exact h217 hm v0 _s0

private theorem h503 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h230 hm v0 _s0 v1

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,26,58,59,60,61] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 56 := fun arg => h502 hm arg
  exact h232 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h234 hm _s0 v0 v1

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h235 hm _s0 v0 v1

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h236 hm _s0 v0 v1

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h237 hm _s0 v0 v1

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,6,56,59,60,61] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 56 := fun arg => h502 hm arg
  exact h245 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,22,56,59,60,61] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 56 := fun arg => h502 hm arg
  exact h246 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,8,56,58,60,61] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 56 := fun arg => h502 hm arg
  exact h252 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,20,56,58,60,61] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 56 := fun arg => h502 hm arg
  exact h253 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,10,56,58,59,61] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 56 := fun arg => h502 hm arg
  exact h259 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,18,56,58,59,61] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 56 := fun arg => h502 hm arg
  exact h260 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,16,56,58,59,60] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 56 := fun arg => h502 hm arg
  exact h267 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-56] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h268 hm _s0 v0 v1

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-58] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h270 hm _s0 v0 v1

private theorem h518 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-59] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h271 hm _s0 v0 v1

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-60] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h272 hm _s0 v0 v1

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h448 hm arg)
  have _s1 : p 26 := Classical.byContradiction (fun arg => h451 hm arg)
  exact h275 hm v0 _s0 _s1

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h496 hm arg
  exact h280 hm v0 _s0

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h290 hm v0 _s0 v1

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h293 hm _s0 _s1 v0

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h295 hm _s0 _s1 v0

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h296 hm _s0 _s1 v0

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h297 hm _s0 _s1 v0

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 66 := fun arg => h526 hm arg
  exact h522 hm _s0 v0

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h527 hm arg
  exact h11 hm v0 _s0

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h527 hm arg
  exact h56 hm v0 _s0

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h527 hm arg
  exact h80 hm v0 _s0

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h527 hm arg
  exact h115 hm v0 _s0

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h527 hm arg
  exact h226 hm v0 _s0

private theorem h533 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 61 := Classical.byContradiction (fun arg => h520 hm arg)
  exact h300 hm v0 v1 _s0

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22] := by
  intro v0 v1
  have _s0 : p 61 := Classical.byContradiction (fun arg => h520 hm arg)
  exact h314 hm v0 v1 _s0

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20] := by
  intro v0 v1
  have _s0 : p 61 := Classical.byContradiction (fun arg => h520 hm arg)
  exact h321 hm v0 v1 _s0

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-3] := by
  intro v0 v1
  have _s0 : p 26 := Classical.byContradiction (fun arg => h451 hm arg)
  exact h335 hm v0 v1 _s0

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h496 hm arg
  exact h340 hm v0 _s0

private theorem h538 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h347 hm v0 _s0 v1

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,4,69,71,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h537 hm arg
  exact h348 hm v0 v1 v2 _s0 v3 v4

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-69] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h350 hm v0 _s0 v1

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-71] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h352 hm v0 _s0 v1

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-72] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h353 hm v0 _s0 v1

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,6,68,71,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h537 hm arg
  exact h354 hm v0 v1 v2 _s0 v3 v4

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,26,68,71,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h537 hm arg
  exact h355 hm v0 v1 v2 _s0 v3 v4

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,10,68,69,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h537 hm arg
  exact h366 hm v0 v1 v2 v3 _s0 v4

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,22,68,69,72] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h537 hm arg
  exact h367 hm v0 v1 v2 v3 _s0 v4

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,20,68,69,71] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 69 := fun arg => h537 hm arg
  exact h373 hm v0 v1 v2 v3 _s0 v4

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-68] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h374 hm _s0 v0 v1

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-69] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h375 hm _s0 v0 v1

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-71] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h377 hm _s0 v0 v1

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-5] := by
  intro v0 v1
  have _s0 : p 26 := Classical.byContradiction (fun arg => h451 hm arg)
  exact h380 hm v0 v1 _s0

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h496 hm arg
  exact h385 hm v0 _s0

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h389 hm v0 _s0 v1

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,6,74,76] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 74 := fun arg => h552 hm arg
  exact h390 hm v0 v1 v2 _s0 v3

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-74] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h392 hm v0 _s0 v1

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-76] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h394 hm v0 _s0 v1

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,8,73,76] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 74 := fun arg => h552 hm arg
  exact h395 hm v0 v1 v2 _s0 v3

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,26,73,76] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 74 := fun arg => h552 hm arg
  exact h396 hm v0 v1 v2 _s0 v3

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,22,73,74] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 74 := fun arg => h552 hm arg
  exact h406 hm v0 v1 v2 v3 _s0

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-73] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h407 hm _s0 v0 v1

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-74] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h408 hm _s0 v0 v1

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-7] := by
  intro v0 v1
  have _s0 : p 26 := Classical.byContradiction (fun arg => h451 hm arg)
  exact h412 hm v0 v1 _s0

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h496 hm arg
  exact h417 hm v0 _s0

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,8,78] := by
  intro v0 v1 v2
  have _s0 : ¬p 78 := fun arg => h563 hm arg
  exact h419 hm v0 v1 v2 _s0

private theorem h565 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-78] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h421 hm v0 _s0 v1

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,10,77] := by
  intro v0 v1 v2
  have _s0 : ¬p 78 := fun arg => h563 hm arg
  exact h423 hm v0 v1 v2 _s0

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,26,77] := by
  intro v0 v1 v2
  have _s0 : ¬p 78 := fun arg => h563 hm arg
  exact h424 hm v0 v1 v2 _s0

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-9] := by
  intro v0 v1
  have _s0 : p 26 := Classical.byContradiction (fun arg => h451 hm arg)
  exact h433 hm v0 v1 _s0

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h449 hm arg)
  exact h436 hm v0 _s0 v1

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-81] := by
  intro v0 v1
  have _s0 : p 27 := Classical.byContradiction (fun arg => h18 hm arg)
  exact h439 hm v0 _s0 v1

private theorem h571 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-80] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h442 hm _s0 v0 v1

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h449 hm arg)
  have _s1 : p 26 := Classical.byContradiction (fun arg => h451 hm arg)
  exact h445 hm v0 _s0 _s1

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-81] := by
  intro v0 v1
  have _s0 : ¬p 62 := fun arg => h523 hm arg
  have _s1 : ¬p 46 := fun arg => h531 hm arg
  have _s2 : ¬p 64 := fun arg => h524 hm arg
  have _s3 : p 24 := Classical.byContradiction (fun arg => h435 hm v1 arg)
  have _s4 : ¬p 2 := fun arg => h278 hm _s0 arg _s3
  have _s5 : ¬p 36 := fun arg => h46 hm arg _s4
  have _s6 : p 55 := Classical.byContradiction (fun arg => h501 hm arg _s3)
  have _s7 : ¬p 15 := fun arg => h516 hm arg _s6
  have _s8 : ¬p 35 := fun arg => h50 hm arg _s7 _s5
  have _s9 : ¬p 14 := fun arg => h456 hm _s8 arg
  have _s10 : ¬p 47 := fun arg => h118 hm arg _s9
  have _s11 : ¬p 45 := fun arg => h111 hm arg _s4
  have _s12 : ¬p 9 := fun arg => h570 hm arg v1
  have _s13 : p 48 := Classical.byContradiction (fun arg => h475 hm arg v0)
  have _s14 : p 77 := Classical.byContradiction (fun arg => h415 hm arg v0 _s3)
  have _s15 : p 44 := Classical.byContradiction (fun arg => h147 hm _s13 _s12 arg _s11 _s1 _s10)
  have _s16 : p 76 := Classical.byContradiction (fun arg => h566 hm _s14 _s12 arg)
  have _s17 : p 20 := Classical.byContradiction (fun arg => h109 hm _s15 arg)
  have _s18 : p 6 := Classical.byContradiction (fun arg => h410 hm _s16 arg)
  exact h284 hm _s2 _s18 _s17

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-81] := by
  intro v0 v1
  have _s0 : ¬p 62 := fun arg => h523 hm arg
  have _s1 : ¬p 8 := fun arg => h573 hm arg v1
  have _s2 : ¬p 79 := fun arg => h431 hm arg _s1
  have _s3 : p 25 := Classical.byContradiction (fun arg => h441 hm v1 arg _s2)
  have _s4 : ¬p 32 := fun arg => h31 hm arg _s1
  have _s5 : p 24 := Classical.byContradiction (fun arg => h435 hm v1 arg)
  have _s6 : ¬p 2 := fun arg => h278 hm _s0 arg _s5
  have _s7 : ¬p 29 := fun arg => h22 hm arg _s6
  have _s8 : ¬p 31 := fun arg => h29 hm arg v0
  have _s9 : ¬p 72 := fun arg => h397 hm v0 _s3 arg
  have _s10 : p 30 := Classical.byContradiction (fun arg => h454 hm _s7 arg _s8 _s4)
  have _s11 : ¬p 4 := fun arg => h551 hm _s9 arg
  exact h25 hm _s10 _s11

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 62 := fun arg => h523 hm arg
  have _s1 : ¬p 37 := fun arg => h529 hm arg
  have _s2 : p 24 := Classical.byContradiction (fun arg => h435 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h278 hm _s0 arg _s2
  have _s4 : ¬p 29 := fun arg => h22 hm arg _s3
  have _s5 : ¬p 38 := fun arg => h58 hm arg _s3
  have _s6 : ¬p 8 := fun arg => h573 hm arg v0
  have _s7 : ¬p 32 := fun arg => h31 hm arg _s6
  have _s8 : ¬p 77 := fun arg => h413 hm arg _s6
  have _s9 : ¬p 7 := fun arg => h574 hm arg v0
  have _s10 : ¬p 76 := fun arg => h564 hm arg _s9 _s8
  have _s11 : ¬p 6 := fun arg => h562 hm _s10 arg
  have _s12 : ¬p 31 := fun arg => h28 hm arg _s11
  have _s13 : p 30 := Classical.byContradiction (fun arg => h454 hm _s4 arg _s12 _s7)
  have _s14 : p 4 := Classical.byContradiction (fun arg => h25 hm _s13 arg)
  have _s15 : ¬p 5 := fun arg => h26 hm _s13 arg
  have _s16 : p 39 := Classical.byContradiction (fun arg => h461 hm arg _s14)
  exact h72 hm _s16 _s15 _s1 _s5

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : ¬p 80 := fun arg => h575 hm arg
  exact h569 hm _s0 v0

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h576 hm arg
  exact h15 hm v0 _s0

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h576 hm arg
  exact h214 hm v0 _s0

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h576 hm arg
  exact h337 hm v0 _s0

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h576 hm arg
  exact h382 hm v0 _s0

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h576 hm arg
  exact h414 hm v0 _s0

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6,-5,44] := by
  intro v0 v1 v2
  have _s0 : ¬p 51 := fun arg => h498 hm arg
  have _s1 : ¬p 37 := fun arg => h529 hm arg
  have _s2 : ¬p 41 := fun arg => h530 hm arg
  have _s3 : ¬p 18 := fun arg => h161 hm _s0 v1 arg
  have _s4 : ¬p 40 := fun arg => h77 hm arg _s3
  have _s5 : p 39 := Classical.byContradiction (fun arg => h461 hm arg v1)
  have _s6 : p 38 := Classical.byContradiction (fun arg => h72 hm _s5 v0 _s1 arg)
  have _s7 : ¬p 42 := fun arg => h98 hm arg v0 _s4 _s2 v2
  have _s8 : p 14 := Classical.byContradiction (fun arg => h59 hm _s6 arg)
  exact h84 hm _s7 v1 _s8

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,71,72] := by
  intro v0 v1 v2
  have _s0 : ¬p 68 := fun arg => h579 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h22 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h23 hm v0 arg
  have _s3 : p 67 := Classical.byContradiction (fun arg => h536 hm arg _s1)
  exact h539 hm _s3 _s2 _s0 v1 v2

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 80 := fun arg => h575 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h31 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h32 hm v0 arg
  have _s3 : p 79 := Classical.byContradiction (fun arg => h568 hm arg _s1)
  exact h437 hm _s3 _s2 _s0

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,59] := by
  intro v0 v1
  have _s0 : ¬p 50 := fun arg => h497 hm arg
  have _s1 : ¬p 59 := fun arg => h532 hm arg
  have _s2 : ¬p 55 := fun arg => h578 hm arg
  have _s3 : p 2 := Classical.byContradiction (fun arg => h22 hm v0 arg)
  have _s4 : ¬p 3 := fun arg => h23 hm v0 arg
  have _s5 : p 36 := Classical.byContradiction (fun arg => h457 hm arg _s3)
  have _s6 : ¬p 20 := fun arg => h158 hm _s0 _s3 arg
  have _s7 : ¬p 15 := fun arg => h458 hm arg _s5
  have _s8 : p 35 := Classical.byContradiction (fun arg => h52 hm _s5 _s4 arg)
  have _s9 : ¬p 57 := fun arg => h220 hm arg _s6
  have _s10 : ¬p 60 := fun arg => h515 hm arg _s7 _s2 _s9 v1 _s1
  have _s11 : p 14 := Classical.byContradiction (fun arg => h44 hm _s8 arg)
  exact h503 hm _s10 _s11

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h584 hm arg
  have _s1 : ¬p 31 := fun arg => h28 hm arg v0
  have _s2 : ¬p 43 := fun arg => h85 hm arg v0
  have _s3 : ¬p 58 := fun arg => h222 hm arg v0
  have _s4 : ¬p 29 := fun arg => h585 hm arg _s3
  have _s5 : p 30 := Classical.byContradiction (fun arg => h454 hm _s4 arg _s1 _s0)
  have _s6 : p 4 := Classical.byContradiction (fun arg => h25 hm _s5 arg)
  have _s7 : ¬p 5 := fun arg => h26 hm _s5 arg
  exact h582 hm _s7 _s6 _s2

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h586 hm arg)
  exact h467 hm v0 _s0

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h586 hm arg)
  have _s1 : ¬p 64 := fun arg => h524 hm arg
  exact h284 hm _s1 _s0 v0

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h586 hm arg)
  exact h562 hm v0 _s0

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h587 hm arg)
  exact h470 hm v0 _s0

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h588 hm arg
  exact h13 hm v0 _s0

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h588 hm arg
  exact h109 hm v0 _s0

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h588 hm arg
  exact h220 hm v0 _s0

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h588 hm arg
  exact h343 hm v0 _s0

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h588 hm arg
  exact h388 hm v0 _s0

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 76 := Classical.byContradiction (fun arg => h589 hm arg)
  have _s1 : ¬p 77 := fun arg => h581 hm arg
  exact h564 hm _s0 v0 _s1

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h29 hm v0 _s0

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h471 hm _s0 v0

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h596 hm arg)
  exact h473 hm _s0 v0

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h598 hm arg
  exact h466 hm _s0 v0

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h600 hm arg
  exact h112 hm v0 _s0

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h600 hm arg
  exact h223 hm v0 _s0

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h600 hm arg
  exact h346 hm v0 _s0

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 58 := fun arg => h602 hm arg
  exact h585 hm v0 _s0

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : ¬p 29 := fun arg => h604 hm arg
  have _s1 : ¬p 32 := fun arg => h584 hm arg
  have _s2 : ¬p 31 := fun arg => h597 hm arg
  exact h454 hm _s0 v0 _s2 _s1

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 30 := Classical.byContradiction (fun arg => h605 hm arg)
  exact h25 hm _s0 v0

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : p 30 := Classical.byContradiction (fun arg => h605 hm arg)
  exact h26 hm _s0 v0

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h606 hm arg)
  exact h461 hm v0 _s0

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h606 hm arg)
  exact h551 hm v0 _s0

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h606 hm arg)
  have _s1 : ¬p 42 := fun arg => h599 hm arg
  exact h84 hm _s1 _s0 v0

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : ¬p 5 := fun arg => h607 hm arg
  have _s1 : ¬p 37 := fun arg => h529 hm arg
  have _s2 : p 39 := Classical.byContradiction (fun arg => h608 hm arg)
  exact h72 hm _s2 _s0 _s1 v0

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 5 := fun arg => h607 hm arg
  have _s1 : p 72 := Classical.byContradiction (fun arg => h609 hm arg)
  have _s2 : ¬p 73 := fun arg => h580 hm arg
  have _s3 : ¬p 75 := fun arg => h595 hm arg
  exact h554 hm _s1 _s0 _s2 _s3

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h612 hm)

theorem decoded : (numeric data).relabel (decode 5 7) = specification 5 7 [] := by rfl

theorem covered : (specification 5 7 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 7) unsat

#print axioms covered

end Green28R06.Pair05x07

