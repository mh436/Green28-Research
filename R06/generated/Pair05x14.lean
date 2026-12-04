import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x14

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
   [-36,35],
   [-38,37],
   [-40,39],
   [-42,41],
   [14]]

private def chunk1 : List (List Int) :=
  [[42],
   [-43,1],
   [-43,-2],
   [43,-1,2],
   [-44,3],
   [-44,-4],
   [44,-3,4],
   [-45,5],
   [-45,-6],
   [45,-5,6],
   [-46,7],
   [-46,-8],
   [46,-7,8],
   [-47,9],
   [-47,-10],
   [47,-9,10],
   [-48,11],
   [-48,-12],
   [48,-11,12],
   [43,44,45,46,47,48],
   [-49,1],
   [-49,13],
   [49,-1,-13],
   [-49,2]]

private def chunk2 : List (List Int) :=
  [[-49,14],
   [-50,1],
   [-50,15],
   [50,-1,-15],
   [-51,3],
   [-51,13],
   [51,-3,-13],
   [-50,2,51],
   [-50,16,51],
   [-2,-16,-51],
   [-51,4,50],
   [-51,14,50],
   [-4,-14,-50],
   [-52,1],
   [-52,17],
   [52,-1,-17],
   [-53,3],
   [-53,15],
   [53,-3,-15],
   [-54,5],
   [-54,13],
   [54,-5,-13],
   [-52,2,53,54],
   [-52,18,53,54]]

private def chunk3 : List (List Int) :=
  [[-2,-18,-53],
   [-2,-18,-54],
   [-53,4,52,54],
   [-53,16,52,54],
   [-4,-16,-52],
   [-4,-16,-54],
   [-54,6,52,53],
   [-54,14,52,53],
   [-6,-14,-52],
   [-6,-14,-53],
   [-55,1],
   [-55,19],
   [55,-1,-19],
   [-56,3],
   [-56,17],
   [56,-3,-17],
   [-57,5],
   [-57,15],
   [57,-5,-15],
   [-58,7],
   [-58,13],
   [58,-7,-13],
   [-55,2,56,57,58],
   [-55,20,56,57,58]]

private def chunk4 : List (List Int) :=
  [[-2,-20,-56],
   [-2,-20,-57],
   [-2,-20,-58],
   [-56,4,55,57,58],
   [-56,18,55,57,58],
   [-4,-18,-55],
   [-4,-18,-57],
   [-4,-18,-58],
   [-57,6,55,56,58],
   [-57,16,55,56,58],
   [-6,-16,-55],
   [-6,-16,-56],
   [-6,-16,-58],
   [-58,8,55,56,57],
   [-58,14,55,56,57],
   [-8,-14,-55],
   [-8,-14,-56],
   [-8,-14,-57],
   [-59,1],
   [-59,21],
   [59,-1,-21],
   [-60,3],
   [-60,19],
   [60,-3,-19]]

private def chunk5 : List (List Int) :=
  [[-61,5],
   [-61,17],
   [61,-5,-17],
   [-62,7],
   [-62,15],
   [62,-7,-15],
   [-63,9],
   [-63,13],
   [63,-9,-13],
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
   [-6,-18,-59]]

private def chunk6 : List (List Int) :=
  [[-6,-18,-60],
   [-6,-18,-62],
   [-6,-18,-63],
   [-62,8,59,60,61,63],
   [-62,16,59,60,61,63],
   [-8,-16,-59],
   [-8,-16,-60],
   [-8,-16,-61],
   [-8,-16,-63],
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
   [66,-5,-19]]

private def chunk7 : List (List Int) :=
  [[-67,7],
   [-67,17],
   [67,-7,-17],
   [-68,9],
   [-68,15],
   [68,-9,-15],
   [-69,11],
   [-69,13],
   [69,-11,-13],
   [-64,2,65,66,67,68,69],
   [-64,24,65,66,67,68,69],
   [-2,-24,-65],
   [-2,-24,-66],
   [-2,-24,-67],
   [-2,-24,-68],
   [-2,-24,-69],
   [-65,4,64,66,67,68,69],
   [-65,22,64,66,67,68,69],
   [-4,-22,-64],
   [-4,-22,-66],
   [-4,-22,-67],
   [-4,-22,-68],
   [-4,-22,-69],
   [-66,6,64,65,67,68,69]]

private def chunk8 : List (List Int) :=
  [[-66,20,64,65,67,68,69],
   [-6,-20,-64],
   [-6,-20,-65],
   [-6,-20,-67],
   [-6,-20,-68],
   [-6,-20,-69],
   [-67,8,64,65,66,68,69],
   [-67,18,64,65,66,68,69],
   [-8,-18,-64],
   [-8,-18,-65],
   [-8,-18,-66],
   [-8,-18,-68],
   [-8,-18,-69],
   [-68,10,64,65,66,67,69],
   [-68,16,64,65,66,67,69],
   [-10,-16,-64],
   [-10,-16,-65],
   [-10,-16,-66],
   [-10,-16,-67],
   [-10,-16,-69],
   [-69,12,64,65,66,67,68],
   [-69,14,64,65,66,67,68],
   [-12,-14,-64],
   [-12,-14,-65]]

private def chunk9 : List (List Int) :=
  [[-12,-14,-66],
   [-12,-14,-67],
   [-12,-14,-68],
   [-70,1],
   [-70,25],
   [70,-1,-25],
   [-71,3],
   [-71,23],
   [71,-3,-23],
   [-72,5],
   [-72,21],
   [72,-5,-21],
   [-73,7],
   [-73,19],
   [73,-7,-19],
   [-74,9],
   [-74,17],
   [74,-9,-17],
   [-75,11],
   [-75,15],
   [75,-11,-15],
   [-70,2,71,72,73,74,75],
   [-70,26,71,72,73,74,75],
   [-2,-26,-71]]

private def chunk10 : List (List Int) :=
  [[-2,-26,-72],
   [-2,-26,-73],
   [-2,-26,-74],
   [-2,-26,-75],
   [-71,4,70,72,73,74,75],
   [-71,24,70,72,73,74,75],
   [-4,-24,-70],
   [-4,-24,-72],
   [-4,-24,-73],
   [-4,-24,-74],
   [-4,-24,-75],
   [-72,6,70,71,73,74,75],
   [-72,22,70,71,73,74,75],
   [-6,-22,-70],
   [-6,-22,-71],
   [-6,-22,-73],
   [-6,-22,-74],
   [-6,-22,-75],
   [-73,8,70,71,72,74,75],
   [-73,20,70,71,72,74,75],
   [-8,-20,-70],
   [-8,-20,-71],
   [-8,-20,-72],
   [-8,-20,-74]]

private def chunk11 : List (List Int) :=
  [[-8,-20,-75],
   [-74,10,70,71,72,73,75],
   [-74,18,70,71,72,73,75],
   [-10,-18,-70],
   [-10,-18,-71],
   [-10,-18,-72],
   [-10,-18,-73],
   [-10,-18,-75],
   [-75,12,70,71,72,73,74],
   [-75,16,70,71,72,73,74],
   [-12,-16,-70],
   [-12,-16,-71],
   [-12,-16,-72],
   [-12,-16,-73],
   [-12,-16,-74],
   [-76,1],
   [-76,27],
   [76,-1,-27],
   [-77,3],
   [-77,25],
   [77,-3,-25],
   [-78,5],
   [-78,23],
   [78,-5,-23]]

private def chunk12 : List (List Int) :=
  [[-79,7],
   [-79,21],
   [79,-7,-21],
   [-80,9],
   [-80,19],
   [80,-9,-19],
   [-81,11],
   [-81,17],
   [81,-11,-17],
   [-76,2,77,78,79,80,81],
   [-76,28,77,78,79,80,81],
   [-2,-28,-77],
   [-2,-28,-78],
   [-2,-28,-79],
   [-2,-28,-80],
   [-2,-28,-81],
   [-77,4,76,78,79,80,81],
   [-77,26,76,78,79,80,81],
   [-4,-26,-76],
   [-4,-26,-78],
   [-4,-26,-79],
   [-4,-26,-80],
   [-4,-26,-81],
   [-78,6,76,77,79,80,81]]

private def chunk13 : List (List Int) :=
  [[-78,24,76,77,79,80,81],
   [-6,-24,-76],
   [-6,-24,-77],
   [-6,-24,-79],
   [-6,-24,-80],
   [-6,-24,-81],
   [-79,8,76,77,78,80,81],
   [-79,22,76,77,78,80,81],
   [-8,-22,-76],
   [-8,-22,-77],
   [-8,-22,-78],
   [-8,-22,-80],
   [-8,-22,-81],
   [-80,10,76,77,78,79,81],
   [-80,20,76,77,78,79,81],
   [-10,-20,-76],
   [-10,-20,-77],
   [-10,-20,-78],
   [-10,-20,-79],
   [-10,-20,-81],
   [-81,12,76,77,78,79,80],
   [-81,18,76,77,78,79,80],
   [-12,-18,-76],
   [-12,-18,-77]]

private def chunk14 : List (List Int) :=
  [[-12,-18,-78],
   [-12,-18,-79],
   [-12,-18,-80],
   [-82,1],
   [-82,29],
   [82,-1,-29],
   [-83,3],
   [-83,27],
   [83,-3,-27],
   [-84,5],
   [-84,25],
   [84,-5,-25],
   [-85,7],
   [-85,23],
   [85,-7,-23],
   [-86,9],
   [-86,21],
   [86,-9,-21],
   [-87,11],
   [-87,19],
   [87,-11,-19],
   [-82,2,83,84,85,86,87],
   [-82,30,83,84,85,86,87],
   [-2,-30,-83]]

private def chunk15 : List (List Int) :=
  [[-2,-30,-84],
   [-2,-30,-85],
   [-2,-30,-86],
   [-2,-30,-87],
   [-83,4,82,84,85,86,87],
   [-83,28,82,84,85,86,87],
   [-4,-28,-82],
   [-4,-28,-84],
   [-4,-28,-85],
   [-4,-28,-86],
   [-4,-28,-87],
   [-84,6,82,83,85,86,87],
   [-84,26,82,83,85,86,87],
   [-6,-26,-82],
   [-6,-26,-83],
   [-6,-26,-85],
   [-6,-26,-86],
   [-6,-26,-87],
   [-85,8,82,83,84,86,87],
   [-85,24,82,83,84,86,87],
   [-8,-24,-82],
   [-8,-24,-83],
   [-8,-24,-84],
   [-8,-24,-86]]

private def chunk16 : List (List Int) :=
  [[-8,-24,-87],
   [-86,10,82,83,84,85,87],
   [-86,22,82,83,84,85,87],
   [-10,-22,-82],
   [-10,-22,-83],
   [-10,-22,-84],
   [-10,-22,-85],
   [-10,-22,-87],
   [-87,12,82,83,84,85,86],
   [-87,20,82,83,84,85,86],
   [-12,-20,-82],
   [-12,-20,-83],
   [-12,-20,-84],
   [-12,-20,-85],
   [-12,-20,-86],
   [-88,1],
   [-88,31],
   [88,-1,-31],
   [-89,3],
   [-89,29],
   [89,-3,-29],
   [-90,5],
   [-90,27],
   [90,-5,-27]]

private def chunk17 : List (List Int) :=
  [[-91,7],
   [-91,25],
   [91,-7,-25],
   [-92,9],
   [-92,23],
   [92,-9,-23],
   [-93,11],
   [-93,21],
   [93,-11,-21],
   [-88,2,89,90,91,92,93],
   [-88,32,89,90,91,92,93],
   [-2,-32,-89],
   [-2,-32,-90],
   [-2,-32,-91],
   [-2,-32,-92],
   [-2,-32,-93],
   [-89,4,88,90,91,92,93],
   [-89,30,88,90,91,92,93],
   [-4,-30,-88],
   [-4,-30,-90],
   [-4,-30,-91],
   [-4,-30,-92],
   [-4,-30,-93],
   [-90,6,88,89,91,92,93]]

private def chunk18 : List (List Int) :=
  [[-90,28,88,89,91,92,93],
   [-6,-28,-88],
   [-6,-28,-89],
   [-6,-28,-91],
   [-6,-28,-92],
   [-6,-28,-93],
   [-91,8,88,89,90,92,93],
   [-91,26,88,89,90,92,93],
   [-8,-26,-88],
   [-8,-26,-89],
   [-8,-26,-90],
   [-8,-26,-92],
   [-8,-26,-93],
   [-92,10,88,89,90,91,93],
   [-92,24,88,89,90,91,93],
   [-10,-24,-88],
   [-10,-24,-89],
   [-10,-24,-90],
   [-10,-24,-91],
   [-10,-24,-93],
   [-93,12,88,89,90,91,92],
   [-93,22,88,89,90,91,92],
   [-12,-22,-88],
   [-12,-22,-89]]

private def chunk19 : List (List Int) :=
  [[-12,-22,-90],
   [-12,-22,-91],
   [-12,-22,-92],
   [-94,1],
   [-94,33],
   [94,-1,-33],
   [-95,3],
   [-95,31],
   [95,-3,-31],
   [-96,5],
   [-96,29],
   [96,-5,-29],
   [-97,7],
   [-97,27],
   [97,-7,-27],
   [-98,9],
   [-98,25],
   [98,-9,-25],
   [-99,11],
   [-99,23],
   [99,-11,-23],
   [-94,2,95,96,97,98,99],
   [-94,34,95,96,97,98,99],
   [-2,-34,-95]]

private def chunk20 : List (List Int) :=
  [[-2,-34,-96],
   [-2,-34,-97],
   [-2,-34,-98],
   [-2,-34,-99],
   [-95,4,94,96,97,98,99],
   [-95,32,94,96,97,98,99],
   [-4,-32,-94],
   [-4,-32,-96],
   [-4,-32,-97],
   [-4,-32,-98],
   [-4,-32,-99],
   [-96,6,94,95,97,98,99],
   [-96,30,94,95,97,98,99],
   [-6,-30,-94],
   [-6,-30,-95],
   [-6,-30,-97],
   [-6,-30,-98],
   [-6,-30,-99],
   [-97,8,94,95,96,98,99],
   [-97,28,94,95,96,98,99],
   [-8,-28,-94],
   [-8,-28,-95],
   [-8,-28,-96],
   [-8,-28,-98]]

private def chunk21 : List (List Int) :=
  [[-8,-28,-99],
   [-98,10,94,95,96,97,99],
   [-98,26,94,95,96,97,99],
   [-10,-26,-94],
   [-10,-26,-95],
   [-10,-26,-96],
   [-10,-26,-97],
   [-10,-26,-99],
   [-99,12,94,95,96,97,98],
   [-99,24,94,95,96,97,98],
   [-12,-24,-94],
   [-12,-24,-95],
   [-12,-24,-96],
   [-12,-24,-97],
   [-12,-24,-98],
   [-100,1],
   [-100,35],
   [100,-1,-35],
   [-101,3],
   [-101,33],
   [101,-3,-33],
   [-102,5],
   [-102,31],
   [102,-5,-31]]

private def chunk22 : List (List Int) :=
  [[-103,7],
   [-103,29],
   [103,-7,-29],
   [-104,9],
   [-104,27],
   [104,-9,-27],
   [-105,11],
   [-105,25],
   [105,-11,-25],
   [-100,2,101,102,103,104,105],
   [-100,36,101,102,103,104,105],
   [-2,-36,-101],
   [-2,-36,-102],
   [-2,-36,-103],
   [-2,-36,-104],
   [-2,-36,-105],
   [-101,4,100,102,103,104,105],
   [-101,34,100,102,103,104,105],
   [-4,-34,-100],
   [-4,-34,-102],
   [-4,-34,-103],
   [-4,-34,-104],
   [-4,-34,-105],
   [-102,6,100,101,103,104,105]]

private def chunk23 : List (List Int) :=
  [[-102,32,100,101,103,104,105],
   [-6,-32,-100],
   [-6,-32,-101],
   [-6,-32,-103],
   [-6,-32,-104],
   [-6,-32,-105],
   [-103,8,100,101,102,104,105],
   [-103,30,100,101,102,104,105],
   [-8,-30,-100],
   [-8,-30,-101],
   [-8,-30,-102],
   [-8,-30,-104],
   [-8,-30,-105],
   [-104,10,100,101,102,103,105],
   [-104,28,100,101,102,103,105],
   [-10,-28,-100],
   [-10,-28,-101],
   [-10,-28,-102],
   [-10,-28,-103],
   [-10,-28,-105],
   [-105,12,100,101,102,103,104],
   [-105,26,100,101,102,103,104],
   [-12,-26,-100],
   [-12,-26,-101]]

private def chunk24 : List (List Int) :=
  [[-12,-26,-102],
   [-12,-26,-103],
   [-12,-26,-104],
   [-106,1],
   [-106,37],
   [106,-1,-37],
   [-107,3],
   [-107,35],
   [107,-3,-35],
   [-108,5],
   [-108,33],
   [108,-5,-33],
   [-109,7],
   [-109,31],
   [109,-7,-31],
   [-110,9],
   [-110,29],
   [110,-9,-29],
   [-111,11],
   [-111,27],
   [111,-11,-27],
   [-106,2,107,108,109,110,111],
   [-106,38,107,108,109,110,111],
   [-2,-38,-107]]

private def chunk25 : List (List Int) :=
  [[-2,-38,-108],
   [-2,-38,-109],
   [-2,-38,-110],
   [-2,-38,-111],
   [-107,4,106,108,109,110,111],
   [-107,36,106,108,109,110,111],
   [-4,-36,-106],
   [-4,-36,-108],
   [-4,-36,-109],
   [-4,-36,-110],
   [-4,-36,-111],
   [-108,6,106,107,109,110,111],
   [-108,34,106,107,109,110,111],
   [-6,-34,-106],
   [-6,-34,-107],
   [-6,-34,-109],
   [-6,-34,-110],
   [-6,-34,-111],
   [-109,8,106,107,108,110,111],
   [-109,32,106,107,108,110,111],
   [-8,-32,-106],
   [-8,-32,-107],
   [-8,-32,-108],
   [-8,-32,-110]]

private def chunk26 : List (List Int) :=
  [[-8,-32,-111],
   [-110,10,106,107,108,109,111],
   [-110,30,106,107,108,109,111],
   [-10,-30,-106],
   [-10,-30,-107],
   [-10,-30,-108],
   [-10,-30,-109],
   [-10,-30,-111],
   [-111,12,106,107,108,109,110],
   [-111,28,106,107,108,109,110],
   [-12,-28,-106],
   [-12,-28,-107],
   [-12,-28,-108],
   [-12,-28,-109],
   [-12,-28,-110],
   [-112,1],
   [-112,39],
   [112,-1,-39],
   [-113,3],
   [-113,37],
   [113,-3,-37],
   [-114,5],
   [-114,35],
   [114,-5,-35]]

private def chunk27 : List (List Int) :=
  [[-115,7],
   [-115,33],
   [115,-7,-33],
   [-116,9],
   [-116,31],
   [116,-9,-31],
   [-117,11],
   [-117,29],
   [117,-11,-29],
   [-112,2,113,114,115,116,117],
   [-112,40,113,114,115,116,117],
   [-2,-40,-113],
   [-2,-40,-114],
   [-2,-40,-115],
   [-2,-40,-116],
   [-2,-40,-117],
   [-113,4,112,114,115,116,117],
   [-113,38,112,114,115,116,117],
   [-4,-38,-112],
   [-4,-38,-114],
   [-4,-38,-115],
   [-4,-38,-116],
   [-4,-38,-117],
   [-114,6,112,113,115,116,117]]

private def chunk28 : List (List Int) :=
  [[-114,36,112,113,115,116,117],
   [-6,-36,-112],
   [-6,-36,-113],
   [-6,-36,-115],
   [-6,-36,-116],
   [-6,-36,-117],
   [-115,8,112,113,114,116,117],
   [-115,34,112,113,114,116,117],
   [-8,-34,-112],
   [-8,-34,-113],
   [-8,-34,-114],
   [-8,-34,-116],
   [-8,-34,-117],
   [-116,10,112,113,114,115,117],
   [-116,32,112,113,114,115,117],
   [-10,-32,-112],
   [-10,-32,-113],
   [-10,-32,-114],
   [-10,-32,-115],
   [-10,-32,-117],
   [-117,12,112,113,114,115,116],
   [-117,30,112,113,114,115,116],
   [-12,-30,-112],
   [-12,-30,-113]]

private def chunk29 : List (List Int) :=
  [[-12,-30,-114],
   [-12,-30,-115],
   [-12,-30,-116],
   [-118,1],
   [-118,41],
   [118,-1,-41],
   [-119,3],
   [-119,39],
   [119,-3,-39],
   [-120,5],
   [-120,37],
   [120,-5,-37],
   [-121,7],
   [-121,35],
   [121,-7,-35],
   [-122,9],
   [-122,33],
   [122,-9,-33],
   [-123,11],
   [-123,31],
   [123,-11,-31],
   [-118,2,119,120,121,122,123],
   [-118,42,119,120,121,122,123],
   [-2,-42,-119]]

private def chunk30 : List (List Int) :=
  [[-2,-42,-120],
   [-2,-42,-121],
   [-2,-42,-122],
   [-2,-42,-123],
   [-119,4,118,120,121,122,123],
   [-119,40,118,120,121,122,123],
   [-4,-40,-118],
   [-4,-40,-120],
   [-4,-40,-121],
   [-4,-40,-122],
   [-4,-40,-123],
   [-120,6,118,119,121,122,123],
   [-120,38,118,119,121,122,123],
   [-6,-38,-118],
   [-6,-38,-119],
   [-6,-38,-121],
   [-6,-38,-122],
   [-6,-38,-123],
   [-121,8,118,119,120,122,123],
   [-121,36,118,119,120,122,123],
   [-8,-36,-118],
   [-8,-36,-119],
   [-8,-36,-120],
   [-8,-36,-122]]

private def chunk31 : List (List Int) :=
  [[-8,-36,-123],
   [-122,10,118,119,120,121,123],
   [-122,34,118,119,120,121,123],
   [-10,-34,-118],
   [-10,-34,-119],
   [-10,-34,-120],
   [-10,-34,-121],
   [-10,-34,-123],
   [-123,12,118,119,120,121,122],
   [-123,32,118,119,120,121,122],
   [-12,-32,-118],
   [-12,-32,-119],
   [-12,-32,-120],
   [-12,-32,-121],
   [-12,-32,-122],
   [-124,3],
   [-124,41],
   [124,-3,-41],
   [-125,5],
   [-125,39],
   [125,-5,-39],
   [-126,7],
   [-126,37],
   [126,-7,-37]]

private def chunk32 : List (List Int) :=
  [[-127,9],
   [-127,35],
   [127,-9,-35],
   [-128,11],
   [-128,33],
   [128,-11,-33],
   [-124,4,125,126,127,128],
   [-124,42,125,126,127,128],
   [-4,-42,-125],
   [-4,-42,-126],
   [-4,-42,-127],
   [-4,-42,-128],
   [-125,6,124,126,127,128],
   [-125,40,124,126,127,128],
   [-6,-40,-124],
   [-6,-40,-126],
   [-6,-40,-127],
   [-6,-40,-128],
   [-126,8,124,125,127,128],
   [-126,38,124,125,127,128],
   [-8,-38,-124],
   [-8,-38,-125],
   [-8,-38,-127],
   [-8,-38,-128]]

private def chunk33 : List (List Int) :=
  [[-127,10,124,125,126,128],
   [-127,36,124,125,126,128],
   [-10,-36,-124],
   [-10,-36,-125],
   [-10,-36,-126],
   [-10,-36,-128],
   [-128,12,124,125,126,127],
   [-128,34,124,125,126,127],
   [-12,-34,-124],
   [-12,-34,-125],
   [-12,-34,-126],
   [-12,-34,-127],
   [-129,5],
   [-129,41],
   [129,-5,-41],
   [-130,7],
   [-130,39],
   [130,-7,-39],
   [-131,9],
   [-131,37],
   [131,-9,-37],
   [-132,11],
   [-132,35],
   [132,-11,-35]]

private def chunk34 : List (List Int) :=
  [[-129,6,130,131,132],
   [-129,42,130,131,132],
   [-6,-42,-130],
   [-6,-42,-131],
   [-6,-42,-132],
   [-130,8,129,131,132],
   [-130,40,129,131,132],
   [-8,-40,-129],
   [-8,-40,-131],
   [-8,-40,-132],
   [-131,10,129,130,132],
   [-131,38,129,130,132],
   [-10,-38,-129],
   [-10,-38,-130],
   [-10,-38,-132],
   [-132,12,129,130,131],
   [-132,36,129,130,131],
   [-12,-36,-129],
   [-12,-36,-130],
   [-12,-36,-131],
   [-133,7],
   [-133,41],
   [133,-7,-41],
   [-134,9]]

private def chunk35 : List (List Int) :=
  [[-134,39],
   [134,-9,-39],
   [-135,11],
   [-135,37],
   [135,-11,-37],
   [-133,8,134,135],
   [-133,42,134,135],
   [-8,-42,-134],
   [-8,-42,-135],
   [-134,10,133,135],
   [-134,40,133,135],
   [-10,-40,-133],
   [-10,-40,-135],
   [-135,12,133,134],
   [-135,38,133,134],
   [-12,-38,-133],
   [-12,-38,-134],
   [-136,9],
   [-136,41],
   [136,-9,-41],
   [-137,11],
   [-137,39],
   [137,-11,-39],
   [-136,10,137]]

private def chunk36 : List (List Int) :=
  [[-136,42,137],
   [-10,-42,-137],
   [-137,12,136],
   [-137,40,136],
   [-12,-40,-136],
   [-138,11],
   [-138,41],
   [138,-11,-41],
   [-138,12],
   [-138,42]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36]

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

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,41] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-2] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,3] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-4] := hm 1 5 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,5] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-6] := hm 1 8 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,7] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-8] := hm 1 11 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,9] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-10] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-9,10] := hm 1 15 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-12] := hm 1 17 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,44,45,46,47,48] := hm 1 19 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-13] := hm 1 22 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,15] := hm 2 2 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-15] := hm 2 3 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,3] := hm 2 4 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-13] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,16,51] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-51] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,4,50] := hm 2 10 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-50] := hm 2 12 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,17] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-17] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,3] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,15] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3,-15] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,5] := hm 2 19 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-5,-13] := hm 2 21 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-53] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-54] := hm 3 1 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,4,52,54] := hm 3 2 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,6,52,53] := hm 3 6 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-52] := hm 3 8 _ rfl

private theorem h82 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-53] := hm 3 9 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,19] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-19] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,3] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,17] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-3,-17] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,5] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,15] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-5,-15] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,7] := hm 3 19 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-7,-13] := hm 3 21 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-56] := hm 4 0 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-57] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-58] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,4,55,57,58] := hm 4 3 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,6,55,56,58] := hm 4 8 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,16,55,56,58] := hm 4 9 _ rfl

private theorem h110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,8,55,56,57] := hm 4 13 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-55] := hm 4 15 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-56] := hm 4 16 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-57] := hm 4 17 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,21] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-21] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,3] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,19] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-3,-19] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,5] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,17] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-5,-17] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,7] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,15] := hm 5 4 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,9] := hm 5 6 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-9,-13] := hm 5 8 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,22,60,61,62,63] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-60] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-61] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-62] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-63] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,4,59,61,62,63] := hm 5 15 _ rfl

private theorem h143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,18,59,60,62,63] := hm 5 22 _ rfl

private theorem h154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,10,59,60,61,62] := hm 6 9 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-59] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-60] := hm 6 12 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-61] := hm 6 13 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-62] := hm 6 14 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-1,-23] := hm 6 17 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-3,-21] := hm 6 20 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-5,-19] := hm 6 23 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-7,-17] := hm 7 2 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-9,-15] := hm 7 5 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-11,-13] := hm 7 8 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-65] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-66] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-67] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-68] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-69] := hm 7 15 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-69] := hm 7 22 _ rfl

private theorem h198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-69] := hm 8 5 _ rfl

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-69] := hm 8 12 _ rfl

private theorem h212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-69] := hm 8 19 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-64] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-65] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-66] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-67] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-68] := hm 9 2 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,25] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-1,-25] := hm 9 5 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,23] := hm 9 7 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,5] := hm 9 9 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,7] := hm 9 12 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-7,-19] := hm 9 14 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,9] := hm 9 15 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,17] := hm 9 16 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,15] := hm 9 19 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-11,-15] := hm 9 20 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,26,71,72,73,74,75] := hm 9 22 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-72] := hm 10 0 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-73] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-74] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-75] := hm 10 3 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,6,70,71,73,74,75] := hm 10 11 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,22,70,71,73,74,75] := hm 10 12 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,8,70,71,72,74,75] := hm 10 18 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,20,70,71,72,74,75] := hm 10 19 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,10,70,71,72,73,75] := hm 11 1 _ rfl

private theorem h267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,18,70,71,72,73,75] := hm 11 2 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,16,70,71,72,73,74] := hm 11 9 _ rfl

private theorem h275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-70] := hm 11 10 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-72] := hm 11 12 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-73] := hm 11 13 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-74] := hm 11 14 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-1,-27] := hm 11 17 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,3] := hm 11 18 _ rfl

private theorem h287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,23] := hm 11 22 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,7] := hm 12 0 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,21] := hm 12 1 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,9] := hm 12 3 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,17] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-11,-17] := hm 12 8 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,28,77,78,79,80,81] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-77] := hm 12 11 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-79] := hm 12 13 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-80] := hm 12 14 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-81] := hm 12 15 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,4,76,78,79,80,81] := hm 12 16 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,26,76,78,79,80,81] := hm 12 17 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,8,76,77,78,80,81] := hm 13 6 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,22,76,77,78,80,81] := hm 13 7 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,10,76,77,78,79,81] := hm 13 13 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,20,76,77,78,79,81] := hm 13 14 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,18,76,77,78,79,80] := hm 13 21 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-76] := hm 13 22 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-77] := hm 13 23 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-79] := hm 14 1 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-80] := hm 14 2 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,29] := hm 14 4 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-1,-29] := hm 14 5 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,5] := hm 14 9 _ rfl

private theorem h350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,23] := hm 14 13 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,21] := hm 14 16 _ rfl

private theorem h357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-11,-19] := hm 14 20 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,30,83,84,85,86,87] := hm 14 22 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-83] := hm 14 23 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-84] := hm 15 0 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-86] := hm 15 2 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-87] := hm 15 3 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,4,82,84,85,86,87] := hm 15 4 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,28,82,84,85,86,87] := hm 15 5 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,6,82,83,85,86,87] := hm 15 11 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,26,82,83,85,86,87] := hm 15 12 _ rfl

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,10,82,83,84,85,87] := hm 16 1 _ rfl

private theorem h387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,22,82,83,84,85,87] := hm 16 2 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,20,82,83,84,85,86] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-82] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-83] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-84] := hm 16 12 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-86] := hm 16 14 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,31] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-1,-31] := hm 16 17 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,3] := hm 16 18 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-3,-29] := hm 16 20 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,5] := hm 16 21 _ rfl

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,7] := hm 17 0 _ rfl

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-7,-25] := hm 17 2 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,23] := hm 17 4 _ rfl

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,21] := hm 17 7 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-11,-21] := hm 17 8 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,32,89,90,91,92,93] := hm 17 10 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-89] := hm 17 11 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-90] := hm 17 12 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-91] := hm 17 13 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-93] := hm 17 15 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,4,88,90,91,92,93] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,30,88,90,91,92,93] := hm 17 17 _ rfl

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,6,88,89,91,92,93] := hm 17 23 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,28,88,89,91,92,93] := hm 18 0 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,8,88,89,90,92,93] := hm 18 6 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,26,88,89,90,92,93] := hm 18 7 _ rfl

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,22,88,89,90,91,92] := hm 18 21 _ rfl

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-88] := hm 18 22 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-89] := hm 18 23 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-90] := hm 19 0 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-91] := hm 19 1 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,33] := hm 19 4 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-1,-33] := hm 19 5 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,31] := hm 19 7 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,5] := hm 19 9 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-5,-29] := hm 19 11 _ rfl

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,7] := hm 19 12 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,9] := hm 19 15 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,23] := hm 19 19 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,34,95,96,97,98,99] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-95] := hm 19 23 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-96] := hm 20 0 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-97] := hm 20 1 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-98] := hm 20 2 _ rfl

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,4,94,96,97,98,99] := hm 20 4 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,32,94,96,97,98,99] := hm 20 5 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,6,94,95,97,98,99] := hm 20 11 _ rfl

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,30,94,95,97,98,99] := hm 20 12 _ rfl

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,8,94,95,96,98,99] := hm 20 18 _ rfl

private theorem h500 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,28,94,95,96,98,99] := hm 20 19 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,10,94,95,96,97,99] := hm 21 1 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,26,94,95,96,97,99] := hm 21 2 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-1,-35] := hm 21 17 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,31] := hm 21 22 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,7] := hm 22 0 _ rfl

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,9] := hm 22 3 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-11,-25] := hm 22 8 _ rfl

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-101] := hm 22 11 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-102] := hm 22 12 _ rfl

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-103] := hm 22 13 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-104] := hm 22 14 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-105] := hm 22 15 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-100] := hm 23 22 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-101] := hm 23 23 _ rfl

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-102] := hm 24 0 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-103] := hm 24 1 _ rfl

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-104] := hm 24 2 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-1,-37] := hm 24 5 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,35] := hm 24 7 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,5] := hm 24 9 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,31] := hm 24 13 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,9] := hm 24 15 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,27] := hm 24 19 _ rfl

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-11,-27] := hm 24 20 _ rfl

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,38,107,108,109,110,111] := hm 24 22 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-107] := hm 24 23 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-108] := hm 25 0 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-109] := hm 25 1 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-110] := hm 25 2 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-111] := hm 25 3 _ rfl

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-106] := hm 26 10 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-107] := hm 26 11 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-108] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-109] := hm 26 13 _ rfl

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-110] := hm 26 14 _ rfl

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,39] := hm 26 16 _ rfl

private theorem h642 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-1,-39] := hm 26 17 _ rfl

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,37] := hm 26 19 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,5] := hm 26 21 _ rfl

private theorem h648 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-5,-35] := hm 26 23 _ rfl

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,7] := hm 27 0 _ rfl

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,31] := hm 27 4 _ rfl

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,29] := hm 27 7 _ rfl

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-11,-29] := hm 27 8 _ rfl

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-113] := hm 27 11 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-114] := hm 27 12 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-115] := hm 27 13 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-116] := hm 27 14 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-117] := hm 27 15 _ rfl

private theorem h672 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,6,112,113,115,116,117] := hm 27 23 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-112] := hm 28 22 _ rfl

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-113] := hm 28 23 _ rfl

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-114] := hm 29 0 _ rfl

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-115] := hm 29 1 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-116] := hm 29 2 _ rfl

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-1,-41] := hm 29 5 _ rfl

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-3,-39] := hm 29 8 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-5,-37] := hm 29 11 _ rfl

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-7,-35] := hm 29 14 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-9,-33] := hm 29 17 _ rfl

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-11,-31] := hm 29 20 _ rfl

private theorem h720 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-119] := hm 29 23 _ rfl

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-120] := hm 30 0 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-121] := hm 30 1 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-122] := hm 30 2 _ rfl

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-123] := hm 30 3 _ rfl

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-118] := hm 30 6 _ rfl

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-118] := hm 30 13 _ rfl

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36,-118] := hm 30 20 _ rfl

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34,-118] := hm 31 3 _ rfl

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,3] := hm 31 15 _ rfl

private theorem h762 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-3,-41] := hm 31 17 _ rfl

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,5] := hm 31 18 _ rfl

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,39] := hm 31 19 _ rfl

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,7] := hm 31 21 _ rfl

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-7,-37] := hm 31 23 _ rfl

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,9] := hm 32 0 _ rfl

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,35] := hm 32 1 _ rfl

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,33] := hm 32 4 _ rfl

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-11,-33] := hm 32 5 _ rfl

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-125] := hm 32 8 _ rfl

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-126] := hm 32 9 _ rfl

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-127] := hm 32 10 _ rfl

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-128] := hm 32 11 _ rfl

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,8,124,125,127,128] := hm 32 18 _ rfl

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,34,124,125,126,127] := hm 33 7 _ rfl

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-124] := hm 33 8 _ rfl

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-125] := hm 33 9 _ rfl

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-126] := hm 33 10 _ rfl

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-127] := hm 33 11 _ rfl

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,5] := hm 33 12 _ rfl

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-5,-41] := hm 33 14 _ rfl

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,7] := hm 33 15 _ rfl

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,39] := hm 33 16 _ rfl

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-7,-39] := hm 33 17 _ rfl

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,9] := hm 33 18 _ rfl

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,37] := hm 33 19 _ rfl

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-9,-37] := hm 33 20 _ rfl

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,35] := hm 33 22 _ rfl

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-11,-35] := hm 33 23 _ rfl

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,6,130,131,132] := hm 34 0 _ rfl

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-130] := hm 34 2 _ rfl

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-131] := hm 34 3 _ rfl

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-132] := hm 34 4 _ rfl

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,8,129,131,132] := hm 34 5 _ rfl

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,38,129,130,132] := hm 34 11 _ rfl

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-129] := hm 34 17 _ rfl

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-130] := hm 34 18 _ rfl

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-131] := hm 34 19 _ rfl

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,7] := hm 34 20 _ rfl

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-7,-41] := hm 34 22 _ rfl

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,9] := hm 34 23 _ rfl

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,39] := hm 35 0 _ rfl

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-9,-39] := hm 35 1 _ rfl

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,37] := hm 35 3 _ rfl

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-11,-37] := hm 35 4 _ rfl

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,8,134,135] := hm 35 5 _ rfl

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42,-134] := hm 35 7 _ rfl

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42,-135] := hm 35 8 _ rfl

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,10,133,135] := hm 35 9 _ rfl

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-133] := hm 35 15 _ rfl

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-134] := hm 35 16 _ rfl

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,9] := hm 35 17 _ rfl

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-9,-41] := hm 35 19 _ rfl

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,39] := hm 35 21 _ rfl

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-11,-39] := hm 35 22 _ rfl

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,10,137] := hm 35 23 _ rfl

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-42,-137] := hm 36 1 _ rfl

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,40,136] := hm 36 3 _ rfl

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-136] := hm 36 4 _ rfl

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-11,-41] := hm 36 7 _ rfl

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h9 hm _s0 v0

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h23 hm _s0 v0

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h27 hm v0 _s0

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h42 hm v0 _s0

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,45,46,47] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 42 := fun arg => h879 hm arg
  have _s1 : ¬p 47 := fun arg => h880 hm arg
  exact h44 hm _s0 v0 v1 v2 v3 _s1

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h877 hm arg)
  exact h47 hm v0 _s0 _s1

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h52 hm v0 _s0 v1

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h877 hm arg)
  exact h55 hm v0 v1 _s0

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h58 hm _s0 v0 v1

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-50] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h61 hm v0 _s0 v1

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h64 hm v0 _s0 v1

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h877 hm arg)
  exact h70 hm v0 v1 _s0

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h73 hm _s0 v0 v1

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h74 hm _s0 v0 v1

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-52] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h81 hm v0 _s0 v1

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-53] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h82 hm v0 _s0 v1

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h85 hm v0 _s0 v1

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h877 hm arg)
  exact h94 hm v0 v1 _s0

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h97 hm _s0 v0 v1

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h98 hm _s0 v0 v1

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h99 hm _s0 v0 v1

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-55] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-56] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-57] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h117 hm v0 _s0 v1

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h877 hm arg)
  exact h129 hm v0 v1 _s0

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-59] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h156 hm v0 _s0 v1

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-60] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-61] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-62] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h162 hm v0 _s0 v1

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h877 hm arg)
  exact h177 hm v0 _s0 _s1

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 68 := Classical.byContradiction (fun arg => h912 hm arg)
  exact h184 hm _s0 v0 _s1

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h912 hm arg)
  exact h191 hm v0 v1 _s0

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h912 hm arg)
  exact h198 hm v0 v1 _s0

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h912 hm arg)
  exact h205 hm v0 v1 _s0

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 68 := Classical.byContradiction (fun arg => h912 hm arg)
  exact h212 hm v0 v1 _s0

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h215 hm _s0 _s1 v0

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 63 := fun arg => h922 hm arg
  exact h911 hm _s0 v0

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h216 hm _s0 _s1 v0

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h217 hm _s0 _s1 v0

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h218 hm _s0 _s1 v0

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h219 hm _s0 _s1 v0

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h222 hm v0 _s0 v1

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h923 hm arg
  exact h224 hm v0 _s0

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h237 hm v0 _s0 v1

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,26,72,73,74,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 70 := fun arg => h929 hm arg
  exact h239 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h241 hm _s0 v0 v1

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h242 hm _s0 v0 v1

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,6,70,73,74,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 70 := fun arg => h929 hm arg
  exact h252 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,22,70,73,74,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 70 := fun arg => h929 hm arg
  exact h253 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,8,70,72,74,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 70 := fun arg => h929 hm arg
  exact h259 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,20,70,72,74,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 70 := fun arg => h929 hm arg
  exact h260 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,10,70,72,73,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 70 := fun arg => h929 hm arg
  exact h266 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,18,70,72,73,75] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 70 := fun arg => h929 hm arg
  exact h267 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,16,70,72,73,74] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 70 := fun arg => h929 hm arg
  exact h274 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-70] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h275 hm _s0 v0 v1

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-72] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h277 hm _s0 v0 v1

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-73] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h278 hm _s0 v0 v1

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-74] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h279 hm _s0 v0 v1

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h282 hm v0 _s0 v1

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h923 hm arg
  exact h287 hm v0 _s0

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h297 hm v0 _s0 v1

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,28,77,79,80,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 77 := fun arg => h948 hm arg
  exact h299 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h300 hm _s0 v0 v1

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h302 hm _s0 v0 v1

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h303 hm _s0 v0 v1

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h304 hm _s0 v0 v1

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,4,76,79,80,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 77 := fun arg => h948 hm arg
  exact h305 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,26,76,79,80,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 77 := fun arg => h948 hm arg
  exact h306 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,8,76,77,80,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 77 := fun arg => h948 hm arg
  exact h319 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,22,76,77,80,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 77 := fun arg => h948 hm arg
  exact h320 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,10,76,77,79,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 77 := fun arg => h948 hm arg
  exact h326 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,20,76,77,79,81] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 77 := fun arg => h948 hm arg
  exact h327 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,18,76,77,79,80] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 77 := fun arg => h948 hm arg
  exact h334 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-76] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h335 hm _s0 v0 v1

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-77] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h336 hm _s0 v0 v1

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-79] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h338 hm _s0 v0 v1

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-80] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h339 hm _s0 v0 v1

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h342 hm v0 _s0 v1

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h923 hm arg
  exact h350 hm v0 _s0

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h357 hm v0 _s0 v1

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,30,83,84,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 84 := fun arg => h967 hm arg
  exact h359 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h360 hm _s0 v0 v1

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h361 hm _s0 v0 v1

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h363 hm _s0 v0 v1

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h364 hm _s0 v0 v1

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,4,82,84,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 84 := fun arg => h967 hm arg
  exact h365 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,28,82,84,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 84 := fun arg => h967 hm arg
  exact h366 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,6,82,83,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 84 := fun arg => h967 hm arg
  exact h372 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,26,82,83,86,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 84 := fun arg => h967 hm arg
  exact h373 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,10,82,83,84,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 84 := fun arg => h967 hm arg
  exact h386 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,22,82,83,84,87] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 84 := fun arg => h967 hm arg
  exact h387 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,20,82,83,84,86] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 84 := fun arg => h967 hm arg
  exact h394 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-82] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h395 hm _s0 v0 v1

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-83] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h396 hm _s0 v0 v1

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-84] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h397 hm _s0 v0 v1

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-86] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h399 hm _s0 v0 v1

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h402 hm v0 _s0 v1

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h923 hm arg
  exact h413 hm v0 _s0

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h417 hm v0 _s0 v1

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,32,89,90,91,93] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 91 := fun arg => h986 hm arg
  exact h419 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h420 hm _s0 v0 v1

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h421 hm _s0 v0 v1

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h422 hm _s0 v0 v1

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h424 hm _s0 v0 v1

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,4,88,90,91,93] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 91 := fun arg => h986 hm arg
  exact h425 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,30,88,90,91,93] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 91 := fun arg => h986 hm arg
  exact h426 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,6,88,89,91,93] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 91 := fun arg => h986 hm arg
  exact h432 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,28,88,89,91,93] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 91 := fun arg => h986 hm arg
  exact h433 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,8,88,89,90,93] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 91 := fun arg => h986 hm arg
  exact h439 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,26,88,89,90,93] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 91 := fun arg => h986 hm arg
  exact h440 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,22,88,89,90,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 91 := fun arg => h986 hm arg
  exact h454 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-88] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h455 hm _s0 v0 v1

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-89] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h456 hm _s0 v0 v1

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-90] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h457 hm _s0 v0 v1

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-91] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h458 hm _s0 v0 v1

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h462 hm v0 _s0 v1

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h923 hm arg
  exact h476 hm v0 _s0

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,34,95,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 98 := fun arg => h1005 hm arg
  exact h479 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h480 hm _s0 v0 v1

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h481 hm _s0 v0 v1

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h482 hm _s0 v0 v1

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h483 hm _s0 v0 v1

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,4,94,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 98 := fun arg => h1005 hm arg
  exact h485 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,32,94,96,97,98] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 98 := fun arg => h1005 hm arg
  exact h486 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,6,94,95,97,98] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 98 := fun arg => h1005 hm arg
  exact h492 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,30,94,95,97,98] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 98 := fun arg => h1005 hm arg
  exact h493 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,8,94,95,96,98] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 98 := fun arg => h1005 hm arg
  exact h499 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,28,94,95,96,98] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 98 := fun arg => h1005 hm arg
  exact h500 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,10,94,95,96,97] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 98 := fun arg => h1005 hm arg
  exact h506 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,26,94,95,96,97] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 98 := fun arg => h1005 hm arg
  exact h507 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h522 hm v0 _s0 v1

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [105,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h537 hm v0 _s0 v1

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h540 hm _s0 v0 v1

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h541 hm _s0 v0 v1

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h542 hm _s0 v0 v1

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h543 hm _s0 v0 v1

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h544 hm _s0 v0 v1

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-100] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h575 hm _s0 v0 v1

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-101] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h576 hm _s0 v0 v1

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-102] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h577 hm _s0 v0 v1

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-103] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h578 hm _s0 v0 v1

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-104] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h579 hm _s0 v0 v1

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h582 hm v0 _s0 v1

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-27] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h597 hm v0 _s0 v1

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h600 hm _s0 v0 v1

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-108] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h601 hm _s0 v0 v1

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h602 hm _s0 v0 v1

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-110] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h603 hm _s0 v0 v1

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-111] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h604 hm _s0 v0 v1

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-106] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h635 hm _s0 v0 v1

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-107] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h636 hm _s0 v0 v1

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-108] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h637 hm _s0 v0 v1

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-109] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h638 hm _s0 v0 v1

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-110] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h639 hm _s0 v0 v1

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  exact h642 hm v0 _s0 v1

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-29] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h657 hm v0 _s0 v1

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-113] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h660 hm _s0 v0 v1

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-114] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h661 hm _s0 v0 v1

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-115] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h662 hm _s0 v0 v1

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-116] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h663 hm _s0 v0 v1

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-117] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h664 hm _s0 v0 v1

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-112] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h695 hm _s0 v0 v1

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-113] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h696 hm _s0 v0 v1

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-114] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h697 hm _s0 v0 v1

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-115] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h698 hm _s0 v0 v1

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-116] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h699 hm _s0 v0 v1

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h875 hm arg)
  have _s1 : p 40 := Classical.byContradiction (fun arg => h878 hm arg)
  exact h702 hm v0 _s0 _s1

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-31] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h717 hm v0 _s0 v1

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h720 hm _s0 _s1 v0

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h721 hm _s0 _s1 v0

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h722 hm _s0 _s1 v0

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h723 hm _s0 _s1 v0

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h724 hm _s0 _s1 v0

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 122 := fun arg => h1061 hm arg
  exact h1056 hm _s0 v0

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1062 hm arg
  exact h18 hm v0 _s0

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1062 hm arg
  exact h401 hm v0 _s0

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1062 hm arg
  exact h464 hm v0 _s0

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1062 hm arg
  exact h527 hm v0 _s0

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1062 hm arg
  exact h590 hm v0 _s0

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1062 hm arg
  exact h653 hm v0 _s0

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40] := by
  intro v0 v1
  have _s0 : p 117 := Classical.byContradiction (fun arg => h1055 hm arg)
  exact h727 hm v0 v1 _s0

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38] := by
  intro v0 v1
  have _s0 : p 117 := Classical.byContradiction (fun arg => h1055 hm arg)
  exact h734 hm v0 v1 _s0

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-36] := by
  intro v0 v1
  have _s0 : p 117 := Classical.byContradiction (fun arg => h1055 hm arg)
  exact h741 hm v0 v1 _s0

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-34] := by
  intro v0 v1
  have _s0 : p 117 := Classical.byContradiction (fun arg => h1055 hm arg)
  exact h748 hm v0 v1 _s0

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-3] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h878 hm arg)
  exact h762 hm v0 v1 _s0

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-33] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h774 hm v0 _s0 v1

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-125] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h777 hm v0 _s0 v1

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-126] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h778 hm v0 _s0 v1

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-127] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h779 hm v0 _s0 v1

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-128] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h780 hm v0 _s0 v1

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-124] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h801 hm _s0 v0 v1

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-125] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h802 hm _s0 v0 v1

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-126] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h803 hm _s0 v0 v1

private theorem h1082 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-127] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h804 hm _s0 v0 v1

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-5] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h878 hm arg)
  exact h807 hm v0 v1 _s0

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-35] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h816 hm v0 _s0 v1

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-130] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h819 hm v0 _s0 v1

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-131] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h820 hm v0 _s0 v1

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-132] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h821 hm v0 _s0 v1

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-129] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h834 hm _s0 v0 v1

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-130] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h835 hm _s0 v0 v1

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-131] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h836 hm _s0 v0 v1

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-7] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h878 hm arg)
  exact h839 hm v0 v1 _s0

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-37] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h845 hm v0 _s0 v1

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-134] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h848 hm v0 _s0 v1

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-135] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h849 hm v0 _s0 v1

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-133] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h856 hm _s0 v0 v1

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-134] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h857 hm _s0 v0 v1

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-9] := by
  intro v0 v1
  have _s0 : p 40 := Classical.byContradiction (fun arg => h878 hm arg)
  exact h860 hm v0 v1 _s0

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-39] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  exact h863 hm v0 _s0 v1

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-137] := by
  intro v0 v1
  have _s0 : p 41 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h866 hm v0 _s0 v1

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-136] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h869 hm _s0 v0 v1

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h876 hm arg)
  have _s1 : p 40 := Classical.byContradiction (fun arg => h878 hm arg)
  exact h872 hm v0 _s0 _s1

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-9,-137] := by
  intro v0 v1 v2
  have _s0 : ¬p 118 := fun arg => h1057 hm arg
  have _s1 : ¬p 67 := fun arg => h927 hm arg
  have _s2 : ¬p 121 := fun arg => h1060 hm arg
  have _s3 : ¬p 119 := fun arg => h1058 hm arg
  have _s4 : ¬p 87 := fun arg => h1064 hm arg
  have _s5 : ¬p 120 := fun arg => h1059 hm arg
  have _s6 : p 38 := Classical.byContradiction (fun arg => h862 hm v2 arg)
  have _s7 : p 133 := Classical.byContradiction (fun arg => h842 hm arg v1 _s6)
  have _s8 : ¬p 7 := fun arg => h1093 hm arg _s7
  have _s9 : ¬p 32 := fun arg => h714 hm _s2 v1 arg
  have _s10 : ¬p 127 := fun arg => h773 hm arg _s9
  have _s11 : ¬p 14 := fun arg => h174 hm _s1 v1 arg
  have _s12 : ¬p 61 := fun arg => h125 hm arg _s11
  have _s13 : p 62 := Classical.byContradiction (fun arg => h902 hm arg v1)
  have _s14 : ¬p 21 := fun arg => h906 hm arg _s13
  have _s15 : ¬p 2 := fun arg => h705 hm _s0 arg _s6
  have _s16 : ¬p 123 := fun arg => h760 hm arg _s15
  have _s17 : ¬p 88 := fun arg => h403 hm arg _s15
  have _s18 : ¬p 59 := fun arg => h118 hm arg _s15
  have _s19 : ¬p 9 := fun arg => h1099 hm arg v2
  have _s20 : ¬p 4 := fun arg => h708 hm _s3 arg v0
  have _s21 : ¬p 60 := fun arg => h121 hm arg _s20
  have _s22 : ¬p 89 := fun arg => h406 hm arg _s20
  have _s23 : ¬p 124 := fun arg => h763 hm arg _s20
  have _s24 : p 58 := Classical.byContradiction (fun arg => h154 hm _s13 _s19 arg _s18 _s21 _s12)
  have _s25 : p 20 := Classical.byContradiction (fun arg => h116 hm _s24 arg)
  have _s26 : p 92 := Classical.byContradiction (fun arg => h987 hm arg _s25)
  have _s27 : p 90 := Classical.byContradiction (fun arg => h999 hm _s26 _s14 _s4 _s17 _s22 arg)
  have _s28 : p 6 := Classical.byContradiction (fun arg => h409 hm _s27 arg)
  have _s29 : ¬p 34 := fun arg => h711 hm _s5 _s28 arg
  have _s30 : p 125 := Classical.byContradiction (fun arg => h768 hm arg _s28 v0)
  have _s31 : ¬p 126 := fun arg => h770 hm arg _s29
  exact h787 hm _s30 _s8 _s16 _s23 _s31 _s10

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-137] := by
  intro v0 v1
  have _s0 : ¬p 118 := fun arg => h1057 hm arg
  have _s1 : ¬p 67 := fun arg => h927 hm arg
  have _s2 : ¬p 120 := fun arg => h1059 hm arg
  have _s3 : ¬p 65 := fun arg => h925 hm arg
  have _s4 : p 38 := Classical.byContradiction (fun arg => h862 hm v1 arg)
  have _s5 : ¬p 2 := fun arg => h705 hm _s0 arg _s4
  have _s6 : ¬p 55 := fun arg => h86 hm arg _s5
  have _s7 : ¬p 9 := fun arg => h1099 hm arg v1
  have _s8 : ¬p 14 := fun arg => h174 hm _s1 v0 arg
  have _s9 : p 133 := Classical.byContradiction (fun arg => h842 hm arg v0 _s4)
  have _s10 : ¬p 56 := fun arg => h90 hm arg _s8
  have _s11 : ¬p 7 := fun arg => h1093 hm arg _s9
  have _s12 : ¬p 36 := fun arg => h1102 hm arg v0 v1
  have _s13 : ¬p 130 := fun arg => h812 hm arg _s12
  have _s14 : ¬p 134 := fun arg => h844 hm arg _s12
  have _s15 : p 132 := Classical.byContradiction (fun arg => h850 hm _s9 _s7 arg _s14)
  have _s16 : p 6 := Classical.byContradiction (fun arg => h837 hm _s15 arg)
  have _s17 : p 57 := Classical.byContradiction (fun arg => h894 hm arg _s16)
  have _s18 : ¬p 34 := fun arg => h711 hm _s2 _s16 arg
  have _s19 : p 129 := Classical.byContradiction (fun arg => h810 hm arg _s16 _s4)
  have _s20 : p 54 := Classical.byContradiction (fun arg => h110 hm _s17 _s11 arg _s6 _s10)
  have _s21 : ¬p 131 := fun arg => h815 hm arg _s18
  have _s22 : p 128 := Classical.byContradiction (fun arg => h822 hm _s19 _s11 arg _s13 _s21)
  have _s23 : p 18 := Classical.byContradiction (fun arg => h84 hm _s20 arg)
  have _s24 : p 4 := Classical.byContradiction (fun arg => h805 hm _s22 arg)
  exact h168 hm _s3 _s24 _s23

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,132,-137] := by
  intro v0 v1 v2
  have _s0 : ¬p 118 := fun arg => h1057 hm arg
  have _s1 : ¬p 8 := fun arg => h1103 hm arg v2
  have _s2 : ¬p 130 := fun arg => h811 hm arg _s1
  have _s3 : ¬p 46 := fun arg => h38 hm arg _s1
  have _s4 : p 38 := Classical.byContradiction (fun arg => h862 hm v2 arg)
  have _s5 : ¬p 2 := fun arg => h705 hm _s0 arg _s4
  have _s6 : ¬p 43 := fun arg => h29 hm arg _s5
  have _s7 : ¬p 45 := fun arg => h35 hm arg v0
  have _s8 : ¬p 129 := fun arg => h808 hm arg v0
  have _s9 : p 44 := Classical.byContradiction (fun arg => h881 hm _s6 arg _s7 _s3)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h32 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h33 hm _s9 arg
  have _s12 : p 128 := Classical.byContradiction (fun arg => h1083 hm arg _s10)
  exact h817 hm _s12 _s11 _s8 _s2 v1

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,135,-137] := by
  intro v0 v1 v2
  have _s0 : ¬p 118 := fun arg => h1057 hm arg
  have _s1 : ¬p 66 := fun arg => h926 hm arg
  have _s2 : ¬p 8 := fun arg => h1103 hm arg v2
  have _s3 : ¬p 133 := fun arg => h840 hm arg _s2
  have _s4 : ¬p 46 := fun arg => h38 hm arg _s2
  have _s5 : p 38 := Classical.byContradiction (fun arg => h862 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h705 hm _s0 arg _s5
  have _s7 : ¬p 52 := fun arg => h65 hm arg _s6
  have _s8 : ¬p 43 := fun arg => h29 hm arg _s6
  have _s9 : ¬p 16 := fun arg => h171 hm _s1 v0 arg
  have _s10 : p 129 := Classical.byContradiction (fun arg => h810 hm arg v0 _s5)
  have _s11 : p 132 := Classical.byContradiction (fun arg => h1091 hm arg v0)
  have _s12 : ¬p 51 := fun arg => h63 hm arg _s9
  have _s13 : ¬p 5 := fun arg => h1085 hm arg _s10
  have _s14 : p 7 := Classical.byContradiction (fun arg => h846 hm _s11 arg _s3 v1)
  have _s15 : ¬p 53 := fun arg => h79 hm arg _s13 _s12 _s7
  have _s16 : ¬p 45 := fun arg => h36 hm arg _s14
  have _s17 : ¬p 4 := fun arg => h888 hm _s15 arg
  have _s18 : p 44 := Classical.byContradiction (fun arg => h881 hm _s8 arg _s16 _s4)
  exact h32 hm _s18 _s17

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,-137] := by
  intro v0 v1
  have _s0 : ¬p 118 := fun arg => h1057 hm arg
  have _s1 : ¬p 8 := fun arg => h1103 hm arg v1
  have _s2 : ¬p 135 := fun arg => h858 hm arg _s1
  have _s3 : p 39 := Classical.byContradiction (fun arg => h868 hm v1 arg _s2)
  have _s4 : ¬p 113 := fun arg => h1046 hm _s3 arg
  have _s5 : ¬p 46 := fun arg => h38 hm arg _s1
  have _s6 : p 38 := Classical.byContradiction (fun arg => h862 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h705 hm _s0 arg _s6
  have _s8 : ¬p 43 := fun arg => h29 hm arg _s7
  have _s9 : ¬p 45 := fun arg => h35 hm arg v0
  have _s10 : p 131 := Classical.byContradiction (fun arg => h1104 hm v0 arg v1)
  have _s11 : p 44 := Classical.byContradiction (fun arg => h881 hm _s8 arg _s9 _s5)
  have _s12 : p 34 := Classical.byContradiction (fun arg => h815 hm _s10 arg)
  have _s13 : p 4 := Classical.byContradiction (fun arg => h32 hm _s11 arg)
  exact h648 hm _s4 _s13 _s12

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137] := by
  intro v0
  have _s0 : ¬p 120 := fun arg => h1059 hm arg
  have _s1 : ¬p 119 := fun arg => h1058 hm arg
  have _s2 : p 38 := Classical.byContradiction (fun arg => h862 hm v0 arg)
  have _s3 : ¬p 8 := fun arg => h1103 hm arg v0
  have _s4 : ¬p 130 := fun arg => h811 hm arg _s3
  have _s5 : p 6 := Classical.byContradiction (fun arg => h1106 hm arg v0)
  have _s6 : ¬p 34 := fun arg => h711 hm _s0 _s5 arg
  have _s7 : p 129 := Classical.byContradiction (fun arg => h810 hm arg _s5 _s2)
  have _s8 : p 134 := Classical.byContradiction (fun arg => h1105 hm _s5 arg v0)
  have _s9 : ¬p 131 := fun arg => h815 hm arg _s6
  have _s10 : p 36 := Classical.byContradiction (fun arg => h844 hm _s8 arg)
  have _s11 : ¬p 7 := fun arg => h1094 hm arg _s8
  have _s12 : ¬p 4 := fun arg => h708 hm _s1 arg _s10
  have _s13 : p 128 := Classical.byContradiction (fun arg => h822 hm _s7 _s11 arg _s4 _s9)
  exact h805 hm _s13 _s12

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : ¬p 136 := fun arg => h1107 hm arg
  exact h1098 hm _s0 v0

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1108 hm arg
  exact h22 hm v0 _s0

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1108 hm arg
  exact h641 hm v0 _s0

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1108 hm arg
  exact h764 hm v0 _s0

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1108 hm arg
  exact h809 hm v0 _s0

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1108 hm arg
  exact h841 hm v0 _s0

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3,-76,80,63,-73,8,72,-7] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 66 := fun arg => h926 hm arg
  have _s1 : ¬p 133 := fun arg => h1113 hm arg
  have _s2 : ¬p 15 := fun arg => h945 hm arg v4
  have _s3 : p 132 := Classical.byContradiction (fun arg => h1091 hm arg v7)
  have _s4 : p 134 := Classical.byContradiction (fun arg => h846 hm _s3 v5 _s1 arg)
  have _s5 : p 36 := Classical.byContradiction (fun arg => h844 hm _s4 arg)
  have _s6 : p 105 := Classical.byContradiction (fun arg => h1031 hm arg _s5)
  have _s7 : ¬p 27 := fun arg => h1038 hm arg _s6
  have _s8 : ¬p 16 := fun arg => h171 hm _s0 v7 arg
  have _s9 : ¬p 80 := fun arg => h296 hm arg _s8
  have _s10 : ¬p 73 := fun arg => h233 hm arg _s8
  have _s11 : ¬p 60 := fun arg => h122 hm arg _s8
  have _s12 : ¬p 50 := fun arg => h53 hm arg v0
  have _s13 : ¬p 59 := fun arg => h118 hm arg v0
  have _s14 : ¬p 76 := fun arg => h283 hm arg v0
  have _s15 : ¬p 49 := fun arg => h57 hm arg _s2 _s12
  have _s16 : p 78 := Classical.byContradiction (fun arg => h950 hm v1 _s7 _s14 arg v2 _s9)
  have _s17 : ¬p 14 := fun arg => h883 hm _s15 arg
  have _s18 : p 20 := Classical.byContradiction (fun arg => h290 hm _s16 arg)
  have _s19 : ¬p 61 := fun arg => h125 hm arg _s17
  have _s20 : ¬p 74 := fun arg => h236 hm arg _s17
  have _s21 : p 58 := Classical.byContradiction (fun arg => h901 hm arg _s18)
  have _s22 : p 69 := Classical.byContradiction (fun arg => h938 hm v4 v5 arg v6 _s10 _s20)
  have _s23 : p 21 := Classical.byContradiction (fun arg => h131 hm _s21 arg _s13 _s11 _s19 v3)
  have _s24 : p 24 := Classical.byContradiction (fun arg => h221 hm _s22 arg)
  have _s25 : ¬p 90 := fun arg => h1003 hm _s23 arg
  exact h411 hm _s25 v7 _s24

private theorem h1115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8,5,-7] := by
  intro v0 v1 v2
  have _s0 : ¬p 66 := fun arg => h926 hm arg
  have _s1 : ¬p 120 := fun arg => h1059 hm arg
  have _s2 : ¬p 129 := fun arg => h1112 hm arg
  have _s3 : ¬p 133 := fun arg => h1113 hm arg
  have _s4 : ¬p 108 := fun arg => h1067 hm arg
  have _s5 : ¬p 128 := fun arg => h805 hm arg v1
  have _s6 : p 132 := Classical.byContradiction (fun arg => h1091 hm arg v2)
  have _s7 : ¬p 37 := fun arg => h1095 hm arg _s6
  have _s8 : ¬p 34 := fun arg => h711 hm _s1 v2 arg
  have _s9 : ¬p 131 := fun arg => h815 hm arg _s8
  have _s10 : ¬p 130 := fun arg => h828 hm arg _s7 _s5 _s2 _s9
  have _s11 : ¬p 107 := fun arg => h586 hm arg v1
  have _s12 : ¬p 71 := fun arg => h226 hm arg v1
  have _s13 : ¬p 56 := fun arg => h89 hm arg v1
  have _s14 : ¬p 53 := fun arg => h68 hm arg v1
  have _s15 : ¬p 106 := fun arg => h584 hm arg _s8
  have _s16 : ¬p 16 := fun arg => h171 hm _s0 v2 arg
  have _s17 : ¬p 55 := fun arg => h87 hm arg _s16
  have _s18 : ¬p 51 := fun arg => h63 hm arg _s16
  have _s19 : p 57 := Classical.byContradiction (fun arg => h894 hm arg v2)
  have _s20 : p 134 := Classical.byContradiction (fun arg => h846 hm _s6 v0 _s3 arg)
  have _s21 : p 54 := Classical.byContradiction (fun arg => h110 hm _s19 v0 arg _s17 _s13)
  have _s22 : p 36 := Classical.byContradiction (fun arg => h844 hm _s20 arg)
  have _s23 : p 18 := Classical.byContradiction (fun arg => h84 hm _s21 arg)
  have _s24 : p 105 := Classical.byContradiction (fun arg => h1031 hm arg _s22)
  have _s25 : ¬p 8 := fun arg => h813 hm _s10 arg _s22
  have _s26 : p 125 := Classical.byContradiction (fun arg => h768 hm arg v2 _s22)
  have _s27 : p 72 := Classical.byContradiction (fun arg => h231 hm arg v2 _s23)
  have _s28 : ¬p 62 := fun arg => h127 hm arg _s25
  have _s29 : ¬p 79 := fun arg => h292 hm arg _s25
  have _s30 : ¬p 109 := fun arg => h592 hm arg _s25
  have _s31 : ¬p 3 := fun arg => h1076 hm arg _s26
  have _s32 : p 110 := Classical.byContradiction (fun arg => h599 hm _s24 _s7 _s15 _s11 _s4 _s30 arg)
  have _s33 : ¬p 52 := fun arg => h75 hm arg _s31 _s18 _s14
  have _s34 : p 26 := Classical.byContradiction (fun arg => h596 hm _s32 arg)
  have _s35 : p 75 := Classical.byContradiction (fun arg => h947 hm arg _s34)
  have _s36 : p 2 := Classical.byContradiction (fun arg => h1114 hm arg _s35 _s29 _s28 _s27 v0 _s12 v2)
  have _s37 : p 50 := Classical.byContradiction (fun arg => h884 hm arg _s36)
  have _s38 : ¬p 14 := fun arg => h67 hm _s33 _s36 arg
  have _s39 : p 49 := Classical.byContradiction (fun arg => h59 hm _s37 _s31 arg)
  exact h51 hm _s39 _s38

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,54,52] := by
  intro v0 v1 v2
  have _s0 : p 2 := Classical.byContradiction (fun arg => h29 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h30 hm v0 arg
  have _s2 : p 50 := Classical.byContradiction (fun arg => h884 hm arg _s0)
  have _s3 : ¬p 52 := fun arg => h75 hm arg _s1 v2 v1
  have _s4 : p 49 := Classical.byContradiction (fun arg => h59 hm _s2 _s1 arg)
  have _s5 : ¬p 14 := fun arg => h67 hm _s3 _s0 arg
  exact h51 hm _s4 _s5

private theorem h1117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 136 := fun arg => h1107 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h38 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h39 hm v0 arg
  have _s3 : p 135 := Classical.byContradiction (fun arg => h1097 hm arg _s1)
  exact h864 hm _s3 _s2 _s0

private theorem h1118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,-7] := by
  intro v0 v1
  have _s0 : ¬p 66 := fun arg => h926 hm arg
  have _s1 : ¬p 46 := fun arg => h1117 hm arg
  have _s2 : ¬p 16 := fun arg => h171 hm _s0 v1 arg
  have _s3 : ¬p 51 := fun arg => h63 hm arg _s2
  have _s4 : ¬p 44 := fun arg => h32 hm arg v0
  have _s5 : ¬p 53 := fun arg => h68 hm arg v0
  have _s6 : p 7 := Classical.byContradiction (fun arg => h1115 hm arg v0 v1)
  have _s7 : ¬p 43 := fun arg => h1116 hm arg _s5 _s3
  have _s8 : ¬p 45 := fun arg => h36 hm arg _s6
  exact h881 hm _s7 _s4 _s8 _s1

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : ¬p 120 := fun arg => h1059 hm arg
  have _s1 : ¬p 119 := fun arg => h1058 hm arg
  have _s2 : ¬p 129 := fun arg => h1112 hm arg
  have _s3 : ¬p 133 := fun arg => h1113 hm arg
  have _s4 : ¬p 46 := fun arg => h1117 hm arg
  have _s5 : ¬p 34 := fun arg => h711 hm _s0 v0 arg
  have _s6 : p 132 := Classical.byContradiction (fun arg => h1091 hm arg v0)
  have _s7 : ¬p 131 := fun arg => h815 hm arg _s5
  have _s8 : p 4 := Classical.byContradiction (fun arg => h1118 hm arg v0)
  have _s9 : ¬p 36 := fun arg => h708 hm _s1 _s8 arg
  have _s10 : p 128 := Classical.byContradiction (fun arg => h1083 hm arg _s8)
  have _s11 : ¬p 130 := fun arg => h812 hm arg _s9
  have _s12 : ¬p 134 := fun arg => h844 hm arg _s9
  have _s13 : p 5 := Classical.byContradiction (fun arg => h817 hm _s10 arg _s2 _s11 _s7)
  have _s14 : p 7 := Classical.byContradiction (fun arg => h846 hm _s6 arg _s3 _s12)
  have _s15 : ¬p 44 := fun arg => h33 hm arg _s13
  have _s16 : ¬p 45 := fun arg => h36 hm arg _s14
  have _s17 : ¬p 56 := fun arg => h900 hm _s14 arg
  have _s18 : p 43 := Classical.byContradiction (fun arg => h881 hm arg _s15 _s16 _s4)
  have _s19 : ¬p 14 := fun arg => h91 hm _s17 _s8 arg
  have _s20 : p 2 := Classical.byContradiction (fun arg => h29 hm _s18 arg)
  have _s21 : ¬p 3 := fun arg => h30 hm _s18 arg
  have _s22 : ¬p 49 := fun arg => h51 hm arg _s19
  have _s23 : p 50 := Classical.byContradiction (fun arg => h884 hm arg _s20)
  exact h59 hm _s23 _s21 _s22

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h4 hm v0 _s0

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h35 hm v0 _s0

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h92 hm v0 _s0

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h124 hm v0 _s0

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h229 hm v0 _s0

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h289 hm v0 _s0

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h409 hm v0 _s0

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h469 hm v0 _s0

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h529 hm v0 _s0

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h649 hm v0 _s0

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h766 hm v0 _s0

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1119 hm arg
  exact h837 hm v0 _s0

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,56,-5] := by
  intro v0 v1 v2
  have _s0 : ¬p 65 := fun arg => h925 hm arg
  have _s1 : ¬p 57 := fun arg => h1122 hm arg
  have _s2 : ¬p 18 := fun arg => h168 hm _s0 v2 arg
  have _s3 : ¬p 54 := fun arg => h84 hm arg _s2
  have _s4 : p 2 := Classical.byContradiction (fun arg => h29 hm v0 arg)
  have _s5 : ¬p 3 := fun arg => h30 hm v0 arg
  have _s6 : p 50 := Classical.byContradiction (fun arg => h884 hm arg _s4)
  have _s7 : ¬p 15 := fun arg => h885 hm arg _s6
  have _s8 : p 49 := Classical.byContradiction (fun arg => h59 hm _s6 _s5 arg)
  have _s9 : ¬p 56 := fun arg => h106 hm arg _s7 _s3 v1 _s1
  have _s10 : p 14 := Classical.byContradiction (fun arg => h51 hm _s8 arg)
  exact h91 hm _s9 v2 _s10

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5] := by
  intro v0 v1
  have _s0 : ¬p 65 := fun arg => h925 hm arg
  have _s1 : ¬p 46 := fun arg => h1117 hm arg
  have _s2 : ¬p 45 := fun arg => h1121 hm arg
  have _s3 : ¬p 57 := fun arg => h1122 hm arg
  have _s4 : ¬p 18 := fun arg => h168 hm _s0 v1 arg
  have _s5 : ¬p 54 := fun arg => h84 hm arg _s4
  have _s6 : p 53 := Classical.byContradiction (fun arg => h888 hm arg v1)
  have _s7 : ¬p 16 := fun arg => h887 hm v0 arg
  have _s8 : ¬p 55 := fun arg => h87 hm arg _s7
  have _s9 : ¬p 43 := fun arg => h1132 hm arg _s8 v1
  have _s10 : p 44 := Classical.byContradiction (fun arg => h881 hm _s9 arg _s2 _s1)
  have _s11 : ¬p 5 := fun arg => h33 hm _s10 arg
  have _s12 : p 52 := Classical.byContradiction (fun arg => h79 hm _s6 _s11 v0 arg)
  have _s13 : ¬p 56 := fun arg => h105 hm arg _s11 _s5 _s8 _s3
  have _s14 : p 14 := Classical.byContradiction (fun arg => h66 hm _s12 arg)
  exact h91 hm _s13 v1 _s14

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 65 := fun arg => h925 hm arg
  have _s1 : ¬p 119 := fun arg => h1058 hm arg
  have _s2 : ¬p 129 := fun arg => h1112 hm arg
  have _s3 : ¬p 46 := fun arg => h1117 hm arg
  have _s4 : ¬p 115 := fun arg => h1068 hm arg
  have _s5 : ¬p 114 := fun arg => h1129 hm arg
  have _s6 : ¬p 111 := fun arg => h1110 hm arg
  have _s7 : ¬p 61 := fun arg => h1123 hm arg
  have _s8 : ¬p 64 := fun arg => h924 hm arg
  have _s9 : ¬p 96 := fun arg => h1127 hm arg
  have _s10 : ¬p 94 := fun arg => h1065 hm arg
  have _s11 : ¬p 124 := fun arg => h1111 hm arg
  have _s12 : ¬p 125 := fun arg => h1130 hm arg
  have _s13 : p 53 := Classical.byContradiction (fun arg => h888 hm arg v0)
  have _s14 : ¬p 18 := fun arg => h168 hm _s0 v0 arg
  have _s15 : ¬p 36 := fun arg => h708 hm _s1 v0 arg
  have _s16 : p 128 := Classical.byContradiction (fun arg => h1083 hm arg v0)
  have _s17 : ¬p 17 := fun arg => h890 hm arg _s13
  have _s18 : ¬p 59 := fun arg => h119 hm arg _s14
  have _s19 : ¬p 112 := fun arg => h644 hm arg _s15
  have _s20 : ¬p 130 := fun arg => h812 hm arg _s15
  have _s21 : p 51 := Classical.byContradiction (fun arg => h1133 hm arg v0)
  have _s22 : p 16 := Classical.byContradiction (fun arg => h63 hm _s21 arg)
  have _s23 : ¬p 5 := fun arg => h891 hm arg _s21
  have _s24 : p 60 := Classical.byContradiction (fun arg => h123 hm arg v0 _s22)
  have _s25 : p 131 := Classical.byContradiction (fun arg => h817 hm _s16 _s23 _s2 _s20 arg)
  have _s26 : ¬p 9 := fun arg => h909 hm arg _s24
  have _s27 : p 34 := Classical.byContradiction (fun arg => h815 hm _s25 arg)
  have _s28 : ¬p 8 := fun arg => h40 hm _s3 arg _s26
  have _s29 : p 113 := Classical.byContradiction (fun arg => h648 hm arg v0 _s27)
  have _s30 : ¬p 62 := fun arg => h127 hm arg _s28
  have _s31 : ¬p 97 := fun arg => h472 hm arg _s28
  have _s32 : ¬p 126 := fun arg => h769 hm arg _s28
  have _s33 : p 116 := Classical.byContradiction (fun arg => h672 hm _s29 _s23 _s6 _s19 _s5 _s4 arg)
  have _s34 : p 58 := Classical.byContradiction (fun arg => h143 hm _s24 _s17 arg _s18 _s7 _s30)
  have _s35 : p 28 := Classical.byContradiction (fun arg => h656 hm _s33 arg)
  have _s36 : p 20 := Classical.byContradiction (fun arg => h116 hm _s34 arg)
  have _s37 : p 95 := Classical.byContradiction (fun arg => h468 hm arg v0 _s35)
  have _s38 : ¬p 2 := fun arg => h165 hm _s8 arg _s36
  have _s39 : ¬p 33 := fun arg => h1008 hm arg _s37
  have _s40 : p 93 := Classical.byContradiction (fun arg => h1013 hm _s37 _s23 arg _s10 _s9 _s31)
  have _s41 : ¬p 123 := fun arg => h760 hm arg _s38
  have _s42 : ¬p 127 := fun arg => h800 hm arg _s39 _s41 _s11 _s12 _s32
  have _s43 : p 32 := Classical.byContradiction (fun arg => h461 hm _s40 arg)
  exact h1074 hm _s42 _s43

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h3 hm v0 _s0

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h32 hm v0 _s0

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h68 hm v0 _s0

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h89 hm v0 _s0

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h121 hm v0 _s0

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h226 hm v0 _s0

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h346 hm v0 _s0

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h406 hm v0 _s0

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h466 hm v0 _s0

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h586 hm v0 _s0

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h646 hm v0 _s0

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1134 hm arg
  exact h805 hm v0 _s0

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := by
  intro v0
  have _s0 : ¬p 44 := fun arg => h1136 hm arg
  have _s1 : ¬p 45 := fun arg => h1121 hm arg
  have _s2 : ¬p 46 := fun arg => h1117 hm arg
  exact h881 hm v0 _s0 _s1 _s2

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h1147 hm arg)
  exact h29 hm _s0 v0

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h1147 hm arg)
  exact h30 hm _s0 v0

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h1147 hm arg)
  have _s1 : ¬p 53 := fun arg => h1137 hm arg
  exact h1116 hm _s0 _s1 v0

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1148 hm arg)
  exact h884 hm v0 _s0

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1148 hm arg)
  have _s1 : ¬p 64 := fun arg => h924 hm arg
  exact h165 hm _s1 _s0 v0

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1148 hm arg)
  exact h1073 hm v0 _s0

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 51 := Classical.byContradiction (fun arg => h1150 hm arg)
  exact h63 hm _s0 v0

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 50 := Classical.byContradiction (fun arg => h1151 hm arg)
  exact h885 hm v0 _s0

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 50 := Classical.byContradiction (fun arg => h1151 hm arg)
  have _s1 : ¬p 3 := fun arg => h1149 hm arg
  exact h59 hm _s0 _s1 v0

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1152 hm arg
  exact h13 hm v0 _s0

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1152 hm arg
  exact h116 hm v0 _s0

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1152 hm arg
  exact h353 hm v0 _s0

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1152 hm arg
  exact h416 hm v0 _s0

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : p 123 := Classical.byContradiction (fun arg => h1153 hm arg)
  exact h1079 hm v0 _s0

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1154 hm arg)
  exact h949 hm v0 _s0

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1154 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1148 hm arg)
  exact h88 hm v0 _s1 _s0

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 49 := Classical.byContradiction (fun arg => h1156 hm arg)
  exact h51 hm _s0 v0

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 92 := fun arg => h1160 hm arg
  have _s1 : ¬p 87 := fun arg => h1064 hm arg
  have _s2 : ¬p 89 := fun arg => h1142 hm arg
  have _s3 : ¬p 90 := fun arg => h1126 hm arg
  have _s4 : ¬p 3 := fun arg => h1149 hm arg
  exact h993 hm v0 _s4 _s1 _s2 _s3 _s0

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 80 := Classical.byContradiction (fun arg => h1162 hm arg)
  exact h954 hm v0 _s0

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 55 := Classical.byContradiction (fun arg => h1163 hm arg)
  exact h895 hm v0 _s0

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55] := by
  intro v0
  have _s0 : p 55 := Classical.byContradiction (fun arg => h1163 hm arg)
  have _s1 : ¬p 3 := fun arg => h1149 hm arg
  have _s2 : ¬p 56 := fun arg => h1138 hm arg
  have _s3 : ¬p 57 := fun arg => h1122 hm arg
  exact h100 hm _s0 _s1 v0 _s2 _s3

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1164 hm arg)
  have _s1 : ¬p 67 := fun arg => h927 hm arg
  exact h174 hm _s1 v0 _s0

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1164 hm arg)
  exact h930 hm v0 _s0

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1164 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1148 hm arg)
  exact h67 hm v0 _s1 _s0

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 88 := fun arg => h1165 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1148 hm arg)
  exact h405 hm _s0 _s1 v0

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 54 := Classical.byContradiction (fun arg => h1168 hm arg)
  exact h84 hm _s0 v0

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1169 hm arg
  exact h5 hm v0 _s0

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1169 hm arg
  exact h127 hm v0 _s0

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1169 hm arg
  exact h232 hm v0 _s0

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1169 hm arg
  exact h292 hm v0 _s0

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1169 hm arg
  exact h472 hm v0 _s0

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1169 hm arg
  exact h532 hm v0 _s0

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1169 hm arg
  exact h592 hm v0 _s0

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1169 hm arg
  exact h769 hm v0 _s0

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1169 hm arg
  exact h811 hm v0 _s0

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1169 hm arg
  exact h858 hm v0 _s0

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 74 := Classical.byContradiction (fun arg => h1170 hm arg)
  exact h935 hm v0 _s0

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70] := by
  intro v0
  have _s0 : p 74 := Classical.byContradiction (fun arg => h1170 hm arg)
  have _s1 : ¬p 15 := fun arg => h1155 hm arg
  have _s2 : ¬p 71 := fun arg => h1140 hm arg
  have _s3 : ¬p 72 := fun arg => h1124 hm arg
  have _s4 : ¬p 73 := fun arg => h1176 hm arg
  exact h942 hm _s0 _s1 v0 _s2 _s3 _s4

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 52 := Classical.byContradiction (fun arg => h1171 hm arg)
  exact h889 hm v0 _s0

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1172 hm arg
  exact h17 hm v0 _s0

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1172 hm arg
  exact h341 hm v0 _s0

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1172 hm arg
  exact h656 hm v0 _s0

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1173 hm arg)
  exact h968 hm v0 _s0

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1173 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1148 hm arg)
  exact h120 hm v0 _s1 _s0

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 59 := Classical.byContradiction (fun arg => h1191 hm arg)
  have _s1 : ¬p 62 := fun arg => h1175 hm arg
  have _s2 : ¬p 3 := fun arg => h1149 hm arg
  have _s3 : ¬p 60 := fun arg => h1139 hm arg
  have _s4 : ¬p 61 := fun arg => h1123 hm arg
  have _s5 : ¬p 58 := fun arg => h1158 hm arg
  exact h136 hm _s0 _s2 _s5 _s3 _s4 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1192 hm)

theorem decoded : (numeric data).relabel (decode 5 14) = specification 5 14 [] := by rfl

theorem covered : (specification 5 14 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 14) unsat

#print axioms covered

end Green28R06.Pair05x14

