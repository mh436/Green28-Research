import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair06x14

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
   [-36,35],
   [-38,37],
   [-40,39],
   [-42,41],
   [-44,43]]

private def chunk1 : List (List Int) :=
  [[16],
   [44],
   [-45,1],
   [-45,-2],
   [45,-1,2],
   [-46,3],
   [-46,-4],
   [46,-3,4],
   [-47,5],
   [-47,-6],
   [47,-5,6],
   [-48,7],
   [-48,-8],
   [48,-7,8],
   [-49,9],
   [-49,-10],
   [49,-9,10],
   [-50,11],
   [-50,-12],
   [50,-11,12],
   [-51,13],
   [-51,-14],
   [51,-13,14],
   [45,46,47,48,49,50,51]]

private def chunk2 : List (List Int) :=
  [[-52,1],
   [-52,15],
   [52,-1,-15],
   [-52,2],
   [-52,16],
   [-53,1],
   [-53,17],
   [53,-1,-17],
   [-54,3],
   [-54,15],
   [54,-3,-15],
   [-53,2,54],
   [-53,18,54],
   [-2,-18,-54],
   [-54,4,53],
   [-54,16,53],
   [-4,-16,-53],
   [-55,1],
   [-55,19],
   [55,-1,-19],
   [-56,3],
   [-56,17],
   [56,-3,-17],
   [-57,5]]

private def chunk3 : List (List Int) :=
  [[-57,15],
   [57,-5,-15],
   [-55,2,56,57],
   [-55,20,56,57],
   [-2,-20,-56],
   [-2,-20,-57],
   [-56,4,55,57],
   [-56,18,55,57],
   [-4,-18,-55],
   [-4,-18,-57],
   [-57,6,55,56],
   [-57,16,55,56],
   [-6,-16,-55],
   [-6,-16,-56],
   [-58,1],
   [-58,21],
   [58,-1,-21],
   [-59,3],
   [-59,19],
   [59,-3,-19],
   [-60,5],
   [-60,17],
   [60,-5,-17],
   [-61,7]]

private def chunk4 : List (List Int) :=
  [[-61,15],
   [61,-7,-15],
   [-58,2,59,60,61],
   [-58,22,59,60,61],
   [-2,-22,-59],
   [-2,-22,-60],
   [-2,-22,-61],
   [-59,4,58,60,61],
   [-59,20,58,60,61],
   [-4,-20,-58],
   [-4,-20,-60],
   [-4,-20,-61],
   [-60,6,58,59,61],
   [-60,18,58,59,61],
   [-6,-18,-58],
   [-6,-18,-59],
   [-6,-18,-61],
   [-61,8,58,59,60],
   [-61,16,58,59,60],
   [-8,-16,-58],
   [-8,-16,-59],
   [-8,-16,-60],
   [-62,1],
   [-62,23]]

private def chunk5 : List (List Int) :=
  [[62,-1,-23],
   [-63,3],
   [-63,21],
   [63,-3,-21],
   [-64,5],
   [-64,19],
   [64,-5,-19],
   [-65,7],
   [-65,17],
   [65,-7,-17],
   [-66,9],
   [-66,15],
   [66,-9,-15],
   [-62,2,63,64,65,66],
   [-62,24,63,64,65,66],
   [-2,-24,-63],
   [-2,-24,-64],
   [-2,-24,-65],
   [-2,-24,-66],
   [-63,4,62,64,65,66],
   [-63,22,62,64,65,66],
   [-4,-22,-62],
   [-4,-22,-64],
   [-4,-22,-65]]

private def chunk6 : List (List Int) :=
  [[-4,-22,-66],
   [-64,6,62,63,65,66],
   [-64,20,62,63,65,66],
   [-6,-20,-62],
   [-6,-20,-63],
   [-6,-20,-65],
   [-6,-20,-66],
   [-65,8,62,63,64,66],
   [-65,18,62,63,64,66],
   [-8,-18,-62],
   [-8,-18,-63],
   [-8,-18,-64],
   [-8,-18,-66],
   [-66,10,62,63,64,65],
   [-66,16,62,63,64,65],
   [-10,-16,-62],
   [-10,-16,-63],
   [-10,-16,-64],
   [-10,-16,-65],
   [-67,1],
   [-67,25],
   [67,-1,-25],
   [-68,3],
   [-68,23]]

private def chunk7 : List (List Int) :=
  [[68,-3,-23],
   [-69,5],
   [-69,21],
   [69,-5,-21],
   [-70,7],
   [-70,19],
   [70,-7,-19],
   [-71,9],
   [-71,17],
   [71,-9,-17],
   [-72,11],
   [-72,15],
   [72,-11,-15],
   [-67,2,68,69,70,71,72],
   [-67,26,68,69,70,71,72],
   [-2,-26,-68],
   [-2,-26,-69],
   [-2,-26,-70],
   [-2,-26,-71],
   [-2,-26,-72],
   [-68,4,67,69,70,71,72],
   [-68,24,67,69,70,71,72],
   [-4,-24,-67],
   [-4,-24,-69]]

private def chunk8 : List (List Int) :=
  [[-4,-24,-70],
   [-4,-24,-71],
   [-4,-24,-72],
   [-69,6,67,68,70,71,72],
   [-69,22,67,68,70,71,72],
   [-6,-22,-67],
   [-6,-22,-68],
   [-6,-22,-70],
   [-6,-22,-71],
   [-6,-22,-72],
   [-70,8,67,68,69,71,72],
   [-70,20,67,68,69,71,72],
   [-8,-20,-67],
   [-8,-20,-68],
   [-8,-20,-69],
   [-8,-20,-71],
   [-8,-20,-72],
   [-71,10,67,68,69,70,72],
   [-71,18,67,68,69,70,72],
   [-10,-18,-67],
   [-10,-18,-68],
   [-10,-18,-69],
   [-10,-18,-70],
   [-10,-18,-72]]

private def chunk9 : List (List Int) :=
  [[-72,12,67,68,69,70,71],
   [-72,16,67,68,69,70,71],
   [-12,-16,-67],
   [-12,-16,-68],
   [-12,-16,-69],
   [-12,-16,-70],
   [-12,-16,-71],
   [-73,1],
   [-73,27],
   [73,-1,-27],
   [-74,3],
   [-74,25],
   [74,-3,-25],
   [-75,5],
   [-75,23],
   [75,-5,-23],
   [-76,7],
   [-76,21],
   [76,-7,-21],
   [-77,9],
   [-77,19],
   [77,-9,-19],
   [-78,11],
   [-78,17]]

private def chunk10 : List (List Int) :=
  [[78,-11,-17],
   [-79,13],
   [-79,15],
   [79,-13,-15],
   [-73,2,74,75,76,77,78,79],
   [-73,28,74,75,76,77,78,79],
   [-2,-28,-74],
   [-2,-28,-75],
   [-2,-28,-76],
   [-2,-28,-77],
   [-2,-28,-78],
   [-2,-28,-79],
   [-74,4,73,75,76,77,78,79],
   [-74,26,73,75,76,77,78,79],
   [-4,-26,-73],
   [-4,-26,-75],
   [-4,-26,-76],
   [-4,-26,-77],
   [-4,-26,-78],
   [-4,-26,-79],
   [-75,6,73,74,76,77,78,79],
   [-75,24,73,74,76,77,78,79],
   [-6,-24,-73],
   [-6,-24,-74]]

private def chunk11 : List (List Int) :=
  [[-6,-24,-76],
   [-6,-24,-77],
   [-6,-24,-78],
   [-6,-24,-79],
   [-76,8,73,74,75,77,78,79],
   [-76,22,73,74,75,77,78,79],
   [-8,-22,-73],
   [-8,-22,-74],
   [-8,-22,-75],
   [-8,-22,-77],
   [-8,-22,-78],
   [-8,-22,-79],
   [-77,10,73,74,75,76,78,79],
   [-77,20,73,74,75,76,78,79],
   [-10,-20,-73],
   [-10,-20,-74],
   [-10,-20,-75],
   [-10,-20,-76],
   [-10,-20,-78],
   [-10,-20,-79],
   [-78,12,73,74,75,76,77,79],
   [-78,18,73,74,75,76,77,79],
   [-12,-18,-73],
   [-12,-18,-74]]

private def chunk12 : List (List Int) :=
  [[-12,-18,-75],
   [-12,-18,-76],
   [-12,-18,-77],
   [-12,-18,-79],
   [-79,14,73,74,75,76,77,78],
   [-79,16,73,74,75,76,77,78],
   [-14,-16,-73],
   [-14,-16,-74],
   [-14,-16,-75],
   [-14,-16,-76],
   [-14,-16,-77],
   [-14,-16,-78],
   [-80,1],
   [-80,29],
   [80,-1,-29],
   [-81,3],
   [-81,27],
   [81,-3,-27],
   [-82,5],
   [-82,25],
   [82,-5,-25],
   [-83,7],
   [-83,23],
   [83,-7,-23]]

private def chunk13 : List (List Int) :=
  [[-84,9],
   [-84,21],
   [84,-9,-21],
   [-85,11],
   [-85,19],
   [85,-11,-19],
   [-86,13],
   [-86,17],
   [86,-13,-17],
   [-80,2,81,82,83,84,85,86],
   [-80,30,81,82,83,84,85,86],
   [-2,-30,-81],
   [-2,-30,-82],
   [-2,-30,-83],
   [-2,-30,-84],
   [-2,-30,-85],
   [-2,-30,-86],
   [-81,4,80,82,83,84,85,86],
   [-81,28,80,82,83,84,85,86],
   [-4,-28,-80],
   [-4,-28,-82],
   [-4,-28,-83],
   [-4,-28,-84],
   [-4,-28,-85]]

private def chunk14 : List (List Int) :=
  [[-4,-28,-86],
   [-82,6,80,81,83,84,85,86],
   [-82,26,80,81,83,84,85,86],
   [-6,-26,-80],
   [-6,-26,-81],
   [-6,-26,-83],
   [-6,-26,-84],
   [-6,-26,-85],
   [-6,-26,-86],
   [-83,8,80,81,82,84,85,86],
   [-83,24,80,81,82,84,85,86],
   [-8,-24,-80],
   [-8,-24,-81],
   [-8,-24,-82],
   [-8,-24,-84],
   [-8,-24,-85],
   [-8,-24,-86],
   [-84,10,80,81,82,83,85,86],
   [-84,22,80,81,82,83,85,86],
   [-10,-22,-80],
   [-10,-22,-81],
   [-10,-22,-82],
   [-10,-22,-83],
   [-10,-22,-85]]

private def chunk15 : List (List Int) :=
  [[-10,-22,-86],
   [-85,12,80,81,82,83,84,86],
   [-85,20,80,81,82,83,84,86],
   [-12,-20,-80],
   [-12,-20,-81],
   [-12,-20,-82],
   [-12,-20,-83],
   [-12,-20,-84],
   [-12,-20,-86],
   [-86,14,80,81,82,83,84,85],
   [-86,18,80,81,82,83,84,85],
   [-14,-18,-80],
   [-14,-18,-81],
   [-14,-18,-82],
   [-14,-18,-83],
   [-14,-18,-84],
   [-14,-18,-85],
   [-87,1],
   [-87,31],
   [87,-1,-31],
   [-88,3],
   [-88,29],
   [88,-3,-29],
   [-89,5]]

private def chunk16 : List (List Int) :=
  [[-89,27],
   [89,-5,-27],
   [-90,7],
   [-90,25],
   [90,-7,-25],
   [-91,9],
   [-91,23],
   [91,-9,-23],
   [-92,11],
   [-92,21],
   [92,-11,-21],
   [-93,13],
   [-93,19],
   [93,-13,-19],
   [-87,2,88,89,90,91,92,93],
   [-87,32,88,89,90,91,92,93],
   [-2,-32,-88],
   [-2,-32,-89],
   [-2,-32,-90],
   [-2,-32,-91],
   [-2,-32,-92],
   [-2,-32,-93],
   [-88,4,87,89,90,91,92,93],
   [-88,30,87,89,90,91,92,93]]

private def chunk17 : List (List Int) :=
  [[-4,-30,-87],
   [-4,-30,-89],
   [-4,-30,-90],
   [-4,-30,-91],
   [-4,-30,-92],
   [-4,-30,-93],
   [-89,6,87,88,90,91,92,93],
   [-89,28,87,88,90,91,92,93],
   [-6,-28,-87],
   [-6,-28,-88],
   [-6,-28,-90],
   [-6,-28,-91],
   [-6,-28,-92],
   [-6,-28,-93],
   [-90,8,87,88,89,91,92,93],
   [-90,26,87,88,89,91,92,93],
   [-8,-26,-87],
   [-8,-26,-88],
   [-8,-26,-89],
   [-8,-26,-91],
   [-8,-26,-92],
   [-8,-26,-93],
   [-91,10,87,88,89,90,92,93],
   [-91,24,87,88,89,90,92,93]]

private def chunk18 : List (List Int) :=
  [[-10,-24,-87],
   [-10,-24,-88],
   [-10,-24,-89],
   [-10,-24,-90],
   [-10,-24,-92],
   [-10,-24,-93],
   [-92,12,87,88,89,90,91,93],
   [-92,22,87,88,89,90,91,93],
   [-12,-22,-87],
   [-12,-22,-88],
   [-12,-22,-89],
   [-12,-22,-90],
   [-12,-22,-91],
   [-12,-22,-93],
   [-93,14,87,88,89,90,91,92],
   [-93,20,87,88,89,90,91,92],
   [-14,-20,-87],
   [-14,-20,-88],
   [-14,-20,-89],
   [-14,-20,-90],
   [-14,-20,-91],
   [-14,-20,-92],
   [-94,1],
   [-94,33]]

private def chunk19 : List (List Int) :=
  [[94,-1,-33],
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
   [-100,13],
   [-100,21],
   [100,-13,-21],
   [-94,2,95,96,97,98,99,100],
   [-94,34,95,96,97,98,99,100],
   [-2,-34,-95],
   [-2,-34,-96],
   [-2,-34,-97]]

private def chunk20 : List (List Int) :=
  [[-2,-34,-98],
   [-2,-34,-99],
   [-2,-34,-100],
   [-95,4,94,96,97,98,99,100],
   [-95,32,94,96,97,98,99,100],
   [-4,-32,-94],
   [-4,-32,-96],
   [-4,-32,-97],
   [-4,-32,-98],
   [-4,-32,-99],
   [-4,-32,-100],
   [-96,6,94,95,97,98,99,100],
   [-96,30,94,95,97,98,99,100],
   [-6,-30,-94],
   [-6,-30,-95],
   [-6,-30,-97],
   [-6,-30,-98],
   [-6,-30,-99],
   [-6,-30,-100],
   [-97,8,94,95,96,98,99,100],
   [-97,28,94,95,96,98,99,100],
   [-8,-28,-94],
   [-8,-28,-95],
   [-8,-28,-96]]

private def chunk21 : List (List Int) :=
  [[-8,-28,-98],
   [-8,-28,-99],
   [-8,-28,-100],
   [-98,10,94,95,96,97,99,100],
   [-98,26,94,95,96,97,99,100],
   [-10,-26,-94],
   [-10,-26,-95],
   [-10,-26,-96],
   [-10,-26,-97],
   [-10,-26,-99],
   [-10,-26,-100],
   [-99,12,94,95,96,97,98,100],
   [-99,24,94,95,96,97,98,100],
   [-12,-24,-94],
   [-12,-24,-95],
   [-12,-24,-96],
   [-12,-24,-97],
   [-12,-24,-98],
   [-12,-24,-100],
   [-100,14,94,95,96,97,98,99],
   [-100,22,94,95,96,97,98,99],
   [-14,-22,-94],
   [-14,-22,-95],
   [-14,-22,-96]]

private def chunk22 : List (List Int) :=
  [[-14,-22,-97],
   [-14,-22,-98],
   [-14,-22,-99],
   [-101,1],
   [-101,35],
   [101,-1,-35],
   [-102,3],
   [-102,33],
   [102,-3,-33],
   [-103,5],
   [-103,31],
   [103,-5,-31],
   [-104,7],
   [-104,29],
   [104,-7,-29],
   [-105,9],
   [-105,27],
   [105,-9,-27],
   [-106,11],
   [-106,25],
   [106,-11,-25],
   [-107,13],
   [-107,23],
   [107,-13,-23]]

private def chunk23 : List (List Int) :=
  [[-101,2,102,103,104,105,106,107],
   [-101,36,102,103,104,105,106,107],
   [-2,-36,-102],
   [-2,-36,-103],
   [-2,-36,-104],
   [-2,-36,-105],
   [-2,-36,-106],
   [-2,-36,-107],
   [-102,4,101,103,104,105,106,107],
   [-102,34,101,103,104,105,106,107],
   [-4,-34,-101],
   [-4,-34,-103],
   [-4,-34,-104],
   [-4,-34,-105],
   [-4,-34,-106],
   [-4,-34,-107],
   [-103,6,101,102,104,105,106,107],
   [-103,32,101,102,104,105,106,107],
   [-6,-32,-101],
   [-6,-32,-102],
   [-6,-32,-104],
   [-6,-32,-105],
   [-6,-32,-106],
   [-6,-32,-107]]

private def chunk24 : List (List Int) :=
  [[-104,8,101,102,103,105,106,107],
   [-104,30,101,102,103,105,106,107],
   [-8,-30,-101],
   [-8,-30,-102],
   [-8,-30,-103],
   [-8,-30,-105],
   [-8,-30,-106],
   [-8,-30,-107],
   [-105,10,101,102,103,104,106,107],
   [-105,28,101,102,103,104,106,107],
   [-10,-28,-101],
   [-10,-28,-102],
   [-10,-28,-103],
   [-10,-28,-104],
   [-10,-28,-106],
   [-10,-28,-107],
   [-106,12,101,102,103,104,105,107],
   [-106,26,101,102,103,104,105,107],
   [-12,-26,-101],
   [-12,-26,-102],
   [-12,-26,-103],
   [-12,-26,-104],
   [-12,-26,-105],
   [-12,-26,-107]]

private def chunk25 : List (List Int) :=
  [[-107,14,101,102,103,104,105,106],
   [-107,24,101,102,103,104,105,106],
   [-14,-24,-101],
   [-14,-24,-102],
   [-14,-24,-103],
   [-14,-24,-104],
   [-14,-24,-105],
   [-14,-24,-106],
   [-108,1],
   [-108,37],
   [108,-1,-37],
   [-109,3],
   [-109,35],
   [109,-3,-35],
   [-110,5],
   [-110,33],
   [110,-5,-33],
   [-111,7],
   [-111,31],
   [111,-7,-31],
   [-112,9],
   [-112,29],
   [112,-9,-29],
   [-113,11]]

private def chunk26 : List (List Int) :=
  [[-113,27],
   [113,-11,-27],
   [-114,13],
   [-114,25],
   [114,-13,-25],
   [-108,2,109,110,111,112,113,114],
   [-108,38,109,110,111,112,113,114],
   [-2,-38,-109],
   [-2,-38,-110],
   [-2,-38,-111],
   [-2,-38,-112],
   [-2,-38,-113],
   [-2,-38,-114],
   [-109,4,108,110,111,112,113,114],
   [-109,36,108,110,111,112,113,114],
   [-4,-36,-108],
   [-4,-36,-110],
   [-4,-36,-111],
   [-4,-36,-112],
   [-4,-36,-113],
   [-4,-36,-114],
   [-110,6,108,109,111,112,113,114],
   [-110,34,108,109,111,112,113,114],
   [-6,-34,-108]]

private def chunk27 : List (List Int) :=
  [[-6,-34,-109],
   [-6,-34,-111],
   [-6,-34,-112],
   [-6,-34,-113],
   [-6,-34,-114],
   [-111,8,108,109,110,112,113,114],
   [-111,32,108,109,110,112,113,114],
   [-8,-32,-108],
   [-8,-32,-109],
   [-8,-32,-110],
   [-8,-32,-112],
   [-8,-32,-113],
   [-8,-32,-114],
   [-112,10,108,109,110,111,113,114],
   [-112,30,108,109,110,111,113,114],
   [-10,-30,-108],
   [-10,-30,-109],
   [-10,-30,-110],
   [-10,-30,-111],
   [-10,-30,-113],
   [-10,-30,-114],
   [-113,12,108,109,110,111,112,114],
   [-113,28,108,109,110,111,112,114],
   [-12,-28,-108]]

private def chunk28 : List (List Int) :=
  [[-12,-28,-109],
   [-12,-28,-110],
   [-12,-28,-111],
   [-12,-28,-112],
   [-12,-28,-114],
   [-114,14,108,109,110,111,112,113],
   [-114,26,108,109,110,111,112,113],
   [-14,-26,-108],
   [-14,-26,-109],
   [-14,-26,-110],
   [-14,-26,-111],
   [-14,-26,-112],
   [-14,-26,-113],
   [-115,1],
   [-115,39],
   [115,-1,-39],
   [-116,3],
   [-116,37],
   [116,-3,-37],
   [-117,5],
   [-117,35],
   [117,-5,-35],
   [-118,7],
   [-118,33]]

private def chunk29 : List (List Int) :=
  [[118,-7,-33],
   [-119,9],
   [-119,31],
   [119,-9,-31],
   [-120,11],
   [-120,29],
   [120,-11,-29],
   [-121,13],
   [-121,27],
   [121,-13,-27],
   [-115,2,116,117,118,119,120,121],
   [-115,40,116,117,118,119,120,121],
   [-2,-40,-116],
   [-2,-40,-117],
   [-2,-40,-118],
   [-2,-40,-119],
   [-2,-40,-120],
   [-2,-40,-121],
   [-116,4,115,117,118,119,120,121],
   [-116,38,115,117,118,119,120,121],
   [-4,-38,-115],
   [-4,-38,-117],
   [-4,-38,-118],
   [-4,-38,-119]]

private def chunk30 : List (List Int) :=
  [[-4,-38,-120],
   [-4,-38,-121],
   [-117,6,115,116,118,119,120,121],
   [-117,36,115,116,118,119,120,121],
   [-6,-36,-115],
   [-6,-36,-116],
   [-6,-36,-118],
   [-6,-36,-119],
   [-6,-36,-120],
   [-6,-36,-121],
   [-118,8,115,116,117,119,120,121],
   [-118,34,115,116,117,119,120,121],
   [-8,-34,-115],
   [-8,-34,-116],
   [-8,-34,-117],
   [-8,-34,-119],
   [-8,-34,-120],
   [-8,-34,-121],
   [-119,10,115,116,117,118,120,121],
   [-119,32,115,116,117,118,120,121],
   [-10,-32,-115],
   [-10,-32,-116],
   [-10,-32,-117],
   [-10,-32,-118]]

private def chunk31 : List (List Int) :=
  [[-10,-32,-120],
   [-10,-32,-121],
   [-120,12,115,116,117,118,119,121],
   [-120,30,115,116,117,118,119,121],
   [-12,-30,-115],
   [-12,-30,-116],
   [-12,-30,-117],
   [-12,-30,-118],
   [-12,-30,-119],
   [-12,-30,-121],
   [-121,14,115,116,117,118,119,120],
   [-121,28,115,116,117,118,119,120],
   [-14,-28,-115],
   [-14,-28,-116],
   [-14,-28,-117],
   [-14,-28,-118],
   [-14,-28,-119],
   [-14,-28,-120],
   [-122,1],
   [-122,41],
   [122,-1,-41],
   [-123,3],
   [-123,39],
   [123,-3,-39]]

private def chunk32 : List (List Int) :=
  [[-124,5],
   [-124,37],
   [124,-5,-37],
   [-125,7],
   [-125,35],
   [125,-7,-35],
   [-126,9],
   [-126,33],
   [126,-9,-33],
   [-127,11],
   [-127,31],
   [127,-11,-31],
   [-128,13],
   [-128,29],
   [128,-13,-29],
   [-122,2,123,124,125,126,127,128],
   [-122,42,123,124,125,126,127,128],
   [-2,-42,-123],
   [-2,-42,-124],
   [-2,-42,-125],
   [-2,-42,-126],
   [-2,-42,-127],
   [-2,-42,-128],
   [-123,4,122,124,125,126,127,128]]

private def chunk33 : List (List Int) :=
  [[-123,40,122,124,125,126,127,128],
   [-4,-40,-122],
   [-4,-40,-124],
   [-4,-40,-125],
   [-4,-40,-126],
   [-4,-40,-127],
   [-4,-40,-128],
   [-124,6,122,123,125,126,127,128],
   [-124,38,122,123,125,126,127,128],
   [-6,-38,-122],
   [-6,-38,-123],
   [-6,-38,-125],
   [-6,-38,-126],
   [-6,-38,-127],
   [-6,-38,-128],
   [-125,8,122,123,124,126,127,128],
   [-125,36,122,123,124,126,127,128],
   [-8,-36,-122],
   [-8,-36,-123],
   [-8,-36,-124],
   [-8,-36,-126],
   [-8,-36,-127],
   [-8,-36,-128],
   [-126,10,122,123,124,125,127,128]]

private def chunk34 : List (List Int) :=
  [[-126,34,122,123,124,125,127,128],
   [-10,-34,-122],
   [-10,-34,-123],
   [-10,-34,-124],
   [-10,-34,-125],
   [-10,-34,-127],
   [-10,-34,-128],
   [-127,12,122,123,124,125,126,128],
   [-127,32,122,123,124,125,126,128],
   [-12,-32,-122],
   [-12,-32,-123],
   [-12,-32,-124],
   [-12,-32,-125],
   [-12,-32,-126],
   [-12,-32,-128],
   [-128,14,122,123,124,125,126,127],
   [-128,30,122,123,124,125,126,127],
   [-14,-30,-122],
   [-14,-30,-123],
   [-14,-30,-124],
   [-14,-30,-125],
   [-14,-30,-126],
   [-14,-30,-127],
   [-129,1]]

private def chunk35 : List (List Int) :=
  [[-129,43],
   [129,-1,-43],
   [-130,3],
   [-130,41],
   [130,-3,-41],
   [-131,5],
   [-131,39],
   [131,-5,-39],
   [-132,7],
   [-132,37],
   [132,-7,-37],
   [-133,9],
   [-133,35],
   [133,-9,-35],
   [-134,11],
   [-134,33],
   [134,-11,-33],
   [-135,13],
   [-135,31],
   [135,-13,-31],
   [-129,2,130,131,132,133,134,135],
   [-129,44,130,131,132,133,134,135],
   [-2,-44,-130],
   [-2,-44,-131]]

private def chunk36 : List (List Int) :=
  [[-2,-44,-132],
   [-2,-44,-133],
   [-2,-44,-134],
   [-2,-44,-135],
   [-130,4,129,131,132,133,134,135],
   [-130,42,129,131,132,133,134,135],
   [-4,-42,-129],
   [-4,-42,-131],
   [-4,-42,-132],
   [-4,-42,-133],
   [-4,-42,-134],
   [-4,-42,-135],
   [-131,6,129,130,132,133,134,135],
   [-131,40,129,130,132,133,134,135],
   [-6,-40,-129],
   [-6,-40,-130],
   [-6,-40,-132],
   [-6,-40,-133],
   [-6,-40,-134],
   [-6,-40,-135],
   [-132,8,129,130,131,133,134,135],
   [-132,38,129,130,131,133,134,135],
   [-8,-38,-129],
   [-8,-38,-130]]

private def chunk37 : List (List Int) :=
  [[-8,-38,-131],
   [-8,-38,-133],
   [-8,-38,-134],
   [-8,-38,-135],
   [-133,10,129,130,131,132,134,135],
   [-133,36,129,130,131,132,134,135],
   [-10,-36,-129],
   [-10,-36,-130],
   [-10,-36,-131],
   [-10,-36,-132],
   [-10,-36,-134],
   [-10,-36,-135],
   [-134,12,129,130,131,132,133,135],
   [-134,34,129,130,131,132,133,135],
   [-12,-34,-129],
   [-12,-34,-130],
   [-12,-34,-131],
   [-12,-34,-132],
   [-12,-34,-133],
   [-12,-34,-135],
   [-135,14,129,130,131,132,133,134],
   [-135,32,129,130,131,132,133,134],
   [-14,-32,-129],
   [-14,-32,-130]]

private def chunk38 : List (List Int) :=
  [[-14,-32,-131],
   [-14,-32,-132],
   [-14,-32,-133],
   [-14,-32,-134],
   [-136,3],
   [-136,43],
   [136,-3,-43],
   [-137,5],
   [-137,41],
   [137,-5,-41],
   [-138,7],
   [-138,39],
   [138,-7,-39],
   [-139,9],
   [-139,37],
   [139,-9,-37],
   [-140,11],
   [-140,35],
   [140,-11,-35],
   [-141,13],
   [-141,33],
   [141,-13,-33],
   [-136,4,137,138,139,140,141],
   [-136,44,137,138,139,140,141]]

private def chunk39 : List (List Int) :=
  [[-4,-44,-137],
   [-4,-44,-138],
   [-4,-44,-139],
   [-4,-44,-140],
   [-4,-44,-141],
   [-137,6,136,138,139,140,141],
   [-137,42,136,138,139,140,141],
   [-6,-42,-136],
   [-6,-42,-138],
   [-6,-42,-139],
   [-6,-42,-140],
   [-6,-42,-141],
   [-138,8,136,137,139,140,141],
   [-138,40,136,137,139,140,141],
   [-8,-40,-136],
   [-8,-40,-137],
   [-8,-40,-139],
   [-8,-40,-140],
   [-8,-40,-141],
   [-139,10,136,137,138,140,141],
   [-139,38,136,137,138,140,141],
   [-10,-38,-136],
   [-10,-38,-137],
   [-10,-38,-138]]

private def chunk40 : List (List Int) :=
  [[-10,-38,-140],
   [-10,-38,-141],
   [-140,12,136,137,138,139,141],
   [-140,36,136,137,138,139,141],
   [-12,-36,-136],
   [-12,-36,-137],
   [-12,-36,-138],
   [-12,-36,-139],
   [-12,-36,-141],
   [-141,14,136,137,138,139,140],
   [-141,34,136,137,138,139,140],
   [-14,-34,-136],
   [-14,-34,-137],
   [-14,-34,-138],
   [-14,-34,-139],
   [-14,-34,-140],
   [-142,5],
   [-142,43],
   [142,-5,-43],
   [-143,7],
   [-143,41],
   [143,-7,-41],
   [-144,9],
   [-144,39]]

private def chunk41 : List (List Int) :=
  [[144,-9,-39],
   [-145,11],
   [-145,37],
   [145,-11,-37],
   [-146,13],
   [-146,35],
   [146,-13,-35],
   [-142,6,143,144,145,146],
   [-142,44,143,144,145,146],
   [-6,-44,-143],
   [-6,-44,-144],
   [-6,-44,-145],
   [-6,-44,-146],
   [-143,8,142,144,145,146],
   [-143,42,142,144,145,146],
   [-8,-42,-142],
   [-8,-42,-144],
   [-8,-42,-145],
   [-8,-42,-146],
   [-144,10,142,143,145,146],
   [-144,40,142,143,145,146],
   [-10,-40,-142],
   [-10,-40,-143],
   [-10,-40,-145]]

private def chunk42 : List (List Int) :=
  [[-10,-40,-146],
   [-145,12,142,143,144,146],
   [-145,38,142,143,144,146],
   [-12,-38,-142],
   [-12,-38,-143],
   [-12,-38,-144],
   [-12,-38,-146],
   [-146,14,142,143,144,145],
   [-146,36,142,143,144,145],
   [-14,-36,-142],
   [-14,-36,-143],
   [-14,-36,-144],
   [-14,-36,-145],
   [-147,7],
   [-147,43],
   [147,-7,-43],
   [-148,9],
   [-148,41],
   [148,-9,-41],
   [-149,11],
   [-149,39],
   [149,-11,-39],
   [-150,13],
   [-150,37]]

private def chunk43 : List (List Int) :=
  [[150,-13,-37],
   [-147,8,148,149,150],
   [-147,44,148,149,150],
   [-8,-44,-148],
   [-8,-44,-149],
   [-8,-44,-150],
   [-148,10,147,149,150],
   [-148,42,147,149,150],
   [-10,-42,-147],
   [-10,-42,-149],
   [-10,-42,-150],
   [-149,12,147,148,150],
   [-149,40,147,148,150],
   [-12,-40,-147],
   [-12,-40,-148],
   [-12,-40,-150],
   [-150,14,147,148,149],
   [-150,38,147,148,149],
   [-14,-38,-147],
   [-14,-38,-148],
   [-14,-38,-149],
   [-151,9],
   [-151,43],
   [151,-9,-43]]

private def chunk44 : List (List Int) :=
  [[-152,11],
   [-152,41],
   [152,-11,-41],
   [-153,13],
   [-153,39],
   [153,-13,-39],
   [-151,10,152,153],
   [-151,44,152,153],
   [-10,-44,-152],
   [-10,-44,-153],
   [-152,12,151,153],
   [-152,42,151,153],
   [-12,-42,-151],
   [-12,-42,-153],
   [-153,14,151,152],
   [-153,40,151,152],
   [-14,-40,-151],
   [-14,-40,-152],
   [-154,11],
   [-154,43],
   [154,-11,-43],
   [-155,13],
   [-155,41],
   [155,-13,-41]]

private def chunk45 : List (List Int) :=
  [[-154,12,155],
   [-154,44,155],
   [-12,-44,-155],
   [-155,14,154],
   [-155,42,154],
   [-14,-42,-154],
   [-156,13],
   [-156,43],
   [156,-13,-43],
   [-156,14],
   [-156,44]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36,chunk37,chunk38,chunk39,chunk40,chunk41,chunk42,chunk43,chunk44,chunk45]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h18 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,31] := hm 0 17 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,41] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,43] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-2] := hm 1 3 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,3] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-4] := hm 1 6 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,5] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-6] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-5,6] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,7] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-8] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-7,8] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,9] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,-10] := hm 1 15 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,11] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,-12] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-11,12] := hm 1 19 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,-14] := hm 1 21 _ rfl

private theorem h48 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,46,47,48,49,50,51] := hm 1 23 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-15] := hm 2 2 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,17] := hm 2 6 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-17] := hm 2 7 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3,-15] := hm 2 10 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-54] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-16,-53] := hm 2 16 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,19] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-19] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,3] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,17] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-3,-17] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,5] := hm 2 23 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-5,-15] := hm 3 1 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-56] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-57] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,4,55,57] := hm 3 6 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,6,55,56] := hm 3 10 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-55] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-56] := hm 3 13 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,21] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-1,-21] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,3] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,19] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-3,-19] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,5] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,17] := hm 3 21 _ rfl

private theorem h95 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-5,-17] := hm 3 22 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,7] := hm 3 23 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-7,-15] := hm 4 1 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-59] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-60] := hm 4 5 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-61] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,4,58,60,61] := hm 4 7 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,8,58,59,60] := hm 4 17 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-58] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-59] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-60] := hm 4 21 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,23] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-1,-23] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,3] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,21] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-3,-21] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,5] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,19] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-5,-19] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,7] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,17] := hm 5 8 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,9] := hm 5 10 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-9,-15] := hm 5 12 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-63] := hm 5 15 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-64] := hm 5 16 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-65] := hm 5 17 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-66] := hm 5 18 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,4,62,64,65,66] := hm 5 19 _ rfl

private theorem h146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,6,62,63,65,66] := hm 6 1 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,10,62,63,64,65] := hm 6 13 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-62] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-63] := hm 6 16 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-64] := hm 6 17 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-65] := hm 6 18 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,25] := hm 6 20 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-1,-25] := hm 6 21 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,23] := hm 6 23 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-3,-23] := hm 7 0 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,5] := hm 7 1 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,21] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-5,-21] := hm 7 3 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,7] := hm 7 4 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-7,-19] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,9] := hm 7 7 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,11] := hm 7 10 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-11,-15] := hm 7 12 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-68] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-69] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-70] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-71] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-72] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,4,67,69,70,71,72] := hm 7 20 _ rfl

private theorem h196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,6,67,68,70,71,72] := hm 8 3 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-67] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-68] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-69] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-70] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-71] := hm 9 6 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-1,-27] := hm 9 9 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-3,-25] := hm 9 12 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-5,-23] := hm 9 15 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-7,-21] := hm 9 18 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-9,-19] := hm 9 21 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-11,-17] := hm 10 0 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-13,-15] := hm 10 3 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-74] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-75] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-76] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-77] := hm 10 9 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-78] := hm 10 10 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-79] := hm 10 11 _ rfl

private theorem h260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-79] := hm 10 19 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-79] := hm 11 3 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-79] := hm 11 11 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-79] := hm 11 19 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-79] := hm 12 3 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-73] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-74] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-75] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-76] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-77] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-78] := hm 12 11 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-1,-29] := hm 12 14 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,27] := hm 12 16 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,23] := hm 12 22 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,9] := hm 13 0 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,17] := hm 13 7 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-13,-17] := hm 13 8 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,30,81,82,83,84,85,86] := hm 13 10 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-82] := hm 13 12 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-83] := hm 13 13 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-84] := hm 13 14 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-85] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-86] := hm 13 16 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,6,80,81,83,84,85,86] := hm 14 1 _ rfl

private theorem h339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,26,80,81,83,84,85,86] := hm 14 2 _ rfl

private theorem h346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,8,80,81,82,84,85,86] := hm 14 9 _ rfl

private theorem h347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,24,80,81,82,84,85,86] := hm 14 10 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,10,80,81,82,83,85,86] := hm 14 17 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,22,80,81,82,83,85,86] := hm 14 18 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,12,80,81,82,83,84,86] := hm 15 1 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,20,80,81,82,83,84,86] := hm 15 2 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,18,80,81,82,83,84,85] := hm 15 10 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-80] := hm 15 11 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-82] := hm 15 13 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-83] := hm 15 14 _ rfl

private theorem h376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-84] := hm 15 15 _ rfl

private theorem h377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-85] := hm 15 16 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,31] := hm 15 18 _ rfl

private theorem h380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-1,-31] := hm 15 19 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,27] := hm 16 0 _ rfl

private theorem h390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,9] := hm 16 5 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,21] := hm 16 9 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-13,-19] := hm 16 13 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,32,88,89,90,91,92,93] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-88] := hm 16 16 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-90] := hm 16 18 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-91] := hm 16 19 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-92] := hm 16 20 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-93] := hm 16 21 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,4,87,89,90,91,92,93] := hm 16 22 _ rfl

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,30,87,89,90,91,92,93] := hm 16 23 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,8,87,88,89,91,92,93] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,26,87,88,89,91,92,93] := hm 17 15 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,10,87,88,89,90,92,93] := hm 17 22 _ rfl

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,24,87,88,89,90,92,93] := hm 17 23 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,12,87,88,89,90,91,93] := hm 18 6 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,22,87,88,89,90,91,93] := hm 18 7 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,20,87,88,89,90,91,92] := hm 18 15 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-87] := hm 18 16 _ rfl

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-88] := hm 18 17 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-90] := hm 18 19 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-91] := hm 18 20 _ rfl

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-92] := hm 18 21 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,33] := hm 18 23 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-1,-33] := hm 19 0 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,31] := hm 19 2 _ rfl

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-5,-29] := hm 19 6 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,27] := hm 19 8 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,9] := hm 19 10 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,23] := hm 19 14 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,21] := hm 19 17 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-13,-21] := hm 19 18 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,34,95,96,97,98,99,100] := hm 19 20 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-95] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-96] := hm 19 22 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-98] := hm 20 0 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-99] := hm 20 1 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-100] := hm 20 2 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,4,94,96,97,98,99,100] := hm 20 3 _ rfl

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,32,94,96,97,98,99,100] := hm 20 4 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,6,94,95,97,98,99,100] := hm 20 11 _ rfl

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,30,94,95,97,98,99,100] := hm 20 12 _ rfl

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,10,94,95,96,97,99,100] := hm 21 3 _ rfl

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,26,94,95,96,97,99,100] := hm 21 4 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,12,94,95,96,97,98,100] := hm 21 11 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,24,94,95,96,97,98,100] := hm 21 12 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,22,94,95,96,97,98,99] := hm 21 20 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-94] := hm 21 21 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-95] := hm 21 22 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-96] := hm 21 23 _ rfl

private theorem h530 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-98] := hm 22 1 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-99] := hm 22 2 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-1,-35] := hm 22 5 _ rfl

private theorem h535 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,3] := hm 22 6 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,31] := hm 22 10 _ rfl

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,29] := hm 22 13 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,27] := hm 22 16 _ rfl

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,11] := hm 22 18 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,23] := hm 22 22 _ rfl

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-13,-23] := hm 22 23 _ rfl

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,36,102,103,104,105,106,107] := hm 23 1 _ rfl

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-102] := hm 23 2 _ rfl

private theorem h556 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-103] := hm 23 3 _ rfl

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-104] := hm 23 4 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-106] := hm 23 6 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-107] := hm 23 7 _ rfl

private theorem h561 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,4,101,103,104,105,106,107] := hm 23 8 _ rfl

private theorem h562 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,34,101,103,104,105,106,107] := hm 23 9 _ rfl

private theorem h569 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,6,101,102,104,105,106,107] := hm 23 16 _ rfl

private theorem h570 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,32,101,102,104,105,106,107] := hm 23 17 _ rfl

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,8,101,102,103,105,106,107] := hm 24 0 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,30,101,102,103,105,106,107] := hm 24 1 _ rfl

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-101] := hm 24 2 _ rfl

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,12,101,102,103,104,105,107] := hm 24 16 _ rfl

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,26,101,102,103,104,105,107] := hm 24 17 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,24,101,102,103,104,105,106] := hm 25 1 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-101] := hm 25 2 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-102] := hm 25 3 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-103] := hm 25 4 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-104] := hm 25 5 _ rfl

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-106] := hm 25 7 _ rfl

private theorem h610 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,37] := hm 25 9 _ rfl

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-1,-37] := hm 25 10 _ rfl

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-5,-33] := hm 25 16 _ rfl

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,31] := hm 25 18 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,9] := hm 25 20 _ rfl

private theorem h625 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,27] := hm 26 0 _ rfl

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-13,-25] := hm 26 4 _ rfl

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,38,109,110,111,112,113,114] := hm 26 6 _ rfl

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-109] := hm 26 7 _ rfl

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-110] := hm 26 8 _ rfl

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-111] := hm 26 9 _ rfl

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-112] := hm 26 10 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-114] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,4,108,110,111,112,113,114] := hm 26 13 _ rfl

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,36,108,110,111,112,113,114] := hm 26 14 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,6,108,109,111,112,113,114] := hm 26 21 _ rfl

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,34,108,109,111,112,113,114] := hm 26 22 _ rfl

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,8,108,109,110,112,113,114] := hm 27 5 _ rfl

private theorem h655 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,32,108,109,110,112,113,114] := hm 27 6 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,10,108,109,110,111,113,114] := hm 27 13 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,30,108,109,110,111,113,114] := hm 27 14 _ rfl

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,26,108,109,110,111,112,113] := hm 28 6 _ rfl

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-108] := hm 28 7 _ rfl

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-109] := hm 28 8 _ rfl

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-110] := hm 28 9 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-111] := hm 28 10 _ rfl

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-112] := hm 28 11 _ rfl

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,39] := hm 28 14 _ rfl

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-1,-39] := hm 28 15 _ rfl

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,3] := hm 28 16 _ rfl

private theorem h690 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,37] := hm 28 17 _ rfl

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,5] := hm 28 19 _ rfl

private theorem h693 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,35] := hm 28 20 _ rfl

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-5,-35] := hm 28 21 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,7] := hm 28 22 _ rfl

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,33] := hm 28 23 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,31] := hm 29 2 _ rfl

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,11] := hm 29 4 _ rfl

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,29] := hm 29 5 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-11,-29] := hm 29 6 _ rfl

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,27] := hm 29 8 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,40,116,117,118,119,120,121] := hm 29 11 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-116] := hm 29 12 _ rfl

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-117] := hm 29 13 _ rfl

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-118] := hm 29 14 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-119] := hm 29 15 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-120] := hm 29 16 _ rfl

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,4,115,117,118,119,120,121] := hm 29 18 _ rfl

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,38,115,117,118,119,120,121] := hm 29 19 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,6,115,116,118,119,120,121] := hm 30 2 _ rfl

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,36,115,116,118,119,120,121] := hm 30 3 _ rfl

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,8,115,116,117,119,120,121] := hm 30 10 _ rfl

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,34,115,116,117,119,120,121] := hm 30 11 _ rfl

private theorem h735 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-117] := hm 30 14 _ rfl

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,10,115,116,117,118,120,121] := hm 30 18 _ rfl

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,32,115,116,117,118,120,121] := hm 30 19 _ rfl

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,12,115,116,117,118,119,121] := hm 31 2 _ rfl

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,30,115,116,117,118,119,121] := hm 31 3 _ rfl

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-117] := hm 31 6 _ rfl

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,41] := hm 31 19 _ rfl

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-1,-41] := hm 31 20 _ rfl

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,3] := hm 31 21 _ rfl

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,39] := hm 31 22 _ rfl

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,5] := hm 32 0 _ rfl

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,37] := hm 32 1 _ rfl

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-5,-37] := hm 32 2 _ rfl

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,7] := hm 32 3 _ rfl

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,35] := hm 32 4 _ rfl

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-7,-35] := hm 32 5 _ rfl

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,9] := hm 32 6 _ rfl

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,33] := hm 32 7 _ rfl

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-9,-33] := hm 32 8 _ rfl

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,31] := hm 32 10 _ rfl

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,29] := hm 32 13 _ rfl

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-13,-29] := hm 32 14 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,42,123,124,125,126,127,128] := hm 32 16 _ rfl

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-123] := hm 32 17 _ rfl

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-124] := hm 32 18 _ rfl

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-125] := hm 32 19 _ rfl

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-126] := hm 32 20 _ rfl

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-127] := hm 32 21 _ rfl

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-128] := hm 32 22 _ rfl

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,6,122,123,125,126,127,128] := hm 33 7 _ rfl

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,36,122,123,124,126,127,128] := hm 33 16 _ rfl

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,30,122,123,124,125,126,127] := hm 34 16 _ rfl

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-122] := hm 34 17 _ rfl

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-123] := hm 34 18 _ rfl

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-124] := hm 34 19 _ rfl

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-125] := hm 34 20 _ rfl

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-126] := hm 34 21 _ rfl

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-127] := hm 34 22 _ rfl

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-1,-43] := hm 35 1 _ rfl

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-3,-41] := hm 35 4 _ rfl

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-5,-39] := hm 35 7 _ rfl

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-7,-37] := hm 35 10 _ rfl

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-9,-35] := hm 35 13 _ rfl

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-11,-33] := hm 35 16 _ rfl

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-13,-31] := hm 35 19 _ rfl

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-130] := hm 35 22 _ rfl

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-131] := hm 35 23 _ rfl

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-132] := hm 36 0 _ rfl

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-133] := hm 36 1 _ rfl

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-134] := hm 36 2 _ rfl

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-135] := hm 36 3 _ rfl

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42,-129] := hm 36 6 _ rfl

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-129] := hm 36 14 _ rfl

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-129] := hm 36 22 _ rfl

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36,-129] := hm 37 6 _ rfl

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-129] := hm 37 14 _ rfl

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,3] := hm 38 4 _ rfl

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-3,-43] := hm 38 6 _ rfl

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,5] := hm 38 7 _ rfl

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,41] := hm 38 8 _ rfl

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,7] := hm 38 10 _ rfl

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,39] := hm 38 11 _ rfl

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-7,-39] := hm 38 12 _ rfl

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,9] := hm 38 13 _ rfl

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,37] := hm 38 14 _ rfl

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139,-9,-37] := hm 38 15 _ rfl

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,35] := hm 38 17 _ rfl

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140,-11,-35] := hm 38 18 _ rfl

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141,33] := hm 38 20 _ rfl

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141,-13,-33] := hm 38 21 _ rfl

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-137] := hm 39 0 _ rfl

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-138] := hm 39 1 _ rfl

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-139] := hm 39 2 _ rfl

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-140] := hm 39 3 _ rfl

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-141] := hm 39 4 _ rfl

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,40,136,137,139,140,141] := hm 39 13 _ rfl

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,10,136,137,138,140,141] := hm 39 19 _ rfl

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,38,136,137,138,140,141] := hm 39 20 _ rfl

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,12,136,137,138,139,141] := hm 40 2 _ rfl

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-136] := hm 40 11 _ rfl

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-137] := hm 40 12 _ rfl

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-138] := hm 40 13 _ rfl

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-139] := hm 40 14 _ rfl

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-140] := hm 40 15 _ rfl

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,5] := hm 40 16 _ rfl

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142,-5,-43] := hm 40 18 _ rfl

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,7] := hm 40 19 _ rfl

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,41] := hm 40 20 _ rfl

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,9] := hm 40 22 _ rfl

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,39] := hm 40 23 _ rfl

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-9,-39] := hm 41 0 _ rfl

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,11] := hm 41 1 _ rfl

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,37] := hm 41 2 _ rfl

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [145,-11,-37] := hm 41 3 _ rfl

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,35] := hm 41 5 _ rfl

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146,-13,-35] := hm 41 6 _ rfl

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,6,143,144,145,146] := hm 41 7 _ rfl

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44,-143] := hm 41 9 _ rfl

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44,-144] := hm 41 10 _ rfl

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44,-145] := hm 41 11 _ rfl

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-44,-146] := hm 41 12 _ rfl

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-42,-142] := hm 41 15 _ rfl

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,10,142,143,145,146] := hm 41 19 _ rfl

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,40,142,143,145,146] := hm 41 20 _ rfl

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,12,142,143,144,146] := hm 42 1 _ rfl

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-142] := hm 42 3 _ rfl

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-144] := hm 42 5 _ rfl

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-142] := hm 42 9 _ rfl

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-143] := hm 42 10 _ rfl

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-144] := hm 42 11 _ rfl

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-145] := hm 42 12 _ rfl

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147,7] := hm 42 13 _ rfl

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [147,-7,-43] := hm 42 15 _ rfl

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-148,9] := hm 42 16 _ rfl

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-148,41] := hm 42 17 _ rfl

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-149,11] := hm 42 19 _ rfl

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-149,39] := hm 42 20 _ rfl

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [149,-11,-39] := hm 42 21 _ rfl

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-150,37] := hm 42 23 _ rfl

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [150,-13,-37] := hm 43 0 _ rfl

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147,8,148,149,150] := hm 43 1 _ rfl

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44,-148] := hm 43 3 _ rfl

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44,-149] := hm 43 4 _ rfl

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-44,-150] := hm 43 5 _ rfl

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-42,-147] := hm 43 8 _ rfl

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-149,12,147,148,150] := hm 43 11 _ rfl

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-150,38,147,148,149] := hm 43 17 _ rfl

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38,-147] := hm 43 18 _ rfl

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38,-148] := hm 43 19 _ rfl

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38,-149] := hm 43 20 _ rfl

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-151,9] := hm 43 21 _ rfl

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [151,-9,-43] := hm 43 23 _ rfl

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-152,11] := hm 44 0 _ rfl

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-152,41] := hm 44 1 _ rfl

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [152,-11,-41] := hm 44 2 _ rfl

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-153,39] := hm 44 4 _ rfl

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [153,-13,-39] := hm 44 5 _ rfl

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-151,10,152,153] := hm 44 6 _ rfl

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-44,-152] := hm 44 8 _ rfl

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-44,-153] := hm 44 9 _ rfl

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-152,12,151,153] := hm 44 10 _ rfl

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-40,-151] := hm 44 16 _ rfl

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-40,-152] := hm 44 17 _ rfl

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-154,11] := hm 44 18 _ rfl

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [154,-11,-43] := hm 44 20 _ rfl

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-155,41] := hm 44 22 _ rfl

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [155,-13,-41] := hm 44 23 _ rfl

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-154,12,155] := hm 45 0 _ rfl

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-44,-155] := hm 45 2 _ rfl

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-155,42,154] := hm 45 4 _ rfl

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-42,-154] := hm 45 5 _ rfl

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [156,-13,-43] := hm 45 8 _ rfl

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1 hm _s0 v0

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h7 hm _s0 v0

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h10 hm _s0 v0

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43] := by
  intro v0
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h24 hm _s0 v0

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h28 hm v0 _s0

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h46 hm v0 _s0

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,47,48,49,50] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 44 := fun arg => h1096 hm arg
  have _s1 : ¬p 50 := fun arg => h1097 hm arg
  exact h48 hm _s0 v0 v1 v2 v3 v4 _s1

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h1094 hm arg)
  exact h51 hm v0 _s0 _s1

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h56 hm v0 _s0 v1

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1094 hm arg)
  exact h59 hm v0 v1 _s0

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h62 hm _s0 v0 v1

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-53] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h65 hm v0 _s0 v1

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h68 hm v0 _s0 v1

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-5] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1094 hm arg)
  exact h74 hm v0 v1 _s0

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h77 hm _s0 v0 v1

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h78 hm _s0 v0 v1

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-55] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h85 hm v0 _s0 v1

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-56] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h86 hm v0 _s0 v1

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h89 hm v0 _s0 v1

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-7] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1094 hm arg)
  exact h98 hm v0 v1 _s0

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h101 hm _s0 v0 v1

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h102 hm _s0 v0 v1

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h103 hm _s0 v0 v1

private theorem h1115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-58] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-59] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h117 hm v0 _s0 v1

private theorem h1117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-60] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h118 hm v0 _s0 v1

private theorem h1118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h121 hm v0 _s0 v1

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-9] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1094 hm arg)
  exact h133 hm v0 v1 _s0

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h138 hm _s0 v0 v1

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h139 hm _s0 v0 v1

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-62] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-63] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-64] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h162 hm v0 _s0 v1

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-65] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h163 hm v0 _s0 v1

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h166 hm v0 _s0 v1

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-11] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1094 hm arg)
  exact h181 hm v0 v1 _s0

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h187 hm _s0 v0 v1

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h188 hm _s0 v0 v1

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-67] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-68] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-69] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-70] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h222 hm v0 _s0 v1

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-71] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h223 hm v0 _s0 v1

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h226 hm v0 _s0 v1

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h1094 hm arg)
  exact h244 hm v0 _s0 _s1

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h251 hm _s0 v0 v1

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 78 := Classical.byContradiction (fun arg => h1141 hm arg)
  exact h252 hm _s0 v0 _s1

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 78 := Classical.byContradiction (fun arg => h1141 hm arg)
  exact h260 hm v0 v1 _s0

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 78 := Classical.byContradiction (fun arg => h1141 hm arg)
  exact h268 hm v0 v1 _s0

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22] := by
  intro v0 v1
  have _s0 : p 78 := Classical.byContradiction (fun arg => h1141 hm arg)
  exact h276 hm v0 v1 _s0

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20] := by
  intro v0 v1
  have _s0 : p 78 := Classical.byContradiction (fun arg => h1141 hm arg)
  exact h284 hm v0 v1 _s0

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18] := by
  intro v0 v1
  have _s0 : p 78 := Classical.byContradiction (fun arg => h1141 hm arg)
  exact h292 hm v0 v1 _s0

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h295 hm _s0 _s1 v0

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 72 := fun arg => h1153 hm arg
  exact h1140 hm _s0 v0

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h296 hm _s0 _s1 v0

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h297 hm _s0 _s1 v0

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h298 hm _s0 _s1 v0

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h299 hm _s0 _s1 v0

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h25 hm arg)
  exact h300 hm _s0 _s1 v0

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h303 hm v0 _s0 v1

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1154 hm arg
  exact h305 hm v0 _s0

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-17] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h321 hm v0 _s0 v1

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,30,82,83,84,85,86] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h1161 hm arg
  exact h323 hm v0 v1 _s0 v2 v3 v4 v5 v6

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h325 hm _s0 v0 v1

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h326 hm _s0 v0 v1

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h327 hm _s0 v0 v1

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h328 hm _s0 v0 v1

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h329 hm _s0 v0 v1

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,6,80,83,84,85,86] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h1161 hm arg
  exact h338 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,26,80,83,84,85,86] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h1161 hm arg
  exact h339 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,8,80,82,84,85,86] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h1161 hm arg
  exact h346 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,24,80,82,84,85,86] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h1161 hm arg
  exact h347 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,10,80,82,83,85,86] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h1161 hm arg
  exact h354 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,22,80,82,83,85,86] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h1161 hm arg
  exact h355 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,12,80,82,83,84,86] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h1161 hm arg
  exact h362 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,20,80,82,83,84,86] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h1161 hm arg
  exact h363 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,18,80,82,83,84,85] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 80 := fun arg => h1161 hm arg
  exact h371 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-80] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h372 hm _s0 v0 v1

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-82] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h374 hm _s0 v0 v1

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-83] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h375 hm _s0 v0 v1

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-84] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h376 hm _s0 v0 v1

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-85] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h377 hm _s0 v0 v1

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h380 hm v0 _s0 v1

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1154 hm arg
  exact h385 hm v0 _s0

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-19] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h398 hm v0 _s0 v1

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,32,88,90,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h1184 hm arg
  exact h400 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h403 hm _s0 v0 v1

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h404 hm _s0 v0 v1

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h405 hm _s0 v0 v1

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h406 hm _s0 v0 v1

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,4,87,90,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h1184 hm arg
  exact h407 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,30,87,90,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h1184 hm arg
  exact h408 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,8,87,88,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h1184 hm arg
  exact h423 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,26,87,88,91,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h1184 hm arg
  exact h424 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,10,87,88,90,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h1184 hm arg
  exact h431 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,24,87,88,90,92,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h1184 hm arg
  exact h432 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,12,87,88,90,91,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h1184 hm arg
  exact h439 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,22,87,88,90,91,93] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h1184 hm arg
  exact h440 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,20,87,88,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 88 := fun arg => h1184 hm arg
  exact h448 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-87] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h449 hm _s0 v0 v1

private theorem h1202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-88] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h450 hm _s0 v0 v1

private theorem h1203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-90] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h452 hm _s0 v0 v1

private theorem h1204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-91] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h453 hm _s0 v0 v1

private theorem h1205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-92] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h454 hm _s0 v0 v1

private theorem h1206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h457 hm v0 _s0 v1

private theorem h1207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1154 hm arg
  exact h465 hm v0 _s0

private theorem h1208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-21] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h475 hm v0 _s0 v1

private theorem h1209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,34,95,96,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 96 := fun arg => h1207 hm arg
  exact h477 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h478 hm _s0 v0 v1

private theorem h1211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h479 hm _s0 v0 v1

private theorem h1212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h481 hm _s0 v0 v1

private theorem h1213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h482 hm _s0 v0 v1

private theorem h1214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h483 hm _s0 v0 v1

private theorem h1215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,4,94,96,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 96 := fun arg => h1207 hm arg
  exact h484 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,32,94,96,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 96 := fun arg => h1207 hm arg
  exact h485 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,6,94,95,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 96 := fun arg => h1207 hm arg
  exact h492 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,30,94,95,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 96 := fun arg => h1207 hm arg
  exact h493 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,10,94,95,96,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 96 := fun arg => h1207 hm arg
  exact h508 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,26,94,95,96,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 96 := fun arg => h1207 hm arg
  exact h509 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,12,94,95,96,98,100] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 96 := fun arg => h1207 hm arg
  exact h516 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,24,94,95,96,98,100] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 96 := fun arg => h1207 hm arg
  exact h517 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,22,94,95,96,98,99] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 96 := fun arg => h1207 hm arg
  exact h525 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-94] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h526 hm _s0 v0 v1

private theorem h1225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-95] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h527 hm _s0 v0 v1

private theorem h1226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-96] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h528 hm _s0 v0 v1

private theorem h1227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-98] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h530 hm _s0 v0 v1

private theorem h1228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-99] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h531 hm _s0 v0 v1

private theorem h1229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h534 hm v0 _s0 v1

private theorem h1230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1154 hm arg
  exact h545 hm v0 _s0

private theorem h1231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [107,-23] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h552 hm v0 _s0 v1

private theorem h1232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,36,102,103,104,106,107] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 104 := fun arg => h1230 hm arg
  exact h554 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h555 hm _s0 v0 v1

private theorem h1234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h556 hm _s0 v0 v1

private theorem h1235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-104] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h557 hm _s0 v0 v1

private theorem h1236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h559 hm _s0 v0 v1

private theorem h1237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h560 hm _s0 v0 v1

private theorem h1238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,4,101,103,104,106,107] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 104 := fun arg => h1230 hm arg
  exact h561 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,34,101,103,104,106,107] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 104 := fun arg => h1230 hm arg
  exact h562 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,6,101,102,104,106,107] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 104 := fun arg => h1230 hm arg
  exact h569 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,32,101,102,104,106,107] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 104 := fun arg => h1230 hm arg
  exact h570 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,8,101,102,103,106,107] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 104 := fun arg => h1230 hm arg
  exact h577 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,30,101,102,103,106,107] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 104 := fun arg => h1230 hm arg
  exact h578 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,12,101,102,103,104,107] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 104 := fun arg => h1230 hm arg
  exact h593 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,26,101,102,103,104,107] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 104 := fun arg => h1230 hm arg
  exact h594 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,24,101,102,103,104,106] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 104 := fun arg => h1230 hm arg
  exact h602 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-101] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h603 hm _s0 v0 v1

private theorem h1248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-102] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h604 hm _s0 v0 v1

private theorem h1249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-103] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h605 hm _s0 v0 v1

private theorem h1250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-104] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h606 hm _s0 v0 v1

private theorem h1251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-106] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h608 hm _s0 v0 v1

private theorem h1252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h611 hm v0 _s0 v1

private theorem h1253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1154 hm arg
  exact h625 hm v0 _s0

private theorem h1254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-25] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h629 hm v0 _s0 v1

private theorem h1255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,38,109,110,111,112,114] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 112 := fun arg => h1253 hm arg
  exact h631 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h632 hm _s0 v0 v1

private theorem h1257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-110] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h633 hm _s0 v0 v1

private theorem h1258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-111] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h634 hm _s0 v0 v1

private theorem h1259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-112] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h635 hm _s0 v0 v1

private theorem h1260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-114] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h637 hm _s0 v0 v1

private theorem h1261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,4,108,110,111,112,114] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 112 := fun arg => h1253 hm arg
  exact h638 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,36,108,110,111,112,114] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 112 := fun arg => h1253 hm arg
  exact h639 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,6,108,109,111,112,114] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 112 := fun arg => h1253 hm arg
  exact h646 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,34,108,109,111,112,114] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 112 := fun arg => h1253 hm arg
  exact h647 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,8,108,109,110,112,114] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 112 := fun arg => h1253 hm arg
  exact h654 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,32,108,109,110,112,114] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 112 := fun arg => h1253 hm arg
  exact h655 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,10,108,109,110,111,114] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 112 := fun arg => h1253 hm arg
  exact h662 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,30,108,109,110,111,114] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 112 := fun arg => h1253 hm arg
  exact h663 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,26,108,109,110,111,112] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 112 := fun arg => h1253 hm arg
  exact h679 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-108] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h680 hm _s0 v0 v1

private theorem h1271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-109] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h681 hm _s0 v0 v1

private theorem h1272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-110] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h682 hm _s0 v0 v1

private theorem h1273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-111] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h683 hm _s0 v0 v1

private theorem h1274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-112] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h684 hm _s0 v0 v1

private theorem h1275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h688 hm v0 _s0 v1

private theorem h1276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h1154 hm arg
  exact h705 hm v0 _s0

private theorem h1277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,40,116,117,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h708 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-116] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h709 hm _s0 v0 v1

private theorem h1279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-117] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h710 hm _s0 v0 v1

private theorem h1280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-118] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h711 hm _s0 v0 v1

private theorem h1281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-119] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h712 hm _s0 v0 v1

private theorem h1282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-120] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h713 hm _s0 v0 v1

private theorem h1283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,4,115,117,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h715 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,38,115,117,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h716 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,6,115,116,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h723 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,36,115,116,118,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h724 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,8,115,116,117,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h731 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,34,115,116,117,119,120] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h732 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,10,115,116,117,118,120] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h739 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,32,115,116,117,118,120] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h740 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,12,115,116,117,118,119] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h747 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,30,115,116,117,118,119] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1276 hm arg
  exact h748 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-41] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h765 hm v0 _s0 v1

private theorem h1294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-29] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h783 hm v0 _s0 v1

private theorem h1295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-123] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h786 hm _s0 v0 v1

private theorem h1296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-124] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h787 hm _s0 v0 v1

private theorem h1297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-125] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h788 hm _s0 v0 v1

private theorem h1298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-126] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h789 hm _s0 v0 v1

private theorem h1299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-127] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h790 hm _s0 v0 v1

private theorem h1300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-128] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h791 hm _s0 v0 v1

private theorem h1301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-122] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h834 hm _s0 v0 v1

private theorem h1302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-123] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h835 hm _s0 v0 v1

private theorem h1303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-124] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h836 hm _s0 v0 v1

private theorem h1304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-125] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h837 hm _s0 v0 v1

private theorem h1305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-126] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h838 hm _s0 v0 v1

private theorem h1306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-127] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h839 hm _s0 v0 v1

private theorem h1307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1092 hm arg)
  have _s1 : p 42 := Classical.byContradiction (fun arg => h1095 hm arg)
  exact h842 hm v0 _s0 _s1

private theorem h1308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-31] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h860 hm v0 _s0 v1

private theorem h1309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h863 hm _s0 _s1 v0

private theorem h1310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h864 hm _s0 _s1 v0

private theorem h1311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h865 hm _s0 _s1 v0

private theorem h1312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h866 hm _s0 _s1 v0

private theorem h1313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h867 hm _s0 _s1 v0

private theorem h1314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h868 hm _s0 _s1 v0

private theorem h1315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 134 := fun arg => h1314 hm arg
  exact h1308 hm _s0 v0

private theorem h1316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1315 hm arg
  exact h18 hm v0 _s0

private theorem h1317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1315 hm arg
  exact h379 hm v0 _s0

private theorem h1318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1315 hm arg
  exact h459 hm v0 _s0

private theorem h1319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1315 hm arg
  exact h539 hm v0 _s0

private theorem h1320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1315 hm arg
  exact h619 hm v0 _s0

private theorem h1321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1315 hm arg
  exact h699 hm v0 _s0

private theorem h1322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1315 hm arg
  exact h779 hm v0 _s0

private theorem h1323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-42] := by
  intro v0 v1
  have _s0 : p 128 := Classical.byContradiction (fun arg => h1307 hm arg)
  exact h871 hm v0 v1 _s0

private theorem h1324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40] := by
  intro v0 v1
  have _s0 : p 128 := Classical.byContradiction (fun arg => h1307 hm arg)
  exact h879 hm v0 v1 _s0

private theorem h1325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38] := by
  intro v0 v1
  have _s0 : p 128 := Classical.byContradiction (fun arg => h1307 hm arg)
  exact h887 hm v0 v1 _s0

private theorem h1326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-36] := by
  intro v0 v1
  have _s0 : p 128 := Classical.byContradiction (fun arg => h1307 hm arg)
  exact h895 hm v0 v1 _s0

private theorem h1327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34] := by
  intro v0 v1
  have _s0 : p 128 := Classical.byContradiction (fun arg => h1307 hm arg)
  exact h903 hm v0 v1 _s0

private theorem h1328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-3] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h1095 hm arg)
  exact h919 hm v0 v1 _s0

private theorem h1329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141,-33] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h934 hm v0 _s0 v1

private theorem h1330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-137] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h937 hm v0 _s0 v1

private theorem h1331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-138] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h938 hm v0 _s0 v1

private theorem h1332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-139] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h939 hm v0 _s0 v1

private theorem h1333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-140] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h940 hm v0 _s0 v1

private theorem h1334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-141] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h941 hm v0 _s0 v1

private theorem h1335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-136] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h972 hm _s0 v0 v1

private theorem h1336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-137] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h973 hm _s0 v0 v1

private theorem h1337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-138] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h974 hm _s0 v0 v1

private theorem h1338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-139] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h975 hm _s0 v0 v1

private theorem h1339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-140] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h976 hm _s0 v0 v1

private theorem h1340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142,-5] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h1095 hm arg)
  exact h979 hm v0 v1 _s0

private theorem h1341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146,-35] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h991 hm v0 _s0 v1

private theorem h1342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-143] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h994 hm v0 _s0 v1

private theorem h1343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-144] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h995 hm v0 _s0 v1

private theorem h1344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-145] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h996 hm v0 _s0 v1

private theorem h1345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-146] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h997 hm v0 _s0 v1

private theorem h1346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-142] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1018 hm _s0 v0 v1

private theorem h1347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-143] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1019 hm _s0 v0 v1

private theorem h1348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-144] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1020 hm _s0 v0 v1

private theorem h1349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-145] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1021 hm _s0 v0 v1

private theorem h1350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [147,-7] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h1095 hm arg)
  exact h1024 hm v0 v1 _s0

private theorem h1351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [150,-37] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h1033 hm v0 _s0 v1

private theorem h1352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-148] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h1036 hm v0 _s0 v1

private theorem h1353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-149] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h1037 hm v0 _s0 v1

private theorem h1354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-150] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h1038 hm v0 _s0 v1

private theorem h1355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-147] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1051 hm _s0 v0 v1

private theorem h1356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-148] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1052 hm _s0 v0 v1

private theorem h1357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-149] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1053 hm _s0 v0 v1

private theorem h1358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [151,-9] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h1095 hm arg)
  exact h1056 hm v0 v1 _s0

private theorem h1359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [153,-39] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h1062 hm v0 _s0 v1

private theorem h1360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-152] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h1065 hm v0 _s0 v1

private theorem h1361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-153] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h1066 hm v0 _s0 v1

private theorem h1362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-151] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1073 hm _s0 v0 v1

private theorem h1363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-152] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1074 hm _s0 v0 v1

private theorem h1364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [154,-11] := by
  intro v0 v1
  have _s0 : p 42 := Classical.byContradiction (fun arg => h1095 hm arg)
  exact h1077 hm v0 v1 _s0

private theorem h1365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [155,-41] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  exact h1080 hm v0 _s0 v1

private theorem h1366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-155] := by
  intro v0 v1
  have _s0 : p 43 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h1083 hm v0 _s0 v1

private theorem h1367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-154] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1086 hm _s0 v0 v1

private theorem h1368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [156] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h1093 hm arg)
  have _s1 : p 42 := Classical.byContradiction (fun arg => h1095 hm arg)
  exact h1089 hm v0 _s0 _s1

private theorem h1369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37,-9,137,10,141,136] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 132 := fun arg => h1312 hm arg
  have _s1 : ¬p 131 := fun arg => h1311 hm arg
  have _s2 : ¬p 34 := fun arg => h854 hm _s0 v1 arg
  have _s3 : ¬p 139 := fun arg => h930 hm arg _s2
  have _s4 : ¬p 6 := fun arg => h851 hm _s1 arg v0
  have _s5 : p 138 := Classical.byContradiction (fun arg => h928 hm arg v1 v0)
  have _s6 : ¬p 137 := fun arg => h923 hm arg _s4
  exact h956 hm _s5 v3 v5 v2 _s6 _s3 v4

private theorem h1370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-39,40,10,141,136] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 130 := fun arg => h1310 hm arg
  have _s1 : ¬p 132 := fun arg => h1312 hm arg
  have _s2 : ¬p 4 := fun arg => h848 hm _s0 arg v1
  have _s3 : ¬p 141 := fun arg => h977 hm arg _s2
  have _s4 : ¬p 136 := fun arg => h920 hm arg _s2
  have _s5 : ¬p 34 := fun arg => h854 hm _s1 v0 arg
  have _s6 : p 143 := Classical.byContradiction (fun arg => h985 hm arg v0 v1)
  have _s7 : ¬p 139 := fun arg => h930 hm arg _s5
  have _s8 : ¬p 145 := fun arg => h990 hm arg _s5
  have _s9 : ¬p 36 := fun arg => h1369 hm arg v0 _s4 v3 v4 v5
  have _s10 : ¬p 138 := fun arg => h927 hm arg _s9
  have _s11 : ¬p 144 := fun arg => h987 hm arg _s9
  have _s12 : ¬p 137 := fun arg => h950 hm arg v2 v5 _s4 _s10 _s7 v4
  have _s13 : p 142 := Classical.byContradiction (fun arg => h1004 hm _s6 v3 _s3 arg _s11 _s8)
  have _s14 : ¬p 6 := fun arg => h925 hm _s12 arg v1
  exact h980 hm _s13 _s14

private theorem h1371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140,-39,-11,-155] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 130 := fun arg => h1310 hm arg
  have _s1 : ¬p 129 := fun arg => h1309 hm arg
  have _s2 : ¬p 133 := fun arg => h1313 hm arg
  have _s3 : p 40 := Classical.byContradiction (fun arg => h1079 hm v3 arg)
  have _s4 : p 151 := Classical.byContradiction (fun arg => h1059 hm arg v2 _s3)
  have _s5 : ¬p 39 := fun arg => h1363 hm arg _s4
  have _s6 : ¬p 9 := fun arg => h1360 hm arg _s4
  have _s7 : ¬p 32 := fun arg => h857 hm _s2 v2 arg
  have _s8 : ¬p 140 := fun arg => h933 hm arg _s7
  have _s9 : ¬p 2 := fun arg => h845 hm _s1 arg _s3
  have _s10 : ¬p 135 := fun arg => h917 hm arg _s9
  have _s11 : ¬p 8 := fun arg => h1370 hm arg v1 _s5 _s6 _s8 _s10
  have _s12 : ¬p 147 := fun arg => h1025 hm arg _s11
  have _s13 : ¬p 143 := fun arg => h983 hm arg _s11
  have _s14 : ¬p 138 := fun arg => h926 hm arg _s11
  have _s15 : ¬p 4 := fun arg => h848 hm _s0 arg v1
  have _s16 : ¬p 141 := fun arg => h977 hm arg _s15
  have _s17 : ¬p 136 := fun arg => h920 hm arg _s15
  have _s18 : p 148 := Classical.byContradiction (fun arg => h1030 hm arg v2 v1)
  have _s19 : ¬p 11 := fun arg => h1366 hm arg v3
  have _s20 : ¬p 34 := fun arg => h931 hm v0 v2 arg
  have _s21 : ¬p 137 := fun arg => h950 hm arg _s5 _s10 _s17 _s14 v0 _s8
  have _s22 : ¬p 145 := fun arg => h990 hm arg _s20
  have _s23 : ¬p 6 := fun arg => h925 hm _s21 arg v1
  have _s24 : ¬p 142 := fun arg => h980 hm arg _s23
  have _s25 : ¬p 146 := fun arg => h1022 hm arg _s23
  have _s26 : ¬p 144 := fun arg => h1010 hm arg _s19 _s16 _s24 _s13 _s22
  have _s27 : p 149 := Classical.byContradiction (fun arg => h1044 hm _s18 _s19 _s25 _s12 arg)
  have _s28 : ¬p 36 := fun arg => h988 hm _s26 v2 arg
  exact h1032 hm _s27 _s28

private theorem h1372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-11,-155] := by
  intro v0 v1 v2
  have _s0 : ¬p 129 := fun arg => h1309 hm arg
  have _s1 : ¬p 77 := fun arg => h1159 hm arg
  have _s2 : ¬p 133 := fun arg => h1313 hm arg
  have _s3 : ¬p 130 := fun arg => h1310 hm arg
  have _s4 : ¬p 75 := fun arg => h1157 hm arg
  have _s5 : p 40 := Classical.byContradiction (fun arg => h1079 hm v2 arg)
  have _s6 : p 151 := Classical.byContradiction (fun arg => h1059 hm arg v1 _s5)
  have _s7 : ¬p 39 := fun arg => h1363 hm arg _s6
  have _s8 : ¬p 9 := fun arg => h1360 hm arg _s6
  have _s9 : ¬p 32 := fun arg => h857 hm _s2 v1 arg
  have _s10 : ¬p 140 := fun arg => h933 hm arg _s9
  have _s11 : ¬p 16 := fun arg => h241 hm _s1 v1 arg
  have _s12 : ¬p 59 := fun arg => h94 hm arg _s11
  have _s13 : ¬p 2 := fun arg => h845 hm _s0 arg _s5
  have _s14 : ¬p 135 := fun arg => h917 hm arg _s13
  have _s15 : ¬p 58 := fun arg => h90 hm arg _s13
  have _s16 : ¬p 11 := fun arg => h1366 hm arg v2
  have _s17 : ¬p 4 := fun arg => h848 hm _s3 arg v0
  have _s18 : p 148 := Classical.byContradiction (fun arg => h1030 hm arg v1 v0)
  have _s19 : ¬p 136 := fun arg => h920 hm arg _s17
  have _s20 : ¬p 7 := fun arg => h1353 hm arg _s18
  have _s21 : ¬p 8 := fun arg => h1370 hm arg v0 _s7 _s8 _s10 _s14
  have _s22 : ¬p 138 := fun arg => h926 hm arg _s21
  have _s23 : p 139 := Classical.byContradiction (fun arg => h1371 hm arg v0 v1 v2)
  have _s24 : p 137 := Classical.byContradiction (fun arg => h963 hm _s23 _s16 _s14 _s19 arg _s22 _s10)
  have _s25 : p 6 := Classical.byContradiction (fun arg => h923 hm _s24 arg)
  have _s26 : p 60 := Classical.byContradiction (fun arg => h1111 hm arg _s25)
  have _s27 : ¬p 20 := fun arg => h235 hm _s4 _s25 arg
  have _s28 : p 57 := Classical.byContradiction (fun arg => h114 hm _s26 _s20 arg _s15 _s12)
  exact h88 hm _s28 _s27

private theorem h1373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-154,-155] := by
  intro v0 v1
  have _s0 : ¬p 129 := fun arg => h1309 hm arg
  have _s1 : ¬p 77 := fun arg => h1159 hm arg
  have _s2 : ¬p 133 := fun arg => h1313 hm arg
  have _s3 : ¬p 76 := fun arg => h1158 hm arg
  have _s4 : ¬p 132 := fun arg => h1312 hm arg
  have _s5 : ¬p 118 := fun arg => h1321 hm arg
  have _s6 : ¬p 74 := fun arg => h1156 hm arg
  have _s7 : ¬p 126 := fun arg => h1322 hm arg
  have _s8 : p 40 := Classical.byContradiction (fun arg => h1079 hm v1 arg)
  have _s9 : ¬p 2 := fun arg => h845 hm _s0 arg _s8
  have _s10 : ¬p 122 := fun arg => h766 hm arg _s9
  have _s11 : ¬p 115 := fun arg => h689 hm arg _s9
  have _s12 : ¬p 62 := fun arg => h122 hm arg _s9
  have _s13 : p 121 := Classical.byContradiction (fun arg => h1293 hm arg _s8)
  have _s14 : ¬p 11 := fun arg => h1366 hm arg v1
  have _s15 : p 10 := Classical.byContradiction (fun arg => h1075 hm v0 arg)
  have _s16 : ¬p 41 := fun arg => h1367 hm arg v0
  have _s17 : ¬p 16 := fun arg => h241 hm _s1 _s15 arg
  have _s18 : ¬p 32 := fun arg => h857 hm _s2 _s15 arg
  have _s19 : p 151 := Classical.byContradiction (fun arg => h1059 hm arg _s15 _s8)
  have _s20 : ¬p 64 := fun arg => h129 hm arg _s17
  have _s21 : ¬p 117 := fun arg => h696 hm arg _s18
  have _s22 : ¬p 125 := fun arg => h776 hm arg _s18
  have _s23 : ¬p 9 := fun arg => h1360 hm arg _s19
  have _s24 : ¬p 38 := fun arg => h1372 hm arg _s15 v1
  have _s25 : ¬p 114 := fun arg => h687 hm arg _s24
  have _s26 : ¬p 152 := fun arg => h1061 hm arg _s24
  have _s27 : p 150 := Classical.byContradiction (fun arg => h1067 hm _s19 _s14 arg _s26)
  have _s28 : p 8 := Classical.byContradiction (fun arg => h1054 hm _s27 arg)
  have _s29 : p 65 := Classical.byContradiction (fun arg => h1119 hm arg _s28)
  have _s30 : ¬p 18 := fun arg => h238 hm _s3 _s28 arg
  have _s31 : ¬p 34 := fun arg => h854 hm _s4 _s28 arg
  have _s32 : ¬p 63 := fun arg => h126 hm arg _s30
  have _s33 : ¬p 116 := fun arg => h693 hm arg _s31
  have _s34 : ¬p 124 := fun arg => h773 hm arg _s31
  have _s35 : p 61 := Classical.byContradiction (fun arg => h158 hm _s29 _s23 arg _s12 _s32 _s20)
  have _s36 : ¬p 119 := fun arg => h1291 hm arg _s14 _s25 _s11 _s33 _s21 _s5
  have _s37 : p 22 := Classical.byContradiction (fun arg => h120 hm _s35 arg)
  have _s38 : ¬p 28 := fun arg => h703 hm _s36 _s15 arg
  have _s39 : ¬p 4 := fun arg => h232 hm _s6 arg _s37
  have _s40 : ¬p 127 := fun arg => h782 hm arg _s38
  have _s41 : ¬p 123 := fun arg => h769 hm arg _s39
  exact h785 hm _s13 _s16 _s10 _s41 _s34 _s22 _s7 _s40

private theorem h1374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,49,-155] := by
  intro v0 v1 v2
  have _s0 : ¬p 129 := fun arg => h1309 hm arg
  have _s1 : ¬p 75 := fun arg => h1157 hm arg
  have _s2 : ¬p 153 := fun arg => h1373 hm arg v2
  have _s3 : ¬p 10 := fun arg => h1364 hm _s2 arg
  have _s4 : ¬p 49 := fun arg => h42 hm arg _s3
  have _s5 : p 40 := Classical.byContradiction (fun arg => h1079 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h845 hm _s0 arg _s5
  have _s7 : ¬p 58 := fun arg => h90 hm arg _s6
  have _s8 : ¬p 45 := fun arg => h30 hm arg _s6
  have _s9 : ¬p 46 := fun arg => h33 hm arg v0
  have _s10 : ¬p 59 := fun arg => h93 hm arg v0
  have _s11 : p 47 := Classical.byContradiction (fun arg => h1098 hm _s8 _s9 arg v1 _s4)
  have _s12 : p 6 := Classical.byContradiction (fun arg => h36 hm _s11 arg)
  have _s13 : ¬p 7 := fun arg => h37 hm _s11 arg
  have _s14 : p 60 := Classical.byContradiction (fun arg => h1111 hm arg _s12)
  have _s15 : ¬p 20 := fun arg => h235 hm _s1 _s12 arg
  have _s16 : p 57 := Classical.byContradiction (fun arg => h114 hm _s14 _s13 arg _s7 _s10)
  exact h88 hm _s16 _s15

private theorem h1375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9,144,-155] := by
  intro v0 v1 v2
  have _s0 : ¬p 129 := fun arg => h1309 hm arg
  have _s1 : ¬p 74 := fun arg => h1156 hm arg
  have _s2 : ¬p 102 := fun arg => h1319 hm arg
  have _s3 : ¬p 153 := fun arg => h1373 hm arg v2
  have _s4 : p 41 := Classical.byContradiction (fun arg => h1085 hm v2 arg _s3)
  have _s5 : ¬p 127 := fun arg => h1300 hm _s4 arg
  have _s6 : ¬p 28 := fun arg => h1294 hm _s5 arg
  have _s7 : ¬p 103 := fun arg => h542 hm arg _s6
  have _s8 : ¬p 123 := fun arg => h1296 hm _s4 arg
  have _s9 : ¬p 10 := fun arg => h1364 hm _s3 arg
  have _s10 : ¬p 148 := fun arg => h1028 hm arg _s9
  have _s11 : ¬p 144 := fun arg => h986 hm arg _s9
  have _s12 : ¬p 105 := fun arg => h547 hm arg _s9
  have _s13 : ¬p 49 := fun arg => h42 hm arg _s9
  have _s14 : p 40 := Classical.byContradiction (fun arg => h1079 hm v2 arg)
  have _s15 : ¬p 2 := fun arg => h845 hm _s0 arg _s14
  have _s16 : ¬p 101 := fun arg => h535 hm arg _s15
  have _s17 : ¬p 45 := fun arg => h30 hm arg _s15
  have _s18 : ¬p 48 := fun arg => h39 hm arg v0
  have _s19 : ¬p 147 := fun arg => h1025 hm arg v0
  have _s20 : p 4 := Classical.byContradiction (fun arg => h1374 hm arg _s18 v2)
  have _s21 : ¬p 22 := fun arg => h232 hm _s1 _s20 arg
  have _s22 : p 141 := Classical.byContradiction (fun arg => h1340 hm arg _s20)
  have _s23 : ¬p 36 := fun arg => h771 hm _s8 _s20 arg
  have _s24 : ¬p 106 := fun arg => h551 hm arg _s21
  have _s25 : ¬p 35 := fun arg => h1346 hm arg _s22
  have _s26 : ¬p 7 := fun arg => h1000 hm arg _s4 _s22
  have _s27 : ¬p 149 := fun arg => h1032 hm arg _s23
  have _s28 : ¬p 100 := fun arg => h1232 hm arg _s25 _s16 _s2 _s7 _s12 _s24
  have _s29 : ¬p 146 := fun arg => h1034 hm arg _s26 _s19 _s10 _s27
  have _s30 : ¬p 34 := fun arg => h1229 hm _s28 arg
  have _s31 : ¬p 6 := fun arg => h1350 hm _s29 arg
  have _s32 : ¬p 145 := fun arg => h990 hm arg _s30
  have _s33 : ¬p 47 := fun arg => h36 hm arg _s31
  have _s34 : ¬p 142 := fun arg => h980 hm arg _s31
  have _s35 : p 46 := Classical.byContradiction (fun arg => h1098 hm _s17 arg _s33 _s18 _s13)
  have _s36 : p 5 := Classical.byContradiction (fun arg => h992 hm _s22 arg _s34 v1 _s11 _s32)
  exact h34 hm _s35 _s36

private theorem h1376 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [153,-155] := by
  intro v0 v1
  have _s0 : ¬p 129 := fun arg => h1309 hm arg
  have _s1 : ¬p 76 := fun arg => h1158 hm arg
  have _s2 : ¬p 153 := fun arg => h1373 hm arg v1
  have _s3 : ¬p 10 := fun arg => h1364 hm _s2 arg
  have _s4 : ¬p 151 := fun arg => h1057 hm arg _s3
  have _s5 : ¬p 49 := fun arg => h42 hm arg _s3
  have _s6 : p 41 := Classical.byContradiction (fun arg => h1085 hm v1 arg _s2)
  have _s7 : p 40 := Classical.byContradiction (fun arg => h1079 hm v1 arg)
  have _s8 : ¬p 2 := fun arg => h845 hm _s0 arg _s7
  have _s9 : ¬p 55 := fun arg => h69 hm arg _s8
  have _s10 : ¬p 45 := fun arg => h30 hm arg _s8
  have _s11 : ¬p 38 := fun arg => h1359 hm v0 arg
  have _s12 : ¬p 143 := fun arg => h984 hm arg _s11
  have _s13 : p 8 := Classical.byContradiction (fun arg => h1375 hm arg _s12 v1)
  have _s14 : ¬p 18 := fun arg => h238 hm _s1 _s13 arg
  have _s15 : p 150 := Classical.byContradiction (fun arg => h1358 hm arg _s13)
  have _s16 : ¬p 54 := fun arg => h67 hm arg _s14
  have _s17 : p 9 := Classical.byContradiction (fun arg => h1063 hm _s15 arg _s4 v0)
  have _s18 : ¬p 48 := fun arg => h40 hm arg _s17
  have _s19 : ¬p 146 := fun arg => h1041 hm _s17 _s6 arg
  have _s20 : p 4 := Classical.byContradiction (fun arg => h1374 hm arg _s18 v1)
  have _s21 : ¬p 6 := fun arg => h1350 hm _s19 arg
  have _s22 : p 56 := Classical.byContradiction (fun arg => h1105 hm arg _s20)
  have _s23 : ¬p 47 := fun arg => h36 hm arg _s21
  have _s24 : p 5 := Classical.byContradiction (fun arg => h83 hm _s22 arg _s16 _s9)
  have _s25 : p 46 := Classical.byContradiction (fun arg => h1098 hm _s10 arg _s23 _s18 _s5)
  exact h34 hm _s25 _s24

private theorem h1377 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-155] := by
  intro v0
  have _s0 : ¬p 129 := fun arg => h1309 hm arg
  have _s1 : ¬p 130 := fun arg => h1310 hm arg
  have _s2 : ¬p 118 := fun arg => h1321 hm arg
  have _s3 : p 40 := Classical.byContradiction (fun arg => h1079 hm v0 arg)
  have _s4 : ¬p 2 := fun arg => h845 hm _s0 arg _s3
  have _s5 : ¬p 115 := fun arg => h689 hm arg _s4
  have _s6 : ¬p 153 := fun arg => h1373 hm arg v0
  have _s7 : ¬p 10 := fun arg => h1364 hm _s6 arg
  have _s8 : p 41 := Classical.byContradiction (fun arg => h1085 hm v0 arg _s6)
  have _s9 : ¬p 119 := fun arg => h701 hm arg _s7
  have _s10 : ¬p 125 := fun arg => h1298 hm _s8 arg
  have _s11 : p 152 := Classical.byContradiction (fun arg => h1376 hm arg v0)
  have _s12 : p 38 := Classical.byContradiction (fun arg => h1061 hm _s11 arg)
  have _s13 : p 114 := Classical.byContradiction (fun arg => h1275 hm arg _s12)
  have _s14 : ¬p 4 := fun arg => h848 hm _s1 arg _s12
  have _s15 : ¬p 116 := fun arg => h692 hm arg _s14
  have _s16 : p 48 := Classical.byContradiction (fun arg => h1374 hm _s14 arg v0)
  have _s17 : p 8 := Classical.byContradiction (fun arg => h39 hm _s16 arg)
  have _s18 : ¬p 32 := fun arg => h777 hm _s10 _s17 arg
  have _s19 : p 150 := Classical.byContradiction (fun arg => h1358 hm arg _s17)
  have _s20 : ¬p 117 := fun arg => h696 hm arg _s18
  have _s21 : ¬p 39 := fun arg => h1362 hm arg _s19
  exact h1277 hm _s13 _s21 _s5 _s15 _s20 _s2 _s9

private theorem h1378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : ¬p 154 := fun arg => h1377 hm arg
  exact h1365 hm _s0 v0

private theorem h1379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1378 hm arg
  exact h23 hm v0 _s0

private theorem h1380 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1378 hm arg
  exact h764 hm v0 _s0

private theorem h1381 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1378 hm arg
  exact h921 hm v0 _s0

private theorem h1382 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1378 hm arg
  exact h981 hm v0 _s0

private theorem h1383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-148] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1378 hm arg
  exact h1026 hm v0 _s0

private theorem h1384 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-152] := by
  intro v0
  have _s0 : ¬p 40 := fun arg => h1378 hm arg
  exact h1058 hm v0 _s0

private theorem h1385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [10,50,138,142,-9] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 132 := fun arg => h1312 hm arg
  have _s1 : ¬p 151 := fun arg => h1384 hm arg
  have _s2 : ¬p 142 := fun arg => h1382 hm arg
  have _s3 : ¬p 77 := fun arg => h1159 hm arg
  have _s4 : ¬p 133 := fun arg => h1313 hm arg
  have _s5 : ¬p 136 := fun arg => h1381 hm arg
  have _s6 : ¬p 34 := fun arg => h854 hm _s0 v4 arg
  have _s7 : ¬p 145 := fun arg => h990 hm arg _s6
  have _s8 : ¬p 139 := fun arg => h930 hm arg _s6
  have _s9 : p 150 := Classical.byContradiction (fun arg => h1358 hm arg v4)
  have _s10 : p 152 := Classical.byContradiction (fun arg => h1063 hm _s9 v0 _s1 arg)
  have _s11 : p 38 := Classical.byContradiction (fun arg => h1061 hm _s10 arg)
  have _s12 : p 143 := Classical.byContradiction (fun arg => h985 hm arg v4 _s11)
  have _s13 : p 144 := Classical.byContradiction (fun arg => h1004 hm _s12 v0 v3 _s2 arg _s7)
  have _s14 : p 10 := Classical.byContradiction (fun arg => h986 hm _s13 arg)
  have _s15 : p 36 := Classical.byContradiction (fun arg => h987 hm _s13 arg)
  have _s16 : p 11 := Classical.byContradiction (fun arg => h44 hm v1 _s14 arg)
  have _s17 : ¬p 16 := fun arg => h241 hm _s3 _s14 arg
  have _s18 : ¬p 32 := fun arg => h857 hm _s4 _s14 arg
  have _s19 : p 138 := Classical.byContradiction (fun arg => h928 hm arg v4 _s15)
  have _s20 : ¬p 37 := fun arg => h1014 hm _s16 arg _s12
  have _s21 : ¬p 52 := fun arg => h55 hm arg _s17
  have _s22 : ¬p 140 := fun arg => h933 hm arg _s18
  have _s23 : ¬p 3 := fun arg => h1332 hm arg _s19
  have _s24 : p 135 := Classical.byContradiction (fun arg => h957 hm _s19 _s20 arg _s5 v2 _s8 _s22)
  have _s25 : ¬p 53 := fun arg => h63 hm arg _s23 _s21
  have _s26 : p 2 := Classical.byContradiction (fun arg => h917 hm _s24 arg)
  exact h1101 hm _s25 _s26

private theorem h1386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,57,55] := by
  intro v0 v1 v2
  have _s0 : p 2 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h31 hm v0 arg
  have _s2 : p 53 := Classical.byContradiction (fun arg => h1101 hm arg _s0)
  have _s3 : ¬p 55 := fun arg => h79 hm arg _s1 v2 v1
  have _s4 : p 52 := Classical.byContradiction (fun arg => h63 hm _s2 _s1 arg)
  have _s5 : ¬p 16 := fun arg => h71 hm _s3 _s0 arg
  exact h55 hm _s4 _s5

private theorem h1387 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,7,5,-9] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 76 := fun arg => h1158 hm arg
  have _s1 : ¬p 137 := fun arg => h923 hm arg v1
  have _s2 : ¬p 47 := fun arg => h36 hm arg v1
  have _s3 : ¬p 56 := fun arg => h72 hm arg v2
  have _s4 : ¬p 18 := fun arg => h238 hm _s0 v3 arg
  have _s5 : ¬p 54 := fun arg => h67 hm arg _s4
  have _s6 : ¬p 45 := fun arg => h1386 hm arg _s3 _s5
  have _s7 : ¬p 141 := fun arg => h977 hm arg v2
  have _s8 : ¬p 46 := fun arg => h33 hm arg v2
  have _s9 : p 9 := Classical.byContradiction (fun arg => h1385 hm arg v0 _s1 _s7 v3)
  have _s10 : p 48 := Classical.byContradiction (fun arg => h1098 hm _s6 _s8 _s2 arg v0)
  exact h40 hm _s10 _s9

private theorem h1388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 154 := fun arg => h1377 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h42 hm v0 arg)
  have _s2 : ¬p 11 := fun arg => h43 hm v0 arg
  have _s3 : p 153 := Classical.byContradiction (fun arg => h1364 hm arg _s1)
  exact h1081 hm _s3 _s2 _s0

private theorem h1389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,-9] := by
  intro v0 v1
  have _s0 : ¬p 76 := fun arg => h1158 hm arg
  have _s1 : ¬p 132 := fun arg => h1312 hm arg
  have _s2 : ¬p 75 := fun arg => h1157 hm arg
  have _s3 : ¬p 131 := fun arg => h1311 hm arg
  have _s4 : ¬p 142 := fun arg => h1382 hm arg
  have _s5 : ¬p 49 := fun arg => h1388 hm arg
  have _s6 : p 150 := Classical.byContradiction (fun arg => h1358 hm arg v1)
  have _s7 : ¬p 39 := fun arg => h1362 hm arg _s6
  have _s8 : ¬p 34 := fun arg => h854 hm _s1 v1 arg
  have _s9 : ¬p 145 := fun arg => h990 hm arg _s8
  have _s10 : ¬p 18 := fun arg => h238 hm _s0 v1 arg
  have _s11 : ¬p 58 := fun arg => h91 hm arg _s10
  have _s12 : ¬p 54 := fun arg => h67 hm arg _s10
  have _s13 : ¬p 46 := fun arg => h33 hm arg v0
  have _s14 : ¬p 56 := fun arg => h72 hm arg v0
  have _s15 : ¬p 59 := fun arg => h93 hm arg v0
  have _s16 : ¬p 141 := fun arg => h977 hm arg v0
  have _s17 : ¬p 45 := fun arg => h1386 hm arg _s14 _s12
  have _s18 : p 6 := Classical.byContradiction (fun arg => h1387 hm _s5 arg v0 v1)
  have _s19 : p 60 := Classical.byContradiction (fun arg => h1111 hm arg _s18)
  have _s20 : ¬p 20 := fun arg => h235 hm _s2 _s18 arg
  have _s21 : ¬p 36 := fun arg => h851 hm _s3 _s18 arg
  have _s22 : ¬p 57 := fun arg => h88 hm arg _s20
  have _s23 : ¬p 144 := fun arg => h987 hm arg _s21
  have _s24 : p 7 := Classical.byContradiction (fun arg => h114 hm _s19 arg _s22 _s11 _s15)
  have _s25 : ¬p 143 := fun arg => h1005 hm arg _s7 _s16 _s4 _s23 _s9
  have _s26 : ¬p 47 := fun arg => h37 hm arg _s24
  have _s27 : ¬p 38 := fun arg => h985 hm _s25 v1 arg
  have _s28 : p 48 := Classical.byContradiction (fun arg => h1098 hm _s17 _s13 _s26 arg _s5)
  have _s29 : ¬p 137 := fun arg => h924 hm arg _s27
  have _s30 : ¬p 9 := fun arg => h40 hm _s28 arg
  exact h1385 hm _s30 _s5 _s29 _s16 v1

private theorem h1390 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,48,-9] := by
  intro v0 v1 v2
  have _s0 : ¬p 151 := fun arg => h1384 hm arg
  have _s1 : ¬p 130 := fun arg => h1310 hm arg
  have _s2 : ¬p 49 := fun arg => h1388 hm arg
  have _s3 : p 4 := Classical.byContradiction (fun arg => h1389 hm arg v2)
  have _s4 : ¬p 38 := fun arg => h848 hm _s1 _s3 arg
  have _s5 : ¬p 152 := fun arg => h1061 hm arg _s4
  have _s6 : p 150 := Classical.byContradiction (fun arg => h1358 hm arg v2)
  have _s7 : p 9 := Classical.byContradiction (fun arg => h1063 hm _s6 arg _s0 _s5)
  have _s8 : ¬p 48 := fun arg => h40 hm arg _s7
  have _s9 : p 5 := Classical.byContradiction (fun arg => h35 hm v0 _s3 arg)
  have _s10 : p 45 := Classical.byContradiction (fun arg => h1098 hm arg v0 v1 _s8 _s2)
  have _s11 : ¬p 55 := fun arg => h1109 hm _s9 arg
  have _s12 : p 2 := Classical.byContradiction (fun arg => h30 hm _s10 arg)
  have _s13 : ¬p 3 := fun arg => h31 hm _s10 arg
  have _s14 : p 53 := Classical.byContradiction (fun arg => h1101 hm arg _s12)
  have _s15 : ¬p 16 := fun arg => h71 hm _s11 _s12 arg
  have _s16 : p 52 := Classical.byContradiction (fun arg => h63 hm _s14 _s13 arg)
  exact h55 hm _s16 _s15

private theorem h1391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6,-9] := by
  intro v0 v1
  have _s0 : ¬p 76 := fun arg => h1158 hm arg
  have _s1 : ¬p 132 := fun arg => h1312 hm arg
  have _s2 : ¬p 130 := fun arg => h1310 hm arg
  have _s3 : ¬p 142 := fun arg => h1382 hm arg
  have _s4 : ¬p 77 := fun arg => h1159 hm arg
  have _s5 : p 4 := Classical.byContradiction (fun arg => h1389 hm arg v1)
  have _s6 : ¬p 38 := fun arg => h848 hm _s2 _s5 arg
  have _s7 : ¬p 143 := fun arg => h984 hm arg _s6
  have _s8 : p 141 := Classical.byContradiction (fun arg => h1340 hm arg _s5)
  have _s9 : p 56 := Classical.byContradiction (fun arg => h1105 hm arg _s5)
  have _s10 : ¬p 34 := fun arg => h854 hm _s1 v1 arg
  have _s11 : ¬p 145 := fun arg => h990 hm arg _s10
  have _s12 : ¬p 18 := fun arg => h238 hm _s0 v1 arg
  have _s13 : ¬p 54 := fun arg => h67 hm arg _s12
  have _s14 : p 55 := Classical.byContradiction (fun arg => h83 hm _s9 v0 _s13 arg)
  have _s15 : p 144 := Classical.byContradiction (fun arg => h992 hm _s8 v0 _s3 _s7 arg _s11)
  have _s16 : p 16 := Classical.byContradiction (fun arg => h70 hm _s14 arg)
  have _s17 : p 10 := Classical.byContradiction (fun arg => h986 hm _s15 arg)
  exact h241 hm _s4 _s17 _s16

private theorem h1392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : ¬p 130 := fun arg => h1310 hm arg
  have _s1 : ¬p 131 := fun arg => h1311 hm arg
  have _s2 : ¬p 147 := fun arg => h1383 hm arg
  have _s3 : p 4 := Classical.byContradiction (fun arg => h1389 hm arg v0)
  have _s4 : ¬p 38 := fun arg => h848 hm _s0 _s3 arg
  have _s5 : ¬p 148 := fun arg => h1029 hm arg _s4
  have _s6 : p 5 := Classical.byContradiction (fun arg => h1391 hm arg v0)
  have _s7 : ¬p 46 := fun arg => h34 hm arg _s6
  have _s8 : p 47 := Classical.byContradiction (fun arg => h1390 hm _s7 arg v0)
  have _s9 : p 6 := Classical.byContradiction (fun arg => h36 hm _s8 arg)
  have _s10 : ¬p 7 := fun arg => h37 hm _s8 arg
  have _s11 : ¬p 36 := fun arg => h851 hm _s1 _s9 arg
  have _s12 : p 146 := Classical.byContradiction (fun arg => h1350 hm arg _s9)
  have _s13 : p 149 := Classical.byContradiction (fun arg => h1034 hm _s12 _s10 _s2 _s5 arg)
  exact h1032 hm _s13 _s11

private theorem h1393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h5 hm v0 _s0

private theorem h1394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h39 hm v0 _s0

private theorem h1395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h131 hm v0 _s0

private theorem h1396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h176 hm v0 _s0

private theorem h1397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h313 hm v0 _s0

private theorem h1398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h390 hm v0 _s0

private theorem h1399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h467 hm v0 _s0

private theorem h1400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h621 hm v0 _s0

private theorem h1401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h775 hm v0 _s0

private theorem h1402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h926 hm v0 _s0

private theorem h1403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h983 hm v0 _s0

private theorem h1404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-151] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1392 hm arg
  exact h1054 hm v0 _s0

private theorem h1405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,150,149] := by
  intro v0 v1 v2
  have _s0 : ¬p 147 := fun arg => h1383 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h36 hm v0 arg)
  have _s2 : ¬p 7 := fun arg => h37 hm v0 arg
  have _s3 : p 146 := Classical.byContradiction (fun arg => h1350 hm arg _s1)
  exact h1034 hm _s3 _s2 _s0 v2 v1

private theorem h1406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,53] := by
  intro v0 v1
  have _s0 : p 2 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h31 hm v0 arg
  have _s2 : p 53 := Classical.byContradiction (fun arg => h1101 hm arg _s0)
  exact h63 hm _s2 _s1 v1

private theorem h1407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17,47] := by
  intro v0 v1
  have _s0 : ¬p 48 := fun arg => h1394 hm arg
  have _s1 : ¬p 75 := fun arg => h1157 hm arg
  have _s2 : ¬p 131 := fun arg => h1311 hm arg
  have _s3 : ¬p 147 := fun arg => h1383 hm arg
  have _s4 : ¬p 49 := fun arg => h1388 hm arg
  have _s5 : ¬p 52 := fun arg => h55 hm arg v0
  have _s6 : ¬p 59 := fun arg => h94 hm arg v0
  have _s7 : ¬p 45 := fun arg => h1406 hm arg _s5
  have _s8 : p 47 := Classical.byContradiction (fun arg => h1098 hm _s7 v1 arg _s0 _s4)
  have _s9 : p 6 := Classical.byContradiction (fun arg => h36 hm _s8 arg)
  have _s10 : ¬p 7 := fun arg => h37 hm _s8 arg
  have _s11 : p 60 := Classical.byContradiction (fun arg => h1111 hm arg _s9)
  have _s12 : ¬p 20 := fun arg => h235 hm _s1 _s9 arg
  have _s13 : ¬p 36 := fun arg => h851 hm _s2 _s9 arg
  have _s14 : p 146 := Classical.byContradiction (fun arg => h1350 hm arg _s9)
  have _s15 : ¬p 149 := fun arg => h1032 hm arg _s13
  have _s16 : ¬p 57 := fun arg => h88 hm arg _s12
  have _s17 : p 148 := Classical.byContradiction (fun arg => h1034 hm _s14 _s10 _s3 arg _s15)
  have _s18 : p 58 := Classical.byContradiction (fun arg => h114 hm _s11 _s10 _s16 arg _s6)
  have _s19 : p 10 := Classical.byContradiction (fun arg => h1028 hm _s17 arg)
  have _s20 : p 18 := Classical.byContradiction (fun arg => h91 hm _s18 arg)
  have _s21 : p 11 := Classical.byContradiction (fun arg => h44 hm _s4 _s19 arg)
  have _s22 : p 69 := Classical.byContradiction (fun arg => h175 hm arg _s9 _s20)
  exact h1138 hm _s21 _s22

private theorem h1408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,149] := by
  intro v0 v1
  have _s0 : ¬p 131 := fun arg => h1311 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h36 hm v0 arg)
  have _s2 : p 149 := Classical.byContradiction (fun arg => h1405 hm v0 arg v1)
  have _s3 : ¬p 36 := fun arg => h851 hm _s0 _s1 arg
  exact h1032 hm _s2 _s3

private theorem h1409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : ¬p 77 := fun arg => h1159 hm arg
  have _s1 : ¬p 48 := fun arg => h1394 hm arg
  have _s2 : ¬p 49 := fun arg => h1388 hm arg
  have _s3 : ¬p 73 := fun arg => h1155 hm arg
  have _s4 : ¬p 70 := fun arg => h1396 hm arg
  have _s5 : ¬p 65 := fun arg => h1395 hm arg
  have _s6 : p 16 := Classical.byContradiction (fun arg => h1407 hm arg v0)
  have _s7 : p 52 := Classical.byContradiction (fun arg => h1100 hm arg _s6)
  have _s8 : ¬p 10 := fun arg => h241 hm _s0 arg _s6
  have _s9 : ¬p 3 := fun arg => h1103 hm arg _s7
  have _s10 : ¬p 71 := fun arg => h179 hm arg _s8
  have _s11 : ¬p 148 := fun arg => h1028 hm arg _s8
  have _s12 : ¬p 47 := fun arg => h1408 hm arg _s11
  have _s13 : p 45 := Classical.byContradiction (fun arg => h1098 hm arg v0 _s12 _s1 _s2)
  have _s14 : p 2 := Classical.byContradiction (fun arg => h30 hm _s13 arg)
  have _s15 : ¬p 24 := fun arg => h229 hm _s3 _s14 arg
  have _s16 : p 55 := Classical.byContradiction (fun arg => h71 hm arg _s14 _s6)
  have _s17 : ¬p 66 := fun arg => h165 hm arg _s15
  have _s18 : ¬p 5 := fun arg => h1109 hm arg _s16
  have _s19 : ¬p 4 := fun arg => h35 hm v0 arg _s18
  have _s20 : ¬p 56 := fun arg => h72 hm arg _s19
  have _s21 : ¬p 59 := fun arg => h93 hm arg _s19
  have _s22 : ¬p 63 := fun arg => h125 hm arg _s19
  have _s23 : ¬p 68 := fun arg => h170 hm arg _s19
  have _s24 : p 54 := Classical.byContradiction (fun arg => h1386 hm _s13 _s20 arg)
  have _s25 : p 18 := Classical.byContradiction (fun arg => h67 hm _s24 arg)
  have _s26 : p 58 := Classical.byContradiction (fun arg => h92 hm arg _s14 _s25)
  have _s27 : ¬p 7 := fun arg => h1116 hm arg _s26
  have _s28 : ¬p 6 := fun arg => h38 hm _s12 arg _s27
  have _s29 : ¬p 60 := fun arg => h96 hm arg _s28
  have _s30 : ¬p 64 := fun arg => h128 hm arg _s28
  have _s31 : ¬p 69 := fun arg => h173 hm arg _s28
  have _s32 : p 57 := Classical.byContradiction (fun arg => h104 hm _s26 _s9 arg _s21 _s29)
  have _s33 : ¬p 67 := fun arg => h189 hm arg _s9 _s17 _s23 _s31 _s4 _s10
  have _s34 : p 20 := Classical.byContradiction (fun arg => h88 hm _s32 arg)
  have _s35 : ¬p 22 := fun arg => h169 hm _s33 _s14 arg
  have _s36 : p 62 := Classical.byContradiction (fun arg => h124 hm arg _s14 _s34)
  have _s37 : ¬p 61 := fun arg => h120 hm arg _s35
  exact h140 hm _s36 _s9 _s37 _s22 _s30 _s5

private theorem h1410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 46 := Classical.byContradiction (fun arg => h1409 hm arg)
  exact h33 hm _s0 v0

private theorem h1411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : p 46 := Classical.byContradiction (fun arg => h1409 hm arg)
  exact h34 hm _s0 v0

private theorem h1412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1410 hm arg)
  exact h1105 hm v0 _s0

private theorem h1413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1410 hm arg)
  have _s1 : ¬p 74 := fun arg => h1156 hm arg
  exact h232 hm _s1 _s0 v0

private theorem h1414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1410 hm arg)
  have _s1 : ¬p 130 := fun arg => h1310 hm arg
  exact h848 hm _s1 _s0 v0

private theorem h1415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1410 hm arg)
  exact h1340 hm v0 _s0

private theorem h1416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 56 := Classical.byContradiction (fun arg => h1412 hm arg)
  exact h1107 hm v0 _s0

private theorem h1417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1413 hm arg
  exact h14 hm v0 _s0

private theorem h1418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1413 hm arg
  exact h120 hm v0 _s0

private theorem h1419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1413 hm arg
  exact h168 hm v0 _s0

private theorem h1420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1413 hm arg
  exact h311 hm v0 _s0

private theorem h1421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1413 hm arg
  exact h471 hm v0 _s0

private theorem h1422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1413 hm arg
  exact h551 hm v0 _s0

private theorem h1423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1414 hm arg
  exact h22 hm v0 _s0

private theorem h1424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1414 hm arg
  exact h687 hm v0 _s0

private theorem h1425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1414 hm arg
  exact h767 hm v0 _s0

private theorem h1426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1414 hm arg
  exact h924 hm v0 _s0

private theorem h1427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-149] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1414 hm arg
  exact h1029 hm v0 _s0

private theorem h1428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-153] := by
  intro v0
  have _s0 : ¬p 38 := fun arg => h1414 hm arg
  exact h1061 hm v0 _s0

private theorem h1429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 141 := Classical.byContradiction (fun arg => h1415 hm arg)
  exact h1346 hm v0 _s0

private theorem h1430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : ¬p 148 := fun arg => h1427 hm arg
  exact h1408 hm v0 _s0

private theorem h1431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37,7] := by
  intro v0 v1
  have _s0 : ¬p 142 := fun arg => h1382 hm arg
  have _s1 : p 141 := Classical.byContradiction (fun arg => h1415 hm arg)
  have _s2 : ¬p 143 := fun arg => h1403 hm arg
  have _s3 : p 4 := Classical.byContradiction (fun arg => h1410 hm arg)
  have _s4 : ¬p 118 := fun arg => h1321 hm arg
  have _s5 : ¬p 114 := fun arg => h1424 hm arg
  have _s6 : ¬p 5 := fun arg => h1411 hm arg
  have _s7 : ¬p 49 := fun arg => h1388 hm arg
  have _s8 : ¬p 126 := fun arg => h1322 hm arg
  have _s9 : ¬p 125 := fun arg => h1401 hm arg
  have _s10 : ¬p 122 := fun arg => h1425 hm arg
  have _s11 : ¬p 121 := fun arg => h1380 hm arg
  have _s12 : ¬p 124 := fun arg => h772 hm arg v1
  have _s13 : ¬p 117 := fun arg => h695 hm arg v1
  have _s14 : ¬p 115 := fun arg => h690 hm arg v0
  have _s15 : ¬p 123 := fun arg => h770 hm arg v0
  have _s16 : ¬p 144 := fun arg => h987 hm arg v0
  have _s17 : p 145 := Classical.byContradiction (fun arg => h992 hm _s1 _s6 _s0 _s2 _s16 arg)
  have _s18 : p 34 := Classical.byContradiction (fun arg => h990 hm _s17 arg)
  have _s19 : p 116 := Classical.byContradiction (fun arg => h694 hm arg _s3 _s18)
  have _s20 : p 119 := Classical.byContradiction (fun arg => h1285 hm _s19 _s6 _s5 _s14 _s13 _s4 arg)
  have _s21 : p 10 := Classical.byContradiction (fun arg => h701 hm _s20 arg)
  have _s22 : p 28 := Classical.byContradiction (fun arg => h702 hm _s20 arg)
  have _s23 : p 11 := Classical.byContradiction (fun arg => h44 hm _s7 _s21 arg)
  have _s24 : p 127 := Classical.byContradiction (fun arg => h1294 hm arg _s22)
  have _s25 : ¬p 29 := fun arg => h751 hm _s23 arg _s19
  exact h833 hm _s24 _s25 _s11 _s10 _s15 _s12 _s9 _s8

private theorem h1432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : ¬p 147 := fun arg => h1383 hm arg
  have _s1 : ¬p 148 := fun arg => h1427 hm arg
  have _s2 : ¬p 126 := fun arg => h1322 hm arg
  have _s3 : ¬p 125 := fun arg => h1401 hm arg
  have _s4 : ¬p 122 := fun arg => h1425 hm arg
  have _s5 : ¬p 121 := fun arg => h1380 hm arg
  have _s6 : p 141 := Classical.byContradiction (fun arg => h1415 hm arg)
  have _s7 : ¬p 49 := fun arg => h1388 hm arg
  have _s8 : ¬p 98 := fun arg => h1421 hm arg
  have _s9 : ¬p 97 := fun arg => h1399 hm arg
  have _s10 : ¬p 94 := fun arg => h1318 hm arg
  have _s11 : ¬p 70 := fun arg => h1396 hm arg
  have _s12 : ¬p 67 := fun arg => h1419 hm arg
  have _s13 : ¬p 5 := fun arg => h1411 hm arg
  have _s14 : p 4 := Classical.byContradiction (fun arg => h1410 hm arg)
  have _s15 : ¬p 69 := fun arg => h173 hm arg v0
  have _s16 : ¬p 124 := fun arg => h772 hm arg v0
  have _s17 : ¬p 146 := fun arg => h1022 hm arg v0
  have _s18 : p 36 := Classical.byContradiction (fun arg => h1431 hm arg v0)
  have _s19 : p 149 := Classical.byContradiction (fun arg => h1351 hm arg _s18)
  have _s20 : p 123 := Classical.byContradiction (fun arg => h771 hm arg _s14 _s18)
  have _s21 : p 37 := Classical.byContradiction (fun arg => h1050 hm _s19 arg _s17 _s0 _s1)
  have _s22 : p 127 := Classical.byContradiction (fun arg => h800 hm _s20 _s13 _s5 _s4 _s16 _s3 _s2 arg)
  have _s23 : ¬p 29 := fun arg => h1303 hm arg _s20
  have _s24 : ¬p 109 := fun arg => h1257 hm _s21 arg
  have _s25 : ¬p 113 := fun arg => h1260 hm _s21 arg
  have _s26 : ¬p 11 := fun arg => h1012 hm arg _s21 _s6
  have _s27 : p 28 := Classical.byContradiction (fun arg => h782 hm _s22 arg)
  have _s28 : ¬p 32 := fun arg => h617 hm _s24 _s14 arg
  have _s29 : ¬p 24 := fun arg => h1254 hm _s25 arg
  have _s30 : ¬p 10 := fun arg => h44 hm _s7 arg _s26
  have _s31 : p 95 := Classical.byContradiction (fun arg => h463 hm arg _s14 _s27)
  have _s32 : ¬p 93 := fun arg => h456 hm arg _s28
  have _s33 : ¬p 66 := fun arg => h165 hm arg _s29
  have _s34 : ¬p 71 := fun arg => h179 hm arg _s30
  have _s35 : p 99 := Classical.byContradiction (fun arg => h1218 hm _s31 _s23 _s32 _s10 _s9 _s8 arg)
  have _s36 : ¬p 68 := fun arg => h196 hm arg _s13 _s33 _s12 _s15 _s11 _s34
  have _s37 : p 20 := Classical.byContradiction (fun arg => h474 hm _s35 arg)
  exact h172 hm _s36 _s14 _s37

private theorem h1433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1432 hm arg)
  exact h1111 hm v0 _s0

private theorem h1434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1432 hm arg)
  have _s1 : ¬p 75 := fun arg => h1157 hm arg
  exact h235 hm _s1 _s0 v0

private theorem h1435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1432 hm arg)
  have _s1 : ¬p 131 := fun arg => h1311 hm arg
  exact h851 hm _s1 _s0 v0

private theorem h1436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [147] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1432 hm arg)
  exact h1350 hm v0 _s0

private theorem h1437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1432 hm arg)
  have _s1 : ¬p 47 := fun arg => h1430 hm arg
  exact h38 hm _s1 _s0 v0

private theorem h1438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : p 60 := Classical.byContradiction (fun arg => h1433 hm arg)
  exact h1114 hm v0 _s0

private theorem h1439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1434 hm arg
  exact h88 hm v0 _s0

private theorem h1440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1434 hm arg
  exact h123 hm v0 _s0

private theorem h1441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1434 hm arg
  exact h171 hm v0 _s0

private theorem h1442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1434 hm arg
  exact h394 hm v0 _s0

private theorem h1443 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1434 hm arg
  exact h474 hm v0 _s0

private theorem h1444 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1435 hm arg
  exact h21 hm v0 _s0

private theorem h1445 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1435 hm arg
  exact h610 hm v0 _s0

private theorem h1446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1435 hm arg
  exact h690 hm v0 _s0

private theorem h1447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1435 hm arg
  exact h770 hm v0 _s0

private theorem h1448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1435 hm arg
  exact h987 hm v0 _s0

private theorem h1449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-150] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1435 hm arg
  exact h1032 hm v0 _s0

private theorem h1450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h1437 hm arg)
  exact h1116 hm _s0 v0

private theorem h1451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : p 7 := Classical.byContradiction (fun arg => h1437 hm arg)
  exact h1117 hm _s0 v0

private theorem h1452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146] := by
  intro v0
  have _s0 : ¬p 144 := fun arg => h1448 hm arg
  have _s1 : ¬p 5 := fun arg => h1411 hm arg
  have _s2 : ¬p 143 := fun arg => h1403 hm arg
  have _s3 : p 141 := Classical.byContradiction (fun arg => h1415 hm arg)
  have _s4 : ¬p 142 := fun arg => h1382 hm arg
  exact h992 hm _s3 _s1 _s4 _s2 _s0 v0

private theorem h1453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 59 := fun arg => h1451 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h1410 hm arg)
  exact h95 hm _s0 _s1 v0

private theorem h1454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [35] := by
  intro v0
  have _s0 : p 145 := Classical.byContradiction (fun arg => h1452 hm arg)
  exact h990 hm _s0 v0

private theorem h1455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1453 hm arg
  exact h11 hm v0 _s0

private theorem h1456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1453 hm arg
  exact h55 hm v0 _s0

private theorem h1457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1453 hm arg
  exact h70 hm v0 _s0

private theorem h1458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1453 hm arg
  exact h129 hm v0 _s0

private theorem h1459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1453 hm arg
  exact h320 hm v0 _s0

private theorem h1460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101] := by
  intro v0
  have _s0 : p 34 := Classical.byContradiction (fun arg => h1454 hm arg)
  exact h1229 hm v0 _s0

private theorem h1461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117] := by
  intro v0
  have _s0 : p 34 := Classical.byContradiction (fun arg => h1454 hm arg)
  have _s1 : p 4 := Classical.byContradiction (fun arg => h1410 hm arg)
  exact h694 hm v0 _s1 _s0

private theorem h1462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125] := by
  intro v0
  have _s0 : p 34 := Classical.byContradiction (fun arg => h1454 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h1432 hm arg)
  exact h774 hm v0 _s1 _s0

private theorem h1463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 52 := fun arg => h1456 hm arg
  exact h1406 hm v0 _s0

private theorem h1464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55] := by
  intro v0
  have _s0 : ¬p 55 := fun arg => h1457 hm arg
  have _s1 : p 56 := Classical.byContradiction (fun arg => h1412 hm arg)
  have _s2 : ¬p 5 := fun arg => h1411 hm arg
  exact h83 hm _s1 _s2 v0 _s0

private theorem h1465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 64 := fun arg => h1458 hm arg
  have _s1 : ¬p 5 := fun arg => h1411 hm arg
  have _s2 : ¬p 61 := fun arg => h1418 hm arg
  have _s3 : ¬p 62 := fun arg => h1440 hm arg
  have _s4 : ¬p 65 := fun arg => h1395 hm arg
  exact h146 hm v0 _s1 _s2 _s3 _s0 _s4

private theorem h1466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 100 := Classical.byContradiction (fun arg => h1460 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h1437 hm arg)
  exact h579 hm _s1 v0 _s0

private theorem h1467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : p 116 := Classical.byContradiction (fun arg => h1461 hm arg)
  have _s1 : p 7 := Classical.byContradiction (fun arg => h1437 hm arg)
  exact h735 hm _s1 v0 _s0

private theorem h1468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128] := by
  intro v0
  have _s0 : p 124 := Classical.byContradiction (fun arg => h1462 hm arg)
  have _s1 : ¬p 121 := fun arg => h1380 hm arg
  have _s2 : ¬p 122 := fun arg => h1425 hm arg
  have _s3 : ¬p 35 := fun arg => h1429 hm arg
  have _s4 : ¬p 125 := fun arg => h1401 hm arg
  have _s5 : ¬p 126 := fun arg => h1322 hm arg
  have _s6 : ¬p 123 := fun arg => h1447 hm arg
  exact h809 hm _s0 _s3 _s1 _s2 _s6 _s4 _s5 v0

private theorem h1469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 54 := Classical.byContradiction (fun arg => h1464 hm arg)
  exact h67 hm _s0 v0

private theorem h1470 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 63 := fun arg => h1465 hm arg
  have _s1 : p 18 := Classical.byContradiction (fun arg => h1469 hm arg)
  have _s2 : p 4 := Classical.byContradiction (fun arg => h1410 hm arg)
  exact h127 hm _s0 _s2 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1470 hm)

theorem decoded : (numeric data).relabel (decode 6 14) = specification 6 14 [] := by rfl

theorem covered : (specification 6 14 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 6 14) unsat

#print axioms covered

end Green28R06.Pair06x14

