import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair03x08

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
   [10],
   [26],
   [-27,1],
   [-27,-2],
   [27,-1,2],
   [-28,3],
   [-28,-4],
   [28,-3,4],
   [-29,5]]

private def chunk1 : List (List Int) :=
  [[-29,-6],
   [29,-5,6],
   [-30,7],
   [-30,-8],
   [30,-7,8],
   [27,28,29,30],
   [-31,1],
   [-31,9],
   [31,-1,-9],
   [-31,2],
   [-31,10],
   [-32,1],
   [-32,11],
   [32,-1,-11],
   [-33,3],
   [-33,9],
   [33,-3,-9],
   [-32,2,33],
   [-32,12,33],
   [-2,-12,-33],
   [-33,4,32],
   [-33,10,32],
   [-4,-10,-32],
   [-34,1]]

private def chunk2 : List (List Int) :=
  [[-34,13],
   [34,-1,-13],
   [-35,3],
   [-35,11],
   [35,-3,-11],
   [-36,5],
   [-36,9],
   [36,-5,-9],
   [-34,2,35,36],
   [-34,14,35,36],
   [-2,-14,-35],
   [-2,-14,-36],
   [-35,4,34,36],
   [-35,12,34,36],
   [-4,-12,-34],
   [-4,-12,-36],
   [-36,6,34,35],
   [-36,10,34,35],
   [-6,-10,-34],
   [-6,-10,-35],
   [-37,1],
   [-37,15],
   [37,-1,-15],
   [-38,3]]

private def chunk3 : List (List Int) :=
  [[-38,13],
   [38,-3,-13],
   [-39,5],
   [-39,11],
   [39,-5,-11],
   [-40,7],
   [-40,9],
   [40,-7,-9],
   [-37,2,38,39,40],
   [-37,16,38,39,40],
   [-2,-16,-38],
   [-2,-16,-39],
   [-2,-16,-40],
   [-38,4,37,39,40],
   [-38,14,37,39,40],
   [-4,-14,-37],
   [-4,-14,-39],
   [-4,-14,-40],
   [-39,6,37,38,40],
   [-39,12,37,38,40],
   [-6,-12,-37],
   [-6,-12,-38],
   [-6,-12,-40],
   [-40,8,37,38,39]]

private def chunk4 : List (List Int) :=
  [[-40,10,37,38,39],
   [-8,-10,-37],
   [-8,-10,-38],
   [-8,-10,-39],
   [-41,1],
   [-41,17],
   [41,-1,-17],
   [-42,3],
   [-42,15],
   [42,-3,-15],
   [-43,5],
   [-43,13],
   [43,-5,-13],
   [-44,7],
   [-44,11],
   [44,-7,-11],
   [-41,2,42,43,44],
   [-41,18,42,43,44],
   [-2,-18,-42],
   [-2,-18,-43],
   [-2,-18,-44],
   [-42,4,41,43,44],
   [-42,16,41,43,44],
   [-4,-16,-41]]

private def chunk5 : List (List Int) :=
  [[-4,-16,-43],
   [-4,-16,-44],
   [-43,6,41,42,44],
   [-43,14,41,42,44],
   [-6,-14,-41],
   [-6,-14,-42],
   [-6,-14,-44],
   [-44,8,41,42,43],
   [-44,12,41,42,43],
   [-8,-12,-41],
   [-8,-12,-42],
   [-8,-12,-43],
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
   [48,-7,-13]]

private def chunk6 : List (List Int) :=
  [[-45,2,46,47,48],
   [-45,20,46,47,48],
   [-2,-20,-46],
   [-2,-20,-47],
   [-2,-20,-48],
   [-46,4,45,47,48],
   [-46,18,45,47,48],
   [-4,-18,-45],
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
   [-50,3]]

private def chunk7 : List (List Int) :=
  [[-50,19],
   [50,-3,-19],
   [-51,5],
   [-51,17],
   [51,-5,-17],
   [-52,7],
   [-52,15],
   [52,-7,-15],
   [-49,2,50,51,52],
   [-49,22,50,51,52],
   [-2,-22,-50],
   [-2,-22,-51],
   [-2,-22,-52],
   [-50,4,49,51,52],
   [-50,20,49,51,52],
   [-4,-20,-49],
   [-4,-20,-51],
   [-4,-20,-52],
   [-51,6,49,50,52],
   [-51,18,49,50,52],
   [-6,-18,-49],
   [-6,-18,-50],
   [-6,-18,-52],
   [-52,8,49,50,51]]

private def chunk8 : List (List Int) :=
  [[-52,16,49,50,51],
   [-8,-16,-49],
   [-8,-16,-50],
   [-8,-16,-51],
   [-53,1],
   [-53,23],
   [53,-1,-23],
   [-54,3],
   [-54,21],
   [54,-3,-21],
   [-55,5],
   [-55,19],
   [55,-5,-19],
   [-56,7],
   [-56,17],
   [56,-7,-17],
   [-53,2,54,55,56],
   [-53,24,54,55,56],
   [-2,-24,-54],
   [-2,-24,-55],
   [-2,-24,-56],
   [-54,4,53,55,56],
   [-54,22,53,55,56],
   [-4,-22,-53]]

private def chunk9 : List (List Int) :=
  [[-4,-22,-55],
   [-4,-22,-56],
   [-55,6,53,54,56],
   [-55,20,53,54,56],
   [-6,-20,-53],
   [-6,-20,-54],
   [-6,-20,-56],
   [-56,8,53,54,55],
   [-56,18,53,54,55],
   [-8,-18,-53],
   [-8,-18,-54],
   [-8,-18,-55],
   [-57,1],
   [-57,25],
   [57,-1,-25],
   [-58,3],
   [-58,23],
   [58,-3,-23],
   [-59,5],
   [-59,21],
   [59,-5,-21],
   [-60,7],
   [-60,19],
   [60,-7,-19]]

private def chunk10 : List (List Int) :=
  [[-57,2,58,59,60],
   [-57,26,58,59,60],
   [-2,-26,-58],
   [-2,-26,-59],
   [-2,-26,-60],
   [-58,4,57,59,60],
   [-58,24,57,59,60],
   [-4,-24,-57],
   [-4,-24,-59],
   [-4,-24,-60],
   [-59,6,57,58,60],
   [-59,22,57,58,60],
   [-6,-22,-57],
   [-6,-22,-58],
   [-6,-22,-60],
   [-60,8,57,58,59],
   [-60,20,57,58,59],
   [-8,-20,-57],
   [-8,-20,-58],
   [-8,-20,-59],
   [-61,3],
   [-61,25],
   [61,-3,-25],
   [-62,5]]

private def chunk11 : List (List Int) :=
  [[-62,23],
   [62,-5,-23],
   [-63,7],
   [-63,21],
   [63,-7,-21],
   [-61,4,62,63],
   [-61,26,62,63],
   [-4,-26,-62],
   [-4,-26,-63],
   [-62,6,61,63],
   [-62,24,61,63],
   [-6,-24,-61],
   [-6,-24,-63],
   [-63,8,61,62],
   [-63,22,61,62],
   [-8,-22,-61],
   [-8,-22,-62],
   [-64,5],
   [-64,25],
   [64,-5,-25],
   [-65,7],
   [-65,23],
   [65,-7,-23],
   [-64,6,65]]

private def chunk12 : List (List Int) :=
  [[-64,26,65],
   [-6,-26,-65],
   [-65,8,64],
   [-65,24,64],
   [-8,-24,-64],
   [-66,7],
   [-66,25],
   [66,-7,-25],
   [-66,8],
   [-66,26]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 6 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h16 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10] := hm 0 15 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [26] := hm 0 16 _ rfl

private theorem h19 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27,-2] := hm 0 18 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,3] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-4] := hm 0 21 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,5] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29,-6] := hm 1 0 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-8] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27,28,29,30] := hm 1 5 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31,-1,-9] := hm 1 8 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,11] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-1,-11] := hm 1 13 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-3,-9] := hm 1 16 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-12,-33] := hm 1 19 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,4,32] := hm 1 20 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-10,-32] := hm 1 22 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,13] := hm 2 0 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-1,-13] := hm 2 1 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35,-3,-11] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,5] := hm 2 5 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-5,-9] := hm 2 7 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-35] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-14,-36] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,12,34,36] := hm 2 13 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-34] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-10,-35] := hm 2 19 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-1,-15] := hm 2 22 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38,-3,-13] := hm 3 1 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,-5,-11] := hm 3 4 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-7,-9] := hm 3 7 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-38] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-39] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-40] := hm 3 12 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-40] := hm 3 17 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12,-40] := hm 3 22 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-37] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-38] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-10,-39] := hm 4 3 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-1,-17] := hm 4 6 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,15] := hm 4 8 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,5] := hm 4 10 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-7,-11] := hm 4 15 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,18,42,43,44] := hm 4 17 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-43] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-44] := hm 4 20 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,6,41,42,44] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,14,41,42,44] := hm 5 3 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,12,41,42,43] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-41] := hm 5 9 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-12,-43] := hm 5 11 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,19] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-1,-19] := hm 5 14 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,15] := hm 5 19 _ rfl

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,13] := hm 5 22 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-7,-13] := hm 5 23 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,20,46,47,48] := hm 6 1 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-46] := hm 6 2 _ rfl

private theorem h149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-48] := hm 6 4 _ rfl

private theorem h150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,4,45,47,48] := hm 6 5 _ rfl

private theorem h151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,18,45,47,48] := hm 6 6 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,14,45,46,47] := hm 6 16 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-45] := hm 6 17 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-46] := hm 6 18 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-21] := hm 6 22 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,19] := hm 7 0 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,5] := hm 7 2 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,15] := hm 7 6 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,22,50,51,52] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-50] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-51] := hm 7 11 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49,51,52] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,20,49,51,52] := hm 7 14 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,6,49,50,52] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,18,49,50,52] := hm 7 19 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,23] := hm 8 5 _ rfl

private theorem h199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-23] := hm 8 6 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,19] := hm 8 11 _ rfl

private theorem h208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-7,-17] := hm 8 15 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-54] := hm 8 18 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-55] := hm 8 19 _ rfl

private theorem h213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-56] := hm 8 20 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-53] := hm 9 9 _ rfl

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-54] := hm 9 10 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-55] := hm 9 11 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-25] := hm 9 14 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-3,-23] := hm 9 17 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-5,-21] := hm 9 20 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-7,-19] := hm 9 23 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-58] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-59] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-60] := hm 10 4 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-24,-57] := hm 10 7 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-22,-57] := hm 10 12 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,3] := hm 10 20 _ rfl

private theorem h263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-3,-25] := hm 10 22 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,23] := hm 11 0 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-5,-23] := hm 11 1 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,21] := hm 11 3 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-7,-21] := hm 11 4 _ rfl

private theorem h270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,4,62,63] := hm 11 5 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-62] := hm 11 7 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-63] := hm 11 8 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,6,61,63] := hm 11 9 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-61] := hm 11 15 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-62] := hm 11 16 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,5] := hm 11 17 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-5,-25] := hm 11 19 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,23] := hm 11 21 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-7,-23] := hm 11 22 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,6,65] := hm 11 23 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-26,-65] := hm 12 1 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-24,-64] := hm 12 4 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-7,-25] := hm 12 7 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h1 hm _s0 v0

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h4 hm _s0 v0

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 9 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h7 hm _s0 v0

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h15 hm _s0 v0

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h19 hm v0 _s0

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h28 hm v0 _s0

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28,29] := by
  intro v0 v1
  have _s0 : ¬p 26 := fun arg => h303 hm arg
  have _s1 : ¬p 29 := fun arg => h304 hm arg
  exact h30 hm _s0 v0 v1 _s1

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [31] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h299 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h301 hm arg)
  exact h33 hm v0 _s0 _s1

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32,-11] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h299 hm arg)
  exact h38 hm v0 _s0 v1

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33,-3] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h301 hm arg)
  exact h41 hm v0 v1 _s0

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-33] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h44 hm _s0 v0 v1

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-32] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h47 hm v0 _s0 v1

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [34,-13] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h299 hm arg)
  exact h50 hm v0 _s0 v1

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [36,-5] := by
  intro v0 v1
  have _s0 : p 8 := Classical.byContradiction (fun arg => h301 hm arg)
  exact h56 hm v0 v1 _s0

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-35] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h59 hm _s0 v0 v1

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h60 hm _s0 v0 v1

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h67 hm v0 _s0 v1

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-35] := by
  intro v0 v1
  have _s0 : p 9 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h68 hm v0 _s0 v1

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h299 hm arg)
  exact h71 hm v0 _s0 v1

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h300 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h301 hm arg)
  exact h80 hm v0 _s0 _s1

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-38] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h83 hm _s0 v0 v1

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-39] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h84 hm _s0 v0 v1

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h318 hm arg)
  exact h85 hm _s0 v0 _s1

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h318 hm arg)
  exact h90 hm v0 v1 _s0

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-12] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h318 hm arg)
  exact h95 hm v0 v1 _s0

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h98 hm _s0 _s1 v0

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h324 hm arg
  exact h317 hm _s0 v0

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h99 hm _s0 _s1 v0

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  have _s1 : p 9 := Classical.byContradiction (fun arg => h16 hm arg)
  exact h100 hm _s0 _s1 v0

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h299 hm arg)
  exact h103 hm v0 _s0 v1

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h325 hm arg
  exact h105 hm v0 _s0

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-11] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h300 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,18,43,44] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 41 := fun arg => h329 hm arg
  exact h114 hm v0 v1 _s0 v2 v3

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-43] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h116 hm _s0 v0 v1

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-44] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h117 hm _s0 v0 v1

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,6,41,44] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 41 := fun arg => h329 hm arg
  exact h123 hm v0 v1 v2 _s0 v3

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,14,41,44] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 41 := fun arg => h329 hm arg
  exact h124 hm v0 v1 v2 _s0 v3

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,12,41,43] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 41 := fun arg => h329 hm arg
  exact h129 hm v0 v1 v2 _s0 v3

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-41] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h130 hm _s0 v0 v1

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-43] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h299 hm arg)
  exact h135 hm v0 _s0 v1

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h325 hm arg
  exact h140 hm v0 _s0

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-13] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h300 hm arg)
  exact h144 hm v0 _s0 v1

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,20,46,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 46 := fun arg => h340 hm arg
  exact h146 hm v0 v1 v2 _s0 v3

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-46] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h147 hm _s0 v0 v1

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-48] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h149 hm _s0 v0 v1

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,4,45,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 46 := fun arg => h340 hm arg
  exact h150 hm v0 v1 v2 _s0 v3

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,18,45,48] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 46 := fun arg => h340 hm arg
  exact h151 hm v0 v1 v2 _s0 v3

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,14,45,46] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 46 := fun arg => h340 hm arg
  exact h161 hm v0 v1 v2 v3 _s0

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-45] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h162 hm _s0 v0 v1

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-46] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h163 hm _s0 v0 v1

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h299 hm arg)
  exact h167 hm v0 _s0 v1

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h325 hm arg
  exact h175 hm v0 _s0

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,22,50,51] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 51 := fun arg => h351 hm arg
  exact h178 hm v0 v1 v2 v3 _s0

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49,51] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 51 := fun arg => h351 hm arg
  exact h182 hm v0 v1 v2 v3 _s0

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,20,49,51] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 51 := fun arg => h351 hm arg
  exact h183 hm v0 v1 v2 v3 _s0

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,6,49,50] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 51 := fun arg => h351 hm arg
  exact h187 hm v0 v1 v2 v3 _s0

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,18,49,50] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 51 := fun arg => h351 hm arg
  exact h188 hm v0 v1 v2 v3 _s0

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h299 hm arg)
  exact h199 hm v0 _s0 v1

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-17] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h300 hm arg)
  exact h208 hm v0 _s0 v1

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h211 hm _s0 v0 v1

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h212 hm _s0 v0 v1

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  exact h213 hm _s0 v0 v1

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-53] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h226 hm _s0 v0 v1

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-54] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h227 hm _s0 v0 v1

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-55] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h228 hm _s0 v0 v1

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h299 hm arg)
  have _s1 : p 24 := Classical.byContradiction (fun arg => h302 hm arg)
  exact h231 hm v0 _s0 _s1

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-19] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h300 hm arg)
  exact h240 hm v0 _s0 v1

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h243 hm _s0 _s1 v0

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h244 hm _s0 _s1 v0

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h5 hm arg)
  have _s1 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h245 hm _s0 _s1 v0

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 59 := fun arg => h371 hm arg
  exact h368 hm _s0 v0

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h372 hm arg
  exact h12 hm v0 _s0

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h372 hm arg
  exact h134 hm v0 _s0

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h372 hm arg
  exact h169 hm v0 _s0

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h372 hm arg
  exact h204 hm v0 _s0

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-24] := by
  intro v0 v1
  have _s0 : p 56 := Classical.byContradiction (fun arg => h367 hm arg)
  exact h248 hm v0 v1 _s0

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-22] := by
  intro v0 v1
  have _s0 : p 56 := Classical.byContradiction (fun arg => h367 hm arg)
  exact h253 hm v0 v1 _s0

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-3] := by
  intro v0 v1
  have _s0 : p 24 := Classical.byContradiction (fun arg => h302 hm arg)
  exact h263 hm v0 v1 _s0

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-21] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h300 hm arg)
  exact h269 hm v0 _s0 v1

private theorem h381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-62] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h272 hm v0 _s0 v1

private theorem h382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-63] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h273 hm v0 _s0 v1

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-61] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h280 hm _s0 v0 v1

private theorem h384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-62] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h281 hm _s0 v0 v1

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-5] := by
  intro v0 v1
  have _s0 : p 24 := Classical.byContradiction (fun arg => h302 hm arg)
  exact h284 hm v0 v1 _s0

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-23] := by
  intro v0 v1
  have _s0 : p 6 := Classical.byContradiction (fun arg => h300 hm arg)
  exact h287 hm v0 _s0 v1

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-65] := by
  intro v0 v1
  have _s0 : p 25 := Classical.byContradiction (fun arg => h17 hm arg)
  exact h290 hm v0 _s0 v1

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-64] := by
  intro v0 v1
  have _s0 : p 7 := Classical.byContradiction (fun arg => h6 hm arg)
  exact h293 hm _s0 v0 v1

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h300 hm arg)
  have _s1 : p 24 := Classical.byContradiction (fun arg => h302 hm arg)
  exact h296 hm v0 _s0 _s1

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 57 := fun arg => h369 hm arg
  have _s1 : ¬p 58 := fun arg => h370 hm arg
  have _s2 : p 22 := Classical.byContradiction (fun arg => h286 hm v0 arg)
  have _s3 : ¬p 5 := fun arg => h387 hm arg v0
  have _s4 : ¬p 2 := fun arg => h234 hm _s0 arg _s2
  have _s5 : ¬p 27 := fun arg => h21 hm arg _s4
  have _s6 : ¬p 60 := fun arg => h261 hm arg _s4
  have _s7 : p 28 := Classical.byContradiction (fun arg => h305 hm _s5 arg)
  have _s8 : p 4 := Classical.byContradiction (fun arg => h24 hm _s7 arg)
  have _s9 : ¬p 20 := fun arg => h237 hm _s1 _s8 arg
  have _s10 : p 61 := Classical.byContradiction (fun arg => h266 hm arg _s8 _s2)
  have _s11 : ¬p 62 := fun arg => h268 hm arg _s9
  exact h274 hm _s10 _s3 _s6 _s11

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 64 := fun arg => h390 hm arg
  exact h386 hm _s0 v0

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h391 hm arg
  exact h14 hm v0 _s0

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h391 hm arg
  exact h198 hm v0 _s0

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h391 hm arg
  exact h265 hm v0 _s0

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 64 := fun arg => h390 hm arg
  have _s1 : ¬p 38 := fun arg => h327 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h282 hm v0 arg)
  have _s3 : p 5 := Classical.byContradiction (fun arg => h288 hm v0 arg _s0)
  have _s4 : ¬p 10 := fun arg => h77 hm _s1 _s2 arg
  have _s5 : ¬p 28 := fun arg => h25 hm arg _s3
  have _s6 : ¬p 31 := fun arg => h37 hm arg _s4
  have _s7 : p 27 := Classical.byContradiction (fun arg => h305 hm arg _s5)
  have _s8 : p 2 := Classical.byContradiction (fun arg => h21 hm _s7 arg)
  have _s9 : ¬p 3 := fun arg => h22 hm _s7 arg
  have _s10 : p 32 := Classical.byContradiction (fun arg => h308 hm arg _s8)
  exact h45 hm _s10 _s9 _s6

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 63 := fun arg => h395 hm arg
  exact h385 hm _s0 v0

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h396 hm arg
  exact h3 hm v0 _s0

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h396 hm arg
  exact h24 hm v0 _s0

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h396 hm arg
  exact h54 hm v0 _s0

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h396 hm arg
  exact h107 hm v0 _s0

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h396 hm arg
  exact h171 hm v0 _s0

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [28] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h398 hm arg
  exact h305 hm v0 _s0

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h402 hm arg)
  exact h21 hm _s0 v0

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 27 := Classical.byContradiction (fun arg => h402 hm arg)
  exact h22 hm _s0 v0

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h403 hm arg)
  exact h308 hm v0 _s0

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h403 hm arg)
  have _s1 : ¬p 37 := fun arg => h326 hm arg
  exact h74 hm _s1 _s0 v0

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h403 hm arg)
  exact h379 hm v0 _s0

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h405 hm arg)
  exact h309 hm v0 _s0

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [32] := by
  intro v0
  have _s0 : p 32 := Classical.byContradiction (fun arg => h405 hm arg)
  have _s1 : ¬p 3 := fun arg => h404 hm arg
  exact h45 hm _s0 _s1 v0

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h406 hm arg
  exact h9 hm v0 _s0

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h406 hm arg
  exact h49 hm v0 _s0

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h406 hm arg
  exact h143 hm v0 _s0

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : p 60 := Classical.byContradiction (fun arg => h407 hm arg)
  exact h383 hm v0 _s0

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63] := by
  intro v0
  have _s0 : p 60 := Classical.byContradiction (fun arg => h407 hm arg)
  have _s1 : ¬p 61 := fun arg => h394 hm arg
  have _s2 : ¬p 3 := fun arg => h404 hm arg
  exact h270 hm _s0 _s2 _s1 v0

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 11 := fun arg => h408 hm arg
  have _s1 : ¬p 33 := fun arg => h411 hm arg
  have _s2 : ¬p 35 := fun arg => h399 hm arg
  exact h62 hm v0 _s0 _s1 _s2

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 31 := Classical.byContradiction (fun arg => h409 hm arg)
  exact h37 hm _s0 v0

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 47 := fun arg => h412 hm arg
  have _s1 : ¬p 44 := fun arg => h374 hm arg
  have _s2 : ¬p 3 := fun arg => h404 hm arg
  exact h345 hm v0 _s2 _s1 _s0

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 21 := fun arg => h413 hm arg
  have _s1 : ¬p 49 := fun arg => h375 hm arg
  have _s2 : ¬p 50 := fun arg => h401 hm arg
  exact h352 hm v0 _s0 _s1 _s2

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [21] := by
  intro v0
  have _s0 : p 62 := Classical.byContradiction (fun arg => h414 hm arg)
  exact h268 hm _s0 v0

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 34 := fun arg => h415 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h416 hm arg)
  have _s2 : p 2 := Classical.byContradiction (fun arg => h403 hm arg)
  exact h53 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h420 hm)

theorem decoded : (numeric data).relabel (decode 3 8) = specification 3 8 [] := by rfl

theorem covered : (specification 3 8 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 3 8) unsat

#print axioms covered

end Green28R06.Pair03x08

