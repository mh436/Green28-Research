import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair05x13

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
   [14],
   [40]]

private def chunk1 : List (List Int) :=
  [[-41,1],
   [-41,-2],
   [41,-1,2],
   [-42,3],
   [-42,-4],
   [42,-3,4],
   [-43,5],
   [-43,-6],
   [43,-5,6],
   [-44,7],
   [-44,-8],
   [44,-7,8],
   [-45,9],
   [-45,-10],
   [45,-9,10],
   [-46,11],
   [-46,-12],
   [46,-11,12],
   [41,42,43,44,45,46],
   [-47,1],
   [-47,13],
   [47,-1,-13],
   [-47,2],
   [-47,14]]

private def chunk2 : List (List Int) :=
  [[-48,1],
   [-48,15],
   [48,-1,-15],
   [-49,3],
   [-49,13],
   [49,-3,-13],
   [-48,2,49],
   [-48,16,49],
   [-2,-16,-49],
   [-49,4,48],
   [-49,14,48],
   [-4,-14,-48],
   [-50,1],
   [-50,17],
   [50,-1,-17],
   [-51,3],
   [-51,15],
   [51,-3,-15],
   [-52,5],
   [-52,13],
   [52,-5,-13],
   [-50,2,51,52],
   [-50,18,51,52],
   [-2,-18,-51]]

private def chunk3 : List (List Int) :=
  [[-2,-18,-52],
   [-51,4,50,52],
   [-51,16,50,52],
   [-4,-16,-50],
   [-4,-16,-52],
   [-52,6,50,51],
   [-52,14,50,51],
   [-6,-14,-50],
   [-6,-14,-51],
   [-53,1],
   [-53,19],
   [53,-1,-19],
   [-54,3],
   [-54,17],
   [54,-3,-17],
   [-55,5],
   [-55,15],
   [55,-5,-15],
   [-56,7],
   [-56,13],
   [56,-7,-13],
   [-53,2,54,55,56],
   [-53,20,54,55,56],
   [-2,-20,-54]]

private def chunk4 : List (List Int) :=
  [[-2,-20,-55],
   [-2,-20,-56],
   [-54,4,53,55,56],
   [-54,18,53,55,56],
   [-4,-18,-53],
   [-4,-18,-55],
   [-4,-18,-56],
   [-55,6,53,54,56],
   [-55,16,53,54,56],
   [-6,-16,-53],
   [-6,-16,-54],
   [-6,-16,-56],
   [-56,8,53,54,55],
   [-56,14,53,54,55],
   [-8,-14,-53],
   [-8,-14,-54],
   [-8,-14,-55],
   [-57,1],
   [-57,21],
   [57,-1,-21],
   [-58,3],
   [-58,19],
   [58,-3,-19],
   [-59,5]]

private def chunk5 : List (List Int) :=
  [[-59,17],
   [59,-5,-17],
   [-60,7],
   [-60,15],
   [60,-7,-15],
   [-61,9],
   [-61,13],
   [61,-9,-13],
   [-57,2,58,59,60,61],
   [-57,22,58,59,60,61],
   [-2,-22,-58],
   [-2,-22,-59],
   [-2,-22,-60],
   [-2,-22,-61],
   [-58,4,57,59,60,61],
   [-58,20,57,59,60,61],
   [-4,-20,-57],
   [-4,-20,-59],
   [-4,-20,-60],
   [-4,-20,-61],
   [-59,6,57,58,60,61],
   [-59,18,57,58,60,61],
   [-6,-18,-57],
   [-6,-18,-58]]

private def chunk6 : List (List Int) :=
  [[-6,-18,-60],
   [-6,-18,-61],
   [-60,8,57,58,59,61],
   [-60,16,57,58,59,61],
   [-8,-16,-57],
   [-8,-16,-58],
   [-8,-16,-59],
   [-8,-16,-61],
   [-61,10,57,58,59,60],
   [-61,14,57,58,59,60],
   [-10,-14,-57],
   [-10,-14,-58],
   [-10,-14,-59],
   [-10,-14,-60],
   [-62,1],
   [-62,23],
   [62,-1,-23],
   [-63,3],
   [-63,21],
   [63,-3,-21],
   [-64,5],
   [-64,19],
   [64,-5,-19],
   [-65,7]]

private def chunk7 : List (List Int) :=
  [[-65,17],
   [65,-7,-17],
   [-66,9],
   [-66,15],
   [66,-9,-15],
   [-67,11],
   [-67,13],
   [67,-11,-13],
   [-62,2,63,64,65,66,67],
   [-62,24,63,64,65,66,67],
   [-2,-24,-63],
   [-2,-24,-64],
   [-2,-24,-65],
   [-2,-24,-66],
   [-2,-24,-67],
   [-63,4,62,64,65,66,67],
   [-63,22,62,64,65,66,67],
   [-4,-22,-62],
   [-4,-22,-64],
   [-4,-22,-65],
   [-4,-22,-66],
   [-4,-22,-67],
   [-64,6,62,63,65,66,67],
   [-64,20,62,63,65,66,67]]

private def chunk8 : List (List Int) :=
  [[-6,-20,-62],
   [-6,-20,-63],
   [-6,-20,-65],
   [-6,-20,-66],
   [-6,-20,-67],
   [-65,8,62,63,64,66,67],
   [-65,18,62,63,64,66,67],
   [-8,-18,-62],
   [-8,-18,-63],
   [-8,-18,-64],
   [-8,-18,-66],
   [-8,-18,-67],
   [-66,10,62,63,64,65,67],
   [-66,16,62,63,64,65,67],
   [-10,-16,-62],
   [-10,-16,-63],
   [-10,-16,-64],
   [-10,-16,-65],
   [-10,-16,-67],
   [-67,12,62,63,64,65,66],
   [-67,14,62,63,64,65,66],
   [-12,-14,-62],
   [-12,-14,-63],
   [-12,-14,-64]]

private def chunk9 : List (List Int) :=
  [[-12,-14,-65],
   [-12,-14,-66],
   [-68,1],
   [-68,25],
   [68,-1,-25],
   [-69,3],
   [-69,23],
   [69,-3,-23],
   [-70,5],
   [-70,21],
   [70,-5,-21],
   [-71,7],
   [-71,19],
   [71,-7,-19],
   [-72,9],
   [-72,17],
   [72,-9,-17],
   [-73,11],
   [-73,15],
   [73,-11,-15],
   [-68,2,69,70,71,72,73],
   [-68,26,69,70,71,72,73],
   [-2,-26,-69],
   [-2,-26,-70]]

private def chunk10 : List (List Int) :=
  [[-2,-26,-71],
   [-2,-26,-72],
   [-2,-26,-73],
   [-69,4,68,70,71,72,73],
   [-69,24,68,70,71,72,73],
   [-4,-24,-68],
   [-4,-24,-70],
   [-4,-24,-71],
   [-4,-24,-72],
   [-4,-24,-73],
   [-70,6,68,69,71,72,73],
   [-70,22,68,69,71,72,73],
   [-6,-22,-68],
   [-6,-22,-69],
   [-6,-22,-71],
   [-6,-22,-72],
   [-6,-22,-73],
   [-71,8,68,69,70,72,73],
   [-71,20,68,69,70,72,73],
   [-8,-20,-68],
   [-8,-20,-69],
   [-8,-20,-70],
   [-8,-20,-72],
   [-8,-20,-73]]

private def chunk11 : List (List Int) :=
  [[-72,10,68,69,70,71,73],
   [-72,18,68,69,70,71,73],
   [-10,-18,-68],
   [-10,-18,-69],
   [-10,-18,-70],
   [-10,-18,-71],
   [-10,-18,-73],
   [-73,12,68,69,70,71,72],
   [-73,16,68,69,70,71,72],
   [-12,-16,-68],
   [-12,-16,-69],
   [-12,-16,-70],
   [-12,-16,-71],
   [-12,-16,-72],
   [-74,1],
   [-74,27],
   [74,-1,-27],
   [-75,3],
   [-75,25],
   [75,-3,-25],
   [-76,5],
   [-76,23],
   [76,-5,-23],
   [-77,7]]

private def chunk12 : List (List Int) :=
  [[-77,21],
   [77,-7,-21],
   [-78,9],
   [-78,19],
   [78,-9,-19],
   [-79,11],
   [-79,17],
   [79,-11,-17],
   [-74,2,75,76,77,78,79],
   [-74,28,75,76,77,78,79],
   [-2,-28,-75],
   [-2,-28,-76],
   [-2,-28,-77],
   [-2,-28,-78],
   [-2,-28,-79],
   [-75,4,74,76,77,78,79],
   [-75,26,74,76,77,78,79],
   [-4,-26,-74],
   [-4,-26,-76],
   [-4,-26,-77],
   [-4,-26,-78],
   [-4,-26,-79],
   [-76,6,74,75,77,78,79],
   [-76,24,74,75,77,78,79]]

private def chunk13 : List (List Int) :=
  [[-6,-24,-74],
   [-6,-24,-75],
   [-6,-24,-77],
   [-6,-24,-78],
   [-6,-24,-79],
   [-77,8,74,75,76,78,79],
   [-77,22,74,75,76,78,79],
   [-8,-22,-74],
   [-8,-22,-75],
   [-8,-22,-76],
   [-8,-22,-78],
   [-8,-22,-79],
   [-78,10,74,75,76,77,79],
   [-78,20,74,75,76,77,79],
   [-10,-20,-74],
   [-10,-20,-75],
   [-10,-20,-76],
   [-10,-20,-77],
   [-10,-20,-79],
   [-79,12,74,75,76,77,78],
   [-79,18,74,75,76,77,78],
   [-12,-18,-74],
   [-12,-18,-75],
   [-12,-18,-76]]

private def chunk14 : List (List Int) :=
  [[-12,-18,-77],
   [-12,-18,-78],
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
   [83,-7,-23],
   [-84,9],
   [-84,21],
   [84,-9,-21],
   [-85,11],
   [-85,19],
   [85,-11,-19],
   [-80,2,81,82,83,84,85],
   [-80,30,81,82,83,84,85],
   [-2,-30,-81],
   [-2,-30,-82]]

private def chunk15 : List (List Int) :=
  [[-2,-30,-83],
   [-2,-30,-84],
   [-2,-30,-85],
   [-81,4,80,82,83,84,85],
   [-81,28,80,82,83,84,85],
   [-4,-28,-80],
   [-4,-28,-82],
   [-4,-28,-83],
   [-4,-28,-84],
   [-4,-28,-85],
   [-82,6,80,81,83,84,85],
   [-82,26,80,81,83,84,85],
   [-6,-26,-80],
   [-6,-26,-81],
   [-6,-26,-83],
   [-6,-26,-84],
   [-6,-26,-85],
   [-83,8,80,81,82,84,85],
   [-83,24,80,81,82,84,85],
   [-8,-24,-80],
   [-8,-24,-81],
   [-8,-24,-82],
   [-8,-24,-84],
   [-8,-24,-85]]

private def chunk16 : List (List Int) :=
  [[-84,10,80,81,82,83,85],
   [-84,22,80,81,82,83,85],
   [-10,-22,-80],
   [-10,-22,-81],
   [-10,-22,-82],
   [-10,-22,-83],
   [-10,-22,-85],
   [-85,12,80,81,82,83,84],
   [-85,20,80,81,82,83,84],
   [-12,-20,-80],
   [-12,-20,-81],
   [-12,-20,-82],
   [-12,-20,-83],
   [-12,-20,-84],
   [-86,1],
   [-86,31],
   [86,-1,-31],
   [-87,3],
   [-87,29],
   [87,-3,-29],
   [-88,5],
   [-88,27],
   [88,-5,-27],
   [-89,7]]

private def chunk17 : List (List Int) :=
  [[-89,25],
   [89,-7,-25],
   [-90,9],
   [-90,23],
   [90,-9,-23],
   [-91,11],
   [-91,21],
   [91,-11,-21],
   [-86,2,87,88,89,90,91],
   [-86,32,87,88,89,90,91],
   [-2,-32,-87],
   [-2,-32,-88],
   [-2,-32,-89],
   [-2,-32,-90],
   [-2,-32,-91],
   [-87,4,86,88,89,90,91],
   [-87,30,86,88,89,90,91],
   [-4,-30,-86],
   [-4,-30,-88],
   [-4,-30,-89],
   [-4,-30,-90],
   [-4,-30,-91],
   [-88,6,86,87,89,90,91],
   [-88,28,86,87,89,90,91]]

private def chunk18 : List (List Int) :=
  [[-6,-28,-86],
   [-6,-28,-87],
   [-6,-28,-89],
   [-6,-28,-90],
   [-6,-28,-91],
   [-89,8,86,87,88,90,91],
   [-89,26,86,87,88,90,91],
   [-8,-26,-86],
   [-8,-26,-87],
   [-8,-26,-88],
   [-8,-26,-90],
   [-8,-26,-91],
   [-90,10,86,87,88,89,91],
   [-90,24,86,87,88,89,91],
   [-10,-24,-86],
   [-10,-24,-87],
   [-10,-24,-88],
   [-10,-24,-89],
   [-10,-24,-91],
   [-91,12,86,87,88,89,90],
   [-91,22,86,87,88,89,90],
   [-12,-22,-86],
   [-12,-22,-87],
   [-12,-22,-88]]

private def chunk19 : List (List Int) :=
  [[-12,-22,-89],
   [-12,-22,-90],
   [-92,1],
   [-92,33],
   [92,-1,-33],
   [-93,3],
   [-93,31],
   [93,-3,-31],
   [-94,5],
   [-94,29],
   [94,-5,-29],
   [-95,7],
   [-95,27],
   [95,-7,-27],
   [-96,9],
   [-96,25],
   [96,-9,-25],
   [-97,11],
   [-97,23],
   [97,-11,-23],
   [-92,2,93,94,95,96,97],
   [-92,34,93,94,95,96,97],
   [-2,-34,-93],
   [-2,-34,-94]]

private def chunk20 : List (List Int) :=
  [[-2,-34,-95],
   [-2,-34,-96],
   [-2,-34,-97],
   [-93,4,92,94,95,96,97],
   [-93,32,92,94,95,96,97],
   [-4,-32,-92],
   [-4,-32,-94],
   [-4,-32,-95],
   [-4,-32,-96],
   [-4,-32,-97],
   [-94,6,92,93,95,96,97],
   [-94,30,92,93,95,96,97],
   [-6,-30,-92],
   [-6,-30,-93],
   [-6,-30,-95],
   [-6,-30,-96],
   [-6,-30,-97],
   [-95,8,92,93,94,96,97],
   [-95,28,92,93,94,96,97],
   [-8,-28,-92],
   [-8,-28,-93],
   [-8,-28,-94],
   [-8,-28,-96],
   [-8,-28,-97]]

private def chunk21 : List (List Int) :=
  [[-96,10,92,93,94,95,97],
   [-96,26,92,93,94,95,97],
   [-10,-26,-92],
   [-10,-26,-93],
   [-10,-26,-94],
   [-10,-26,-95],
   [-10,-26,-97],
   [-97,12,92,93,94,95,96],
   [-97,24,92,93,94,95,96],
   [-12,-24,-92],
   [-12,-24,-93],
   [-12,-24,-94],
   [-12,-24,-95],
   [-12,-24,-96],
   [-98,1],
   [-98,35],
   [98,-1,-35],
   [-99,3],
   [-99,33],
   [99,-3,-33],
   [-100,5],
   [-100,31],
   [100,-5,-31],
   [-101,7]]

private def chunk22 : List (List Int) :=
  [[-101,29],
   [101,-7,-29],
   [-102,9],
   [-102,27],
   [102,-9,-27],
   [-103,11],
   [-103,25],
   [103,-11,-25],
   [-98,2,99,100,101,102,103],
   [-98,36,99,100,101,102,103],
   [-2,-36,-99],
   [-2,-36,-100],
   [-2,-36,-101],
   [-2,-36,-102],
   [-2,-36,-103],
   [-99,4,98,100,101,102,103],
   [-99,34,98,100,101,102,103],
   [-4,-34,-98],
   [-4,-34,-100],
   [-4,-34,-101],
   [-4,-34,-102],
   [-4,-34,-103],
   [-100,6,98,99,101,102,103],
   [-100,32,98,99,101,102,103]]

private def chunk23 : List (List Int) :=
  [[-6,-32,-98],
   [-6,-32,-99],
   [-6,-32,-101],
   [-6,-32,-102],
   [-6,-32,-103],
   [-101,8,98,99,100,102,103],
   [-101,30,98,99,100,102,103],
   [-8,-30,-98],
   [-8,-30,-99],
   [-8,-30,-100],
   [-8,-30,-102],
   [-8,-30,-103],
   [-102,10,98,99,100,101,103],
   [-102,28,98,99,100,101,103],
   [-10,-28,-98],
   [-10,-28,-99],
   [-10,-28,-100],
   [-10,-28,-101],
   [-10,-28,-103],
   [-103,12,98,99,100,101,102],
   [-103,26,98,99,100,101,102],
   [-12,-26,-98],
   [-12,-26,-99],
   [-12,-26,-100]]

private def chunk24 : List (List Int) :=
  [[-12,-26,-101],
   [-12,-26,-102],
   [-104,1],
   [-104,37],
   [104,-1,-37],
   [-105,3],
   [-105,35],
   [105,-3,-35],
   [-106,5],
   [-106,33],
   [106,-5,-33],
   [-107,7],
   [-107,31],
   [107,-7,-31],
   [-108,9],
   [-108,29],
   [108,-9,-29],
   [-109,11],
   [-109,27],
   [109,-11,-27],
   [-104,2,105,106,107,108,109],
   [-104,38,105,106,107,108,109],
   [-2,-38,-105],
   [-2,-38,-106]]

private def chunk25 : List (List Int) :=
  [[-2,-38,-107],
   [-2,-38,-108],
   [-2,-38,-109],
   [-105,4,104,106,107,108,109],
   [-105,36,104,106,107,108,109],
   [-4,-36,-104],
   [-4,-36,-106],
   [-4,-36,-107],
   [-4,-36,-108],
   [-4,-36,-109],
   [-106,6,104,105,107,108,109],
   [-106,34,104,105,107,108,109],
   [-6,-34,-104],
   [-6,-34,-105],
   [-6,-34,-107],
   [-6,-34,-108],
   [-6,-34,-109],
   [-107,8,104,105,106,108,109],
   [-107,32,104,105,106,108,109],
   [-8,-32,-104],
   [-8,-32,-105],
   [-8,-32,-106],
   [-8,-32,-108],
   [-8,-32,-109]]

private def chunk26 : List (List Int) :=
  [[-108,10,104,105,106,107,109],
   [-108,30,104,105,106,107,109],
   [-10,-30,-104],
   [-10,-30,-105],
   [-10,-30,-106],
   [-10,-30,-107],
   [-10,-30,-109],
   [-109,12,104,105,106,107,108],
   [-109,28,104,105,106,107,108],
   [-12,-28,-104],
   [-12,-28,-105],
   [-12,-28,-106],
   [-12,-28,-107],
   [-12,-28,-108],
   [-110,1],
   [-110,39],
   [110,-1,-39],
   [-111,3],
   [-111,37],
   [111,-3,-37],
   [-112,5],
   [-112,35],
   [112,-5,-35],
   [-113,7]]

private def chunk27 : List (List Int) :=
  [[-113,33],
   [113,-7,-33],
   [-114,9],
   [-114,31],
   [114,-9,-31],
   [-115,11],
   [-115,29],
   [115,-11,-29],
   [-110,2,111,112,113,114,115],
   [-110,40,111,112,113,114,115],
   [-2,-40,-111],
   [-2,-40,-112],
   [-2,-40,-113],
   [-2,-40,-114],
   [-2,-40,-115],
   [-111,4,110,112,113,114,115],
   [-111,38,110,112,113,114,115],
   [-4,-38,-110],
   [-4,-38,-112],
   [-4,-38,-113],
   [-4,-38,-114],
   [-4,-38,-115],
   [-112,6,110,111,113,114,115],
   [-112,36,110,111,113,114,115]]

private def chunk28 : List (List Int) :=
  [[-6,-36,-110],
   [-6,-36,-111],
   [-6,-36,-113],
   [-6,-36,-114],
   [-6,-36,-115],
   [-113,8,110,111,112,114,115],
   [-113,34,110,111,112,114,115],
   [-8,-34,-110],
   [-8,-34,-111],
   [-8,-34,-112],
   [-8,-34,-114],
   [-8,-34,-115],
   [-114,10,110,111,112,113,115],
   [-114,32,110,111,112,113,115],
   [-10,-32,-110],
   [-10,-32,-111],
   [-10,-32,-112],
   [-10,-32,-113],
   [-10,-32,-115],
   [-115,12,110,111,112,113,114],
   [-115,30,110,111,112,113,114],
   [-12,-30,-110],
   [-12,-30,-111],
   [-12,-30,-112]]

private def chunk29 : List (List Int) :=
  [[-12,-30,-113],
   [-12,-30,-114],
   [-116,3],
   [-116,39],
   [116,-3,-39],
   [-117,5],
   [-117,37],
   [117,-5,-37],
   [-118,7],
   [-118,35],
   [118,-7,-35],
   [-119,9],
   [-119,33],
   [119,-9,-33],
   [-120,11],
   [-120,31],
   [120,-11,-31],
   [-116,4,117,118,119,120],
   [-116,40,117,118,119,120],
   [-4,-40,-117],
   [-4,-40,-118],
   [-4,-40,-119],
   [-4,-40,-120],
   [-117,6,116,118,119,120]]

private def chunk30 : List (List Int) :=
  [[-117,38,116,118,119,120],
   [-6,-38,-116],
   [-6,-38,-118],
   [-6,-38,-119],
   [-6,-38,-120],
   [-118,8,116,117,119,120],
   [-118,36,116,117,119,120],
   [-8,-36,-116],
   [-8,-36,-117],
   [-8,-36,-119],
   [-8,-36,-120],
   [-119,10,116,117,118,120],
   [-119,34,116,117,118,120],
   [-10,-34,-116],
   [-10,-34,-117],
   [-10,-34,-118],
   [-10,-34,-120],
   [-120,12,116,117,118,119],
   [-120,32,116,117,118,119],
   [-12,-32,-116],
   [-12,-32,-117],
   [-12,-32,-118],
   [-12,-32,-119],
   [-121,5]]

private def chunk31 : List (List Int) :=
  [[-121,39],
   [121,-5,-39],
   [-122,7],
   [-122,37],
   [122,-7,-37],
   [-123,9],
   [-123,35],
   [123,-9,-35],
   [-124,11],
   [-124,33],
   [124,-11,-33],
   [-121,6,122,123,124],
   [-121,40,122,123,124],
   [-6,-40,-122],
   [-6,-40,-123],
   [-6,-40,-124],
   [-122,8,121,123,124],
   [-122,38,121,123,124],
   [-8,-38,-121],
   [-8,-38,-123],
   [-8,-38,-124],
   [-123,10,121,122,124],
   [-123,36,121,122,124],
   [-10,-36,-121]]

private def chunk32 : List (List Int) :=
  [[-10,-36,-122],
   [-10,-36,-124],
   [-124,12,121,122,123],
   [-124,34,121,122,123],
   [-12,-34,-121],
   [-12,-34,-122],
   [-12,-34,-123],
   [-125,7],
   [-125,39],
   [125,-7,-39],
   [-126,9],
   [-126,37],
   [126,-9,-37],
   [-127,11],
   [-127,35],
   [127,-11,-35],
   [-125,8,126,127],
   [-125,40,126,127],
   [-8,-40,-126],
   [-8,-40,-127],
   [-126,10,125,127],
   [-126,38,125,127],
   [-10,-38,-125],
   [-10,-38,-127]]

private def chunk33 : List (List Int) :=
  [[-127,12,125,126],
   [-127,36,125,126],
   [-12,-36,-125],
   [-12,-36,-126],
   [-128,9],
   [-128,39],
   [128,-9,-39],
   [-129,11],
   [-129,37],
   [129,-11,-37],
   [-128,10,129],
   [-128,40,129],
   [-10,-40,-129],
   [-129,12,128],
   [-129,38,128],
   [-12,-38,-128],
   [-130,11],
   [-130,39],
   [130,-11,-39],
   [-130,12],
   [-130,40]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33]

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

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-2] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,3] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-4] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,5] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-6] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5,6] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,7] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-8] := hm 1 10 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,9] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-10] := hm 1 13 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-9,10] := hm 1 14 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-12] := hm 1 16 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,42,43,44,45,46] := hm 1 18 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-1,-13] := hm 1 21 _ rfl

private theorem h50 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,15] := hm 2 1 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-15] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3,-13] := hm 2 5 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-16,-49] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,4,48] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-14,-48] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,17] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-17] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,3] := hm 2 15 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,15] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-15] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,5] := hm 2 18 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5,-13] := hm 2 20 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-51] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-52] := hm 3 0 _ rfl

private theorem h74 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,4,50,52] := hm 3 1 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,6,50,51] := hm 3 5 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-50] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-14,-51] := hm 3 8 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,19] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-1,-19] := hm 3 11 _ rfl

private theorem h85 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,3] := hm 3 12 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,17] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-3,-17] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,5] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,15] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-5,-15] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,7] := hm 3 18 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-7,-13] := hm 3 20 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-54] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-55] := hm 4 0 _ rfl

private theorem h98 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-56] := hm 4 1 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,4,53,55,56] := hm 4 2 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,6,53,54,56] := hm 4 7 _ rfl

private theorem h109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,8,53,54,55] := hm 4 12 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-53] := hm 4 14 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-54] := hm 4 15 _ rfl

private theorem h113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-14,-55] := hm 4 16 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,21] := hm 4 18 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-1,-21] := hm 4 19 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,3] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,19] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-3,-19] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,5] := hm 4 23 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-5,-17] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,7] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,15] := hm 5 3 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,9] := hm 5 5 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-9,-13] := hm 5 7 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-58] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-59] := hm 5 11 _ rfl

private theorem h133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-60] := hm 5 12 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-61] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,4,57,59,60,61] := hm 5 14 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,18,57,58,60,61] := hm 5 21 _ rfl

private theorem h153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,10,57,58,59,60] := hm 6 8 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-57] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-58] := hm 6 11 _ rfl

private theorem h157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-59] := hm 6 12 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-14,-60] := hm 6 13 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-1,-23] := hm 6 16 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-3,-21] := hm 6 19 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-5,-19] := hm 6 22 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-7,-17] := hm 7 1 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-9,-15] := hm 7 4 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-11,-13] := hm 7 7 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-63] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-64] := hm 7 11 _ rfl

private theorem h181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-65] := hm 7 12 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-66] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-67] := hm 7 14 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22,-67] := hm 7 21 _ rfl

private theorem h197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-67] := hm 8 4 _ rfl

private theorem h204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-67] := hm 8 11 _ rfl

private theorem h211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-67] := hm 8 18 _ rfl

private theorem h214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-62] := hm 8 21 _ rfl

private theorem h215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-63] := hm 8 22 _ rfl

private theorem h216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-64] := hm 8 23 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-65] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-14,-66] := hm 9 1 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-1,-25] := hm 9 4 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,23] := hm 9 6 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,5] := hm 9 8 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,7] := hm 9 11 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,9] := hm 9 14 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-11,-15] := hm 9 19 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,26,69,70,71,72,73] := hm 9 21 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-70] := hm 9 23 _ rfl

private theorem h241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-71] := hm 10 0 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-72] := hm 10 1 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-73] := hm 10 2 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,6,68,69,71,72,73] := hm 10 10 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,22,68,69,71,72,73] := hm 10 11 _ rfl

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,68,69,70,72,73] := hm 10 17 _ rfl

private theorem h259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,20,68,69,70,72,73] := hm 10 18 _ rfl

private theorem h265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,10,68,69,70,71,73] := hm 11 0 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,18,68,69,70,71,73] := hm 11 1 _ rfl

private theorem h273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,16,68,69,70,71,72] := hm 11 8 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-68] := hm 11 9 _ rfl

private theorem h276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-70] := hm 11 11 _ rfl

private theorem h277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-71] := hm 11 12 _ rfl

private theorem h278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-72] := hm 11 13 _ rfl

private theorem h281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-1,-27] := hm 11 16 _ rfl

private theorem h286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,23] := hm 11 21 _ rfl

private theorem h288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,7] := hm 11 23 _ rfl

private theorem h291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,9] := hm 12 2 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-11,-17] := hm 12 7 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,28,75,76,77,78,79] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-75] := hm 12 10 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-77] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-78] := hm 12 13 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-79] := hm 12 14 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,4,74,76,77,78,79] := hm 12 15 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,26,74,76,77,78,79] := hm 12 16 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,8,74,75,76,78,79] := hm 13 5 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,22,74,75,76,78,79] := hm 13 6 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,10,74,75,76,77,79] := hm 13 12 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,20,74,75,76,77,79] := hm 13 13 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,18,74,75,76,77,78] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-74] := hm 13 21 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-75] := hm 13 22 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-77] := hm 14 0 _ rfl

private theorem h338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-78] := hm 14 1 _ rfl

private theorem h340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,29] := hm 14 3 _ rfl

private theorem h341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-1,-29] := hm 14 4 _ rfl

private theorem h342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,3] := hm 14 5 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,5] := hm 14 8 _ rfl

private theorem h349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,23] := hm 14 12 _ rfl

private theorem h351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,9] := hm 14 14 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,21] := hm 14 15 _ rfl

private theorem h356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-11,-19] := hm 14 19 _ rfl

private theorem h358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,30,81,82,83,84,85] := hm 14 21 _ rfl

private theorem h359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-81] := hm 14 22 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-82] := hm 14 23 _ rfl

private theorem h362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-84] := hm 15 1 _ rfl

private theorem h363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-85] := hm 15 2 _ rfl

private theorem h364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,4,80,82,83,84,85] := hm 15 3 _ rfl

private theorem h365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,28,80,82,83,84,85] := hm 15 4 _ rfl

private theorem h371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,6,80,81,83,84,85] := hm 15 10 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,26,80,81,83,84,85] := hm 15 11 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,10,80,81,82,83,85] := hm 16 0 _ rfl

private theorem h386 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,22,80,81,82,83,85] := hm 16 1 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,20,80,81,82,83,84] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-80] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-81] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-82] := hm 16 11 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-84] := hm 16 13 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,31] := hm 16 15 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-1,-31] := hm 16 16 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,29] := hm 16 18 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,5] := hm 16 20 _ rfl

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,7] := hm 16 23 _ rfl

private theorem h412 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,23] := hm 17 3 _ rfl

private theorem h415 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,21] := hm 17 6 _ rfl

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-11,-21] := hm 17 7 _ rfl

private theorem h418 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,32,87,88,89,90,91] := hm 17 9 _ rfl

private theorem h419 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-87] := hm 17 10 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-88] := hm 17 11 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-89] := hm 17 12 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-91] := hm 17 14 _ rfl

private theorem h424 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,4,86,88,89,90,91] := hm 17 15 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,30,86,88,89,90,91] := hm 17 16 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,6,86,87,89,90,91] := hm 17 22 _ rfl

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,28,86,87,89,90,91] := hm 17 23 _ rfl

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,8,86,87,88,90,91] := hm 18 5 _ rfl

private theorem h439 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,26,86,87,88,90,91] := hm 18 6 _ rfl

private theorem h453 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,22,86,87,88,89,90] := hm 18 20 _ rfl

private theorem h454 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-86] := hm 18 21 _ rfl

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-87] := hm 18 22 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-88] := hm 18 23 _ rfl

private theorem h457 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-89] := hm 19 0 _ rfl

private theorem h461 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-1,-33] := hm 19 4 _ rfl

private theorem h462 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,3] := hm 19 5 _ rfl

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,31] := hm 19 6 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,29] := hm 19 9 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,7] := hm 19 11 _ rfl

private theorem h471 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,9] := hm 19 14 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,23] := hm 19 18 _ rfl

private theorem h478 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,34,93,94,95,96,97] := hm 19 21 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-93] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-94] := hm 19 23 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-95] := hm 20 0 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-96] := hm 20 1 _ rfl

private theorem h484 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,4,92,94,95,96,97] := hm 20 3 _ rfl

private theorem h485 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,32,92,94,95,96,97] := hm 20 4 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,6,92,93,95,96,97] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,30,92,93,95,96,97] := hm 20 11 _ rfl

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,8,92,93,94,96,97] := hm 20 17 _ rfl

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,28,92,93,94,96,97] := hm 20 18 _ rfl

private theorem h505 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,10,92,93,94,95,97] := hm 21 0 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,26,92,93,94,95,97] := hm 21 1 _ rfl

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-1,-35] := hm 21 16 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,5] := hm 21 20 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,29] := hm 22 0 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,9] := hm 22 2 _ rfl

private theorem h536 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-11,-25] := hm 22 7 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-99] := hm 22 10 _ rfl

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-100] := hm 22 11 _ rfl

private theorem h541 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-101] := hm 22 12 _ rfl

private theorem h542 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-102] := hm 22 13 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-103] := hm 22 14 _ rfl

private theorem h574 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-98] := hm 23 21 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-99] := hm 23 22 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-100] := hm 23 23 _ rfl

private theorem h577 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-101] := hm 24 0 _ rfl

private theorem h578 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-102] := hm 24 1 _ rfl

private theorem h580 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,37] := hm 24 3 _ rfl

private theorem h581 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-1,-37] := hm 24 4 _ rfl

private theorem h585 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,5] := hm 24 8 _ rfl

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-5,-33] := hm 24 10 _ rfl

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,7] := hm 24 11 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,29] := hm 24 15 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-11,-27] := hm 24 19 _ rfl

private theorem h599 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-105] := hm 24 22 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-106] := hm 24 23 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-107] := hm 25 0 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-108] := hm 25 1 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-109] := hm 25 2 _ rfl

private theorem h634 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-104] := hm 26 9 _ rfl

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-105] := hm 26 10 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-106] := hm 26 11 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-107] := hm 26 12 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-108] := hm 26 13 _ rfl

private theorem h641 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-1,-39] := hm 26 16 _ rfl

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-3,-37] := hm 26 19 _ rfl

private theorem h647 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-5,-35] := hm 26 22 _ rfl

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-7,-33] := hm 27 1 _ rfl

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-9,-31] := hm 27 4 _ rfl

private theorem h656 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-11,-29] := hm 27 7 _ rfl

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-111] := hm 27 10 _ rfl

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-112] := hm 27 11 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-113] := hm 27 12 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-114] := hm 27 13 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-115] := hm 27 14 _ rfl

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-110] := hm 27 17 _ rfl

private theorem h673 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-110] := hm 28 0 _ rfl

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-110] := hm 28 7 _ rfl

private theorem h687 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-110] := hm 28 14 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,3] := hm 29 2 _ rfl

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-3,-39] := hm 29 4 _ rfl

private theorem h702 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,5] := hm 29 5 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,37] := hm 29 6 _ rfl

private theorem h705 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,7] := hm 29 8 _ rfl

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-7,-35] := hm 29 10 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,9] := hm 29 11 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,33] := hm 29 12 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,31] := hm 29 15 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-11,-31] := hm 29 16 _ rfl

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-117] := hm 29 19 _ rfl

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-118] := hm 29 20 _ rfl

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-119] := hm 29 21 _ rfl

private theorem h719 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-120] := hm 29 22 _ rfl

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,8,116,117,119,120] := hm 30 5 _ rfl

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-116] := hm 30 19 _ rfl

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-117] := hm 30 20 _ rfl

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-118] := hm 30 21 _ rfl

private theorem h743 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-32,-119] := hm 30 22 _ rfl

private theorem h744 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,5] := hm 30 23 _ rfl

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-5,-39] := hm 31 1 _ rfl

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,7] := hm 31 2 _ rfl

private theorem h748 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,37] := hm 31 3 _ rfl

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-7,-37] := hm 31 4 _ rfl

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,9] := hm 31 5 _ rfl

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,35] := hm 31 6 _ rfl

private theorem h752 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-9,-35] := hm 31 7 _ rfl

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,33] := hm 31 9 _ rfl

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-11,-33] := hm 31 10 _ rfl

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,6,122,123,124] := hm 31 11 _ rfl

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-122] := hm 31 13 _ rfl

private theorem h759 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-123] := hm 31 14 _ rfl

private theorem h760 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-124] := hm 31 15 _ rfl

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,8,121,123,124] := hm 31 16 _ rfl

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,36,121,122,124] := hm 31 22 _ rfl

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-121] := hm 32 4 _ rfl

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-122] := hm 32 5 _ rfl

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-123] := hm 32 6 _ rfl

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,7] := hm 32 7 _ rfl

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-7,-39] := hm 32 9 _ rfl

private theorem h779 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,9] := hm 32 10 _ rfl

private theorem h780 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,37] := hm 32 11 _ rfl

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-9,-37] := hm 32 12 _ rfl

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,35] := hm 32 14 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-11,-35] := hm 32 15 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,8,126,127] := hm 32 16 _ rfl

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-126] := hm 32 18 _ rfl

private theorem h788 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-127] := hm 32 19 _ rfl

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,10,125,127] := hm 32 20 _ rfl

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-125] := hm 33 2 _ rfl

private theorem h796 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-36,-126] := hm 33 3 _ rfl

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,9] := hm 33 4 _ rfl

private theorem h799 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-9,-39] := hm 33 6 _ rfl

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,37] := hm 33 8 _ rfl

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-11,-37] := hm 33 9 _ rfl

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,10,129] := hm 33 10 _ rfl

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-129] := hm 33 12 _ rfl

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,38,128] := hm 33 14 _ rfl

private theorem h808 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-128] := hm 33 15 _ rfl

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-11,-39] := hm 33 18 _ rfl

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h1 hm _s0 v0

private theorem h815 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h6 hm _s0 v0

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h9 hm _s0 v0

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h22 hm _s0 v0

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h26 hm v0 _s0

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h41 hm v0 _s0

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,43,44,45] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 40 := fun arg => h818 hm arg
  have _s1 : ¬p 45 := fun arg => h819 hm arg
  exact h43 hm _s0 v0 v1 v2 v3 _s1

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h46 hm v0 _s0 _s1

private theorem h822 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-15] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h51 hm v0 _s0 v1

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-3] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h54 hm v0 v1 _s0

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-49] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h57 hm _s0 v0 v1

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-48] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h60 hm v0 _s0 v1

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h63 hm v0 _s0 v1

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-5] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h69 hm v0 v1 _s0

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h72 hm _s0 v0 v1

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h73 hm _s0 v0 v1

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-50] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h80 hm v0 _s0 v1

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-51] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h81 hm v0 _s0 v1

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h84 hm v0 _s0 v1

private theorem h833 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-7] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h93 hm v0 v1 _s0

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h96 hm _s0 v0 v1

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h97 hm _s0 v0 v1

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h98 hm _s0 v0 v1

private theorem h837 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-53] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h111 hm v0 _s0 v1

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-54] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h112 hm v0 _s0 v1

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-55] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h113 hm v0 _s0 v1

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-9] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h128 hm v0 v1 _s0

private theorem h842 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h131 hm _s0 v0 v1

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h132 hm _s0 v0 v1

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h133 hm _s0 v0 v1

private theorem h845 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-57] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h155 hm v0 _s0 v1

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-58] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h156 hm v0 _s0 v1

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-59] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h157 hm v0 _s0 v1

private theorem h849 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-60] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h850 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h851 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  have _s1 : p 12 := Classical.byContradiction (fun arg => h816 hm arg)
  exact h176 hm v0 _s0 _s1

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h179 hm _s0 v0 v1

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h180 hm _s0 v0 v1

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h181 hm _s0 v0 v1

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 66 := Classical.byContradiction (fun arg => h851 hm arg)
  exact h183 hm _s0 v0 _s1

private theorem h857 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-22] := by
  intro v0 v1
  have _s0 : p 66 := Classical.byContradiction (fun arg => h851 hm arg)
  exact h190 hm v0 v1 _s0

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20] := by
  intro v0 v1
  have _s0 : p 66 := Classical.byContradiction (fun arg => h851 hm arg)
  exact h197 hm v0 v1 _s0

private theorem h859 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18] := by
  intro v0 v1
  have _s0 : p 66 := Classical.byContradiction (fun arg => h851 hm arg)
  exact h204 hm v0 v1 _s0

private theorem h860 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16] := by
  intro v0 v1
  have _s0 : p 66 := Classical.byContradiction (fun arg => h851 hm arg)
  exact h211 hm v0 v1 _s0

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h214 hm _s0 _s1 v0

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : ¬p 61 := fun arg => h861 hm arg
  exact h850 hm _s0 v0

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h215 hm _s0 _s1 v0

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h216 hm _s0 _s1 v0

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h217 hm _s0 _s1 v0

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 13 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h218 hm _s0 _s1 v0

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h862 hm arg
  exact h223 hm v0 _s0

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-15] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h236 hm v0 _s0 v1

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,26,70,71,72,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 68 := fun arg => h868 hm arg
  exact h238 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h240 hm _s0 v0 v1

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h241 hm _s0 v0 v1

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h242 hm _s0 v0 v1

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h243 hm _s0 v0 v1

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,6,68,71,72,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 68 := fun arg => h868 hm arg
  exact h251 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,22,68,71,72,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 68 := fun arg => h868 hm arg
  exact h252 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,8,68,70,72,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 68 := fun arg => h868 hm arg
  exact h258 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,20,68,70,72,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 68 := fun arg => h868 hm arg
  exact h259 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,10,68,70,71,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 68 := fun arg => h868 hm arg
  exact h265 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,18,68,70,71,73] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 68 := fun arg => h868 hm arg
  exact h266 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,16,68,70,71,72] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 68 := fun arg => h868 hm arg
  exact h273 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-68] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h274 hm _s0 v0 v1

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-70] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h276 hm _s0 v0 v1

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-71] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h277 hm _s0 v0 v1

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-72] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h278 hm _s0 v0 v1

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h281 hm v0 _s0 v1

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h862 hm arg
  exact h286 hm v0 _s0

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-17] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h296 hm v0 _s0 v1

private theorem h889 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,28,75,77,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 75 := fun arg => h887 hm arg
  exact h298 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h890 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h299 hm _s0 v0 v1

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h301 hm _s0 v0 v1

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h302 hm _s0 v0 v1

private theorem h893 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h303 hm _s0 v0 v1

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,4,74,77,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 75 := fun arg => h887 hm arg
  exact h304 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,26,74,77,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 75 := fun arg => h887 hm arg
  exact h305 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,8,74,75,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 75 := fun arg => h887 hm arg
  exact h318 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,22,74,75,78,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 75 := fun arg => h887 hm arg
  exact h319 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,10,74,75,77,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 75 := fun arg => h887 hm arg
  exact h325 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,20,74,75,77,79] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 75 := fun arg => h887 hm arg
  exact h326 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,18,74,75,77,78] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 75 := fun arg => h887 hm arg
  exact h333 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-74] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h334 hm _s0 v0 v1

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-75] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h335 hm _s0 v0 v1

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-77] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h337 hm _s0 v0 v1

private theorem h904 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-78] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h338 hm _s0 v0 v1

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h341 hm v0 _s0 v1

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h862 hm arg
  exact h349 hm v0 _s0

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-19] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h356 hm v0 _s0 v1

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,30,81,82,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 82 := fun arg => h906 hm arg
  exact h358 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h359 hm _s0 v0 v1

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h360 hm _s0 v0 v1

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h362 hm _s0 v0 v1

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h363 hm _s0 v0 v1

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,4,80,82,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 82 := fun arg => h906 hm arg
  exact h364 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,28,80,82,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 82 := fun arg => h906 hm arg
  exact h365 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,6,80,81,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 82 := fun arg => h906 hm arg
  exact h371 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,26,80,81,84,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 82 := fun arg => h906 hm arg
  exact h372 hm v0 v1 v2 v3 _s0 v4 v5

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,10,80,81,82,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 82 := fun arg => h906 hm arg
  exact h385 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,22,80,81,82,85] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 82 := fun arg => h906 hm arg
  exact h386 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,20,80,81,82,84] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 82 := fun arg => h906 hm arg
  exact h393 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h920 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-80] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h394 hm _s0 v0 v1

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-81] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h395 hm _s0 v0 v1

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-82] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h396 hm _s0 v0 v1

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-84] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h398 hm _s0 v0 v1

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h401 hm v0 _s0 v1

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h862 hm arg
  exact h412 hm v0 _s0

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [91,-21] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h416 hm v0 _s0 v1

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,32,87,88,89,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 89 := fun arg => h925 hm arg
  exact h418 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h419 hm _s0 v0 v1

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h420 hm _s0 v0 v1

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h421 hm _s0 v0 v1

private theorem h931 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h423 hm _s0 v0 v1

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,4,86,88,89,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 89 := fun arg => h925 hm arg
  exact h424 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,30,86,88,89,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 89 := fun arg => h925 hm arg
  exact h425 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,6,86,87,89,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 89 := fun arg => h925 hm arg
  exact h431 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,28,86,87,89,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 89 := fun arg => h925 hm arg
  exact h432 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,8,86,87,88,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 89 := fun arg => h925 hm arg
  exact h438 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,26,86,87,88,91] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 89 := fun arg => h925 hm arg
  exact h439 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,22,86,87,88,89] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 89 := fun arg => h925 hm arg
  exact h453 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-86] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h454 hm _s0 v0 v1

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-87] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h455 hm _s0 v0 v1

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-88] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h456 hm _s0 v0 v1

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-89] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h457 hm _s0 v0 v1

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h461 hm v0 _s0 v1

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h862 hm arg
  exact h475 hm v0 _s0

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,34,93,94,95,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 96 := fun arg => h944 hm arg
  exact h478 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-93] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h479 hm _s0 v0 v1

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h480 hm _s0 v0 v1

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h481 hm _s0 v0 v1

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h482 hm _s0 v0 v1

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,4,92,94,95,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 96 := fun arg => h944 hm arg
  exact h484 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,32,92,94,95,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 96 := fun arg => h944 hm arg
  exact h485 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,6,92,93,95,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 96 := fun arg => h944 hm arg
  exact h491 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,30,92,93,95,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 96 := fun arg => h944 hm arg
  exact h492 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,8,92,93,94,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 96 := fun arg => h944 hm arg
  exact h498 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,28,92,93,94,96] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 96 := fun arg => h944 hm arg
  exact h499 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,10,92,93,94,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 96 := fun arg => h944 hm arg
  exact h505 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,26,92,93,94,95] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 96 := fun arg => h944 hm arg
  exact h506 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h521 hm v0 _s0 v1

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-25] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h536 hm v0 _s0 v1

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h539 hm _s0 v0 v1

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h540 hm _s0 v0 v1

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-101] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h541 hm _s0 v0 v1

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h542 hm _s0 v0 v1

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h543 hm _s0 v0 v1

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-98] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h574 hm _s0 v0 v1

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-99] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h575 hm _s0 v0 v1

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-100] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h576 hm _s0 v0 v1

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-101] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h577 hm _s0 v0 v1

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-102] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h578 hm _s0 v0 v1

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  exact h581 hm v0 _s0 v1

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-27] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h596 hm v0 _s0 v1

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h599 hm _s0 v0 v1

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h600 hm _s0 v0 v1

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h601 hm _s0 v0 v1

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-108] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h602 hm _s0 v0 v1

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-109] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  exact h603 hm _s0 v0 v1

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-104] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h634 hm _s0 v0 v1

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-105] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h635 hm _s0 v0 v1

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-106] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h636 hm _s0 v0 v1

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-107] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h637 hm _s0 v0 v1

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-108] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h638 hm _s0 v0 v1

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h814 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h641 hm v0 _s0 _s1

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-29] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h656 hm v0 _s0 v1

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h659 hm _s0 _s1 v0

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h660 hm _s0 _s1 v0

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h661 hm _s0 _s1 v0

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h662 hm _s0 _s1 v0

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h7 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h663 hm _s0 _s1 v0

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : ¬p 114 := fun arg => h988 hm arg
  exact h983 hm _s0 v0

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h989 hm arg
  exact h17 hm v0 _s0

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h989 hm arg
  exact h340 hm v0 _s0

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h989 hm arg
  exact h403 hm v0 _s0

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h989 hm arg
  exact h466 hm v0 _s0

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h989 hm arg
  exact h529 hm v0 _s0

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h989 hm arg
  exact h592 hm v0 _s0

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38] := by
  intro v0 v1
  have _s0 : p 109 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h666 hm v0 v1 _s0

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36] := by
  intro v0 v1
  have _s0 : p 109 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h673 hm v0 v1 _s0

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34] := by
  intro v0 v1
  have _s0 : p 109 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h680 hm v0 v1 _s0

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32] := by
  intro v0 v1
  have _s0 : p 109 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h687 hm v0 v1 _s0

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-3] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h701 hm v0 v1 _s0

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-31] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h713 hm v0 _s0 v1

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-117] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h716 hm v0 _s0 v1

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-118] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h717 hm v0 _s0 v1

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-119] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h718 hm v0 _s0 v1

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-120] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h719 hm v0 _s0 v1

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-116] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h740 hm _s0 v0 v1

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-117] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h741 hm _s0 v0 v1

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-118] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h742 hm _s0 v0 v1

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-119] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h743 hm _s0 v0 v1

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-5] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h746 hm v0 v1 _s0

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-33] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h755 hm v0 _s0 v1

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-122] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h758 hm v0 _s0 v1

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-123] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h759 hm v0 _s0 v1

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-124] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h760 hm v0 _s0 v1

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-121] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h773 hm _s0 v0 v1

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-122] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h774 hm _s0 v0 v1

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-123] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h775 hm _s0 v0 v1

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-7] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h778 hm v0 v1 _s0

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-35] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h784 hm v0 _s0 v1

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-126] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h787 hm v0 _s0 v1

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-127] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h788 hm v0 _s0 v1

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-125] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h795 hm _s0 v0 v1

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-126] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h796 hm _s0 v0 v1

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-9] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h799 hm v0 v1 _s0

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-37] := by
  intro v0 v1
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  exact h802 hm v0 _s0 v1

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-129] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h805 hm v0 _s0 v1

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-128] := by
  intro v0 v1
  have _s0 : p 11 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h808 hm _s0 v0 v1

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130] := by
  intro v0
  have _s0 : p 10 := Classical.byContradiction (fun arg => h815 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h817 hm arg)
  exact h811 hm v0 _s0 _s1

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-9,-129] := by
  intro v0 v1 v2
  have _s0 : ¬p 110 := fun arg => h984 hm arg
  have _s1 : ¬p 65 := fun arg => h866 hm arg
  have _s2 : ¬p 113 := fun arg => h987 hm arg
  have _s3 : ¬p 111 := fun arg => h985 hm arg
  have _s4 : ¬p 86 := fun arg => h992 hm arg
  have _s5 : ¬p 112 := fun arg => h986 hm arg
  have _s6 : p 36 := Classical.byContradiction (fun arg => h801 hm v2 arg)
  have _s7 : p 125 := Classical.byContradiction (fun arg => h781 hm arg v1 _s6)
  have _s8 : ¬p 7 := fun arg => h1020 hm arg _s7
  have _s9 : ¬p 30 := fun arg => h653 hm _s2 v1 arg
  have _s10 : ¬p 119 := fun arg => h712 hm arg _s9
  have _s11 : ¬p 85 := fun arg => h400 hm arg _s9
  have _s12 : ¬p 14 := fun arg => h173 hm _s1 v1 arg
  have _s13 : ¬p 59 := fun arg => h124 hm arg _s12
  have _s14 : p 60 := Classical.byContradiction (fun arg => h841 hm arg v1)
  have _s15 : ¬p 21 := fun arg => h845 hm arg _s14
  have _s16 : ¬p 2 := fun arg => h644 hm _s0 arg _s6
  have _s17 : ¬p 115 := fun arg => h699 hm arg _s16
  have _s18 : ¬p 57 := fun arg => h117 hm arg _s16
  have _s19 : ¬p 9 := fun arg => h1026 hm arg v2
  have _s20 : ¬p 4 := fun arg => h647 hm _s3 arg v0
  have _s21 : ¬p 58 := fun arg => h120 hm arg _s20
  have _s22 : ¬p 87 := fun arg => h405 hm arg _s20
  have _s23 : ¬p 116 := fun arg => h702 hm arg _s20
  have _s24 : p 56 := Classical.byContradiction (fun arg => h153 hm _s14 _s19 arg _s18 _s21 _s13)
  have _s25 : p 20 := Classical.byContradiction (fun arg => h115 hm _s24 arg)
  have _s26 : p 90 := Classical.byContradiction (fun arg => h926 hm arg _s25)
  have _s27 : p 88 := Classical.byContradiction (fun arg => h938 hm _s26 _s15 _s11 _s4 _s22 arg)
  have _s28 : p 6 := Classical.byContradiction (fun arg => h408 hm _s27 arg)
  have _s29 : ¬p 32 := fun arg => h650 hm _s5 _s28 arg
  have _s30 : p 117 := Classical.byContradiction (fun arg => h707 hm arg _s28 v0)
  have _s31 : ¬p 118 := fun arg => h709 hm arg _s29
  exact h726 hm _s30 _s8 _s17 _s23 _s31 _s10

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-129] := by
  intro v0 v1
  have _s0 : ¬p 110 := fun arg => h984 hm arg
  have _s1 : ¬p 65 := fun arg => h866 hm arg
  have _s2 : ¬p 112 := fun arg => h986 hm arg
  have _s3 : ¬p 63 := fun arg => h864 hm arg
  have _s4 : p 36 := Classical.byContradiction (fun arg => h801 hm v1 arg)
  have _s5 : ¬p 2 := fun arg => h644 hm _s0 arg _s4
  have _s6 : ¬p 53 := fun arg => h85 hm arg _s5
  have _s7 : ¬p 9 := fun arg => h1026 hm arg v1
  have _s8 : ¬p 14 := fun arg => h173 hm _s1 v0 arg
  have _s9 : p 125 := Classical.byContradiction (fun arg => h781 hm arg v0 _s4)
  have _s10 : ¬p 54 := fun arg => h89 hm arg _s8
  have _s11 : ¬p 7 := fun arg => h1020 hm arg _s9
  have _s12 : ¬p 34 := fun arg => h1029 hm arg v0 v1
  have _s13 : ¬p 122 := fun arg => h751 hm arg _s12
  have _s14 : ¬p 126 := fun arg => h783 hm arg _s12
  have _s15 : p 124 := Classical.byContradiction (fun arg => h789 hm _s9 _s7 arg _s14)
  have _s16 : p 6 := Classical.byContradiction (fun arg => h776 hm _s15 arg)
  have _s17 : p 55 := Classical.byContradiction (fun arg => h833 hm arg _s16)
  have _s18 : ¬p 32 := fun arg => h650 hm _s2 _s16 arg
  have _s19 : p 121 := Classical.byContradiction (fun arg => h749 hm arg _s16 _s4)
  have _s20 : p 52 := Classical.byContradiction (fun arg => h109 hm _s17 _s11 arg _s6 _s10)
  have _s21 : ¬p 123 := fun arg => h754 hm arg _s18
  have _s22 : p 120 := Classical.byContradiction (fun arg => h761 hm _s19 _s11 arg _s13 _s21)
  have _s23 : p 18 := Classical.byContradiction (fun arg => h83 hm _s20 arg)
  have _s24 : p 4 := Classical.byContradiction (fun arg => h744 hm _s22 arg)
  exact h167 hm _s3 _s24 _s23

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,124,-129] := by
  intro v0 v1 v2
  have _s0 : ¬p 110 := fun arg => h984 hm arg
  have _s1 : ¬p 8 := fun arg => h1030 hm arg v2
  have _s2 : ¬p 122 := fun arg => h750 hm arg _s1
  have _s3 : ¬p 44 := fun arg => h37 hm arg _s1
  have _s4 : p 36 := Classical.byContradiction (fun arg => h801 hm v2 arg)
  have _s5 : ¬p 2 := fun arg => h644 hm _s0 arg _s4
  have _s6 : ¬p 41 := fun arg => h28 hm arg _s5
  have _s7 : ¬p 43 := fun arg => h34 hm arg v0
  have _s8 : ¬p 121 := fun arg => h747 hm arg v0
  have _s9 : p 42 := Classical.byContradiction (fun arg => h820 hm _s6 arg _s7 _s3)
  have _s10 : p 4 := Classical.byContradiction (fun arg => h31 hm _s9 arg)
  have _s11 : ¬p 5 := fun arg => h32 hm _s9 arg
  have _s12 : p 120 := Classical.byContradiction (fun arg => h1010 hm arg _s10)
  exact h756 hm _s12 _s11 _s8 _s2 v1

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,127,-129] := by
  intro v0 v1 v2
  have _s0 : ¬p 110 := fun arg => h984 hm arg
  have _s1 : ¬p 64 := fun arg => h865 hm arg
  have _s2 : ¬p 8 := fun arg => h1030 hm arg v2
  have _s3 : ¬p 125 := fun arg => h779 hm arg _s2
  have _s4 : ¬p 44 := fun arg => h37 hm arg _s2
  have _s5 : p 36 := Classical.byContradiction (fun arg => h801 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h644 hm _s0 arg _s5
  have _s7 : ¬p 50 := fun arg => h64 hm arg _s6
  have _s8 : ¬p 41 := fun arg => h28 hm arg _s6
  have _s9 : ¬p 16 := fun arg => h170 hm _s1 v0 arg
  have _s10 : p 121 := Classical.byContradiction (fun arg => h749 hm arg v0 _s5)
  have _s11 : p 124 := Classical.byContradiction (fun arg => h1018 hm arg v0)
  have _s12 : ¬p 49 := fun arg => h62 hm arg _s9
  have _s13 : ¬p 5 := fun arg => h1012 hm arg _s10
  have _s14 : p 7 := Classical.byContradiction (fun arg => h785 hm _s11 arg _s3 v1)
  have _s15 : ¬p 51 := fun arg => h78 hm arg _s13 _s12 _s7
  have _s16 : ¬p 43 := fun arg => h35 hm arg _s14
  have _s17 : ¬p 4 := fun arg => h827 hm _s15 arg
  have _s18 : p 42 := Classical.byContradiction (fun arg => h820 hm _s8 arg _s16 _s4)
  exact h31 hm _s18 _s17

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,-129] := by
  intro v0 v1
  have _s0 : ¬p 110 := fun arg => h984 hm arg
  have _s1 : ¬p 8 := fun arg => h1030 hm arg v1
  have _s2 : ¬p 127 := fun arg => h797 hm arg _s1
  have _s3 : p 37 := Classical.byContradiction (fun arg => h807 hm v1 arg _s2)
  have _s4 : ¬p 105 := fun arg => h973 hm _s3 arg
  have _s5 : ¬p 44 := fun arg => h37 hm arg _s1
  have _s6 : p 36 := Classical.byContradiction (fun arg => h801 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h644 hm _s0 arg _s6
  have _s8 : ¬p 41 := fun arg => h28 hm arg _s7
  have _s9 : ¬p 43 := fun arg => h34 hm arg v0
  have _s10 : p 123 := Classical.byContradiction (fun arg => h1031 hm v0 arg v1)
  have _s11 : p 42 := Classical.byContradiction (fun arg => h820 hm _s8 arg _s9 _s5)
  have _s12 : p 32 := Classical.byContradiction (fun arg => h754 hm _s10 arg)
  have _s13 : p 4 := Classical.byContradiction (fun arg => h31 hm _s11 arg)
  exact h587 hm _s4 _s13 _s12

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129] := by
  intro v0
  have _s0 : ¬p 112 := fun arg => h986 hm arg
  have _s1 : ¬p 111 := fun arg => h985 hm arg
  have _s2 : p 36 := Classical.byContradiction (fun arg => h801 hm v0 arg)
  have _s3 : ¬p 8 := fun arg => h1030 hm arg v0
  have _s4 : ¬p 122 := fun arg => h750 hm arg _s3
  have _s5 : p 6 := Classical.byContradiction (fun arg => h1033 hm arg v0)
  have _s6 : ¬p 32 := fun arg => h650 hm _s0 _s5 arg
  have _s7 : p 121 := Classical.byContradiction (fun arg => h749 hm arg _s5 _s2)
  have _s8 : p 126 := Classical.byContradiction (fun arg => h1032 hm _s5 arg v0)
  have _s9 : ¬p 123 := fun arg => h754 hm arg _s6
  have _s10 : p 34 := Classical.byContradiction (fun arg => h783 hm _s8 arg)
  have _s11 : ¬p 7 := fun arg => h1021 hm arg _s8
  have _s12 : ¬p 4 := fun arg => h647 hm _s1 arg _s10
  have _s13 : p 120 := Classical.byContradiction (fun arg => h761 hm _s7 _s11 arg _s4 _s9)
  exact h744 hm _s13 _s12

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 128 := fun arg => h1034 hm arg
  exact h1025 hm _s0 v0

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1035 hm arg
  exact h21 hm v0 _s0

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1035 hm arg
  exact h580 hm v0 _s0

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1035 hm arg
  exact h703 hm v0 _s0

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1035 hm arg
  exact h748 hm v0 _s0

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1035 hm arg
  exact h780 hm v0 _s0

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [8,5,-7] := by
  intro v0 v1 v2
  have _s0 : ¬p 64 := fun arg => h865 hm arg
  have _s1 : ¬p 112 := fun arg => h986 hm arg
  have _s2 : ¬p 121 := fun arg => h1039 hm arg
  have _s3 : ¬p 125 := fun arg => h1040 hm arg
  have _s4 : ¬p 79 := fun arg => h991 hm arg
  have _s5 : ¬p 120 := fun arg => h744 hm arg v1
  have _s6 : p 124 := Classical.byContradiction (fun arg => h1018 hm arg v2)
  have _s7 : ¬p 35 := fun arg => h1022 hm arg _s6
  have _s8 : ¬p 32 := fun arg => h650 hm _s1 v2 arg
  have _s9 : ¬p 123 := fun arg => h754 hm arg _s8
  have _s10 : ¬p 122 := fun arg => h767 hm arg _s7 _s5 _s2 _s9
  have _s11 : ¬p 81 := fun arg => h345 hm arg v1
  have _s12 : ¬p 54 := fun arg => h88 hm arg v1
  have _s13 : ¬p 51 := fun arg => h67 hm arg v1
  have _s14 : ¬p 16 := fun arg => h170 hm _s0 v2 arg
  have _s15 : ¬p 53 := fun arg => h86 hm arg _s14
  have _s16 : ¬p 49 := fun arg => h62 hm arg _s14
  have _s17 : p 55 := Classical.byContradiction (fun arg => h833 hm arg v2)
  have _s18 : ¬p 19 := fun arg => h836 hm arg _s17
  have _s19 : p 126 := Classical.byContradiction (fun arg => h785 hm _s6 v0 _s3 arg)
  have _s20 : p 52 := Classical.byContradiction (fun arg => h109 hm _s17 v0 arg _s15 _s12)
  have _s21 : p 34 := Classical.byContradiction (fun arg => h783 hm _s19 arg)
  have _s22 : p 18 := Classical.byContradiction (fun arg => h83 hm _s20 arg)
  have _s23 : ¬p 8 := fun arg => h752 hm _s10 arg _s21
  have _s24 : p 117 := Classical.byContradiction (fun arg => h707 hm arg v2 _s21)
  have _s25 : p 84 := Classical.byContradiction (fun arg => h907 hm arg _s22)
  have _s26 : ¬p 83 := fun arg => h351 hm arg _s23
  have _s27 : ¬p 3 := fun arg => h1003 hm arg _s24
  have _s28 : p 80 := Classical.byContradiction (fun arg => h919 hm _s25 _s18 _s4 arg _s11 _s26)
  have _s29 : ¬p 50 := fun arg => h74 hm arg _s27 _s16 _s13
  have _s30 : p 2 := Classical.byContradiction (fun arg => h342 hm _s28 arg)
  have _s31 : ¬p 14 := fun arg => h66 hm _s29 _s30 arg
  have _s32 : p 48 := Classical.byContradiction (fun arg => h823 hm arg _s30)
  have _s33 : ¬p 47 := fun arg => h50 hm arg _s31
  exact h58 hm _s32 _s27 _s33

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,52,50] := by
  intro v0 v1 v2
  have _s0 : p 2 := Classical.byContradiction (fun arg => h28 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h29 hm v0 arg
  have _s2 : p 48 := Classical.byContradiction (fun arg => h823 hm arg _s0)
  have _s3 : ¬p 50 := fun arg => h74 hm arg _s1 v2 v1
  have _s4 : p 47 := Classical.byContradiction (fun arg => h58 hm _s2 _s1 arg)
  have _s5 : ¬p 14 := fun arg => h66 hm _s3 _s0 arg
  exact h50 hm _s4 _s5

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 128 := fun arg => h1034 hm arg
  have _s1 : p 8 := Classical.byContradiction (fun arg => h37 hm v0 arg)
  have _s2 : ¬p 9 := fun arg => h38 hm v0 arg
  have _s3 : p 127 := Classical.byContradiction (fun arg => h1024 hm arg _s1)
  exact h803 hm _s3 _s2 _s0

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,-7] := by
  intro v0 v1
  have _s0 : ¬p 64 := fun arg => h865 hm arg
  have _s1 : ¬p 44 := fun arg => h1043 hm arg
  have _s2 : ¬p 16 := fun arg => h170 hm _s0 v1 arg
  have _s3 : ¬p 49 := fun arg => h62 hm arg _s2
  have _s4 : ¬p 42 := fun arg => h31 hm arg v0
  have _s5 : ¬p 51 := fun arg => h67 hm arg v0
  have _s6 : p 7 := Classical.byContradiction (fun arg => h1041 hm arg v0 v1)
  have _s7 : ¬p 41 := fun arg => h1042 hm arg _s5 _s3
  have _s8 : ¬p 43 := fun arg => h35 hm arg _s6
  exact h820 hm _s7 _s4 _s8 _s1

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : ¬p 112 := fun arg => h986 hm arg
  have _s1 : ¬p 111 := fun arg => h985 hm arg
  have _s2 : ¬p 121 := fun arg => h1039 hm arg
  have _s3 : ¬p 125 := fun arg => h1040 hm arg
  have _s4 : ¬p 44 := fun arg => h1043 hm arg
  have _s5 : ¬p 32 := fun arg => h650 hm _s0 v0 arg
  have _s6 : p 124 := Classical.byContradiction (fun arg => h1018 hm arg v0)
  have _s7 : ¬p 123 := fun arg => h754 hm arg _s5
  have _s8 : p 4 := Classical.byContradiction (fun arg => h1044 hm arg v0)
  have _s9 : ¬p 34 := fun arg => h647 hm _s1 _s8 arg
  have _s10 : p 120 := Classical.byContradiction (fun arg => h1010 hm arg _s8)
  have _s11 : ¬p 122 := fun arg => h751 hm arg _s9
  have _s12 : ¬p 126 := fun arg => h783 hm arg _s9
  have _s13 : p 5 := Classical.byContradiction (fun arg => h756 hm _s10 arg _s2 _s11 _s7)
  have _s14 : p 7 := Classical.byContradiction (fun arg => h785 hm _s6 arg _s3 _s12)
  have _s15 : ¬p 42 := fun arg => h32 hm arg _s13
  have _s16 : ¬p 43 := fun arg => h35 hm arg _s14
  have _s17 : ¬p 54 := fun arg => h839 hm _s14 arg
  have _s18 : p 41 := Classical.byContradiction (fun arg => h820 hm arg _s15 _s16 _s4)
  have _s19 : ¬p 14 := fun arg => h90 hm _s17 _s8 arg
  have _s20 : p 2 := Classical.byContradiction (fun arg => h28 hm _s18 arg)
  have _s21 : ¬p 3 := fun arg => h29 hm _s18 arg
  have _s22 : ¬p 47 := fun arg => h50 hm arg _s19
  have _s23 : p 48 := Classical.byContradiction (fun arg => h823 hm arg _s20)
  exact h58 hm _s23 _s21 _s22

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h4 hm v0 _s0

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h34 hm v0 _s0

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h91 hm v0 _s0

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h123 hm v0 _s0

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h228 hm v0 _s0

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h288 hm v0 _s0

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h408 hm v0 _s0

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h468 hm v0 _s0

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h588 hm v0 _s0

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h705 hm v0 _s0

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1045 hm arg
  exact h776 hm v0 _s0

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-5] := by
  intro v0 v1
  have _s0 : ¬p 43 := fun arg => h1047 hm arg
  have _s1 : ¬p 44 := fun arg => h1043 hm arg
  have _s2 : p 5 := Classical.byContradiction (fun arg => h33 hm v0 v1 arg)
  have _s3 : p 41 := Classical.byContradiction (fun arg => h820 hm arg v0 _s0 _s1)
  have _s4 : ¬p 50 := fun arg => h831 hm _s2 arg
  have _s5 : p 2 := Classical.byContradiction (fun arg => h28 hm _s3 arg)
  have _s6 : ¬p 3 := fun arg => h29 hm _s3 arg
  have _s7 : p 48 := Classical.byContradiction (fun arg => h823 hm arg _s5)
  have _s8 : ¬p 14 := fun arg => h66 hm _s4 _s5 arg
  have _s9 : p 47 := Classical.byContradiction (fun arg => h58 hm _s7 _s6 arg)
  exact h50 hm _s9 _s8

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-5] := by
  intro v0 v1
  have _s0 : ¬p 63 := fun arg => h864 hm arg
  have _s1 : ¬p 55 := fun arg => h1048 hm arg
  have _s2 : p 42 := Classical.byContradiction (fun arg => h1057 hm arg v1)
  have _s3 : ¬p 5 := fun arg => h32 hm _s2 arg
  have _s4 : ¬p 18 := fun arg => h167 hm _s0 v1 arg
  have _s5 : ¬p 52 := fun arg => h83 hm arg _s4
  have _s6 : p 51 := Classical.byContradiction (fun arg => h827 hm arg v1)
  have _s7 : ¬p 16 := fun arg => h826 hm v0 arg
  have _s8 : ¬p 53 := fun arg => h86 hm arg _s7
  have _s9 : p 50 := Classical.byContradiction (fun arg => h78 hm _s6 _s3 v0 arg)
  have _s10 : ¬p 54 := fun arg => h104 hm arg _s3 _s5 _s8 _s1
  have _s11 : p 14 := Classical.byContradiction (fun arg => h65 hm _s9 arg)
  exact h90 hm _s10 v1 _s11

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5] := by
  intro v0
  have _s0 : ¬p 63 := fun arg => h864 hm arg
  have _s1 : ¬p 111 := fun arg => h985 hm arg
  have _s2 : ¬p 121 := fun arg => h1039 hm arg
  have _s3 : ¬p 44 := fun arg => h1043 hm arg
  have _s4 : ¬p 59 := fun arg => h1049 hm arg
  have _s5 : ¬p 94 := fun arg => h1053 hm arg
  have _s6 : ¬p 93 := fun arg => h993 hm arg
  have _s7 : ¬p 62 := fun arg => h863 hm arg
  have _s8 : p 51 := Classical.byContradiction (fun arg => h827 hm arg v0)
  have _s9 : ¬p 18 := fun arg => h167 hm _s0 v0 arg
  have _s10 : ¬p 34 := fun arg => h647 hm _s1 v0 arg
  have _s11 : p 120 := Classical.byContradiction (fun arg => h1010 hm arg v0)
  have _s12 : ¬p 17 := fun arg => h829 hm arg _s8
  have _s13 : ¬p 57 := fun arg => h118 hm arg _s9
  have _s14 : ¬p 122 := fun arg => h751 hm arg _s10
  have _s15 : ¬p 33 := fun arg => h1015 hm arg _s11
  have _s16 : p 42 := Classical.byContradiction (fun arg => h1057 hm arg v0)
  have _s17 : ¬p 5 := fun arg => h32 hm _s16 arg
  have _s18 : p 123 := Classical.byContradiction (fun arg => h756 hm _s11 _s17 _s2 _s14 arg)
  have _s19 : p 32 := Classical.byContradiction (fun arg => h754 hm _s18 arg)
  have _s20 : p 49 := Classical.byContradiction (fun arg => h1058 hm arg v0)
  have _s21 : p 91 := Classical.byContradiction (fun arg => h943 hm arg _s19)
  have _s22 : p 16 := Classical.byContradiction (fun arg => h62 hm _s20 arg)
  have _s23 : p 58 := Classical.byContradiction (fun arg => h122 hm arg v0 _s22)
  have _s24 : ¬p 9 := fun arg => h848 hm arg _s23
  have _s25 : ¬p 8 := fun arg => h39 hm _s3 arg _s24
  have _s26 : ¬p 60 := fun arg => h126 hm arg _s25
  have _s27 : ¬p 95 := fun arg => h471 hm arg _s25
  have _s28 : p 56 := Classical.byContradiction (fun arg => h142 hm _s23 _s12 arg _s13 _s4 _s26)
  have _s29 : p 92 := Classical.byContradiction (fun arg => h945 hm _s21 _s15 arg _s6 _s5 _s27)
  have _s30 : p 20 := Classical.byContradiction (fun arg => h115 hm _s28 arg)
  have _s31 : p 2 := Classical.byContradiction (fun arg => h462 hm _s29 arg)
  exact h164 hm _s7 _s31 _s30

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h3 hm v0 _s0

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h31 hm v0 _s0

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h67 hm v0 _s0

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h88 hm v0 _s0

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h120 hm v0 _s0

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h225 hm v0 _s0

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h345 hm v0 _s0

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h405 hm v0 _s0

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h525 hm v0 _s0

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h585 hm v0 _s0

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : ¬p 4 := fun arg => h1059 hm arg
  exact h744 hm v0 _s0

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1061 hm arg
  have _s1 : ¬p 43 := fun arg => h1047 hm arg
  have _s2 : ¬p 44 := fun arg => h1043 hm arg
  exact h820 hm v0 _s0 _s1 _s2

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h1071 hm arg)
  exact h28 hm _s0 v0

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h1071 hm arg)
  exact h29 hm _s0 v0

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h1071 hm arg)
  have _s1 : ¬p 51 := fun arg => h1062 hm arg
  exact h1042 hm _s0 _s1 v0

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1072 hm arg)
  exact h823 hm v0 _s0

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1072 hm arg)
  have _s1 : ¬p 62 := fun arg => h863 hm arg
  exact h164 hm _s1 _s0 v0

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1072 hm arg)
  exact h1000 hm v0 _s0

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 49 := Classical.byContradiction (fun arg => h1074 hm arg)
  exact h62 hm _s0 v0

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h1075 hm arg)
  exact h824 hm v0 _s0

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 48 := Classical.byContradiction (fun arg => h1075 hm arg)
  have _s1 : ¬p 3 := fun arg => h1073 hm arg
  exact h58 hm _s0 _s1 v0

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1076 hm arg
  exact h13 hm v0 _s0

private theorem h1082 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1076 hm arg
  exact h115 hm v0 _s0

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1076 hm arg
  exact h352 hm v0 _s0

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1076 hm arg
  exact h415 hm v0 _s0

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 115 := Classical.byContradiction (fun arg => h1077 hm arg)
  exact h1006 hm v0 _s0

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1078 hm arg)
  exact h888 hm v0 _s0

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1078 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1072 hm arg)
  exact h87 hm v0 _s1 _s0

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 47 := Classical.byContradiction (fun arg => h1080 hm arg)
  exact h50 hm _s0 v0

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 90 := fun arg => h1084 hm arg
  have _s1 : ¬p 86 := fun arg => h992 hm arg
  have _s2 : ¬p 31 := fun arg => h1085 hm arg
  have _s3 : ¬p 87 := fun arg => h1067 hm arg
  have _s4 : ¬p 88 := fun arg => h1052 hm arg
  exact h927 hm v0 _s2 _s1 _s3 _s4 _s0

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 78 := Classical.byContradiction (fun arg => h1086 hm arg)
  exact h893 hm v0 _s0

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 53 := Classical.byContradiction (fun arg => h1087 hm arg)
  exact h834 hm v0 _s0

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 53 := Classical.byContradiction (fun arg => h1087 hm arg)
  have _s1 : ¬p 3 := fun arg => h1073 hm arg
  have _s2 : ¬p 54 := fun arg => h1063 hm arg
  have _s3 : ¬p 55 := fun arg => h1048 hm arg
  exact h99 hm _s0 _s1 v0 _s2 _s3

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1088 hm arg)
  have _s1 : ¬p 65 := fun arg => h866 hm arg
  exact h173 hm _s1 v0 _s0

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1088 hm arg)
  exact h869 hm v0 _s0

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1088 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1072 hm arg)
  exact h66 hm v0 _s1 _s0

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 85 := fun arg => h1089 hm arg
  exact h924 hm _s0 v0

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 52 := Classical.byContradiction (fun arg => h1092 hm arg)
  exact h83 hm _s0 v0

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1093 hm arg
  exact h5 hm v0 _s0

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1093 hm arg
  exact h126 hm v0 _s0

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1093 hm arg
  exact h231 hm v0 _s0

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1093 hm arg
  exact h291 hm v0 _s0

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1093 hm arg
  exact h471 hm v0 _s0

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1093 hm arg
  exact h531 hm v0 _s0

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1093 hm arg
  exact h708 hm v0 _s0

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1093 hm arg
  exact h750 hm v0 _s0

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1093 hm arg
  exact h797 hm v0 _s0

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 72 := Classical.byContradiction (fun arg => h1094 hm arg)
  exact h874 hm v0 _s0

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68] := by
  intro v0
  have _s0 : p 72 := Classical.byContradiction (fun arg => h1094 hm arg)
  have _s1 : ¬p 15 := fun arg => h1079 hm arg
  have _s2 : ¬p 69 := fun arg => h1065 hm arg
  have _s3 : ¬p 70 := fun arg => h1050 hm arg
  have _s4 : ¬p 71 := fun arg => h1100 hm arg
  exact h881 hm _s0 _s1 v0 _s2 _s3 _s4

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 50 := Classical.byContradiction (fun arg => h1095 hm arg)
  exact h828 hm v0 _s0

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1096 hm arg
  exact h463 hm v0 _s0

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1096 hm arg
  exact h712 hm v0 _s0

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1097 hm arg)
  exact h907 hm v0 _s0

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1097 hm arg)
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1072 hm arg)
  exact h119 hm v0 _s1 _s0

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 57 := Classical.byContradiction (fun arg => h1113 hm arg)
  have _s1 : ¬p 60 := fun arg => h1099 hm arg
  have _s2 : ¬p 3 := fun arg => h1073 hm arg
  have _s3 : ¬p 58 := fun arg => h1064 hm arg
  have _s4 : ¬p 59 := fun arg => h1049 hm arg
  have _s5 : ¬p 56 := fun arg => h1082 hm arg
  exact h135 hm _s0 _s2 _s5 _s3 _s4 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1114 hm)

theorem decoded : (numeric data).relabel (decode 5 13) = specification 5 13 [] := by rfl

theorem covered : (specification 5 13 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 5 13) unsat

#print axioms covered

end Green28R06.Pair05x13

