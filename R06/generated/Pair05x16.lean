import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x16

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
   [-44,43]]

private def chunk1 : List (List Int) :=
  [[-46,45],
   [14],
   [46],
   [-47,1],
   [-47,-2],
   [47,-1,2],
   [-48,3],
   [-48,-4],
   [48,-3,4],
   [-49,5],
   [-49,-6],
   [49,-5,6],
   [-50,7],
   [-50,-8],
   [50,-7,8],
   [-51,9],
   [-51,-10],
   [51,-9,10],
   [-52,11],
   [-52,-12],
   [52,-11,12],
   [47,48,49,50,51,52],
   [-53,1],
   [-53,13]]

private def chunk2 : List (List Int) :=
  [[53,-1,-13],
   [-53,2],
   [-53,14],
   [-54,1],
   [-54,15],
   [54,-1,-15],
   [-55,3],
   [-55,13],
   [55,-3,-13],
   [-54,2,55],
   [-54,16,55],
   [-2,-16,-55],
   [-55,4,54],
   [-55,14,54],
   [-4,-14,-54],
   [-56,1],
   [-56,17],
   [56,-1,-17],
   [-57,3],
   [-57,15],
   [57,-3,-15],
   [-58,5],
   [-58,13],
   [58,-5,-13]]

private def chunk3 : List (List Int) :=
  [[-56,2,57,58],
   [-56,18,57,58],
   [-2,-18,-57],
   [-2,-18,-58],
   [-57,4,56,58],
   [-57,16,56,58],
   [-4,-16,-56],
   [-4,-16,-58],
   [-58,6,56,57],
   [-58,14,56,57],
   [-6,-14,-56],
   [-6,-14,-57],
   [-59,1],
   [-59,19],
   [59,-1,-19],
   [-60,3],
   [-60,17],
   [60,-3,-17],
   [-61,5],
   [-61,15],
   [61,-5,-15],
   [-62,7],
   [-62,13],
   [62,-7,-13]]

private def chunk4 : List (List Int) :=
  [[-59,2,60,61,62],
   [-59,20,60,61,62],
   [-2,-20,-60],
   [-2,-20,-61],
   [-2,-20,-62],
   [-60,4,59,61,62],
   [-60,18,59,61,62],
   [-4,-18,-59],
   [-4,-18,-61],
   [-4,-18,-62],
   [-61,6,59,60,62],
   [-61,16,59,60,62],
   [-6,-16,-59],
   [-6,-16,-60],
   [-6,-16,-62],
   [-62,8,59,60,61],
   [-62,14,59,60,61],
   [-8,-14,-59],
   [-8,-14,-60],
   [-8,-14,-61],
   [-63,1],
   [-63,21],
   [63,-1,-21],
   [-64,3]]

private def chunk5 : List (List Int) :=
  [[-64,19],
   [64,-3,-19],
   [-65,5],
   [-65,17],
   [65,-5,-17],
   [-66,7],
   [-66,15],
   [66,-7,-15],
   [-67,9],
   [-67,13],
   [67,-9,-13],
   [-63,2,64,65,66,67],
   [-63,22,64,65,66,67],
   [-2,-22,-64],
   [-2,-22,-65],
   [-2,-22,-66],
   [-2,-22,-67],
   [-64,4,63,65,66,67],
   [-64,20,63,65,66,67],
   [-4,-20,-63],
   [-4,-20,-65],
   [-4,-20,-66],
   [-4,-20,-67],
   [-65,6,63,64,66,67]]

private def chunk6 : List (List Int) :=
  [[-65,18,63,64,66,67],
   [-6,-18,-63],
   [-6,-18,-64],
   [-6,-18,-66],
   [-6,-18,-67],
   [-66,8,63,64,65,67],
   [-66,16,63,64,65,67],
   [-8,-16,-63],
   [-8,-16,-64],
   [-8,-16,-65],
   [-8,-16,-67],
   [-67,10,63,64,65,66],
   [-67,14,63,64,65,66],
   [-10,-14,-63],
   [-10,-14,-64],
   [-10,-14,-65],
   [-10,-14,-66],
   [-68,1],
   [-68,23],
   [68,-1,-23],
   [-69,3],
   [-69,21],
   [69,-3,-21],
   [-70,5]]

private def chunk7 : List (List Int) :=
  [[-70,19],
   [70,-5,-19],
   [-71,7],
   [-71,17],
   [71,-7,-17],
   [-72,9],
   [-72,15],
   [72,-9,-15],
   [-73,11],
   [-73,13],
   [73,-11,-13],
   [-68,2,69,70,71,72,73],
   [-68,24,69,70,71,72,73],
   [-2,-24,-69],
   [-2,-24,-70],
   [-2,-24,-71],
   [-2,-24,-72],
   [-2,-24,-73],
   [-69,4,68,70,71,72,73],
   [-69,22,68,70,71,72,73],
   [-4,-22,-68],
   [-4,-22,-70],
   [-4,-22,-71],
   [-4,-22,-72]]

private def chunk8 : List (List Int) :=
  [[-4,-22,-73],
   [-70,6,68,69,71,72,73],
   [-70,20,68,69,71,72,73],
   [-6,-20,-68],
   [-6,-20,-69],
   [-6,-20,-71],
   [-6,-20,-72],
   [-6,-20,-73],
   [-71,8,68,69,70,72,73],
   [-71,18,68,69,70,72,73],
   [-8,-18,-68],
   [-8,-18,-69],
   [-8,-18,-70],
   [-8,-18,-72],
   [-8,-18,-73],
   [-72,10,68,69,70,71,73],
   [-72,16,68,69,70,71,73],
   [-10,-16,-68],
   [-10,-16,-69],
   [-10,-16,-70],
   [-10,-16,-71],
   [-10,-16,-73],
   [-73,12,68,69,70,71,72],
   [-73,14,68,69,70,71,72]]

private def chunk9 : List (List Int) :=
  [[-12,-14,-68],
   [-12,-14,-69],
   [-12,-14,-70],
   [-12,-14,-71],
   [-12,-14,-72],
   [-74,1],
   [-74,25],
   [74,-1,-25],
   [-75,3],
   [-75,23],
   [75,-3,-23],
   [-76,5],
   [-76,21],
   [76,-5,-21],
   [-77,7],
   [-77,19],
   [77,-7,-19],
   [-78,9],
   [-78,17],
   [78,-9,-17],
   [-79,11],
   [-79,15],
   [79,-11,-15],
   [-74,2,75,76,77,78,79]]

private def chunk10 : List (List Int) :=
  [[-74,26,75,76,77,78,79],
   [-2,-26,-75],
   [-2,-26,-76],
   [-2,-26,-77],
   [-2,-26,-78],
   [-2,-26,-79],
   [-75,4,74,76,77,78,79],
   [-75,24,74,76,77,78,79],
   [-4,-24,-74],
   [-4,-24,-76],
   [-4,-24,-77],
   [-4,-24,-78],
   [-4,-24,-79],
   [-76,6,74,75,77,78,79],
   [-76,22,74,75,77,78,79],
   [-6,-22,-74],
   [-6,-22,-75],
   [-6,-22,-77],
   [-6,-22,-78],
   [-6,-22,-79],
   [-77,8,74,75,76,78,79],
   [-77,20,74,75,76,78,79],
   [-8,-20,-74],
   [-8,-20,-75]]

private def chunk11 : List (List Int) :=
  [[-8,-20,-76],
   [-8,-20,-78],
   [-8,-20,-79],
   [-78,10,74,75,76,77,79],
   [-78,18,74,75,76,77,79],
   [-10,-18,-74],
   [-10,-18,-75],
   [-10,-18,-76],
   [-10,-18,-77],
   [-10,-18,-79],
   [-79,12,74,75,76,77,78],
   [-79,16,74,75,76,77,78],
   [-12,-16,-74],
   [-12,-16,-75],
   [-12,-16,-76],
   [-12,-16,-77],
   [-12,-16,-78],
   [-80,1],
   [-80,27],
   [80,-1,-27],
   [-81,3],
   [-81,25],
   [81,-3,-25],
   [-82,5]]

private def chunk12 : List (List Int) :=
  [[-82,23],
   [82,-5,-23],
   [-83,7],
   [-83,21],
   [83,-7,-21],
   [-84,9],
   [-84,19],
   [84,-9,-19],
   [-85,11],
   [-85,17],
   [85,-11,-17],
   [-80,2,81,82,83,84,85],
   [-80,28,81,82,83,84,85],
   [-2,-28,-81],
   [-2,-28,-82],
   [-2,-28,-83],
   [-2,-28,-84],
   [-2,-28,-85],
   [-81,4,80,82,83,84,85],
   [-81,26,80,82,83,84,85],
   [-4,-26,-80],
   [-4,-26,-82],
   [-4,-26,-83],
   [-4,-26,-84]]

private def chunk13 : List (List Int) :=
  [[-4,-26,-85],
   [-82,6,80,81,83,84,85],
   [-82,24,80,81,83,84,85],
   [-6,-24,-80],
   [-6,-24,-81],
   [-6,-24,-83],
   [-6,-24,-84],
   [-6,-24,-85],
   [-83,8,80,81,82,84,85],
   [-83,22,80,81,82,84,85],
   [-8,-22,-80],
   [-8,-22,-81],
   [-8,-22,-82],
   [-8,-22,-84],
   [-8,-22,-85],
   [-84,10,80,81,82,83,85],
   [-84,20,80,81,82,83,85],
   [-10,-20,-80],
   [-10,-20,-81],
   [-10,-20,-82],
   [-10,-20,-83],
   [-10,-20,-85],
   [-85,12,80,81,82,83,84],
   [-85,18,80,81,82,83,84]]

private def chunk14 : List (List Int) :=
  [[-12,-18,-80],
   [-12,-18,-81],
   [-12,-18,-82],
   [-12,-18,-83],
   [-12,-18,-84],
   [-86,1],
   [-86,29],
   [86,-1,-29],
   [-87,3],
   [-87,27],
   [87,-3,-27],
   [-88,5],
   [-88,25],
   [88,-5,-25],
   [-89,7],
   [-89,23],
   [89,-7,-23],
   [-90,9],
   [-90,21],
   [90,-9,-21],
   [-91,11],
   [-91,19],
   [91,-11,-19],
   [-86,2,87,88,89,90,91]]

private def chunk15 : List (List Int) :=
  [[-86,30,87,88,89,90,91],
   [-2,-30,-87],
   [-2,-30,-88],
   [-2,-30,-89],
   [-2,-30,-90],
   [-2,-30,-91],
   [-87,4,86,88,89,90,91],
   [-87,28,86,88,89,90,91],
   [-4,-28,-86],
   [-4,-28,-88],
   [-4,-28,-89],
   [-4,-28,-90],
   [-4,-28,-91],
   [-88,6,86,87,89,90,91],
   [-88,26,86,87,89,90,91],
   [-6,-26,-86],
   [-6,-26,-87],
   [-6,-26,-89],
   [-6,-26,-90],
   [-6,-26,-91],
   [-89,8,86,87,88,90,91],
   [-89,24,86,87,88,90,91],
   [-8,-24,-86],
   [-8,-24,-87]]

private def chunk16 : List (List Int) :=
  [[-8,-24,-88],
   [-8,-24,-90],
   [-8,-24,-91],
   [-90,10,86,87,88,89,91],
   [-90,22,86,87,88,89,91],
   [-10,-22,-86],
   [-10,-22,-87],
   [-10,-22,-88],
   [-10,-22,-89],
   [-10,-22,-91],
   [-91,12,86,87,88,89,90],
   [-91,20,86,87,88,89,90],
   [-12,-20,-86],
   [-12,-20,-87],
   [-12,-20,-88],
   [-12,-20,-89],
   [-12,-20,-90],
   [-92,1],
   [-92,31],
   [92,-1,-31],
   [-93,3],
   [-93,29],
   [93,-3,-29],
   [-94,5]]

private def chunk17 : List (List Int) :=
  [[-94,27],
   [94,-5,-27],
   [-95,7],
   [-95,25],
   [95,-7,-25],
   [-96,9],
   [-96,23],
   [96,-9,-23],
   [-97,11],
   [-97,21],
   [97,-11,-21],
   [-92,2,93,94,95,96,97],
   [-92,32,93,94,95,96,97],
   [-2,-32,-93],
   [-2,-32,-94],
   [-2,-32,-95],
   [-2,-32,-96],
   [-2,-32,-97],
   [-93,4,92,94,95,96,97],
   [-93,30,92,94,95,96,97],
   [-4,-30,-92],
   [-4,-30,-94],
   [-4,-30,-95],
   [-4,-30,-96]]

private def chunk18 : List (List Int) :=
  [[-4,-30,-97],
   [-94,6,92,93,95,96,97],
   [-94,28,92,93,95,96,97],
   [-6,-28,-92],
   [-6,-28,-93],
   [-6,-28,-95],
   [-6,-28,-96],
   [-6,-28,-97],
   [-95,8,92,93,94,96,97],
   [-95,26,92,93,94,96,97],
   [-8,-26,-92],
   [-8,-26,-93],
   [-8,-26,-94],
   [-8,-26,-96],
   [-8,-26,-97],
   [-96,10,92,93,94,95,97],
   [-96,24,92,93,94,95,97],
   [-10,-24,-92],
   [-10,-24,-93],
   [-10,-24,-94],
   [-10,-24,-95],
   [-10,-24,-97],
   [-97,12,92,93,94,95,96],
   [-97,22,92,93,94,95,96]]

private def chunk19 : List (List Int) :=
  [[-12,-22,-92],
   [-12,-22,-93],
   [-12,-22,-94],
   [-12,-22,-95],
   [-12,-22,-96],
   [-98,1],
   [-98,33],
   [98,-1,-33],
   [-99,3],
   [-99,31],
   [99,-3,-31],
   [-100,5],
   [-100,29],
   [100,-5,-29],
   [-101,7],
   [-101,27],
   [101,-7,-27],
   [-102,9],
   [-102,25],
   [102,-9,-25],
   [-103,11],
   [-103,23],
   [103,-11,-23],
   [-98,2,99,100,101,102,103]]

private def chunk20 : List (List Int) :=
  [[-98,34,99,100,101,102,103],
   [-2,-34,-99],
   [-2,-34,-100],
   [-2,-34,-101],
   [-2,-34,-102],
   [-2,-34,-103],
   [-99,4,98,100,101,102,103],
   [-99,32,98,100,101,102,103],
   [-4,-32,-98],
   [-4,-32,-100],
   [-4,-32,-101],
   [-4,-32,-102],
   [-4,-32,-103],
   [-100,6,98,99,101,102,103],
   [-100,30,98,99,101,102,103],
   [-6,-30,-98],
   [-6,-30,-99],
   [-6,-30,-101],
   [-6,-30,-102],
   [-6,-30,-103],
   [-101,8,98,99,100,102,103],
   [-101,28,98,99,100,102,103],
   [-8,-28,-98],
   [-8,-28,-99]]

private def chunk21 : List (List Int) :=
  [[-8,-28,-100],
   [-8,-28,-102],
   [-8,-28,-103],
   [-102,10,98,99,100,101,103],
   [-102,26,98,99,100,101,103],
   [-10,-26,-98],
   [-10,-26,-99],
   [-10,-26,-100],
   [-10,-26,-101],
   [-10,-26,-103],
   [-103,12,98,99,100,101,102],
   [-103,24,98,99,100,101,102],
   [-12,-24,-98],
   [-12,-24,-99],
   [-12,-24,-100],
   [-12,-24,-101],
   [-12,-24,-102],
   [-104,1],
   [-104,35],
   [104,-1,-35],
   [-105,3],
   [-105,33],
   [105,-3,-33],
   [-106,5]]

private def chunk22 : List (List Int) :=
  [[-106,31],
   [106,-5,-31],
   [-107,7],
   [-107,29],
   [107,-7,-29],
   [-108,9],
   [-108,27],
   [108,-9,-27],
   [-109,11],
   [-109,25],
   [109,-11,-25],
   [-104,2,105,106,107,108,109],
   [-104,36,105,106,107,108,109],
   [-2,-36,-105],
   [-2,-36,-106],
   [-2,-36,-107],
   [-2,-36,-108],
   [-2,-36,-109],
   [-105,4,104,106,107,108,109],
   [-105,34,104,106,107,108,109],
   [-4,-34,-104],
   [-4,-34,-106],
   [-4,-34,-107],
   [-4,-34,-108]]

private def chunk23 : List (List Int) :=
  [[-4,-34,-109],
   [-106,6,104,105,107,108,109],
   [-106,32,104,105,107,108,109],
   [-6,-32,-104],
   [-6,-32,-105],
   [-6,-32,-107],
   [-6,-32,-108],
   [-6,-32,-109],
   [-107,8,104,105,106,108,109],
   [-107,30,104,105,106,108,109],
   [-8,-30,-104],
   [-8,-30,-105],
   [-8,-30,-106],
   [-8,-30,-108],
   [-8,-30,-109],
   [-108,10,104,105,106,107,109],
   [-108,28,104,105,106,107,109],
   [-10,-28,-104],
   [-10,-28,-105],
   [-10,-28,-106],
   [-10,-28,-107],
   [-10,-28,-109],
   [-109,12,104,105,106,107,108],
   [-109,26,104,105,106,107,108]]

private def chunk24 : List (List Int) :=
  [[-12,-26,-104],
   [-12,-26,-105],
   [-12,-26,-106],
   [-12,-26,-107],
   [-12,-26,-108],
   [-110,1],
   [-110,37],
   [110,-1,-37],
   [-111,3],
   [-111,35],
   [111,-3,-35],
   [-112,5],
   [-112,33],
   [112,-5,-33],
   [-113,7],
   [-113,31],
   [113,-7,-31],
   [-114,9],
   [-114,29],
   [114,-9,-29],
   [-115,11],
   [-115,27],
   [115,-11,-27],
   [-110,2,111,112,113,114,115]]

private def chunk25 : List (List Int) :=
  [[-110,38,111,112,113,114,115],
   [-2,-38,-111],
   [-2,-38,-112],
   [-2,-38,-113],
   [-2,-38,-114],
   [-2,-38,-115],
   [-111,4,110,112,113,114,115],
   [-111,36,110,112,113,114,115],
   [-4,-36,-110],
   [-4,-36,-112],
   [-4,-36,-113],
   [-4,-36,-114],
   [-4,-36,-115],
   [-112,6,110,111,113,114,115],
   [-112,34,110,111,113,114,115],
   [-6,-34,-110],
   [-6,-34,-111],
   [-6,-34,-113],
   [-6,-34,-114],
   [-6,-34,-115],
   [-113,8,110,111,112,114,115],
   [-113,32,110,111,112,114,115],
   [-8,-32,-110],
   [-8,-32,-111]]

private def chunk26 : List (List Int) :=
  [[-8,-32,-112],
   [-8,-32,-114],
   [-8,-32,-115],
   [-114,10,110,111,112,113,115],
   [-114,30,110,111,112,113,115],
   [-10,-30,-110],
   [-10,-30,-111],
   [-10,-30,-112],
   [-10,-30,-113],
   [-10,-30,-115],
   [-115,12,110,111,112,113,114],
   [-115,28,110,111,112,113,114],
   [-12,-28,-110],
   [-12,-28,-111],
   [-12,-28,-112],
   [-12,-28,-113],
   [-12,-28,-114],
   [-116,1],
   [-116,39],
   [116,-1,-39],
   [-117,3],
   [-117,37],
   [117,-3,-37],
   [-118,5]]

private def chunk27 : List (List Int) :=
  [[-118,35],
   [118,-5,-35],
   [-119,7],
   [-119,33],
   [119,-7,-33],
   [-120,9],
   [-120,31],
   [120,-9,-31],
   [-121,11],
   [-121,29],
   [121,-11,-29],
   [-116,2,117,118,119,120,121],
   [-116,40,117,118,119,120,121],
   [-2,-40,-117],
   [-2,-40,-118],
   [-2,-40,-119],
   [-2,-40,-120],
   [-2,-40,-121],
   [-117,4,116,118,119,120,121],
   [-117,38,116,118,119,120,121],
   [-4,-38,-116],
   [-4,-38,-118],
   [-4,-38,-119],
   [-4,-38,-120]]

private def chunk28 : List (List Int) :=
  [[-4,-38,-121],
   [-118,6,116,117,119,120,121],
   [-118,36,116,117,119,120,121],
   [-6,-36,-116],
   [-6,-36,-117],
   [-6,-36,-119],
   [-6,-36,-120],
   [-6,-36,-121],
   [-119,8,116,117,118,120,121],
   [-119,34,116,117,118,120,121],
   [-8,-34,-116],
   [-8,-34,-117],
   [-8,-34,-118],
   [-8,-34,-120],
   [-8,-34,-121],
   [-120,10,116,117,118,119,121],
   [-120,32,116,117,118,119,121],
   [-10,-32,-116],
   [-10,-32,-117],
   [-10,-32,-118],
   [-10,-32,-119],
   [-10,-32,-121],
   [-121,12,116,117,118,119,120],
   [-121,30,116,117,118,119,120]]

private def chunk29 : List (List Int) :=
  [[-12,-30,-116],
   [-12,-30,-117],
   [-12,-30,-118],
   [-12,-30,-119],
   [-12,-30,-120],
   [-122,1],
   [-122,41],
   [122,-1,-41],
   [-123,3],
   [-123,39],
   [123,-3,-39],
   [-124,5],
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
   [-122,2,123,124,125,126,127]]

private def chunk30 : List (List Int) :=
  [[-122,42,123,124,125,126,127],
   [-2,-42,-123],
   [-2,-42,-124],
   [-2,-42,-125],
   [-2,-42,-126],
   [-2,-42,-127],
   [-123,4,122,124,125,126,127],
   [-123,40,122,124,125,126,127],
   [-4,-40,-122],
   [-4,-40,-124],
   [-4,-40,-125],
   [-4,-40,-126],
   [-4,-40,-127],
   [-124,6,122,123,125,126,127],
   [-124,38,122,123,125,126,127],
   [-6,-38,-122],
   [-6,-38,-123],
   [-6,-38,-125],
   [-6,-38,-126],
   [-6,-38,-127],
   [-125,8,122,123,124,126,127],
   [-125,36,122,123,124,126,127],
   [-8,-36,-122],
   [-8,-36,-123]]

private def chunk31 : List (List Int) :=
  [[-8,-36,-124],
   [-8,-36,-126],
   [-8,-36,-127],
   [-126,10,122,123,124,125,127],
   [-126,34,122,123,124,125,127],
   [-10,-34,-122],
   [-10,-34,-123],
   [-10,-34,-124],
   [-10,-34,-125],
   [-10,-34,-127],
   [-127,12,122,123,124,125,126],
   [-127,32,122,123,124,125,126],
   [-12,-32,-122],
   [-12,-32,-123],
   [-12,-32,-124],
   [-12,-32,-125],
   [-12,-32,-126],
   [-128,1],
   [-128,43],
   [128,-1,-43],
   [-129,3],
   [-129,41],
   [129,-3,-41],
   [-130,5]]

private def chunk32 : List (List Int) :=
  [[-130,39],
   [130,-5,-39],
   [-131,7],
   [-131,37],
   [131,-7,-37],
   [-132,9],
   [-132,35],
   [132,-9,-35],
   [-133,11],
   [-133,33],
   [133,-11,-33],
   [-128,2,129,130,131,132,133],
   [-128,44,129,130,131,132,133],
   [-2,-44,-129],
   [-2,-44,-130],
   [-2,-44,-131],
   [-2,-44,-132],
   [-2,-44,-133],
   [-129,4,128,130,131,132,133],
   [-129,42,128,130,131,132,133],
   [-4,-42,-128],
   [-4,-42,-130],
   [-4,-42,-131],
   [-4,-42,-132]]

private def chunk33 : List (List Int) :=
  [[-4,-42,-133],
   [-130,6,128,129,131,132,133],
   [-130,40,128,129,131,132,133],
   [-6,-40,-128],
   [-6,-40,-129],
   [-6,-40,-131],
   [-6,-40,-132],
   [-6,-40,-133],
   [-131,8,128,129,130,132,133],
   [-131,38,128,129,130,132,133],
   [-8,-38,-128],
   [-8,-38,-129],
   [-8,-38,-130],
   [-8,-38,-132],
   [-8,-38,-133],
   [-132,10,128,129,130,131,133],
   [-132,36,128,129,130,131,133],
   [-10,-36,-128],
   [-10,-36,-129],
   [-10,-36,-130],
   [-10,-36,-131],
   [-10,-36,-133],
   [-133,12,128,129,130,131,132],
   [-133,34,128,129,130,131,132]]

private def chunk34 : List (List Int) :=
  [[-12,-34,-128],
   [-12,-34,-129],
   [-12,-34,-130],
   [-12,-34,-131],
   [-12,-34,-132],
   [-134,1],
   [-134,45],
   [134,-1,-45],
   [-135,3],
   [-135,43],
   [135,-3,-43],
   [-136,5],
   [-136,41],
   [136,-5,-41],
   [-137,7],
   [-137,39],
   [137,-7,-39],
   [-138,9],
   [-138,37],
   [138,-9,-37],
   [-139,11],
   [-139,35],
   [139,-11,-35],
   [-134,2,135,136,137,138,139]]

private def chunk35 : List (List Int) :=
  [[-134,46,135,136,137,138,139],
   [-2,-46,-135],
   [-2,-46,-136],
   [-2,-46,-137],
   [-2,-46,-138],
   [-2,-46,-139],
   [-135,4,134,136,137,138,139],
   [-135,44,134,136,137,138,139],
   [-4,-44,-134],
   [-4,-44,-136],
   [-4,-44,-137],
   [-4,-44,-138],
   [-4,-44,-139],
   [-136,6,134,135,137,138,139],
   [-136,42,134,135,137,138,139],
   [-6,-42,-134],
   [-6,-42,-135],
   [-6,-42,-137],
   [-6,-42,-138],
   [-6,-42,-139],
   [-137,8,134,135,136,138,139],
   [-137,40,134,135,136,138,139],
   [-8,-40,-134],
   [-8,-40,-135]]

private def chunk36 : List (List Int) :=
  [[-8,-40,-136],
   [-8,-40,-138],
   [-8,-40,-139],
   [-138,10,134,135,136,137,139],
   [-138,38,134,135,136,137,139],
   [-10,-38,-134],
   [-10,-38,-135],
   [-10,-38,-136],
   [-10,-38,-137],
   [-10,-38,-139],
   [-139,12,134,135,136,137,138],
   [-139,36,134,135,136,137,138],
   [-12,-36,-134],
   [-12,-36,-135],
   [-12,-36,-136],
   [-12,-36,-137],
   [-12,-36,-138],
   [-140,3],
   [-140,45],
   [140,-3,-45],
   [-141,5],
   [-141,43],
   [141,-5,-43],
   [-142,7]]

private def chunk37 : List (List Int) :=
  [[-142,41],
   [142,-7,-41],
   [-143,9],
   [-143,39],
   [143,-9,-39],
   [-144,11],
   [-144,37],
   [144,-11,-37],
   [-140,4,141,142,143,144],
   [-140,46,141,142,143,144],
   [-4,-46,-141],
   [-4,-46,-142],
   [-4,-46,-143],
   [-4,-46,-144],
   [-141,6,140,142,143,144],
   [-141,44,140,142,143,144],
   [-6,-44,-140],
   [-6,-44,-142],
   [-6,-44,-143],
   [-6,-44,-144],
   [-142,8,140,141,143,144],
   [-142,42,140,141,143,144],
   [-8,-42,-140],
   [-8,-42,-141]]

private def chunk38 : List (List Int) :=
  [[-8,-42,-143],
   [-8,-42,-144],
   [-143,10,140,141,142,144],
   [-143,40,140,141,142,144],
   [-10,-40,-140],
   [-10,-40,-141],
   [-10,-40,-142],
   [-10,-40,-144],
   [-144,12,140,141,142,143],
   [-144,38,140,141,142,143],
   [-12,-38,-140],
   [-12,-38,-141],
   [-12,-38,-142],
   [-12,-38,-143],
   [-145,5],
   [-145,45],
   [145,-5,-45],
   [-146,7],
   [-146,43],
   [146,-7,-43],
   [-147,9],
   [-147,41],
   [147,-9,-41],
   [-148,11]]

private def chunk39 : List (List Int) :=
  [[-148,39],
   [148,-11,-39],
   [-145,6,146,147,148],
   [-145,46,146,147,148],
   [-6,-46,-146],
   [-6,-46,-147],
   [-6,-46,-148],
   [-146,8,145,147,148],
   [-146,44,145,147,148],
   [-8,-44,-145],
   [-8,-44,-147],
   [-8,-44,-148],
   [-147,10,145,146,148],
   [-147,42,145,146,148],
   [-10,-42,-145],
   [-10,-42,-146],
   [-10,-42,-148],
   [-148,12,145,146,147],
   [-148,40,145,146,147],
   [-12,-40,-145],
   [-12,-40,-146],
   [-12,-40,-147],
   [-149,7],
   [-149,45]]

private def chunk40 : List (List Int) :=
  [[149,-7,-45],
   [-150,9],
   [-150,43],
   [150,-9,-43],
   [-151,11],
   [-151,41],
   [151,-11,-41],
   [-149,8,150,151],
   [-149,46,150,151],
   [-8,-46,-150],
   [-8,-46,-151],
   [-150,10,149,151],
   [-150,44,149,151],
   [-10,-44,-149],
   [-10,-44,-151],
   [-151,12,149,150],
   [-151,42,149,150],
   [-12,-42,-149],
   [-12,-42,-150],
   [-152,9],
   [-152,45],
   [152,-9,-45],
   [-153,11],
   [-153,43]]

private def chunk41 : List (List Int) :=
  [[153,-11,-43],
   [-152,10,153],
   [-152,46,153],
   [-10,-46,-153],
   [-153,12,152],
   [-153,44,152],
   [-12,-44,-152],
   [-154,11],
   [-154,45],
   [154,-11,-45],
   [-154,12],
   [-154,46]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36,chunk37,chunk38,chunk39,chunk40,chunk41]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h3 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,5] := hm 0 2 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h5 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,9] := hm 0 4 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [12] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 8 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,43] := hm 0 23 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,45] := hm 1 0 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 1 1 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46] := hm 1 2 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-2] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,3] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-4] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-3,4] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,5] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,-6] := hm 1 10 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,7] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,-8] := hm 1 13 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,9] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,-10] := hm 1 16 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-9,10] := hm 1 17 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,-12] := hm 1 19 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,48,49,50,51,52] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-13] := hm 2 0 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,15] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-15] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,3] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3,-13] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,16,55] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-55] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,4,54] := hm 2 12 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-54] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,17] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-1,-17] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,3] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,15] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-3,-15] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,5] := hm 2 21 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-5,-13] := hm 2 23 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-57] := hm 3 2 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-58] := hm 3 3 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,4,56,58] := hm 3 4 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,6,56,57] := hm 3 8 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-56] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-57] := hm 3 11 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,19] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-19] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,3] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,17] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-3,-17] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,5] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,15] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-5,-15] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,7] := hm 3 21 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7,-13] := hm 3 23 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-60] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-61] := hm 4 3 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-62] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,4,59,61,62] := hm 4 5 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,18,59,61,62] := hm 4 6 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,6,59,60,62] := hm 4 10 _ rfl

private theorem h108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,16,59,60,62] := hm 4 11 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,8,59,60,61] := hm 4 15 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-59] := hm 4 17 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-60] := hm 4 18 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-61] := hm 4 19 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,21] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-21] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,3] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,19] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-3,-19] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,5] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,17] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-5,-17] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,7] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,15] := hm 5 6 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,9] := hm 5 8 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-9,-13] := hm 5 10 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,22,64,65,66,67] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-64] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-65] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-66] := hm 5 15 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-67] := hm 5 16 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,4,63,65,66,67] := hm 5 17 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,63,64,66,67] := hm 5 23 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,18,63,64,66,67] := hm 6 0 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-63] := hm 6 13 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-64] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-65] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-66] := hm 6 16 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-1,-23] := hm 6 19 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-3,-21] := hm 6 22 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-5,-19] := hm 7 1 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-7,-17] := hm 7 4 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-9,-15] := hm 7 7 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-11,-13] := hm 7 10 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-69] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-70] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-71] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-72] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-73] := hm 7 17 _ rfl

private theorem h193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-73] := hm 8 0 _ rfl

private theorem h200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-73] := hm 8 7 _ rfl

private theorem h207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-73] := hm 8 14 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-73] := hm 8 21 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-68] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-69] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-70] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-71] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-72] := hm 9 4 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,25] := hm 9 6 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-1,-25] := hm 9 7 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,23] := hm 9 9 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,5] := hm 9 11 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-5,-21] := hm 9 13 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,7] := hm 9 14 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-7,-19] := hm 9 16 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,9] := hm 9 17 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,15] := hm 9 21 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-11,-15] := hm 9 22 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,26,75,76,77,78,79] := hm 10 0 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-76] := hm 10 2 _ rfl

private theorem h244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-77] := hm 10 3 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-78] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-79] := hm 10 5 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,6,74,75,77,78,79] := hm 10 13 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,22,74,75,77,78,79] := hm 10 14 _ rfl

private theorem h261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,8,74,75,76,78,79] := hm 10 20 _ rfl

private theorem h262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,20,74,75,76,78,79] := hm 10 21 _ rfl

private theorem h268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,10,74,75,76,77,79] := hm 11 3 _ rfl

private theorem h269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,18,74,75,76,77,79] := hm 11 4 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,16,74,75,76,77,78] := hm 11 11 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-74] := hm 11 12 _ rfl

private theorem h279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-76] := hm 11 14 _ rfl

private theorem h280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-77] := hm 11 15 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-78] := hm 11 16 _ rfl

private theorem h283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,27] := hm 11 18 _ rfl

private theorem h284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-1,-27] := hm 11 19 _ rfl

private theorem h285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,3] := hm 11 20 _ rfl

private theorem h289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,23] := hm 12 0 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,7] := hm 12 2 _ rfl

private theorem h292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,21] := hm 12 3 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,9] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,19] := hm 12 6 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,17] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-11,-17] := hm 12 10 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,28,81,82,83,84,85] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-81] := hm 12 13 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-83] := hm 12 15 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-84] := hm 12 16 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-85] := hm 12 17 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,4,80,82,83,84,85] := hm 12 18 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,26,80,82,83,84,85] := hm 12 19 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,8,80,81,82,84,85] := hm 13 8 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,22,80,81,82,84,85] := hm 13 9 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,10,80,81,82,83,85] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,20,80,81,82,83,85] := hm 13 16 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,18,80,81,82,83,84] := hm 13 23 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-80] := hm 14 0 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-81] := hm 14 1 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-83] := hm 14 3 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-84] := hm 14 4 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,29] := hm 14 6 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-1,-29] := hm 14 7 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,3] := hm 14 8 _ rfl

private theorem h348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,5] := hm 14 11 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,23] := hm 14 15 _ rfl

private theorem h354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,9] := hm 14 17 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,21] := hm 14 18 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-11,-19] := hm 14 22 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,30,87,88,89,90,91] := hm 15 0 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-87] := hm 15 1 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-88] := hm 15 2 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-90] := hm 15 4 _ rfl

private theorem h366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-91] := hm 15 5 _ rfl

private theorem h367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,4,86,88,89,90,91] := hm 15 6 _ rfl

private theorem h368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,28,86,88,89,90,91] := hm 15 7 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,6,86,87,89,90,91] := hm 15 13 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,26,86,87,89,90,91] := hm 15 14 _ rfl

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,10,86,87,88,89,91] := hm 16 3 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,22,86,87,88,89,91] := hm 16 4 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,20,86,87,88,89,90] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-86] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-87] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-88] := hm 16 14 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-90] := hm 16 16 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-1,-31] := hm 16 19 _ rfl

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,5] := hm 16 23 _ rfl

private theorem h410 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-5,-27] := hm 17 1 _ rfl

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,7] := hm 17 2 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,23] := hm 17 6 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,21] := hm 17 9 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-11,-21] := hm 17 10 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,32,93,94,95,96,97] := hm 17 12 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-93] := hm 17 13 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-94] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-95] := hm 17 15 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-97] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,4,92,94,95,96,97] := hm 17 18 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,30,92,94,95,96,97] := hm 17 19 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,6,92,93,95,96,97] := hm 18 1 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,28,92,93,95,96,97] := hm 18 2 _ rfl

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,8,92,93,94,96,97] := hm 18 8 _ rfl

private theorem h442 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,26,92,93,94,96,97] := hm 18 9 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,22,92,93,94,95,96] := hm 18 23 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-92] := hm 19 0 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-93] := hm 19 1 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-94] := hm 19 2 _ rfl

private theorem h460 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-95] := hm 19 3 _ rfl

private theorem h464 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-1,-33] := hm 19 7 _ rfl

private theorem h465 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,3] := hm 19 8 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,5] := hm 19 11 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,7] := hm 19 14 _ rfl

private theorem h472 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,27] := hm 19 15 _ rfl

private theorem h474 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,9] := hm 19 17 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,23] := hm 19 21 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,34,99,100,101,102,103] := hm 20 0 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-99] := hm 20 1 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-100] := hm 20 2 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-101] := hm 20 3 _ rfl

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-102] := hm 20 4 _ rfl

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,4,98,100,101,102,103] := hm 20 6 _ rfl

private theorem h488 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,32,98,100,101,102,103] := hm 20 7 _ rfl

private theorem h494 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,6,98,99,101,102,103] := hm 20 13 _ rfl

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,30,98,99,101,102,103] := hm 20 14 _ rfl

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,8,98,99,100,102,103] := hm 20 20 _ rfl

private theorem h502 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,28,98,99,100,102,103] := hm 20 21 _ rfl

private theorem h508 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,10,98,99,100,101,103] := hm 21 3 _ rfl

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,26,98,99,100,101,103] := hm 21 4 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,35] := hm 21 18 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-1,-35] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,3] := hm 21 20 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,5] := hm 21 23 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,31] := hm 22 0 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,7] := hm 22 2 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,9] := hm 22 5 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-11,-25] := hm 22 10 _ rfl

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-105] := hm 22 13 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-106] := hm 22 14 _ rfl

private theorem h544 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-107] := hm 22 15 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-108] := hm 22 16 _ rfl

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-109] := hm 22 17 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,26,104,105,106,107,108] := hm 23 23 _ rfl

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-104] := hm 24 0 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-105] := hm 24 1 _ rfl

private theorem h579 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-106] := hm 24 2 _ rfl

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-107] := hm 24 3 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-108] := hm 24 4 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-1,-37] := hm 24 7 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,35] := hm 24 9 _ rfl

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,5] := hm 24 11 _ rfl

private theorem h590 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-5,-33] := hm 24 13 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,7] := hm 24 14 _ rfl

private theorem h593 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-7,-31] := hm 24 16 _ rfl

private theorem h594 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,9] := hm 24 17 _ rfl

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-11,-27] := hm 24 22 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-111] := hm 25 1 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-112] := hm 25 2 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-113] := hm 25 3 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-114] := hm 25 4 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-115] := hm 25 5 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-110] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-111] := hm 26 13 _ rfl

private theorem h639 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-112] := hm 26 14 _ rfl

private theorem h640 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-113] := hm 26 15 _ rfl

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-114] := hm 26 16 _ rfl

private theorem h643 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,39] := hm 26 18 _ rfl

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-1,-39] := hm 26 19 _ rfl

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,3] := hm 26 20 _ rfl

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,35] := hm 27 0 _ rfl

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,7] := hm 27 2 _ rfl

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,33] := hm 27 3 _ rfl

private theorem h654 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,9] := hm 27 5 _ rfl

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-11,-29] := hm 27 10 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-117] := hm 27 13 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-118] := hm 27 14 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-119] := hm 27 15 _ rfl

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-120] := hm 27 16 _ rfl

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-121] := hm 27 17 _ rfl

private theorem h696 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,30,116,117,118,119,120] := hm 28 23 _ rfl

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-116] := hm 29 0 _ rfl

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-117] := hm 29 1 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-118] := hm 29 2 _ rfl

private theorem h700 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-119] := hm 29 3 _ rfl

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-120] := hm 29 4 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,41] := hm 29 6 _ rfl

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-1,-41] := hm 29 7 _ rfl

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,3] := hm 29 8 _ rfl

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,39] := hm 29 9 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,5] := hm 29 11 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,37] := hm 29 12 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,35] := hm 29 15 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,9] := hm 29 17 _ rfl

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,31] := hm 29 21 _ rfl

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-11,-31] := hm 29 22 _ rfl

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,42,123,124,125,126,127] := hm 30 0 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-123] := hm 30 1 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-124] := hm 30 2 _ rfl

private theorem h724 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-125] := hm 30 3 _ rfl

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-126] := hm 30 4 _ rfl

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-42,-127] := hm 30 5 _ rfl

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,32,122,123,124,125,126] := hm 31 11 _ rfl

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-122] := hm 31 12 _ rfl

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-123] := hm 31 13 _ rfl

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-124] := hm 31 14 _ rfl

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-125] := hm 31 15 _ rfl

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-126] := hm 31 16 _ rfl

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,43] := hm 31 18 _ rfl

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-1,-43] := hm 31 19 _ rfl

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,41] := hm 31 21 _ rfl

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,5] := hm 31 23 _ rfl

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-5,-39] := hm 32 1 _ rfl

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,7] := hm 32 2 _ rfl

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-7,-37] := hm 32 4 _ rfl

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,35] := hm 32 6 _ rfl

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,33] := hm 32 9 _ rfl

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-11,-33] := hm 32 10 _ rfl

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-129] := hm 32 13 _ rfl

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-130] := hm 32 14 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-131] := hm 32 15 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-132] := hm 32 16 _ rfl

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-44,-133] := hm 32 17 _ rfl

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,6,128,129,131,132,133] := hm 33 1 _ rfl

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-128] := hm 34 0 _ rfl

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-129] := hm 34 1 _ rfl

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-130] := hm 34 2 _ rfl

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-131] := hm 34 3 _ rfl

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-132] := hm 34 4 _ rfl

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-1,-45] := hm 34 7 _ rfl

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-3,-43] := hm 34 10 _ rfl

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-5,-41] := hm 34 13 _ rfl

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-7,-39] := hm 34 16 _ rfl

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-9,-37] := hm 34 19 _ rfl

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139,-11,-35] := hm 34 22 _ rfl

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-135] := hm 35 1 _ rfl

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-136] := hm 35 2 _ rfl

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-137] := hm 35 3 _ rfl

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-138] := hm 35 4 _ rfl

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-46,-139] := hm 35 5 _ rfl

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44,-134] := hm 35 8 _ rfl

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42,-134] := hm 35 15 _ rfl

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-134] := hm 35 22 _ rfl

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-134] := hm 36 5 _ rfl

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,3] := hm 36 17 _ rfl

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140,-3,-45] := hm 36 19 _ rfl

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141,5] := hm 36 20 _ rfl

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141,43] := hm 36 21 _ rfl

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,7] := hm 36 23 _ rfl

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142,-7,-41] := hm 37 1 _ rfl

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,9] := hm 37 2 _ rfl

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,39] := hm 37 3 _ rfl

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [143,-9,-39] := hm 37 4 _ rfl

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,37] := hm 37 6 _ rfl

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-11,-37] := hm 37 7 _ rfl

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46,-141] := hm 37 10 _ rfl

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46,-142] := hm 37 11 _ rfl

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46,-143] := hm 37 12 _ rfl

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-46,-144] := hm 37 13 _ rfl

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,8,140,141,143,144] := hm 37 20 _ rfl

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,40,140,141,142,144] := hm 38 3 _ rfl

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-144,38,140,141,142,143] := hm 38 9 _ rfl

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-140] := hm 38 10 _ rfl

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-141] := hm 38 11 _ rfl

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-142] := hm 38 12 _ rfl

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-143] := hm 38 13 _ rfl

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,5] := hm 38 14 _ rfl

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [145,-5,-45] := hm 38 16 _ rfl

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,7] := hm 38 17 _ rfl

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,43] := hm 38 18 _ rfl

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [146,-7,-43] := hm 38 19 _ rfl

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147,9] := hm 38 20 _ rfl

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147,41] := hm 38 21 _ rfl

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [147,-9,-41] := hm 38 22 _ rfl

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-148,39] := hm 39 0 _ rfl

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [148,-11,-39] := hm 39 1 _ rfl

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145,6,146,147,148] := hm 39 2 _ rfl

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46,-146] := hm 39 4 _ rfl

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46,-147] := hm 39 5 _ rfl

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-46,-148] := hm 39 6 _ rfl

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146,8,145,147,148] := hm 39 7 _ rfl

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147,10,145,146,148] := hm 39 12 _ rfl

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147,42,145,146,148] := hm 39 13 _ rfl

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-145] := hm 39 19 _ rfl

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-146] := hm 39 20 _ rfl

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-147] := hm 39 21 _ rfl

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-149,7] := hm 39 22 _ rfl

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [149,-7,-45] := hm 40 0 _ rfl

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-150,9] := hm 40 1 _ rfl

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-150,43] := hm 40 2 _ rfl

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [150,-9,-43] := hm 40 3 _ rfl

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-151,41] := hm 40 5 _ rfl

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [151,-11,-41] := hm 40 6 _ rfl

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-149,8,150,151] := hm 40 7 _ rfl

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-46,-150] := hm 40 9 _ rfl

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-46,-151] := hm 40 10 _ rfl

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-150,10,149,151] := hm 40 11 _ rfl

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-42,-149] := hm 40 17 _ rfl

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-42,-150] := hm 40 18 _ rfl

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-152,9] := hm 40 19 _ rfl

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [152,-9,-45] := hm 40 21 _ rfl

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-153,43] := hm 40 23 _ rfl

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [153,-11,-43] := hm 41 0 _ rfl

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-152,10,153] := hm 41 1 _ rfl

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-46,-153] := hm 41 3 _ rfl

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-153,44,152] := hm 41 5 _ rfl

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-44,-152] := hm 41 6 _ rfl

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [154,-11,-45] := hm 41 9 _ rfl

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h9 hm _s0 v0

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h25 hm _s0 v0

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h29 hm v0 _s0

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h44 hm v0 _s0

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,49,50,51] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 46 := fun arg => h1001 hm arg
  have _s1 : ¬p 51 := fun arg => h1002 hm arg
  exact h46 hm _s0 v0 v1 v2 v3 _s1

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h999 hm arg)
  exact h49 hm v0 _s0 _s1

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h54 hm v0 _s0 v1

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h999 hm arg)
  exact h57 hm v0 v1 _s0

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h60 hm _s0 v0 v1

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-54] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h63 hm v0 _s0 v1

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h66 hm v0 _s0 v1

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h999 hm arg)
  exact h72 hm v0 v1 _s0

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h75 hm _s0 v0 v1

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h76 hm _s0 v0 v1

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-56] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h83 hm v0 _s0 v1

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-57] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h84 hm v0 _s0 v1

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h87 hm v0 _s0 v1

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h999 hm arg)
  exact h96 hm v0 v1 _s0

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h99 hm _s0 v0 v1

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h100 hm _s0 v0 v1

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h101 hm _s0 v0 v1

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-59] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-60] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-61] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h119 hm v0 _s0 v1

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h999 hm arg)
  exact h131 hm v0 v1 _s0

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-63] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-64] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-65] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-66] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h164 hm v0 _s0 v1

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h999 hm arg)
  exact h179 hm v0 _s0 _s1

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 72 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h186 hm _s0 v0 _s1

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 72 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h193 hm v0 v1 _s0

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 72 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h200 hm v0 v1 _s0

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 72 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h207 hm v0 v1 _s0

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 72 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h214 hm v0 v1 _s0

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h217 hm _s0 _s1 v0

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 67 := fun arg => h1044 hm arg
  exact h1033 hm _s0 v0

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h218 hm _s0 _s1 v0

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h219 hm _s0 _s1 v0

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h220 hm _s0 _s1 v0

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h26 hm arg)
  exact h221 hm _s0 _s1 v0

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h224 hm v0 _s0 v1

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1045 hm arg
  exact h226 hm v0 _s0

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h239 hm v0 _s0 v1

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,26,76,77,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h1051 hm arg
  exact h241 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h244 hm _s0 v0 v1

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,6,74,77,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h1051 hm arg
  exact h254 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,22,74,77,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h1051 hm arg
  exact h255 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,8,74,76,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h1051 hm arg
  exact h261 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,20,74,76,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h1051 hm arg
  exact h262 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,10,74,76,77,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h1051 hm arg
  exact h268 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,18,74,76,77,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h1051 hm arg
  exact h269 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,16,74,76,77,78] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 74 := fun arg => h1051 hm arg
  exact h276 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-74] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h277 hm _s0 v0 v1

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-76] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h279 hm _s0 v0 v1

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-77] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h280 hm _s0 v0 v1

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-78] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h281 hm _s0 v0 v1

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h284 hm v0 _s0 v1

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1045 hm arg
  exact h289 hm v0 _s0

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,28,81,83,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 81 := fun arg => h1070 hm arg
  exact h301 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h302 hm _s0 v0 v1

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h304 hm _s0 v0 v1

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h305 hm _s0 v0 v1

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h306 hm _s0 v0 v1

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,4,80,83,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 81 := fun arg => h1070 hm arg
  exact h307 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,26,80,83,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 81 := fun arg => h1070 hm arg
  exact h308 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,8,80,81,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 81 := fun arg => h1070 hm arg
  exact h321 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,22,80,81,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 81 := fun arg => h1070 hm arg
  exact h322 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,10,80,81,83,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 81 := fun arg => h1070 hm arg
  exact h328 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1082 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,20,80,81,83,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 81 := fun arg => h1070 hm arg
  exact h329 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,18,80,81,83,84] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 81 := fun arg => h1070 hm arg
  exact h336 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-80] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h337 hm _s0 v0 v1

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-81] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h338 hm _s0 v0 v1

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-83] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h340 hm _s0 v0 v1

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-84] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h341 hm _s0 v0 v1

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h344 hm v0 _s0 v1

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1045 hm arg
  exact h352 hm v0 _s0

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h359 hm v0 _s0 v1

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,30,87,88,90,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 88 := fun arg => h1089 hm arg
  exact h361 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h362 hm _s0 v0 v1

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h363 hm _s0 v0 v1

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h365 hm _s0 v0 v1

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h366 hm _s0 v0 v1

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,4,86,88,90,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 88 := fun arg => h1089 hm arg
  exact h367 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,28,86,88,90,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 88 := fun arg => h1089 hm arg
  exact h368 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,6,86,87,90,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 88 := fun arg => h1089 hm arg
  exact h374 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,26,86,87,90,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 88 := fun arg => h1089 hm arg
  exact h375 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,10,86,87,88,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 88 := fun arg => h1089 hm arg
  exact h388 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,22,86,87,88,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 88 := fun arg => h1089 hm arg
  exact h389 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,20,86,87,88,90] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 88 := fun arg => h1089 hm arg
  exact h396 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-86] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h397 hm _s0 v0 v1

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-87] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h398 hm _s0 v0 v1

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-88] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h399 hm _s0 v0 v1

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-90] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h404 hm v0 _s0 v1

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1045 hm arg
  exact h415 hm v0 _s0

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h419 hm v0 _s0 v1

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,32,93,94,95,97] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 95 := fun arg => h1108 hm arg
  exact h421 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h422 hm _s0 v0 v1

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h423 hm _s0 v0 v1

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h424 hm _s0 v0 v1

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h1115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,4,92,94,95,97] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 95 := fun arg => h1108 hm arg
  exact h427 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,30,92,94,95,97] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 95 := fun arg => h1108 hm arg
  exact h428 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,6,92,93,95,97] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 95 := fun arg => h1108 hm arg
  exact h434 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,28,92,93,95,97] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 95 := fun arg => h1108 hm arg
  exact h435 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,8,92,93,94,97] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 95 := fun arg => h1108 hm arg
  exact h441 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,26,92,93,94,97] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 95 := fun arg => h1108 hm arg
  exact h442 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,22,92,93,94,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 95 := fun arg => h1108 hm arg
  exact h456 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-92] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h457 hm _s0 v0 v1

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-93] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h458 hm _s0 v0 v1

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-94] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h459 hm _s0 v0 v1

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-95] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h460 hm _s0 v0 v1

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h464 hm v0 _s0 v1

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1045 hm arg
  exact h478 hm v0 _s0

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,34,99,100,101,102] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 102 := fun arg => h1127 hm arg
  exact h481 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h482 hm _s0 v0 v1

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h483 hm _s0 v0 v1

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h484 hm _s0 v0 v1

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h485 hm _s0 v0 v1

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,4,98,100,101,102] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 102 := fun arg => h1127 hm arg
  exact h487 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,32,98,100,101,102] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 102 := fun arg => h1127 hm arg
  exact h488 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,6,98,99,101,102] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 102 := fun arg => h1127 hm arg
  exact h494 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,30,98,99,101,102] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 102 := fun arg => h1127 hm arg
  exact h495 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,8,98,99,100,102] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 102 := fun arg => h1127 hm arg
  exact h501 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,28,98,99,100,102] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 102 := fun arg => h1127 hm arg
  exact h502 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,10,98,99,100,101] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 102 := fun arg => h1127 hm arg
  exact h508 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,26,98,99,100,101] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 102 := fun arg => h1127 hm arg
  exact h509 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h524 hm v0 _s0 v1

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h539 hm v0 _s0 v1

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h542 hm _s0 v0 v1

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h543 hm _s0 v0 v1

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h544 hm _s0 v0 v1

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-108] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h545 hm _s0 v0 v1

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h546 hm _s0 v0 v1

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-104] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h577 hm _s0 v0 v1

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-105] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h578 hm _s0 v0 v1

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-106] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h579 hm _s0 v0 v1

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-107] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h580 hm _s0 v0 v1

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-108] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h581 hm _s0 v0 v1

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h584 hm v0 _s0 v1

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-27] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h599 hm v0 _s0 v1

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-111] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h602 hm _s0 v0 v1

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-112] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h603 hm _s0 v0 v1

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-113] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h604 hm _s0 v0 v1

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-114] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h605 hm _s0 v0 v1

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-115] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h606 hm _s0 v0 v1

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-110] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h637 hm _s0 v0 v1

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-111] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h638 hm _s0 v0 v1

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-112] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h639 hm _s0 v0 v1

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-113] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h640 hm _s0 v0 v1

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-114] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h641 hm _s0 v0 v1

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-39] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h644 hm v0 _s0 v1

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-29] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h659 hm v0 _s0 v1

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-117] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h662 hm _s0 v0 v1

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-118] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h663 hm _s0 v0 v1

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-119] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h664 hm _s0 v0 v1

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-120] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h665 hm _s0 v0 v1

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-121] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h666 hm _s0 v0 v1

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-116] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h697 hm _s0 v0 v1

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-117] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h698 hm _s0 v0 v1

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-118] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h699 hm _s0 v0 v1

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-119] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h700 hm _s0 v0 v1

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-120] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h701 hm _s0 v0 v1

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-41] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h704 hm v0 _s0 v1

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-31] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h719 hm v0 _s0 v1

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-123] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h722 hm _s0 v0 v1

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-124] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h723 hm _s0 v0 v1

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-125] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h724 hm _s0 v0 v1

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-126] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h725 hm _s0 v0 v1

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-127] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h726 hm _s0 v0 v1

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-122] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h757 hm _s0 v0 v1

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-123] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h758 hm _s0 v0 v1

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-124] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h759 hm _s0 v0 v1

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-125] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h760 hm _s0 v0 v1

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-126] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h761 hm _s0 v0 v1

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-43] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  exact h764 hm v0 _s0 v1

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-33] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h779 hm v0 _s0 v1

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-129] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h782 hm _s0 v0 v1

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-130] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h783 hm _s0 v0 v1

private theorem h1193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-131] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h784 hm _s0 v0 v1

private theorem h1194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-132] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h785 hm _s0 v0 v1

private theorem h1195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-133] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h786 hm _s0 v0 v1

private theorem h1196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-128] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h817 hm _s0 v0 v1

private theorem h1197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-129] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h818 hm _s0 v0 v1

private theorem h1198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-130] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h819 hm _s0 v0 v1

private theorem h1199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-131] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h820 hm _s0 v0 v1

private theorem h1200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-132] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h821 hm _s0 v0 v1

private theorem h1201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h997 hm arg)
  have _s1 : p 44 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h824 hm v0 _s0 _s1

private theorem h1202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139,-35] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h839 hm v0 _s0 v1

private theorem h1203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h842 hm _s0 _s1 v0

private theorem h1204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h843 hm _s0 _s1 v0

private theorem h1205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h844 hm _s0 _s1 v0

private theorem h1206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h845 hm _s0 _s1 v0

private theorem h1207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h846 hm _s0 _s1 v0

private theorem h1208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 138 := fun arg => h1207 hm arg
  exact h1202 hm _s0 v0

private theorem h1209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1208 hm arg
  exact h20 hm v0 _s0

private theorem h1210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1208 hm arg
  exact h523 hm v0 _s0

private theorem h1211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1208 hm arg
  exact h586 hm v0 _s0

private theorem h1212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1208 hm arg
  exact h649 hm v0 _s0

private theorem h1213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1208 hm arg
  exact h712 hm v0 _s0

private theorem h1214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1208 hm arg
  exact h775 hm v0 _s0

private theorem h1215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-44] := by
  intro v0 v1
  have _s0 : p 133 := Classical.byContradiction (fun arg => h1201 hm arg)
  exact h849 hm v0 v1 _s0

private theorem h1216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-42] := by
  intro v0 v1
  have _s0 : p 133 := Classical.byContradiction (fun arg => h1201 hm arg)
  exact h856 hm v0 v1 _s0

private theorem h1217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40] := by
  intro v0 v1
  have _s0 : p 133 := Classical.byContradiction (fun arg => h1201 hm arg)
  exact h863 hm v0 v1 _s0

private theorem h1218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38] := by
  intro v0 v1
  have _s0 : p 133 := Classical.byContradiction (fun arg => h1201 hm arg)
  exact h870 hm v0 v1 _s0

private theorem h1219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140,-3] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h884 hm v0 v1 _s0

private theorem h1220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-37] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h896 hm v0 _s0 v1

private theorem h1221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-141] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h899 hm v0 _s0 v1

private theorem h1222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-142] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h900 hm v0 _s0 v1

private theorem h1223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-143] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h901 hm v0 _s0 v1

private theorem h1224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-144] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h902 hm v0 _s0 v1

private theorem h1225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-140] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h923 hm _s0 v0 v1

private theorem h1226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-141] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h924 hm _s0 v0 v1

private theorem h1227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-142] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h925 hm _s0 v0 v1

private theorem h1228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-143] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h926 hm _s0 v0 v1

private theorem h1229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [145,-5] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h929 hm v0 v1 _s0

private theorem h1230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [148,-39] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h938 hm v0 _s0 v1

private theorem h1231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-146] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h941 hm v0 _s0 v1

private theorem h1232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-147] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h942 hm v0 _s0 v1

private theorem h1233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-148] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h943 hm v0 _s0 v1

private theorem h1234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-145] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h956 hm _s0 v0 v1

private theorem h1235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-146] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h957 hm _s0 v0 v1

private theorem h1236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-147] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h958 hm _s0 v0 v1

private theorem h1237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [149,-7] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h961 hm v0 v1 _s0

private theorem h1238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [151,-41] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h967 hm v0 _s0 v1

private theorem h1239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-150] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h970 hm v0 _s0 v1

private theorem h1240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-151] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h971 hm v0 _s0 v1

private theorem h1241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-149] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h978 hm _s0 v0 v1

private theorem h1242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-150] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h979 hm _s0 v0 v1

private theorem h1243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [152,-9] := by
  intro v0 v1
  have _s0 : p 44 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h982 hm v0 v1 _s0

private theorem h1244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [153,-43] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  exact h985 hm v0 _s0 v1

private theorem h1245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-153] := by
  intro v0 v1
  have _s0 : p 45 := Classical.byContradiction (fun arg => h27 hm arg)
  exact h988 hm v0 _s0 v1

private theorem h1246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-152] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h991 hm _s0 v0 v1

private theorem h1247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [154] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h998 hm arg)
  have _s1 : p 44 := Classical.byContradiction (fun arg => h1000 hm arg)
  exact h994 hm v0 _s0 _s1

private theorem h1248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,-41,8,144,140] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 135 := fun arg => h1204 hm arg
  have _s1 : ¬p 136 := fun arg => h1205 hm arg
  have _s2 : ¬p 4 := fun arg => h830 hm _s0 arg v1
  have _s3 : ¬p 140 := fun arg => h885 hm arg _s2
  have _s4 : ¬p 38 := fun arg => h833 hm _s1 v0 arg
  have _s5 : p 141 := Classical.byContradiction (fun arg => h890 hm arg v0 v1)
  have _s6 : ¬p 142 := fun arg => h892 hm arg _s4
  exact h909 hm _s5 v2 v4 _s3 _s6 v3

private theorem h1249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-9,-153] := by
  intro v0 v1 v2
  have _s0 : ¬p 134 := fun arg => h1203 hm arg
  have _s1 : ¬p 137 := fun arg => h1206 hm arg
  have _s2 : ¬p 135 := fun arg => h1204 hm arg
  have _s3 : p 42 := Classical.byContradiction (fun arg => h984 hm v2 arg)
  have _s4 : p 149 := Classical.byContradiction (fun arg => h964 hm arg v1 _s3)
  have _s5 : ¬p 7 := fun arg => h1239 hm arg _s4
  have _s6 : ¬p 36 := fun arg => h836 hm _s1 v1 arg
  have _s7 : ¬p 143 := fun arg => h895 hm arg _s6
  have _s8 : ¬p 2 := fun arg => h827 hm _s0 arg _s3
  have _s9 : ¬p 139 := fun arg => h882 hm arg _s8
  have _s10 : ¬p 9 := fun arg => h1245 hm arg v2
  have _s11 : ¬p 4 := fun arg => h830 hm _s2 arg v0
  have _s12 : p 146 := Classical.byContradiction (fun arg => h935 hm arg v1 v0)
  have _s13 : ¬p 140 := fun arg => h885 hm arg _s11
  have _s14 : ¬p 144 := fun arg => h927 hm arg _s11
  have _s15 : ¬p 39 := fun arg => h1236 hm arg _s12
  have _s16 : ¬p 6 := fun arg => h1248 hm arg v0 _s5 _s7 _s9
  have _s17 : ¬p 141 := fun arg => h888 hm arg _s16
  have _s18 : ¬p 145 := fun arg => h930 hm arg _s16
  have _s19 : ¬p 142 := fun arg => h916 hm arg _s15 _s9 _s13 _s17 _s7
  have _s20 : p 147 := Classical.byContradiction (fun arg => h949 hm _s12 _s10 _s14 _s18 arg)
  have _s21 : ¬p 38 := fun arg => h893 hm _s19 v1 arg
  exact h937 hm _s20 _s21

private theorem h1250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-153] := by
  intro v0 v1
  have _s0 : ¬p 134 := fun arg => h1203 hm arg
  have _s1 : ¬p 71 := fun arg => h1049 hm arg
  have _s2 : ¬p 136 := fun arg => h1205 hm arg
  have _s3 : ¬p 69 := fun arg => h1047 hm arg
  have _s4 : p 42 := Classical.byContradiction (fun arg => h984 hm v1 arg)
  have _s5 : ¬p 2 := fun arg => h827 hm _s0 arg _s4
  have _s6 : ¬p 59 := fun arg => h88 hm arg _s5
  have _s7 : ¬p 9 := fun arg => h1245 hm arg v1
  have _s8 : ¬p 14 := fun arg => h176 hm _s1 v0 arg
  have _s9 : p 149 := Classical.byContradiction (fun arg => h964 hm arg v0 _s4)
  have _s10 : ¬p 60 := fun arg => h92 hm arg _s8
  have _s11 : ¬p 7 := fun arg => h1239 hm arg _s9
  have _s12 : ¬p 40 := fun arg => h1249 hm arg v0 v1
  have _s13 : ¬p 146 := fun arg => h934 hm arg _s12
  have _s14 : ¬p 150 := fun arg => h966 hm arg _s12
  have _s15 : p 148 := Classical.byContradiction (fun arg => h972 hm _s9 _s7 arg _s14)
  have _s16 : p 6 := Classical.byContradiction (fun arg => h959 hm _s15 arg)
  have _s17 : p 61 := Classical.byContradiction (fun arg => h1016 hm arg _s16)
  have _s18 : ¬p 38 := fun arg => h833 hm _s2 _s16 arg
  have _s19 : p 145 := Classical.byContradiction (fun arg => h932 hm arg _s16 _s4)
  have _s20 : p 58 := Classical.byContradiction (fun arg => h112 hm _s17 _s11 arg _s6 _s10)
  have _s21 : ¬p 147 := fun arg => h937 hm arg _s18
  have _s22 : p 144 := Classical.byContradiction (fun arg => h944 hm _s19 _s11 arg _s13 _s21)
  have _s23 : p 18 := Classical.byContradiction (fun arg => h86 hm _s20 arg)
  have _s24 : p 4 := Classical.byContradiction (fun arg => h927 hm _s22 arg)
  exact h170 hm _s3 _s24 _s23

private theorem h1251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,148,-153] := by
  intro v0 v1 v2
  have _s0 : ¬p 134 := fun arg => h1203 hm arg
  have _s1 : ¬p 8 := fun arg => h1250 hm arg v2
  have _s2 : ¬p 146 := fun arg => h933 hm arg _s1
  have _s3 : ¬p 50 := fun arg => h40 hm arg _s1
  have _s4 : p 42 := Classical.byContradiction (fun arg => h984 hm v2 arg)
  have _s5 : ¬p 2 := fun arg => h827 hm _s0 arg _s4
  have _s6 : ¬p 47 := fun arg => h31 hm arg _s5
  have _s7 : ¬p 49 := fun arg => h37 hm arg v0
  have _s8 : ¬p 145 := fun arg => h930 hm arg v0
  have _s9 : p 48 := Classical.byContradiction (fun arg => h1003 hm _s6 arg _s7 _s3)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h34 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h35 hm _s9 arg
  have _s12 : p 144 := Classical.byContradiction (fun arg => h1229 hm arg _s10)
  exact h939 hm _s12 _s11 _s8 _s2 v1

private theorem h1252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,151,-153] := by
  intro v0 v1 v2
  have _s0 : ¬p 134 := fun arg => h1203 hm arg
  have _s1 : ¬p 70 := fun arg => h1048 hm arg
  have _s2 : ¬p 8 := fun arg => h1250 hm arg v2
  have _s3 : ¬p 149 := fun arg => h962 hm arg _s2
  have _s4 : ¬p 50 := fun arg => h40 hm arg _s2
  have _s5 : p 42 := Classical.byContradiction (fun arg => h984 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h827 hm _s0 arg _s5
  have _s7 : ¬p 56 := fun arg => h67 hm arg _s6
  have _s8 : ¬p 47 := fun arg => h31 hm arg _s6
  have _s9 : ¬p 16 := fun arg => h173 hm _s1 v0 arg
  have _s10 : p 145 := Classical.byContradiction (fun arg => h932 hm arg v0 _s5)
  have _s11 : p 148 := Classical.byContradiction (fun arg => h1237 hm arg v0)
  have _s12 : ¬p 55 := fun arg => h65 hm arg _s9
  have _s13 : ¬p 5 := fun arg => h1231 hm arg _s10
  have _s14 : p 7 := Classical.byContradiction (fun arg => h968 hm _s11 arg _s3 v1)
  have _s15 : ¬p 57 := fun arg => h81 hm arg _s13 _s12 _s7
  have _s16 : ¬p 49 := fun arg => h38 hm arg _s14
  have _s17 : ¬p 4 := fun arg => h1010 hm _s15 arg
  have _s18 : p 48 := Classical.byContradiction (fun arg => h1003 hm _s8 arg _s16 _s4)
  exact h34 hm _s18 _s17

private theorem h1253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,-153] := by
  intro v0 v1
  have _s0 : ¬p 134 := fun arg => h1203 hm arg
  have _s1 : ¬p 8 := fun arg => h1250 hm arg v1
  have _s2 : ¬p 151 := fun arg => h980 hm arg _s1
  have _s3 : p 43 := Classical.byContradiction (fun arg => h990 hm v1 arg _s2)
  have _s4 : ¬p 129 := fun arg => h1192 hm _s3 arg
  have _s5 : ¬p 50 := fun arg => h40 hm arg _s1
  have _s6 : p 42 := Classical.byContradiction (fun arg => h984 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h827 hm _s0 arg _s6
  have _s8 : ¬p 47 := fun arg => h31 hm arg _s7
  have _s9 : ¬p 49 := fun arg => h37 hm arg v0
  have _s10 : p 147 := Classical.byContradiction (fun arg => h1251 hm v0 arg v1)
  have _s11 : p 48 := Classical.byContradiction (fun arg => h1003 hm _s8 arg _s9 _s5)
  have _s12 : p 38 := Classical.byContradiction (fun arg => h937 hm _s10 arg)
  have _s13 : p 4 := Classical.byContradiction (fun arg => h34 hm _s11 arg)
  exact h770 hm _s4 _s13 _s12

private theorem h1254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-153] := by
  intro v0
  have _s0 : ¬p 134 := fun arg => h1203 hm arg
  have _s1 : p 42 := Classical.byContradiction (fun arg => h984 hm v0 arg)
  have _s2 : ¬p 2 := fun arg => h827 hm _s0 arg _s1
  have _s3 : ¬p 139 := fun arg => h882 hm arg _s2
  have _s4 : ¬p 8 := fun arg => h1250 hm arg v0
  have _s5 : ¬p 151 := fun arg => h980 hm arg _s4
  have _s6 : p 43 := Classical.byContradiction (fun arg => h990 hm v0 arg _s5)
  have _s7 : ¬p 130 := fun arg => h1193 hm _s6 arg
  have _s8 : p 6 := Classical.byContradiction (fun arg => h1253 hm arg v0)
  have _s9 : ¬p 36 := fun arg => h773 hm _s7 _s8 arg
  have _s10 : p 150 := Classical.byContradiction (fun arg => h1252 hm _s8 arg v0)
  have _s11 : ¬p 143 := fun arg => h895 hm arg _s9
  have _s12 : p 40 := Classical.byContradiction (fun arg => h966 hm _s10 arg)
  have _s13 : ¬p 7 := fun arg => h1240 hm arg _s10
  exact h1248 hm _s8 _s12 _s13 _s11 _s3

private theorem h1255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 152 := fun arg => h1254 hm arg
  exact h1244 hm _s0 v0

private theorem h1256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1255 hm arg
  exact h24 hm v0 _s0

private theorem h1257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1255 hm arg
  exact h763 hm v0 _s0

private theorem h1258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1255 hm arg
  exact h886 hm v0 _s0

private theorem h1259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-146] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1255 hm arg
  exact h931 hm v0 _s0

private theorem h1260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-150] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1255 hm arg
  exact h963 hm v0 _s0

private theorem h1261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,58,56] := by
  intro v0 v1 v2
  have _s0 : p 2 := Classical.byContradiction (fun arg => h31 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h32 hm v0 arg
  have _s2 : p 54 := Classical.byContradiction (fun arg => h1006 hm arg _s0)
  have _s3 : ¬p 56 := fun arg => h77 hm arg _s1 v2 v1
  have _s4 : p 53 := Classical.byContradiction (fun arg => h61 hm _s2 _s1 arg)
  have _s5 : ¬p 14 := fun arg => h69 hm _s3 _s0 arg
  exact h53 hm _s4 _s5

private theorem h1262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8,5,-7] := by
  intro v0 v1 v2
  have _s0 : ¬p 136 := fun arg => h1205 hm arg
  have _s1 : ¬p 145 := fun arg => h1259 hm arg
  have _s2 : ¬p 70 := fun arg => h1048 hm arg
  have _s3 : ¬p 149 := fun arg => h1260 hm arg
  have _s4 : ¬p 124 := fun arg => h1213 hm arg
  have _s5 : ¬p 117 := fun arg => h1212 hm arg
  have _s6 : ¬p 57 := fun arg => h70 hm arg v1
  have _s7 : ¬p 16 := fun arg => h173 hm _s2 v2 arg
  have _s8 : ¬p 55 := fun arg => h65 hm arg _s7
  have _s9 : ¬p 47 := fun arg => h1261 hm arg _s6 _s8
  have _s10 : ¬p 144 := fun arg => h927 hm arg v1
  have _s11 : p 148 := Classical.byContradiction (fun arg => h1237 hm arg v2)
  have _s12 : ¬p 41 := fun arg => h1241 hm arg _s11
  have _s13 : ¬p 38 := fun arg => h833 hm _s0 v2 arg
  have _s14 : ¬p 147 := fun arg => h937 hm arg _s13
  have _s15 : ¬p 146 := fun arg => h950 hm arg _s12 _s10 _s1 _s14
  have _s16 : ¬p 123 := fun arg => h708 hm arg v1
  have _s17 : ¬p 99 := fun arg => h468 hm arg v1
  have _s18 : ¬p 87 := fun arg => h348 hm arg v1
  have _s19 : ¬p 60 := fun arg => h91 hm arg v1
  have _s20 : ¬p 122 := fun arg => h706 hm arg _s13
  have _s21 : ¬p 115 := fun arg => h643 hm arg _s13
  have _s22 : ¬p 84 := fun arg => h298 hm arg _s7
  have _s23 : ¬p 64 := fun arg => h124 hm arg _s7
  have _s24 : ¬p 59 := fun arg => h89 hm arg _s7
  have _s25 : p 61 := Classical.byContradiction (fun arg => h1016 hm arg v2)
  have _s26 : ¬p 19 := fun arg => h1019 hm arg _s25
  have _s27 : p 150 := Classical.byContradiction (fun arg => h968 hm _s11 v0 _s3 arg)
  have _s28 : p 58 := Classical.byContradiction (fun arg => h112 hm _s25 v0 arg _s24 _s19)
  have _s29 : p 40 := Classical.byContradiction (fun arg => h966 hm _s27 arg)
  have _s30 : p 18 := Classical.byContradiction (fun arg => h86 hm _s28 arg)
  have _s31 : p 121 := Classical.byContradiction (fun arg => h1177 hm arg _s29)
  have _s32 : ¬p 8 := fun arg => h935 hm _s15 arg _s29
  have _s33 : p 141 := Classical.byContradiction (fun arg => h890 hm arg v2 _s29)
  have _s34 : p 90 := Classical.byContradiction (fun arg => h1090 hm arg _s30)
  have _s35 : p 76 := Classical.byContradiction (fun arg => h233 hm arg v2 _s30)
  have _s36 : ¬p 66 := fun arg => h129 hm arg _s32
  have _s37 : ¬p 83 := fun arg => h294 hm arg _s32
  have _s38 : ¬p 89 := fun arg => h354 hm arg _s32
  have _s39 : ¬p 101 := fun arg => h474 hm arg _s32
  have _s40 : ¬p 119 := fun arg => h654 hm arg _s32
  have _s41 : ¬p 125 := fun arg => h714 hm arg _s32
  have _s42 : ¬p 3 := fun arg => h1222 hm arg _s33
  have _s43 : ¬p 29 := fun arg => h1095 hm arg _s34
  have _s44 : ¬p 15 := fun arg => h1067 hm arg _s35
  have _s45 : p 126 := Classical.byContradiction (fun arg => h721 hm _s31 _s12 _s20 _s16 _s4 _s41 arg)
  have _s46 : ¬p 2 := fun arg => h33 hm _s9 arg _s42
  have _s47 : p 30 := Classical.byContradiction (fun arg => h718 hm _s45 arg)
  have _s48 : ¬p 54 := fun arg => h55 hm arg _s46
  have _s49 : ¬p 63 := fun arg => h120 hm arg _s46
  have _s50 : ¬p 80 := fun arg => h285 hm arg _s46
  have _s51 : ¬p 86 := fun arg => h345 hm arg _s46
  have _s52 : ¬p 98 := fun arg => h465 hm arg _s46
  have _s53 : ¬p 116 := fun arg => h645 hm arg _s46
  have _s54 : ¬p 139 := fun arg => h882 hm arg _s46
  have _s55 : p 91 := Classical.byContradiction (fun arg => h1107 hm arg _s47)
  have _s56 : p 112 := Classical.byContradiction (fun arg => h593 hm arg v2 _s47)
  have _s57 : ¬p 53 := fun arg => h59 hm arg _s44 _s48
  have _s58 : p 85 := Classical.byContradiction (fun arg => h1102 hm _s34 _s26 arg _s51 _s18 _s38)
  have _s59 : p 143 := Classical.byContradiction (fun arg => h1248 hm v2 _s29 v0 arg _s54)
  have _s60 : ¬p 21 := fun arg => h1122 hm arg _s55
  have _s61 : ¬p 27 := fun arg => h1163 hm arg _s56
  have _s62 : ¬p 14 := fun arg => h1005 hm _s57 arg
  have _s63 : p 28 := Classical.byContradiction (fun arg => h343 hm _s58 arg)
  have _s64 : p 36 := Classical.byContradiction (fun arg => h895 hm _s59 arg)
  have _s65 : ¬p 65 := fun arg => h127 hm arg _s62
  have _s66 : p 120 := Classical.byContradiction (fun arg => h1166 hm arg _s63)
  have _s67 : p 130 := Classical.byContradiction (fun arg => h773 hm arg v2 _s64)
  have _s68 : ¬p 62 := fun arg => h133 hm arg _s60 _s49 _s23 _s65 _s36
  have _s69 : p 118 := Classical.byContradiction (fun arg => h696 hm _s66 _s43 _s21 _s53 _s5 arg _s40)
  have _s70 : ¬p 33 := fun arg => h1199 hm arg _s67
  have _s71 : ¬p 20 := fun arg => h1023 hm _s68 arg
  have _s72 : p 32 := Classical.byContradiction (fun arg => h652 hm _s69 arg)
  have _s73 : ¬p 82 := fun arg => h292 hm arg _s71
  have _s74 : p 97 := Classical.byContradiction (fun arg => h1126 hm arg _s72)
  have _s75 : ¬p 79 := fun arg => h1072 hm arg _s61 _s50 _s73 _s37 _s22
  have _s76 : p 100 := Classical.byContradiction (fun arg => h1128 hm _s74 _s70 _s52 _s17 arg _s39)
  have _s77 : ¬p 26 := fun arg => h1069 hm _s75 arg
  exact h472 hm _s76 _s77

private theorem h1263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : ¬p 152 := fun arg => h1254 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h40 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h41 hm v0 arg
  have _s3 : p 151 := Classical.byContradiction (fun arg => h1243 hm arg _s1)
  exact h986 hm _s3 _s2 _s0

private theorem h1264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,-7] := by
  intro v0 v1
  have _s0 : ¬p 70 := fun arg => h1048 hm arg
  have _s1 : ¬p 50 := fun arg => h1263 hm arg
  have _s2 : ¬p 16 := fun arg => h173 hm _s0 v1 arg
  have _s3 : ¬p 55 := fun arg => h65 hm arg _s2
  have _s4 : ¬p 48 := fun arg => h34 hm arg v0
  have _s5 : ¬p 57 := fun arg => h70 hm arg v0
  have _s6 : p 7 := Classical.byContradiction (fun arg => h1262 hm arg v0 v1)
  have _s7 : ¬p 47 := fun arg => h1261 hm arg _s5 _s3
  have _s8 : ¬p 49 := fun arg => h38 hm arg _s6
  exact h1003 hm _s7 _s4 _s8 _s1

private theorem h1265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : ¬p 136 := fun arg => h1205 hm arg
  have _s1 : ¬p 135 := fun arg => h1204 hm arg
  have _s2 : ¬p 145 := fun arg => h1259 hm arg
  have _s3 : ¬p 149 := fun arg => h1260 hm arg
  have _s4 : ¬p 50 := fun arg => h1263 hm arg
  have _s5 : ¬p 38 := fun arg => h833 hm _s0 v0 arg
  have _s6 : p 148 := Classical.byContradiction (fun arg => h1237 hm arg v0)
  have _s7 : ¬p 147 := fun arg => h937 hm arg _s5
  have _s8 : p 4 := Classical.byContradiction (fun arg => h1264 hm arg v0)
  have _s9 : ¬p 40 := fun arg => h830 hm _s1 _s8 arg
  have _s10 : p 144 := Classical.byContradiction (fun arg => h1229 hm arg _s8)
  have _s11 : ¬p 146 := fun arg => h934 hm arg _s9
  have _s12 : ¬p 150 := fun arg => h966 hm arg _s9
  have _s13 : p 5 := Classical.byContradiction (fun arg => h939 hm _s10 arg _s2 _s11 _s7)
  have _s14 : p 7 := Classical.byContradiction (fun arg => h968 hm _s6 arg _s3 _s12)
  have _s15 : ¬p 48 := fun arg => h35 hm arg _s13
  have _s16 : ¬p 49 := fun arg => h38 hm arg _s14
  have _s17 : ¬p 60 := fun arg => h1022 hm _s14 arg
  have _s18 : p 47 := Classical.byContradiction (fun arg => h1003 hm arg _s15 _s16 _s4)
  have _s19 : ¬p 14 := fun arg => h93 hm _s17 _s8 arg
  have _s20 : p 2 := Classical.byContradiction (fun arg => h31 hm _s18 arg)
  have _s21 : ¬p 3 := fun arg => h32 hm _s18 arg
  have _s22 : ¬p 53 := fun arg => h53 hm arg _s19
  have _s23 : p 54 := Classical.byContradiction (fun arg => h1006 hm arg _s20)
  exact h61 hm _s23 _s21 _s22

private theorem h1266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h4 hm v0 _s0

private theorem h1267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h37 hm v0 _s0

private theorem h1268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h94 hm v0 _s0

private theorem h1269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h126 hm v0 _s0

private theorem h1270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h231 hm v0 _s0

private theorem h1271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h291 hm v0 _s0

private theorem h1272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h411 hm v0 _s0

private theorem h1273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h471 hm v0 _s0

private theorem h1274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h531 hm v0 _s0

private theorem h1275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h591 hm v0 _s0

private theorem h1276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h651 hm v0 _s0

private theorem h1277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h771 hm v0 _s0

private theorem h1278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h888 hm v0 _s0

private theorem h1279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-149] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1265 hm arg
  exact h959 hm v0 _s0

private theorem h1280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-5] := by
  intro v0 v1
  have _s0 : ¬p 69 := fun arg => h1047 hm arg
  have _s1 : ¬p 68 := fun arg => h1046 hm arg
  have _s2 : ¬p 71 := fun arg => h1049 hm arg
  have _s3 : ¬p 61 := fun arg => h1268 hm arg
  have _s4 : ¬p 65 := fun arg => h1269 hm arg
  have _s5 : ¬p 18 := fun arg => h170 hm _s0 v1 arg
  have _s6 : ¬p 63 := fun arg => h121 hm arg _s5
  have _s7 : ¬p 58 := fun arg => h86 hm arg _s5
  have _s8 : p 57 := Classical.byContradiction (fun arg => h1010 hm arg v1)
  have _s9 : ¬p 17 := fun arg => h1012 hm arg _s8
  have _s10 : p 2 := Classical.byContradiction (fun arg => h31 hm v0 arg)
  have _s11 : ¬p 3 := fun arg => h32 hm v0 arg
  have _s12 : p 54 := Classical.byContradiction (fun arg => h1006 hm arg _s10)
  have _s13 : ¬p 20 := fun arg => h167 hm _s1 _s10 arg
  have _s14 : ¬p 15 := fun arg => h1007 hm arg _s12
  have _s15 : p 53 := Classical.byContradiction (fun arg => h61 hm _s12 _s11 arg)
  have _s16 : ¬p 62 := fun arg => h118 hm arg _s13
  have _s17 : p 14 := Classical.byContradiction (fun arg => h53 hm _s15 arg)
  have _s18 : ¬p 8 := fun arg => h176 hm _s2 arg _s17
  have _s19 : p 60 := Classical.byContradiction (fun arg => h93 hm arg v1 _s17)
  have _s20 : ¬p 66 := fun arg => h129 hm arg _s18
  have _s21 : p 59 := Classical.byContradiction (fun arg => h108 hm _s19 _s14 _s7 arg _s3)
  have _s22 : ¬p 64 := fun arg => h145 hm arg _s9 _s16 _s6 _s4 _s20
  have _s23 : p 16 := Classical.byContradiction (fun arg => h89 hm _s21 arg)
  exact h125 hm _s22 v1 _s23

private theorem h1281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15,-5] := by
  intro v0 v1
  have _s0 : ¬p 69 := fun arg => h1047 hm arg
  have _s1 : ¬p 50 := fun arg => h1263 hm arg
  have _s2 : ¬p 49 := fun arg => h1267 hm arg
  have _s3 : ¬p 61 := fun arg => h1268 hm arg
  have _s4 : ¬p 47 := fun arg => h1280 hm arg v1
  have _s5 : p 48 := Classical.byContradiction (fun arg => h1003 hm _s4 arg _s2 _s1)
  have _s6 : ¬p 5 := fun arg => h35 hm _s5 arg
  have _s7 : ¬p 18 := fun arg => h170 hm _s0 v1 arg
  have _s8 : ¬p 58 := fun arg => h86 hm arg _s7
  have _s9 : p 53 := Classical.byContradiction (fun arg => h1005 hm arg v0)
  have _s10 : p 60 := Classical.byContradiction (fun arg => h93 hm arg v1 v0)
  have _s11 : ¬p 3 := fun arg => h1008 hm arg _s9
  have _s12 : p 59 := Classical.byContradiction (fun arg => h107 hm _s10 _s6 _s8 arg _s3)
  have _s13 : ¬p 2 := fun arg => h33 hm _s4 arg _s11
  exact h88 hm _s12 _s13

private theorem h1282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 69 := fun arg => h1047 hm arg
  have _s1 : ¬p 135 := fun arg => h1204 hm arg
  have _s2 : ¬p 49 := fun arg => h1267 hm arg
  have _s3 : ¬p 145 := fun arg => h1259 hm arg
  have _s4 : ¬p 131 := fun arg => h1214 hm arg
  have _s5 : ¬p 130 := fun arg => h1277 hm arg
  have _s6 : ¬p 127 := fun arg => h1257 hm arg
  have _s7 : ¬p 61 := fun arg => h1268 hm arg
  have _s8 : ¬p 82 := fun arg => h1271 hm arg
  have _s9 : ¬p 50 := fun arg => h1263 hm arg
  have _s10 : ¬p 65 := fun arg => h1269 hm arg
  have _s11 : ¬p 140 := fun arg => h1258 hm arg
  have _s12 : ¬p 141 := fun arg => h1278 hm arg
  have _s13 : ¬p 76 := fun arg => h1270 hm arg
  have _s14 : ¬p 124 := fun arg => h1213 hm arg
  have _s15 : ¬p 106 := fun arg => h1274 hm arg
  have _s16 : ¬p 103 := fun arg => h1210 hm arg
  have _s17 : p 57 := Classical.byContradiction (fun arg => h1010 hm arg v0)
  have _s18 : ¬p 18 := fun arg => h170 hm _s0 v0 arg
  have _s19 : ¬p 40 := fun arg => h830 hm _s1 v0 arg
  have _s20 : p 144 := Classical.byContradiction (fun arg => h1229 hm arg v0)
  have _s21 : ¬p 17 := fun arg => h1012 hm arg _s17
  have _s22 : ¬p 58 := fun arg => h86 hm arg _s18
  have _s23 : ¬p 63 := fun arg => h121 hm arg _s18
  have _s24 : ¬p 83 := fun arg => h295 hm arg _s18
  have _s25 : ¬p 121 := fun arg => h703 hm arg _s19
  have _s26 : ¬p 128 := fun arg => h766 hm arg _s19
  have _s27 : ¬p 146 := fun arg => h934 hm arg _s19
  have _s28 : ¬p 47 := fun arg => h1280 hm arg v0
  have _s29 : p 48 := Classical.byContradiction (fun arg => h1003 hm _s28 arg _s2 _s9)
  have _s30 : ¬p 5 := fun arg => h35 hm _s29 arg
  have _s31 : p 147 := Classical.byContradiction (fun arg => h939 hm _s20 _s30 _s3 _s27 arg)
  have _s32 : p 38 := Classical.byContradiction (fun arg => h937 hm _s31 arg)
  have _s33 : p 129 := Classical.byContradiction (fun arg => h770 hm arg v0 _s32)
  have _s34 : p 132 := Classical.byContradiction (fun arg => h794 hm _s33 _s30 _s6 _s26 _s5 _s4 arg)
  have _s35 : p 32 := Classical.byContradiction (fun arg => h778 hm _s34 arg)
  have _s36 : p 111 := Classical.byContradiction (fun arg => h590 hm arg v0 _s35)
  have _s37 : ¬p 37 := fun arg => h1156 hm arg _s36
  have _s38 : ¬p 14 := fun arg => h1281 hm arg v0
  have _s39 : ¬p 56 := fun arg => h68 hm arg _s38
  have _s40 : ¬p 60 := fun arg => h92 hm arg _s38
  have _s41 : ¬p 78 := fun arg => h238 hm arg _s38
  have _s42 : p 55 := Classical.byContradiction (fun arg => h81 hm _s17 _s30 arg _s39)
  have _s43 : ¬p 59 := fun arg => h103 hm arg _s21 _s22 _s40 _s7
  have _s44 : p 16 := Classical.byContradiction (fun arg => h65 hm _s42 arg)
  have _s45 : p 84 := Classical.byContradiction (fun arg => h1071 hm arg _s44)
  have _s46 : ¬p 2 := fun arg => h90 hm _s43 arg _s44
  have _s47 : p 64 := Classical.byContradiction (fun arg => h125 hm arg v0 _s44)
  have _s48 : ¬p 80 := fun arg => h285 hm arg _s46
  have _s49 : ¬p 104 := fun arg => h525 hm arg _s46
  have _s50 : ¬p 122 := fun arg => h705 hm arg _s46
  have _s51 : ¬p 139 := fun arg => h882 hm arg _s46
  have _s52 : ¬p 9 := fun arg => h1031 hm arg _s47
  have _s53 : p 79 := Classical.byContradiction (fun arg => h1083 hm _s45 _s21 arg _s48 _s8 _s24)
  have _s54 : ¬p 8 := fun arg => h42 hm _s9 arg _s52
  have _s55 : p 26 := Classical.byContradiction (fun arg => h283 hm _s53 arg)
  have _s56 : ¬p 66 := fun arg => h129 hm arg _s54
  have _s57 : ¬p 77 := fun arg => h234 hm arg _s54
  have _s58 : ¬p 107 := fun arg => h534 hm arg _s54
  have _s59 : ¬p 125 := fun arg => h714 hm arg _s54
  have _s60 : ¬p 142 := fun arg => h891 hm arg _s54
  have _s61 : p 93 := Classical.byContradiction (fun arg => h410 hm arg v0 _s55)
  have _s62 : p 62 := Classical.byContradiction (fun arg => h144 hm _s47 _s30 arg _s23 _s10 _s56)
  have _s63 : ¬p 143 := fun arg => h922 hm arg _s37 _s51 _s11 _s12 _s60
  have _s64 : ¬p 31 := fun arg => h1112 hm arg _s61
  have _s65 : p 20 := Classical.byContradiction (fun arg => h118 hm _s62 arg)
  have _s66 : ¬p 36 := fun arg => h1220 hm _s63 arg
  have _s67 : p 75 := Classical.byContradiction (fun arg => h230 hm arg v0 _s65)
  have _s68 : ¬p 123 := fun arg => h709 hm arg _s66
  have _s69 : ¬p 25 := fun arg => h1054 hm arg _s67
  have _s70 : p 73 := Classical.byContradiction (fun arg => h1058 hm _s67 _s30 arg _s13 _s57 _s41)
  have _s71 : ¬p 126 := fun arg => h756 hm arg _s64 _s25 _s50 _s68 _s14 _s59
  have _s72 : p 24 := Classical.byContradiction (fun arg => h223 hm _s70 arg)
  have _s73 : ¬p 30 := fun arg => h1178 hm _s71 arg
  have _s74 : p 108 := Classical.byContradiction (fun arg => h1142 hm arg _s72)
  have _s75 : ¬p 105 := fun arg => h529 hm arg _s73
  exact h576 hm _s74 _s69 _s16 _s49 _s75 _s15 _s58

private theorem h1283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h3 hm v0 _s0

private theorem h1284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h34 hm v0 _s0

private theorem h1285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h70 hm v0 _s0

private theorem h1286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h91 hm v0 _s0

private theorem h1287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h123 hm v0 _s0

private theorem h1288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h228 hm v0 _s0

private theorem h1289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h348 hm v0 _s0

private theorem h1290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h408 hm v0 _s0

private theorem h1291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h468 hm v0 _s0

private theorem h1292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h528 hm v0 _s0

private theorem h1293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h588 hm v0 _s0

private theorem h1294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h708 hm v0 _s0

private theorem h1295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h768 hm v0 _s0

private theorem h1296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-145] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1282 hm arg
  exact h927 hm v0 _s0

private theorem h1297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : ¬p 48 := fun arg => h1284 hm arg
  have _s1 : ¬p 49 := fun arg => h1267 hm arg
  have _s2 : ¬p 50 := fun arg => h1263 hm arg
  exact h1003 hm v0 _s0 _s1 _s2

private theorem h1298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h1297 hm arg)
  exact h31 hm _s0 v0

private theorem h1299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h1297 hm arg)
  exact h32 hm _s0 v0

private theorem h1300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h1297 hm arg)
  have _s1 : ¬p 57 := fun arg => h1285 hm arg
  exact h1261 hm _s0 _s1 v0

private theorem h1301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1298 hm arg)
  exact h1006 hm v0 _s0

private theorem h1302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1298 hm arg)
  have _s1 : ¬p 68 := fun arg => h1046 hm arg
  exact h167 hm _s1 _s0 v0

private theorem h1303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1298 hm arg)
  exact h1219 hm v0 _s0

private theorem h1304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 55 := Classical.byContradiction (fun arg => h1300 hm arg)
  exact h65 hm _s0 v0

private theorem h1305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 54 := Classical.byContradiction (fun arg => h1301 hm arg)
  exact h1007 hm v0 _s0

private theorem h1306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 54 := Classical.byContradiction (fun arg => h1301 hm arg)
  have _s1 : ¬p 3 := fun arg => h1299 hm arg
  exact h61 hm _s0 _s1 v0

private theorem h1307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1302 hm arg
  exact h13 hm v0 _s0

private theorem h1308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1302 hm arg
  exact h118 hm v0 _s0

private theorem h1309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1302 hm arg
  exact h355 hm v0 _s0

private theorem h1310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1302 hm arg
  exact h418 hm v0 _s0

private theorem h1311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : p 139 := Classical.byContradiction (fun arg => h1303 hm arg)
  exact h1225 hm v0 _s0

private theorem h1312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1304 hm arg)
  exact h1071 hm v0 _s0

private theorem h1313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1304 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1298 hm arg)
  exact h90 hm v0 _s1 _s0

private theorem h1314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 53 := Classical.byContradiction (fun arg => h1306 hm arg)
  exact h53 hm _s0 v0

private theorem h1315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 84 := Classical.byContradiction (fun arg => h1312 hm arg)
  exact h1076 hm v0 _s0

private theorem h1316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 59 := Classical.byContradiction (fun arg => h1313 hm arg)
  exact h1017 hm v0 _s0

private theorem h1317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59] := by
  intro v0
  have _s0 : p 59 := Classical.byContradiction (fun arg => h1313 hm arg)
  have _s1 : ¬p 3 := fun arg => h1299 hm arg
  have _s2 : ¬p 60 := fun arg => h1286 hm arg
  have _s3 : ¬p 61 := fun arg => h1268 hm arg
  exact h102 hm _s0 _s1 v0 _s2 _s3

private theorem h1318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1314 hm arg)
  have _s1 : ¬p 71 := fun arg => h1049 hm arg
  exact h176 hm _s1 v0 _s0

private theorem h1319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1314 hm arg)
  exact h1052 hm v0 _s0

private theorem h1320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1314 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1298 hm arg)
  exact h69 hm v0 _s1 _s0

private theorem h1321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 58 := Classical.byContradiction (fun arg => h1317 hm arg)
  exact h86 hm _s0 v0

private theorem h1322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h5 hm v0 _s0

private theorem h1323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h129 hm v0 _s0

private theorem h1324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h234 hm v0 _s0

private theorem h1325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h294 hm v0 _s0

private theorem h1326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h474 hm v0 _s0

private theorem h1327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h534 hm v0 _s0

private theorem h1328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h594 hm v0 _s0

private theorem h1329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h654 hm v0 _s0

private theorem h1330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h714 hm v0 _s0

private theorem h1331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h891 hm v0 _s0

private theorem h1332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-147] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h933 hm v0 _s0

private theorem h1333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-152] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1318 hm arg
  exact h980 hm v0 _s0

private theorem h1334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 78 := Classical.byContradiction (fun arg => h1319 hm arg)
  exact h1057 hm v0 _s0

private theorem h1335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74] := by
  intro v0
  have _s0 : p 78 := Classical.byContradiction (fun arg => h1319 hm arg)
  have _s1 : ¬p 15 := fun arg => h1305 hm arg
  have _s2 : ¬p 75 := fun arg => h1288 hm arg
  have _s3 : ¬p 76 := fun arg => h1270 hm arg
  have _s4 : ¬p 77 := fun arg => h1324 hm arg
  exact h1064 hm _s0 _s1 v0 _s2 _s3 _s4

private theorem h1336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 56 := Classical.byContradiction (fun arg => h1320 hm arg)
  exact h1011 hm v0 _s0

private theorem h1337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1321 hm arg)
  exact h1090 hm v0 _s0

private theorem h1338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1321 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1298 hm arg)
  exact h122 hm v0 _s1 _s0

private theorem h1339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 63 := Classical.byContradiction (fun arg => h1338 hm arg)
  have _s1 : ¬p 66 := fun arg => h1323 hm arg
  have _s2 : ¬p 3 := fun arg => h1299 hm arg
  have _s3 : ¬p 64 := fun arg => h1287 hm arg
  have _s4 : ¬p 65 := fun arg => h1269 hm arg
  have _s5 : ¬p 62 := fun arg => h1308 hm arg
  exact h138 hm _s0 _s2 _s5 _s3 _s4 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1339 hm)

theorem decoded : (numeric data).relabel (decode 5 16) = specification 5 16 [] := by rfl

theorem covered : (specification 5 16 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 16) unsat

#print axioms covered

end Green28R06.Pair05x16

