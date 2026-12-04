import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair04x06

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
   [12],
   [24],
   [-25,1],
   [-25,-2],
   [25,-1,2],
   [-26,3],
   [-26,-4],
   [26,-3,4],
   [-27,5],
   [-27,-6]]

private def chunk1 : List (List Int) :=
  [[27,-5,6],
   [-28,7],
   [-28,-8],
   [28,-7,8],
   [-29,9],
   [-29,-10],
   [29,-9,10],
   [25,26,27,28,29],
   [-30,1],
   [-30,11],
   [30,-1,-11],
   [-30,2],
   [-30,12],
   [-31,1],
   [-31,13],
   [31,-1,-13],
   [-32,3],
   [-32,11],
   [32,-3,-11],
   [-31,2,32],
   [-31,14,32],
   [-2,-14,-32],
   [-32,4,31],
   [-32,12,31]]

private def chunk2 : List (List Int) :=
  [[-4,-12,-31],
   [-33,1],
   [-33,15],
   [33,-1,-15],
   [-34,3],
   [-34,13],
   [34,-3,-13],
   [-35,5],
   [-35,11],
   [35,-5,-11],
   [-33,2,34,35],
   [-33,16,34,35],
   [-2,-16,-34],
   [-2,-16,-35],
   [-34,4,33,35],
   [-34,14,33,35],
   [-4,-14,-33],
   [-4,-14,-35],
   [-35,6,33,34],
   [-35,12,33,34],
   [-6,-12,-33],
   [-6,-12,-34],
   [-36,1],
   [-36,17]]

private def chunk3 : List (List Int) :=
  [[36,-1,-17],
   [-37,3],
   [-37,15],
   [37,-3,-15],
   [-38,5],
   [-38,13],
   [38,-5,-13],
   [-39,7],
   [-39,11],
   [39,-7,-11],
   [-36,2,37,38,39],
   [-36,18,37,38,39],
   [-2,-18,-37],
   [-2,-18,-38],
   [-2,-18,-39],
   [-37,4,36,38,39],
   [-37,16,36,38,39],
   [-4,-16,-36],
   [-4,-16,-38],
   [-4,-16,-39],
   [-38,6,36,37,39],
   [-38,14,36,37,39],
   [-6,-14,-36],
   [-6,-14,-37]]

private def chunk4 : List (List Int) :=
  [[-6,-14,-39],
   [-39,8,36,37,38],
   [-39,12,36,37,38],
   [-8,-12,-36],
   [-8,-12,-37],
   [-8,-12,-38],
   [-40,1],
   [-40,19],
   [40,-1,-19],
   [-41,3],
   [-41,17],
   [41,-3,-17],
   [-42,5],
   [-42,15],
   [42,-5,-15],
   [-43,7],
   [-43,13],
   [43,-7,-13],
   [-44,9],
   [-44,11],
   [44,-9,-11],
   [-40,2,41,42,43,44],
   [-40,20,41,42,43,44],
   [-2,-20,-41]]

private def chunk5 : List (List Int) :=
  [[-2,-20,-42],
   [-2,-20,-43],
   [-2,-20,-44],
   [-41,4,40,42,43,44],
   [-41,18,40,42,43,44],
   [-4,-18,-40],
   [-4,-18,-42],
   [-4,-18,-43],
   [-4,-18,-44],
   [-42,6,40,41,43,44],
   [-42,16,40,41,43,44],
   [-6,-16,-40],
   [-6,-16,-41],
   [-6,-16,-43],
   [-6,-16,-44],
   [-43,8,40,41,42,44],
   [-43,14,40,41,42,44],
   [-8,-14,-40],
   [-8,-14,-41],
   [-8,-14,-42],
   [-8,-14,-44],
   [-44,10,40,41,42,43],
   [-44,12,40,41,42,43],
   [-10,-12,-40]]

private def chunk6 : List (List Int) :=
  [[-10,-12,-41],
   [-10,-12,-42],
   [-10,-12,-43],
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
   [-49,9],
   [-49,13],
   [49,-9,-13],
   [-45,2,46,47,48,49],
   [-45,22,46,47,48,49],
   [-2,-22,-46],
   [-2,-22,-47],
   [-2,-22,-48],
   [-2,-22,-49]]

private def chunk7 : List (List Int) :=
  [[-46,4,45,47,48,49],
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
   [-8,-16,-46],
   [-8,-16,-47],
   [-8,-16,-49],
   [-49,10,45,46,47,48],
   [-49,14,45,46,47,48],
   [-10,-14,-45],
   [-10,-14,-46],
   [-10,-14,-47],
   [-10,-14,-48]]

private def chunk8 : List (List Int) :=
  [[-50,1],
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
   [-50,2,51,52,53,54],
   [-50,24,51,52,53,54],
   [-2,-24,-51],
   [-2,-24,-52],
   [-2,-24,-53],
   [-2,-24,-54],
   [-51,4,50,52,53,54],
   [-51,22,50,52,53,54],
   [-4,-22,-50]]

private def chunk9 : List (List Int) :=
  [[-4,-22,-52],
   [-4,-22,-53],
   [-4,-22,-54],
   [-52,6,50,51,53,54],
   [-52,20,50,51,53,54],
   [-6,-20,-50],
   [-6,-20,-51],
   [-6,-20,-53],
   [-6,-20,-54],
   [-53,8,50,51,52,54],
   [-53,18,50,51,52,54],
   [-8,-18,-50],
   [-8,-18,-51],
   [-8,-18,-52],
   [-8,-18,-54],
   [-54,10,50,51,52,53],
   [-54,16,50,51,52,53],
   [-10,-16,-50],
   [-10,-16,-51],
   [-10,-16,-52],
   [-10,-16,-53],
   [-55,3],
   [-55,23],
   [55,-3,-23]]

private def chunk10 : List (List Int) :=
  [[-56,5],
   [-56,21],
   [56,-5,-21],
   [-57,7],
   [-57,19],
   [57,-7,-19],
   [-58,9],
   [-58,17],
   [58,-9,-17],
   [-55,4,56,57,58],
   [-55,24,56,57,58],
   [-4,-24,-56],
   [-4,-24,-57],
   [-4,-24,-58],
   [-56,6,55,57,58],
   [-56,22,55,57,58],
   [-6,-22,-55],
   [-6,-22,-57],
   [-6,-22,-58],
   [-57,8,55,56,58],
   [-57,20,55,56,58],
   [-8,-20,-55],
   [-8,-20,-56],
   [-8,-20,-58]]

private def chunk11 : List (List Int) :=
  [[-58,10,55,56,57],
   [-58,18,55,56,57],
   [-10,-18,-55],
   [-10,-18,-56],
   [-10,-18,-57],
   [-59,5],
   [-59,23],
   [59,-5,-23],
   [-60,7],
   [-60,21],
   [60,-7,-21],
   [-61,9],
   [-61,19],
   [61,-9,-19],
   [-59,6,60,61],
   [-59,24,60,61],
   [-6,-24,-60],
   [-6,-24,-61],
   [-60,8,59,61],
   [-60,22,59,61],
   [-8,-22,-59],
   [-8,-22,-61],
   [-61,10,59,60],
   [-61,20,59,60]]

private def chunk12 : List (List Int) :=
  [[-10,-20,-59],
   [-10,-20,-60],
   [-62,7],
   [-62,23],
   [62,-7,-23],
   [-63,9],
   [-63,21],
   [63,-9,-21],
   [-62,8,63],
   [-62,24,63],
   [-8,-24,-63],
   [-63,10,62],
   [-63,22,62],
   [-10,-22,-62],
   [-64,9],
   [-64,23],
   [64,-9,-23],
   [-64,10],
   [-64,24]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 7 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [24] := hm 0 15 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25,-2] := hm 0 17 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,3] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-4] := hm 0 20 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,5] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,-6] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,7] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-8] := hm 1 2 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-10] := hm 1 5 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,26,27,28,29] := hm 1 7 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30,-1,-11] := hm 1 10 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,13] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-1,-13] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,3] := hm 1 16 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-3,-11] := hm 1 18 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31,14,32] := hm 1 20 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-32] := hm 1 21 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,4,31] := hm 1 22 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-12,-31] := hm 2 0 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,15] := hm 2 2 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-1,-15] := hm 2 3 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,3] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,13] := hm 2 5 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-5,-11] := hm 2 9 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-34] := hm 2 12 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-35] := hm 2 13 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,6,33,34] := hm 2 18 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-33] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-34] := hm 2 21 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-1,-17] := hm 3 0 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,15] := hm 3 2 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-7,-11] := hm 3 9 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-37] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-38] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-39] := hm 3 14 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-36] := hm 4 3 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-37] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-38] := hm 4 5 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-1,-19] := hm 4 8 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-3,-17] := hm 4 11 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-7,-13] := hm 4 17 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-9,-11] := hm 4 20 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-41] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-42] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-43] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-44] := hm 5 2 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-44] := hm 5 8 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-44] := hm 5 14 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-44] := hm 5 20 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-40] := hm 5 23 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-41] := hm 6 0 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-42] := hm 6 1 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-12,-43] := hm 6 2 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,21] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-21] := hm 6 5 _ rfl

private theorem h152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,19] := hm 6 7 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,17] := hm 6 10 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,15] := hm 6 13 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,13] := hm 6 16 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-9,-13] := hm 6 17 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,22,46,47,48,49] := hm 6 19 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-47] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-48] := hm 6 22 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-49] := hm 6 23 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,6,45,46,48,49] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,18,45,46,48,49] := hm 7 7 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,8,45,46,47,49] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,16,45,46,47,49] := hm 7 13 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,14,45,46,47,48] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-45] := hm 7 20 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-47] := hm 7 22 _ rfl

private theorem h192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-48] := hm 7 23 _ rfl

private theorem h195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-23] := hm 8 2 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-21] := hm 8 5 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,19] := hm 8 7 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-7,-17] := hm 8 11 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-9,-15] := hm 8 14 _ rfl

private theorem h210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-51] := hm 8 17 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-53] := hm 8 19 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-54] := hm 8 20 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-50] := hm 8 23 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-50] := hm 9 11 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3,-23] := hm 9 23 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,21] := hm 10 1 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,19] := hm 10 4 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,17] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-9,-17] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,4,56,57,58] := hm 10 9 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-24,-56] := hm 10 11 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-24,-58] := hm 10 13 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,6,55,57,58] := hm 10 14 _ rfl

private theorem h256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,22,55,57,58] := hm 10 15 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,18,55,56,57] := hm 11 1 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-55] := hm 11 2 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-56] := hm 11 3 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-5,-23] := hm 11 7 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,21] := hm 11 9 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,19] := hm 11 12 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,6,60,61] := hm 11 14 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-60] := hm 11 16 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,8,59,61] := hm 11 18 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,22,59,61] := hm 11 19 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,7] := hm 12 2 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7,-23] := hm 12 4 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,21] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-9,-21] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,8,63] := hm 12 8 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-63] := hm 12 10 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-22,-62] := hm 12 13 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-9,-23] := hm 12 16 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h1 hm _s0 v0

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h5 hm _s0 v0

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h8 hm _s0 v0

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23] := by
  intro v0
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h14 hm _s0 v0

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h18 hm v0 _s0

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h30 hm v0 _s0

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26,27,28] := by
  intro v0 v1 v2
  have _s0 : ¬p 24 := fun arg => h312 hm arg
  have _s1 : ¬p 28 := fun arg => h313 hm arg
  exact h32 hm _s0 v0 v1 v2 _s1

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [30] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h308 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h310 hm arg)
  exact h35 hm v0 _s0 _s1

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h308 hm arg)
  exact h40 hm v0 _s0 v1

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-3] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h310 hm arg)
  exact h43 hm v0 v1 _s0

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h46 hm _s0 v0 v1

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-31] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h49 hm v0 _s0 v1

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h308 hm arg)
  exact h52 hm v0 _s0 v1

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-5] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h310 hm arg)
  exact h58 hm v0 v1 _s0

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-34] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h61 hm _s0 v0 v1

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-35] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h62 hm _s0 v0 v1

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-33] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h69 hm v0 _s0 v1

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h70 hm v0 _s0 v1

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h308 hm arg)
  exact h73 hm v0 _s0 v1

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-7] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h310 hm arg)
  exact h82 hm v0 v1 _s0

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-37] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h85 hm _s0 v0 v1

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-38] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h86 hm _s0 v0 v1

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h87 hm _s0 v0 v1

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h100 hm v0 _s0 v1

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-37] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h101 hm v0 _s0 v1

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h102 hm v0 _s0 v1

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h308 hm arg)
  exact h105 hm v0 _s0 v1

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h309 hm arg)
  have _s1 : p 10 := Classical.byContradiction (fun arg => h310 hm arg)
  exact h117 hm v0 _s0 _s1

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-41] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h120 hm _s0 v0 v1

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-42] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h121 hm _s0 v0 v1

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h122 hm _s0 v0 v1

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h335 hm arg)
  exact h123 hm _s0 v0 _s1

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h335 hm arg)
  exact h129 hm v0 v1 _s0

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h335 hm arg)
  exact h135 hm v0 v1 _s0

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h335 hm arg)
  exact h141 hm v0 v1 _s0

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h144 hm _s0 _s1 v0

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 39 := fun arg => h343 hm arg
  exact h334 hm _s0 v0

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h145 hm _s0 _s1 v0

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h146 hm _s0 _s1 v0

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 11 := Classical.byContradiction (fun arg => h15 hm arg)
  exact h147 hm _s0 _s1 v0

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h308 hm arg)
  exact h150 hm v0 _s0 v1

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h344 hm arg
  exact h152 hm v0 _s0

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-13] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h309 hm arg)
  exact h162 hm v0 _s0 v1

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,22,47,48,49] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 45 := fun arg => h349 hm arg
  exact h164 hm v0 v1 _s0 v2 v3 v4

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-47] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h166 hm _s0 v0 v1

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h167 hm _s0 v0 v1

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h168 hm _s0 v0 v1

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,6,45,48,49] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 45 := fun arg => h349 hm arg
  exact h175 hm v0 v1 v2 _s0 v3 v4

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,18,45,48,49] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 45 := fun arg => h349 hm arg
  exact h176 hm v0 v1 v2 _s0 v3 v4

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,8,45,47,49] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 45 := fun arg => h349 hm arg
  exact h181 hm v0 v1 v2 _s0 v3 v4

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,16,45,47,49] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 45 := fun arg => h349 hm arg
  exact h182 hm v0 v1 v2 _s0 v3 v4

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,14,45,47,48] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 45 := fun arg => h349 hm arg
  exact h188 hm v0 v1 v2 _s0 v3 v4

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-45] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h189 hm _s0 v0 v1

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-47] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h191 hm _s0 v0 v1

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-48] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h192 hm _s0 v0 v1

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h308 hm arg)
  have _s1 : p 22 := Classical.byContradiction (fun arg => h311 hm arg)
  exact h195 hm v0 _s0 _s1

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h344 hm arg
  exact h200 hm v0 _s0

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-15] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h309 hm arg)
  exact h207 hm v0 _s0 v1

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h210 hm _s0 _s1 v0

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h212 hm _s0 _s1 v0

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h213 hm _s0 _s1 v0

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 53 := fun arg => h368 hm arg
  exact h365 hm _s0 v0

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h369 hm arg
  exact h10 hm v0 _s0

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h369 hm arg
  exact h51 hm v0 _s0

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h369 hm arg
  exact h75 hm v0 _s0

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h369 hm arg
  exact h158 hm v0 _s0

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h363 hm arg)
  exact h216 hm v0 v1 _s0

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 49 := Classical.byContradiction (fun arg => h363 hm arg)
  exact h228 hm v0 v1 _s0

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3] := by
  intro v0 v1
  have _s0 : p 22 := Classical.byContradiction (fun arg => h311 hm arg)
  exact h240 hm v0 v1 _s0

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h344 hm arg
  exact h245 hm v0 _s0

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-17] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h309 hm arg)
  exact h249 hm v0 _s0 v1

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,4,56,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 56 := fun arg => h377 hm arg
  exact h250 hm v0 v1 v2 _s0 v3

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-56] := by
  intro v0 v1
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h252 hm v0 _s0 v1

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-58] := by
  intro v0 v1
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h254 hm v0 _s0 v1

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,6,55,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 56 := fun arg => h377 hm arg
  exact h255 hm v0 v1 v2 _s0 v3

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,22,55,58] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 56 := fun arg => h377 hm arg
  exact h256 hm v0 v1 v2 _s0 v3

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,18,55,56] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 56 := fun arg => h377 hm arg
  exact h266 hm v0 v1 v2 v3 _s0

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-55] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h267 hm _s0 v0 v1

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-56] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h268 hm _s0 v0 v1

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-5] := by
  intro v0 v1
  have _s0 : p 22 := Classical.byContradiction (fun arg => h311 hm arg)
  exact h272 hm v0 v1 _s0

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h344 hm arg
  exact h277 hm v0 _s0

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,6,60] := by
  intro v0 v1 v2
  have _s0 : ¬p 60 := fun arg => h388 hm arg
  exact h279 hm v0 v1 v2 _s0

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-60] := by
  intro v0 v1
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h281 hm v0 _s0 v1

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,8,59] := by
  intro v0 v1 v2
  have _s0 : ¬p 60 := fun arg => h388 hm arg
  exact h283 hm v0 v1 v2 _s0

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,22,59] := by
  intro v0 v1 v2
  have _s0 : ¬p 60 := fun arg => h388 hm arg
  exact h284 hm v0 v1 v2 _s0

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7] := by
  intro v0 v1
  have _s0 : p 22 := Classical.byContradiction (fun arg => h311 hm arg)
  exact h293 hm v0 v1 _s0

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-21] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h309 hm arg)
  exact h296 hm v0 _s0 v1

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-63] := by
  intro v0 v1
  have _s0 : p 23 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-62] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h302 hm _s0 v0 v1

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h309 hm arg)
  have _s1 : p 22 := Classical.byContradiction (fun arg => h311 hm arg)
  exact h305 hm v0 _s0 _s1

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,-21] := by
  intro v0 v1
  have _s0 : ¬p 50 := fun arg => h366 hm arg
  have _s1 : ¬p 52 := fun arg => h367 hm arg
  have _s2 : ¬p 47 := fun arg => h373 hm arg
  have _s3 : ¬p 2 := fun arg => h198 hm _s0 arg v1
  have _s4 : ¬p 31 := fun arg => h41 hm arg _s3
  have _s5 : p 44 := Classical.byContradiction (fun arg => h348 hm arg v1)
  have _s6 : ¬p 13 := fun arg => h360 hm arg _s5
  have _s7 : ¬p 30 := fun arg => h45 hm arg _s6 _s4
  have _s8 : ¬p 12 := fun arg => h316 hm _s7 arg
  have _s9 : ¬p 48 := fun arg => h161 hm arg _s8
  have _s10 : p 6 := Classical.byContradiction (fun arg => h291 hm v0 arg)
  have _s11 : ¬p 21 := fun arg => h396 hm arg v0
  have _s12 : ¬p 16 := fun arg => h204 hm _s1 _s10 arg
  have _s13 : p 46 := Classical.byContradiction (fun arg => h351 hm _s5 _s11 arg _s2 _s9)
  exact h155 hm _s13 _s12

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : ¬p 50 := fun arg => h366 hm arg
  have _s1 : ¬p 32 := fun arg => h371 hm arg
  have _s2 : ¬p 2 := fun arg => h198 hm _s0 arg v0
  have _s3 : ¬p 25 := fun arg => h20 hm arg _s2
  have _s4 : ¬p 33 := fun arg => h53 hm arg _s2
  have _s5 : ¬p 61 := fun arg => h398 hm arg v0
  have _s6 : ¬p 6 := fun arg => h393 hm _s5 arg
  have _s7 : ¬p 27 := fun arg => h26 hm arg _s6
  have _s8 : p 26 := Classical.byContradiction (fun arg => h314 hm _s3 arg _s7)
  have _s9 : p 4 := Classical.byContradiction (fun arg => h23 hm _s8 arg)
  have _s10 : ¬p 5 := fun arg => h24 hm _s8 arg
  have _s11 : p 34 := Classical.byContradiction (fun arg => h321 hm arg _s9)
  exact h67 hm _s11 _s10 _s1 _s4

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h399 hm arg
  exact h13 hm v0 _s0

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h399 hm arg
  exact h149 hm v0 _s0

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h399 hm arg
  exact h242 hm v0 _s0

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h399 hm arg
  exact h274 hm v0 _s0

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h399 hm arg
  exact h295 hm v0 _s0

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,31] := by
  intro v0 v1
  have _s0 : p 2 := Classical.byContradiction (fun arg => h20 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h21 hm v0 arg
  have _s2 : p 31 := Classical.byContradiction (fun arg => h317 hm arg _s0)
  exact h47 hm _s2 _s1 v1

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13,28] := by
  intro v0 v1
  have _s0 : ¬p 32 := fun arg => h371 hm arg
  have _s1 : ¬p 30 := fun arg => h39 hm arg v0
  have _s2 : ¬p 33 := fun arg => h54 hm arg v0
  have _s3 : ¬p 25 := fun arg => h405 hm arg _s1
  have _s4 : p 26 := Classical.byContradiction (fun arg => h314 hm _s3 arg v1)
  have _s5 : p 4 := Classical.byContradiction (fun arg => h23 hm _s4 arg)
  have _s6 : ¬p 5 := fun arg => h24 hm _s4 arg
  have _s7 : p 34 := Classical.byContradiction (fun arg => h321 hm arg _s5)
  exact h67 hm _s7 _s6 _s0 _s2

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 59 := fun arg => h403 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h23 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h24 hm v0 arg
  have _s3 : p 58 := Classical.byContradiction (fun arg => h387 hm arg _s1)
  exact h389 hm _s3 _s2 _s0

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h407 hm arg
  have _s1 : ¬p 40 := fun arg => h345 hm arg
  have _s2 : ¬p 55 := fun arg => h402 hm arg
  have _s3 : p 12 := Classical.byContradiction (fun arg => h406 hm arg v0)
  have _s4 : p 30 := Classical.byContradiction (fun arg => h316 hm arg _s3)
  have _s5 : ¬p 3 := fun arg => h319 hm arg _s4
  have _s6 : p 25 := Classical.byContradiction (fun arg => h314 hm arg _s0 v0)
  have _s7 : p 2 := Classical.byContradiction (fun arg => h20 hm _s6 arg)
  have _s8 : ¬p 16 := fun arg => h108 hm _s1 _s7 arg
  have _s9 : p 54 := Classical.byContradiction (fun arg => h376 hm arg _s7)
  have _s10 : ¬p 57 := fun arg => h248 hm arg _s8
  exact h379 hm _s9 _s5 _s2 _s10

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h408 hm arg)
  exact h26 hm _s0 v0

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h408 hm arg)
  exact h27 hm _s0 v0

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h409 hm arg)
  exact h327 hm v0 _s0

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h409 hm arg)
  have _s1 : ¬p 42 := fun arg => h347 hm arg
  exact h114 hm _s1 _s0 v0

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h409 hm arg)
  have _s1 : ¬p 52 := fun arg => h367 hm arg
  exact h204 hm _s1 _s0 v0

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h409 hm arg)
  exact h393 hm v0 _s0

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 61 := Classical.byContradiction (fun arg => h414 hm arg)
  have _s1 : ¬p 7 := fun arg => h410 hm arg
  have _s2 : ¬p 62 := fun arg => h404 hm arg
  exact h297 hm _s0 _s1 _s2

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h415 hm)

theorem decoded : (numeric data).relabel (decode 4 6) = specification 4 6 [] := by rfl

theorem covered : (specification 4 6 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 4 6) unsat

#print axioms covered

end Green28R06.Pair04x06

