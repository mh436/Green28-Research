import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair06x12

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
   [16],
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
   [-47,13],
   [-47,-14],
   [47,-13,14],
   [41,42,43,44,45,46,47],
   [-48,1],
   [-48,15]]

private def chunk2 : List (List Int) :=
  [[48,-1,-15],
   [-48,2],
   [-48,16],
   [-49,1],
   [-49,17],
   [49,-1,-17],
   [-50,3],
   [-50,15],
   [50,-3,-15],
   [-49,2,50],
   [-49,18,50],
   [-2,-18,-50],
   [-50,4,49],
   [-50,16,49],
   [-4,-16,-49],
   [-51,1],
   [-51,19],
   [51,-1,-19],
   [-52,3],
   [-52,17],
   [52,-3,-17],
   [-53,5],
   [-53,15],
   [53,-5,-15]]

private def chunk3 : List (List Int) :=
  [[-51,2,52,53],
   [-51,20,52,53],
   [-2,-20,-52],
   [-2,-20,-53],
   [-52,4,51,53],
   [-52,18,51,53],
   [-4,-18,-51],
   [-4,-18,-53],
   [-53,6,51,52],
   [-53,16,51,52],
   [-6,-16,-51],
   [-6,-16,-52],
   [-54,1],
   [-54,21],
   [54,-1,-21],
   [-55,3],
   [-55,19],
   [55,-3,-19],
   [-56,5],
   [-56,17],
   [56,-5,-17],
   [-57,7],
   [-57,15],
   [57,-7,-15]]

private def chunk4 : List (List Int) :=
  [[-54,2,55,56,57],
   [-54,22,55,56,57],
   [-2,-22,-55],
   [-2,-22,-56],
   [-2,-22,-57],
   [-55,4,54,56,57],
   [-55,20,54,56,57],
   [-4,-20,-54],
   [-4,-20,-56],
   [-4,-20,-57],
   [-56,6,54,55,57],
   [-56,18,54,55,57],
   [-6,-18,-54],
   [-6,-18,-55],
   [-6,-18,-57],
   [-57,8,54,55,56],
   [-57,16,54,55,56],
   [-8,-16,-54],
   [-8,-16,-55],
   [-8,-16,-56],
   [-58,1],
   [-58,23],
   [58,-1,-23],
   [-59,3]]

private def chunk5 : List (List Int) :=
  [[-59,21],
   [59,-3,-21],
   [-60,5],
   [-60,19],
   [60,-5,-19],
   [-61,7],
   [-61,17],
   [61,-7,-17],
   [-62,9],
   [-62,15],
   [62,-9,-15],
   [-58,2,59,60,61,62],
   [-58,24,59,60,61,62],
   [-2,-24,-59],
   [-2,-24,-60],
   [-2,-24,-61],
   [-2,-24,-62],
   [-59,4,58,60,61,62],
   [-59,22,58,60,61,62],
   [-4,-22,-58],
   [-4,-22,-60],
   [-4,-22,-61],
   [-4,-22,-62],
   [-60,6,58,59,61,62]]

private def chunk6 : List (List Int) :=
  [[-60,20,58,59,61,62],
   [-6,-20,-58],
   [-6,-20,-59],
   [-6,-20,-61],
   [-6,-20,-62],
   [-61,8,58,59,60,62],
   [-61,18,58,59,60,62],
   [-8,-18,-58],
   [-8,-18,-59],
   [-8,-18,-60],
   [-8,-18,-62],
   [-62,10,58,59,60,61],
   [-62,16,58,59,60,61],
   [-10,-16,-58],
   [-10,-16,-59],
   [-10,-16,-60],
   [-10,-16,-61],
   [-63,1],
   [-63,25],
   [63,-1,-25],
   [-64,3],
   [-64,23],
   [64,-3,-23],
   [-65,5]]

private def chunk7 : List (List Int) :=
  [[-65,21],
   [65,-5,-21],
   [-66,7],
   [-66,19],
   [66,-7,-19],
   [-67,9],
   [-67,17],
   [67,-9,-17],
   [-68,11],
   [-68,15],
   [68,-11,-15],
   [-63,2,64,65,66,67,68],
   [-63,26,64,65,66,67,68],
   [-2,-26,-64],
   [-2,-26,-65],
   [-2,-26,-66],
   [-2,-26,-67],
   [-2,-26,-68],
   [-64,4,63,65,66,67,68],
   [-64,24,63,65,66,67,68],
   [-4,-24,-63],
   [-4,-24,-65],
   [-4,-24,-66],
   [-4,-24,-67]]

private def chunk8 : List (List Int) :=
  [[-4,-24,-68],
   [-65,6,63,64,66,67,68],
   [-65,22,63,64,66,67,68],
   [-6,-22,-63],
   [-6,-22,-64],
   [-6,-22,-66],
   [-6,-22,-67],
   [-6,-22,-68],
   [-66,8,63,64,65,67,68],
   [-66,20,63,64,65,67,68],
   [-8,-20,-63],
   [-8,-20,-64],
   [-8,-20,-65],
   [-8,-20,-67],
   [-8,-20,-68],
   [-67,10,63,64,65,66,68],
   [-67,18,63,64,65,66,68],
   [-10,-18,-63],
   [-10,-18,-64],
   [-10,-18,-65],
   [-10,-18,-66],
   [-10,-18,-68],
   [-68,12,63,64,65,66,67],
   [-68,16,63,64,65,66,67]]

private def chunk9 : List (List Int) :=
  [[-12,-16,-63],
   [-12,-16,-64],
   [-12,-16,-65],
   [-12,-16,-66],
   [-12,-16,-67],
   [-69,1],
   [-69,27],
   [69,-1,-27],
   [-70,3],
   [-70,25],
   [70,-3,-25],
   [-71,5],
   [-71,23],
   [71,-5,-23],
   [-72,7],
   [-72,21],
   [72,-7,-21],
   [-73,9],
   [-73,19],
   [73,-9,-19],
   [-74,11],
   [-74,17],
   [74,-11,-17],
   [-75,13]]

private def chunk10 : List (List Int) :=
  [[-75,15],
   [75,-13,-15],
   [-69,2,70,71,72,73,74,75],
   [-69,28,70,71,72,73,74,75],
   [-2,-28,-70],
   [-2,-28,-71],
   [-2,-28,-72],
   [-2,-28,-73],
   [-2,-28,-74],
   [-2,-28,-75],
   [-70,4,69,71,72,73,74,75],
   [-70,26,69,71,72,73,74,75],
   [-4,-26,-69],
   [-4,-26,-71],
   [-4,-26,-72],
   [-4,-26,-73],
   [-4,-26,-74],
   [-4,-26,-75],
   [-71,6,69,70,72,73,74,75],
   [-71,24,69,70,72,73,74,75],
   [-6,-24,-69],
   [-6,-24,-70],
   [-6,-24,-72],
   [-6,-24,-73]]

private def chunk11 : List (List Int) :=
  [[-6,-24,-74],
   [-6,-24,-75],
   [-72,8,69,70,71,73,74,75],
   [-72,22,69,70,71,73,74,75],
   [-8,-22,-69],
   [-8,-22,-70],
   [-8,-22,-71],
   [-8,-22,-73],
   [-8,-22,-74],
   [-8,-22,-75],
   [-73,10,69,70,71,72,74,75],
   [-73,20,69,70,71,72,74,75],
   [-10,-20,-69],
   [-10,-20,-70],
   [-10,-20,-71],
   [-10,-20,-72],
   [-10,-20,-74],
   [-10,-20,-75],
   [-74,12,69,70,71,72,73,75],
   [-74,18,69,70,71,72,73,75],
   [-12,-18,-69],
   [-12,-18,-70],
   [-12,-18,-71],
   [-12,-18,-72]]

private def chunk12 : List (List Int) :=
  [[-12,-18,-73],
   [-12,-18,-75],
   [-75,14,69,70,71,72,73,74],
   [-75,16,69,70,71,72,73,74],
   [-14,-16,-69],
   [-14,-16,-70],
   [-14,-16,-71],
   [-14,-16,-72],
   [-14,-16,-73],
   [-14,-16,-74],
   [-76,1],
   [-76,29],
   [76,-1,-29],
   [-77,3],
   [-77,27],
   [77,-3,-27],
   [-78,5],
   [-78,25],
   [78,-5,-25],
   [-79,7],
   [-79,23],
   [79,-7,-23],
   [-80,9],
   [-80,21]]

private def chunk13 : List (List Int) :=
  [[80,-9,-21],
   [-81,11],
   [-81,19],
   [81,-11,-19],
   [-82,13],
   [-82,17],
   [82,-13,-17],
   [-76,2,77,78,79,80,81,82],
   [-76,30,77,78,79,80,81,82],
   [-2,-30,-77],
   [-2,-30,-78],
   [-2,-30,-79],
   [-2,-30,-80],
   [-2,-30,-81],
   [-2,-30,-82],
   [-77,4,76,78,79,80,81,82],
   [-77,28,76,78,79,80,81,82],
   [-4,-28,-76],
   [-4,-28,-78],
   [-4,-28,-79],
   [-4,-28,-80],
   [-4,-28,-81],
   [-4,-28,-82],
   [-78,6,76,77,79,80,81,82]]

private def chunk14 : List (List Int) :=
  [[-78,26,76,77,79,80,81,82],
   [-6,-26,-76],
   [-6,-26,-77],
   [-6,-26,-79],
   [-6,-26,-80],
   [-6,-26,-81],
   [-6,-26,-82],
   [-79,8,76,77,78,80,81,82],
   [-79,24,76,77,78,80,81,82],
   [-8,-24,-76],
   [-8,-24,-77],
   [-8,-24,-78],
   [-8,-24,-80],
   [-8,-24,-81],
   [-8,-24,-82],
   [-80,10,76,77,78,79,81,82],
   [-80,22,76,77,78,79,81,82],
   [-10,-22,-76],
   [-10,-22,-77],
   [-10,-22,-78],
   [-10,-22,-79],
   [-10,-22,-81],
   [-10,-22,-82],
   [-81,12,76,77,78,79,80,82]]

private def chunk15 : List (List Int) :=
  [[-81,20,76,77,78,79,80,82],
   [-12,-20,-76],
   [-12,-20,-77],
   [-12,-20,-78],
   [-12,-20,-79],
   [-12,-20,-80],
   [-12,-20,-82],
   [-82,14,76,77,78,79,80,81],
   [-82,18,76,77,78,79,80,81],
   [-14,-18,-76],
   [-14,-18,-77],
   [-14,-18,-78],
   [-14,-18,-79],
   [-14,-18,-80],
   [-14,-18,-81],
   [-83,1],
   [-83,31],
   [83,-1,-31],
   [-84,3],
   [-84,29],
   [84,-3,-29],
   [-85,5],
   [-85,27],
   [85,-5,-27]]

private def chunk16 : List (List Int) :=
  [[-86,7],
   [-86,25],
   [86,-7,-25],
   [-87,9],
   [-87,23],
   [87,-9,-23],
   [-88,11],
   [-88,21],
   [88,-11,-21],
   [-89,13],
   [-89,19],
   [89,-13,-19],
   [-83,2,84,85,86,87,88,89],
   [-83,32,84,85,86,87,88,89],
   [-2,-32,-84],
   [-2,-32,-85],
   [-2,-32,-86],
   [-2,-32,-87],
   [-2,-32,-88],
   [-2,-32,-89],
   [-84,4,83,85,86,87,88,89],
   [-84,30,83,85,86,87,88,89],
   [-4,-30,-83],
   [-4,-30,-85]]

private def chunk17 : List (List Int) :=
  [[-4,-30,-86],
   [-4,-30,-87],
   [-4,-30,-88],
   [-4,-30,-89],
   [-85,6,83,84,86,87,88,89],
   [-85,28,83,84,86,87,88,89],
   [-6,-28,-83],
   [-6,-28,-84],
   [-6,-28,-86],
   [-6,-28,-87],
   [-6,-28,-88],
   [-6,-28,-89],
   [-86,8,83,84,85,87,88,89],
   [-86,26,83,84,85,87,88,89],
   [-8,-26,-83],
   [-8,-26,-84],
   [-8,-26,-85],
   [-8,-26,-87],
   [-8,-26,-88],
   [-8,-26,-89],
   [-87,10,83,84,85,86,88,89],
   [-87,24,83,84,85,86,88,89],
   [-10,-24,-83],
   [-10,-24,-84]]

private def chunk18 : List (List Int) :=
  [[-10,-24,-85],
   [-10,-24,-86],
   [-10,-24,-88],
   [-10,-24,-89],
   [-88,12,83,84,85,86,87,89],
   [-88,22,83,84,85,86,87,89],
   [-12,-22,-83],
   [-12,-22,-84],
   [-12,-22,-85],
   [-12,-22,-86],
   [-12,-22,-87],
   [-12,-22,-89],
   [-89,14,83,84,85,86,87,88],
   [-89,20,83,84,85,86,87,88],
   [-14,-20,-83],
   [-14,-20,-84],
   [-14,-20,-85],
   [-14,-20,-86],
   [-14,-20,-87],
   [-14,-20,-88],
   [-90,1],
   [-90,33],
   [90,-1,-33],
   [-91,3]]

private def chunk19 : List (List Int) :=
  [[-91,31],
   [91,-3,-31],
   [-92,5],
   [-92,29],
   [92,-5,-29],
   [-93,7],
   [-93,27],
   [93,-7,-27],
   [-94,9],
   [-94,25],
   [94,-9,-25],
   [-95,11],
   [-95,23],
   [95,-11,-23],
   [-96,13],
   [-96,21],
   [96,-13,-21],
   [-90,2,91,92,93,94,95,96],
   [-90,34,91,92,93,94,95,96],
   [-2,-34,-91],
   [-2,-34,-92],
   [-2,-34,-93],
   [-2,-34,-94],
   [-2,-34,-95]]

private def chunk20 : List (List Int) :=
  [[-2,-34,-96],
   [-91,4,90,92,93,94,95,96],
   [-91,32,90,92,93,94,95,96],
   [-4,-32,-90],
   [-4,-32,-92],
   [-4,-32,-93],
   [-4,-32,-94],
   [-4,-32,-95],
   [-4,-32,-96],
   [-92,6,90,91,93,94,95,96],
   [-92,30,90,91,93,94,95,96],
   [-6,-30,-90],
   [-6,-30,-91],
   [-6,-30,-93],
   [-6,-30,-94],
   [-6,-30,-95],
   [-6,-30,-96],
   [-93,8,90,91,92,94,95,96],
   [-93,28,90,91,92,94,95,96],
   [-8,-28,-90],
   [-8,-28,-91],
   [-8,-28,-92],
   [-8,-28,-94],
   [-8,-28,-95]]

private def chunk21 : List (List Int) :=
  [[-8,-28,-96],
   [-94,10,90,91,92,93,95,96],
   [-94,26,90,91,92,93,95,96],
   [-10,-26,-90],
   [-10,-26,-91],
   [-10,-26,-92],
   [-10,-26,-93],
   [-10,-26,-95],
   [-10,-26,-96],
   [-95,12,90,91,92,93,94,96],
   [-95,24,90,91,92,93,94,96],
   [-12,-24,-90],
   [-12,-24,-91],
   [-12,-24,-92],
   [-12,-24,-93],
   [-12,-24,-94],
   [-12,-24,-96],
   [-96,14,90,91,92,93,94,95],
   [-96,22,90,91,92,93,94,95],
   [-14,-22,-90],
   [-14,-22,-91],
   [-14,-22,-92],
   [-14,-22,-93],
   [-14,-22,-94]]

private def chunk22 : List (List Int) :=
  [[-14,-22,-95],
   [-97,1],
   [-97,35],
   [97,-1,-35],
   [-98,3],
   [-98,33],
   [98,-3,-33],
   [-99,5],
   [-99,31],
   [99,-5,-31],
   [-100,7],
   [-100,29],
   [100,-7,-29],
   [-101,9],
   [-101,27],
   [101,-9,-27],
   [-102,11],
   [-102,25],
   [102,-11,-25],
   [-103,13],
   [-103,23],
   [103,-13,-23],
   [-97,2,98,99,100,101,102,103],
   [-97,36,98,99,100,101,102,103]]

private def chunk23 : List (List Int) :=
  [[-2,-36,-98],
   [-2,-36,-99],
   [-2,-36,-100],
   [-2,-36,-101],
   [-2,-36,-102],
   [-2,-36,-103],
   [-98,4,97,99,100,101,102,103],
   [-98,34,97,99,100,101,102,103],
   [-4,-34,-97],
   [-4,-34,-99],
   [-4,-34,-100],
   [-4,-34,-101],
   [-4,-34,-102],
   [-4,-34,-103],
   [-99,6,97,98,100,101,102,103],
   [-99,32,97,98,100,101,102,103],
   [-6,-32,-97],
   [-6,-32,-98],
   [-6,-32,-100],
   [-6,-32,-101],
   [-6,-32,-102],
   [-6,-32,-103],
   [-100,8,97,98,99,101,102,103],
   [-100,30,97,98,99,101,102,103]]

private def chunk24 : List (List Int) :=
  [[-8,-30,-97],
   [-8,-30,-98],
   [-8,-30,-99],
   [-8,-30,-101],
   [-8,-30,-102],
   [-8,-30,-103],
   [-101,10,97,98,99,100,102,103],
   [-101,28,97,98,99,100,102,103],
   [-10,-28,-97],
   [-10,-28,-98],
   [-10,-28,-99],
   [-10,-28,-100],
   [-10,-28,-102],
   [-10,-28,-103],
   [-102,12,97,98,99,100,101,103],
   [-102,26,97,98,99,100,101,103],
   [-12,-26,-97],
   [-12,-26,-98],
   [-12,-26,-99],
   [-12,-26,-100],
   [-12,-26,-101],
   [-12,-26,-103],
   [-103,14,97,98,99,100,101,102],
   [-103,24,97,98,99,100,101,102]]

private def chunk25 : List (List Int) :=
  [[-14,-24,-97],
   [-14,-24,-98],
   [-14,-24,-99],
   [-14,-24,-100],
   [-14,-24,-101],
   [-14,-24,-102],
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
   [109,-11,-27]]

private def chunk26 : List (List Int) :=
  [[-110,13],
   [-110,25],
   [110,-13,-25],
   [-104,2,105,106,107,108,109,110],
   [-104,38,105,106,107,108,109,110],
   [-2,-38,-105],
   [-2,-38,-106],
   [-2,-38,-107],
   [-2,-38,-108],
   [-2,-38,-109],
   [-2,-38,-110],
   [-105,4,104,106,107,108,109,110],
   [-105,36,104,106,107,108,109,110],
   [-4,-36,-104],
   [-4,-36,-106],
   [-4,-36,-107],
   [-4,-36,-108],
   [-4,-36,-109],
   [-4,-36,-110],
   [-106,6,104,105,107,108,109,110],
   [-106,34,104,105,107,108,109,110],
   [-6,-34,-104],
   [-6,-34,-105],
   [-6,-34,-107]]

private def chunk27 : List (List Int) :=
  [[-6,-34,-108],
   [-6,-34,-109],
   [-6,-34,-110],
   [-107,8,104,105,106,108,109,110],
   [-107,32,104,105,106,108,109,110],
   [-8,-32,-104],
   [-8,-32,-105],
   [-8,-32,-106],
   [-8,-32,-108],
   [-8,-32,-109],
   [-8,-32,-110],
   [-108,10,104,105,106,107,109,110],
   [-108,30,104,105,106,107,109,110],
   [-10,-30,-104],
   [-10,-30,-105],
   [-10,-30,-106],
   [-10,-30,-107],
   [-10,-30,-109],
   [-10,-30,-110],
   [-109,12,104,105,106,107,108,110],
   [-109,28,104,105,106,107,108,110],
   [-12,-28,-104],
   [-12,-28,-105],
   [-12,-28,-106]]

private def chunk28 : List (List Int) :=
  [[-12,-28,-107],
   [-12,-28,-108],
   [-12,-28,-110],
   [-110,14,104,105,106,107,108,109],
   [-110,26,104,105,106,107,108,109],
   [-14,-26,-104],
   [-14,-26,-105],
   [-14,-26,-106],
   [-14,-26,-107],
   [-14,-26,-108],
   [-14,-26,-109],
   [-111,1],
   [-111,39],
   [111,-1,-39],
   [-112,3],
   [-112,37],
   [112,-3,-37],
   [-113,5],
   [-113,35],
   [113,-5,-35],
   [-114,7],
   [-114,33],
   [114,-7,-33],
   [-115,9]]

private def chunk29 : List (List Int) :=
  [[-115,31],
   [115,-9,-31],
   [-116,11],
   [-116,29],
   [116,-11,-29],
   [-117,13],
   [-117,27],
   [117,-13,-27],
   [-111,2,112,113,114,115,116,117],
   [-111,40,112,113,114,115,116,117],
   [-2,-40,-112],
   [-2,-40,-113],
   [-2,-40,-114],
   [-2,-40,-115],
   [-2,-40,-116],
   [-2,-40,-117],
   [-112,4,111,113,114,115,116,117],
   [-112,38,111,113,114,115,116,117],
   [-4,-38,-111],
   [-4,-38,-113],
   [-4,-38,-114],
   [-4,-38,-115],
   [-4,-38,-116],
   [-4,-38,-117]]

private def chunk30 : List (List Int) :=
  [[-113,6,111,112,114,115,116,117],
   [-113,36,111,112,114,115,116,117],
   [-6,-36,-111],
   [-6,-36,-112],
   [-6,-36,-114],
   [-6,-36,-115],
   [-6,-36,-116],
   [-6,-36,-117],
   [-114,8,111,112,113,115,116,117],
   [-114,34,111,112,113,115,116,117],
   [-8,-34,-111],
   [-8,-34,-112],
   [-8,-34,-113],
   [-8,-34,-115],
   [-8,-34,-116],
   [-8,-34,-117],
   [-115,10,111,112,113,114,116,117],
   [-115,32,111,112,113,114,116,117],
   [-10,-32,-111],
   [-10,-32,-112],
   [-10,-32,-113],
   [-10,-32,-114],
   [-10,-32,-116],
   [-10,-32,-117]]

private def chunk31 : List (List Int) :=
  [[-116,12,111,112,113,114,115,117],
   [-116,30,111,112,113,114,115,117],
   [-12,-30,-111],
   [-12,-30,-112],
   [-12,-30,-113],
   [-12,-30,-114],
   [-12,-30,-115],
   [-12,-30,-117],
   [-117,14,111,112,113,114,115,116],
   [-117,28,111,112,113,114,115,116],
   [-14,-28,-111],
   [-14,-28,-112],
   [-14,-28,-113],
   [-14,-28,-114],
   [-14,-28,-115],
   [-14,-28,-116],
   [-118,3],
   [-118,39],
   [118,-3,-39],
   [-119,5],
   [-119,37],
   [119,-5,-37],
   [-120,7],
   [-120,35]]

private def chunk32 : List (List Int) :=
  [[120,-7,-35],
   [-121,9],
   [-121,33],
   [121,-9,-33],
   [-122,11],
   [-122,31],
   [122,-11,-31],
   [-123,13],
   [-123,29],
   [123,-13,-29],
   [-118,4,119,120,121,122,123],
   [-118,40,119,120,121,122,123],
   [-4,-40,-119],
   [-4,-40,-120],
   [-4,-40,-121],
   [-4,-40,-122],
   [-4,-40,-123],
   [-119,6,118,120,121,122,123],
   [-119,38,118,120,121,122,123],
   [-6,-38,-118],
   [-6,-38,-120],
   [-6,-38,-121],
   [-6,-38,-122],
   [-6,-38,-123]]

private def chunk33 : List (List Int) :=
  [[-120,8,118,119,121,122,123],
   [-120,36,118,119,121,122,123],
   [-8,-36,-118],
   [-8,-36,-119],
   [-8,-36,-121],
   [-8,-36,-122],
   [-8,-36,-123],
   [-121,10,118,119,120,122,123],
   [-121,34,118,119,120,122,123],
   [-10,-34,-118],
   [-10,-34,-119],
   [-10,-34,-120],
   [-10,-34,-122],
   [-10,-34,-123],
   [-122,12,118,119,120,121,123],
   [-122,32,118,119,120,121,123],
   [-12,-32,-118],
   [-12,-32,-119],
   [-12,-32,-120],
   [-12,-32,-121],
   [-12,-32,-123],
   [-123,14,118,119,120,121,122],
   [-123,30,118,119,120,121,122],
   [-14,-30,-118]]

private def chunk34 : List (List Int) :=
  [[-14,-30,-119],
   [-14,-30,-120],
   [-14,-30,-121],
   [-14,-30,-122],
   [-124,5],
   [-124,39],
   [124,-5,-39],
   [-125,7],
   [-125,37],
   [125,-7,-37],
   [-126,9],
   [-126,35],
   [126,-9,-35],
   [-127,11],
   [-127,33],
   [127,-11,-33],
   [-128,13],
   [-128,31],
   [128,-13,-31],
   [-124,6,125,126,127,128],
   [-124,40,125,126,127,128],
   [-6,-40,-125],
   [-6,-40,-126],
   [-6,-40,-127]]

private def chunk35 : List (List Int) :=
  [[-6,-40,-128],
   [-125,8,124,126,127,128],
   [-125,38,124,126,127,128],
   [-8,-38,-124],
   [-8,-38,-126],
   [-8,-38,-127],
   [-8,-38,-128],
   [-126,10,124,125,127,128],
   [-126,36,124,125,127,128],
   [-10,-36,-124],
   [-10,-36,-125],
   [-10,-36,-127],
   [-10,-36,-128],
   [-127,12,124,125,126,128],
   [-127,34,124,125,126,128],
   [-12,-34,-124],
   [-12,-34,-125],
   [-12,-34,-126],
   [-12,-34,-128],
   [-128,14,124,125,126,127],
   [-128,32,124,125,126,127],
   [-14,-32,-124],
   [-14,-32,-125],
   [-14,-32,-126]]

private def chunk36 : List (List Int) :=
  [[-14,-32,-127],
   [-129,7],
   [-129,39],
   [129,-7,-39],
   [-130,9],
   [-130,37],
   [130,-9,-37],
   [-131,11],
   [-131,35],
   [131,-11,-35],
   [-132,13],
   [-132,33],
   [132,-13,-33],
   [-129,8,130,131,132],
   [-129,40,130,131,132],
   [-8,-40,-130],
   [-8,-40,-131],
   [-8,-40,-132],
   [-130,10,129,131,132],
   [-130,38,129,131,132],
   [-10,-38,-129],
   [-10,-38,-131],
   [-10,-38,-132],
   [-131,12,129,130,132]]

private def chunk37 : List (List Int) :=
  [[-131,36,129,130,132],
   [-12,-36,-129],
   [-12,-36,-130],
   [-12,-36,-132],
   [-132,14,129,130,131],
   [-132,34,129,130,131],
   [-14,-34,-129],
   [-14,-34,-130],
   [-14,-34,-131],
   [-133,9],
   [-133,39],
   [133,-9,-39],
   [-134,11],
   [-134,37],
   [134,-11,-37],
   [-135,13],
   [-135,35],
   [135,-13,-35],
   [-133,10,134,135],
   [-133,40,134,135],
   [-10,-40,-134],
   [-10,-40,-135],
   [-134,12,133,135],
   [-134,38,133,135]]

private def chunk38 : List (List Int) :=
  [[-12,-38,-133],
   [-12,-38,-135],
   [-135,14,133,134],
   [-135,36,133,134],
   [-14,-36,-133],
   [-14,-36,-134],
   [-136,11],
   [-136,39],
   [136,-11,-39],
   [-137,13],
   [-137,37],
   [137,-13,-37],
   [-136,12,137],
   [-136,40,137],
   [-12,-40,-137],
   [-137,14,136],
   [-137,38,136],
   [-14,-38,-136],
   [-138,13],
   [-138,39],
   [138,-13,-39],
   [-138,14],
   [-138,40]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36,chunk37,chunk38]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h4 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,7] := hm 0 3 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [14] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 9 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h20 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,35] := hm 0 19 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 22 _ rfl

private theorem h24 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40] := hm 0 23 _ rfl

private theorem h26 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-2] := hm 1 1 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,3] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-4] := hm 1 4 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,5] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-6] := hm 1 7 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,7] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-8] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-7,8] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,9] := hm 1 12 _ rfl

private theorem h38 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-10] := hm 1 13 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,11] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-12] := hm 1 16 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,-11,12] := hm 1 17 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-14] := hm 1 19 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,42,43,44,45,46,47] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-15] := hm 2 0 _ rfl

private theorem h53 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,17] := hm 2 4 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-17] := hm 2 5 _ rfl

private theorem h55 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,3] := hm 2 6 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3,-15] := hm 2 8 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,18,50] := hm 2 10 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-18,-50] := hm 2 11 _ rfl

private theorem h61 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49] := hm 2 12 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-16,-49] := hm 2 14 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,19] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-19] := hm 2 17 _ rfl

private theorem h67 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,3] := hm 2 18 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,17] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-3,-17] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,5] := hm 2 21 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5,-15] := hm 2 23 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-52] := hm 3 2 _ rfl

private theorem h76 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-53] := hm 3 3 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,4,51,53] := hm 3 4 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,6,51,52] := hm 3 8 _ rfl

private theorem h83 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-51] := hm 3 10 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-16,-52] := hm 3 11 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,21] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-21] := hm 3 14 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,3] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,19] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-3,-19] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,5] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,17] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-5,-17] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,7] := hm 3 21 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-7,-15] := hm 3 23 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-55] := hm 4 2 _ rfl

private theorem h100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-56] := hm 4 3 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-57] := hm 4 4 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,4,54,56,57] := hm 4 5 _ rfl

private theorem h107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,6,54,55,57] := hm 4 10 _ rfl

private theorem h112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,8,54,55,56] := hm 4 15 _ rfl

private theorem h114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-54] := hm 4 17 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-55] := hm 4 18 _ rfl

private theorem h116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-16,-56] := hm 4 19 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,23] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-1,-23] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,3] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,21] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-3,-21] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,5] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,19] := hm 5 3 _ rfl

private theorem h125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [60,-5,-19] := hm 5 4 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,7] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,17] := hm 5 6 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,9] := hm 5 8 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-9,-15] := hm 5 10 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-59] := hm 5 13 _ rfl

private theorem h135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-60] := hm 5 14 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-61] := hm 5 15 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-62] := hm 5 16 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,4,58,60,61,62] := hm 5 17 _ rfl

private theorem h144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,6,58,59,61,62] := hm 5 23 _ rfl

private theorem h145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,20,58,59,61,62] := hm 6 0 _ rfl

private theorem h155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-62] := hm 6 10 _ rfl

private theorem h156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,10,58,59,60,61] := hm 6 11 _ rfl

private theorem h158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-58] := hm 6 13 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-59] := hm 6 14 _ rfl

private theorem h160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-60] := hm 6 15 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-16,-61] := hm 6 16 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,25] := hm 6 18 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-25] := hm 6 19 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,23] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-3,-23] := hm 6 22 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,5] := hm 6 23 _ rfl

private theorem h170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [65,-5,-21] := hm 7 1 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,7] := hm 7 2 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-7,-19] := hm 7 4 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,9] := hm 7 5 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,17] := hm 7 6 _ rfl

private theorem h177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,11] := hm 7 8 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-11,-15] := hm 7 10 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-64] := hm 7 13 _ rfl

private theorem h183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-65] := hm 7 14 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-66] := hm 7 15 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-67] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-68] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,4,63,65,66,67,68] := hm 7 18 _ rfl

private theorem h194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,6,63,64,66,67,68] := hm 8 1 _ rfl

private theorem h217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-63] := hm 9 0 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-64] := hm 9 1 _ rfl

private theorem h219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-65] := hm 9 2 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-66] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-16,-67] := hm 9 4 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-1,-27] := hm 9 7 _ rfl

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-3,-25] := hm 9 10 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71,-5,-23] := hm 9 13 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-7,-21] := hm 9 16 _ rfl

private theorem h236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [73,-9,-19] := hm 9 19 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-11,-17] := hm 9 22 _ rfl

private theorem h242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-13,-15] := hm 10 1 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-70] := hm 10 4 _ rfl

private theorem h246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-71] := hm 10 5 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-72] := hm 10 6 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-73] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-74] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-75] := hm 10 9 _ rfl

private theorem h258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26,-75] := hm 10 17 _ rfl

private theorem h266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24,-75] := hm 11 1 _ rfl

private theorem h274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22,-75] := hm 11 9 _ rfl

private theorem h282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-75] := hm 11 17 _ rfl

private theorem h290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-75] := hm 12 1 _ rfl

private theorem h293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-69] := hm 12 4 _ rfl

private theorem h294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-70] := hm 12 5 _ rfl

private theorem h295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-71] := hm 12 6 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-72] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-73] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-16,-74] := hm 12 9 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,29] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-1,-29] := hm 12 12 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,27] := hm 12 14 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,5] := hm 12 16 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,25] := hm 12 17 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,23] := hm 12 20 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,9] := hm 12 22 _ rfl

private theorem h312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,21] := hm 12 23 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-9,-21] := hm 13 0 _ rfl

private theorem h314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,11] := hm 13 1 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,19] := hm 13 2 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-11,-19] := hm 13 3 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,17] := hm 13 5 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-13,-17] := hm 13 6 _ rfl

private theorem h321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,30,77,78,79,80,81,82] := hm 13 8 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-78] := hm 13 10 _ rfl

private theorem h324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-79] := hm 13 11 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-80] := hm 13 12 _ rfl

private theorem h326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-81] := hm 13 13 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-82] := hm 13 14 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,6,76,77,79,80,81,82] := hm 13 23 _ rfl

private theorem h337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,26,76,77,79,80,81,82] := hm 14 0 _ rfl

private theorem h344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,8,76,77,78,80,81,82] := hm 14 7 _ rfl

private theorem h345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,24,76,77,78,80,81,82] := hm 14 8 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,10,76,77,78,79,81,82] := hm 14 15 _ rfl

private theorem h353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,22,76,77,78,79,81,82] := hm 14 16 _ rfl

private theorem h360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,12,76,77,78,79,80,82] := hm 14 23 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,20,76,77,78,79,80,82] := hm 15 0 _ rfl

private theorem h369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,18,76,77,78,79,80,81] := hm 15 8 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-76] := hm 15 9 _ rfl

private theorem h372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-78] := hm 15 11 _ rfl

private theorem h373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-79] := hm 15 12 _ rfl

private theorem h374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-80] := hm 15 13 _ rfl

private theorem h375 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-81] := hm 15 14 _ rfl

private theorem h378 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-1,-31] := hm 15 17 _ rfl

private theorem h383 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,27] := hm 15 22 _ rfl

private theorem h385 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,7] := hm 16 0 _ rfl

private theorem h389 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,23] := hm 16 4 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,19] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-13,-19] := hm 16 11 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,32,84,85,86,87,88,89] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-84] := hm 16 14 _ rfl

private theorem h401 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-86] := hm 16 16 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-87] := hm 16 17 _ rfl

private theorem h403 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-88] := hm 16 18 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-89] := hm 16 19 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,4,83,85,86,87,88,89] := hm 16 20 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,30,83,85,86,87,88,89] := hm 16 21 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,8,83,84,85,87,88,89] := hm 17 12 _ rfl

private theorem h422 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,26,83,84,85,87,88,89] := hm 17 13 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,10,83,84,85,86,88,89] := hm 17 20 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,24,83,84,85,86,88,89] := hm 17 21 _ rfl

private theorem h437 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,12,83,84,85,86,87,89] := hm 18 4 _ rfl

private theorem h438 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,22,83,84,85,86,87,89] := hm 18 5 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,20,83,84,85,86,87,88] := hm 18 13 _ rfl

private theorem h447 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-83] := hm 18 14 _ rfl

private theorem h448 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-84] := hm 18 15 _ rfl

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-86] := hm 18 17 _ rfl

private theorem h451 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-87] := hm 18 18 _ rfl

private theorem h452 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-88] := hm 18 19 _ rfl

private theorem h455 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-1,-33] := hm 18 22 _ rfl

private theorem h463 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,27] := hm 19 6 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,25] := hm 19 9 _ rfl

private theorem h469 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,23] := hm 19 12 _ rfl

private theorem h473 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-13,-21] := hm 19 16 _ rfl

private theorem h475 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,34,91,92,93,94,95,96] := hm 19 18 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-91] := hm 19 19 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-92] := hm 19 20 _ rfl

private theorem h479 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-94] := hm 19 22 _ rfl

private theorem h480 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-95] := hm 19 23 _ rfl

private theorem h481 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-96] := hm 20 0 _ rfl

private theorem h482 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,90,92,93,94,95,96] := hm 20 1 _ rfl

private theorem h483 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,32,90,92,93,94,95,96] := hm 20 2 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,90,91,93,94,95,96] := hm 20 9 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,30,90,91,93,94,95,96] := hm 20 10 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,10,90,91,92,93,95,96] := hm 21 1 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,26,90,91,92,93,95,96] := hm 21 2 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,12,90,91,92,93,94,96] := hm 21 9 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,24,90,91,92,93,94,96] := hm 21 10 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,22,90,91,92,93,94,95] := hm 21 18 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-90] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-91] := hm 21 20 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-92] := hm 21 21 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-94] := hm 21 23 _ rfl

private theorem h529 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-22,-95] := hm 22 0 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,35] := hm 22 2 _ rfl

private theorem h532 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-1,-35] := hm 22 3 _ rfl

private theorem h539 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,7] := hm 22 10 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,27] := hm 22 14 _ rfl

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,25] := hm 22 17 _ rfl

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,23] := hm 22 20 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-13,-23] := hm 22 21 _ rfl

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,36,98,99,100,101,102,103] := hm 22 23 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 23 0 _ rfl

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-99] := hm 23 1 _ rfl

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-100] := hm 23 2 _ rfl

private theorem h557 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-102] := hm 23 4 _ rfl

private theorem h558 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-103] := hm 23 5 _ rfl

private theorem h559 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,4,97,99,100,101,102,103] := hm 23 6 _ rfl

private theorem h560 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,34,97,99,100,101,102,103] := hm 23 7 _ rfl

private theorem h567 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,6,97,98,100,101,102,103] := hm 23 14 _ rfl

private theorem h568 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,32,97,98,100,101,102,103] := hm 23 15 _ rfl

private theorem h575 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,8,97,98,99,101,102,103] := hm 23 22 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,30,97,98,99,101,102,103] := hm 23 23 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,12,97,98,99,100,101,103] := hm 24 14 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,26,97,98,99,100,101,103] := hm 24 15 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,24,97,98,99,100,101,102] := hm 24 23 _ rfl

private theorem h601 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-97] := hm 25 0 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-98] := hm 25 1 _ rfl

private theorem h603 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-99] := hm 25 2 _ rfl

private theorem h604 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-100] := hm 25 3 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-102] := hm 25 5 _ rfl

private theorem h608 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,37] := hm 25 7 _ rfl

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-1,-37] := hm 25 8 _ rfl

private theorem h611 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,35] := hm 25 10 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-5,-33] := hm 25 14 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,7] := hm 25 15 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-9,-29] := hm 25 20 _ rfl

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,27] := hm 25 22 _ rfl

private theorem h626 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,25] := hm 26 1 _ rfl

private theorem h627 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-13,-25] := hm 26 2 _ rfl

private theorem h629 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,38,105,106,107,108,109,110] := hm 26 4 _ rfl

private theorem h630 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-105] := hm 26 5 _ rfl

private theorem h631 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-106] := hm 26 6 _ rfl

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-107] := hm 26 7 _ rfl

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-108] := hm 26 8 _ rfl

private theorem h635 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-110] := hm 26 10 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,4,104,106,107,108,109,110] := hm 26 11 _ rfl

private theorem h637 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,36,104,106,107,108,109,110] := hm 26 12 _ rfl

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,6,104,105,107,108,109,110] := hm 26 19 _ rfl

private theorem h645 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,34,104,105,107,108,109,110] := hm 26 20 _ rfl

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,8,104,105,106,108,109,110] := hm 27 3 _ rfl

private theorem h653 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,32,104,105,106,108,109,110] := hm 27 4 _ rfl

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,10,104,105,106,107,109,110] := hm 27 11 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,30,104,105,106,107,109,110] := hm 27 12 _ rfl

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,26,104,105,106,107,108,109] := hm 28 4 _ rfl

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-104] := hm 28 5 _ rfl

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-105] := hm 28 6 _ rfl

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-106] := hm 28 7 _ rfl

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-107] := hm 28 8 _ rfl

private theorem h682 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-108] := hm 28 9 _ rfl

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-1,-39] := hm 28 13 _ rfl

private theorem h689 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-3,-37] := hm 28 16 _ rfl

private theorem h692 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-5,-35] := hm 28 19 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-7,-33] := hm 28 22 _ rfl

private theorem h698 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-9,-31] := hm 29 1 _ rfl

private theorem h701 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-11,-29] := hm 29 4 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,27] := hm 29 6 _ rfl

private theorem h707 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-112] := hm 29 10 _ rfl

private theorem h708 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-113] := hm 29 11 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-114] := hm 29 12 _ rfl

private theorem h710 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-115] := hm 29 13 _ rfl

private theorem h711 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-116] := hm 29 14 _ rfl

private theorem h715 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-111] := hm 29 18 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-111] := hm 30 2 _ rfl

private theorem h731 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-111] := hm 30 10 _ rfl

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32,-111] := hm 30 18 _ rfl

private theorem h747 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-111] := hm 31 2 _ rfl

private theorem h761 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,3] := hm 31 16 _ rfl

private theorem h763 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-3,-39] := hm 31 18 _ rfl

private theorem h764 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,5] := hm 31 19 _ rfl

private theorem h765 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,37] := hm 31 20 _ rfl

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-5,-37] := hm 31 21 _ rfl

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,7] := hm 31 22 _ rfl

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,35] := hm 31 23 _ rfl

private theorem h769 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-7,-35] := hm 32 0 _ rfl

private theorem h770 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,9] := hm 32 1 _ rfl

private theorem h771 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,33] := hm 32 2 _ rfl

private theorem h772 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [121,-9,-33] := hm 32 3 _ rfl

private theorem h773 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,11] := hm 32 4 _ rfl

private theorem h774 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,31] := hm 32 5 _ rfl

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-11,-31] := hm 32 6 _ rfl

private theorem h777 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,29] := hm 32 8 _ rfl

private theorem h778 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-13,-29] := hm 32 9 _ rfl

private theorem h781 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-119] := hm 32 12 _ rfl

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-120] := hm 32 13 _ rfl

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-121] := hm 32 14 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-122] := hm 32 15 _ rfl

private theorem h785 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-123] := hm 32 16 _ rfl

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,6,118,120,121,122,123] := hm 32 17 _ rfl

private theorem h794 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,36,118,119,121,122,123] := hm 33 1 _ rfl

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,10,118,119,120,122,123] := hm 33 7 _ rfl

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,34,118,119,120,122,123] := hm 33 8 _ rfl

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,12,118,119,120,121,123] := hm 33 14 _ rfl

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-118] := hm 33 23 _ rfl

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-119] := hm 34 0 _ rfl

private theorem h818 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-120] := hm 34 1 _ rfl

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-121] := hm 34 2 _ rfl

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-30,-122] := hm 34 3 _ rfl

private theorem h821 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,5] := hm 34 4 _ rfl

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-5,-39] := hm 34 6 _ rfl

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,7] := hm 34 7 _ rfl

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,37] := hm 34 8 _ rfl

private theorem h826 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [125,-7,-37] := hm 34 9 _ rfl

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,9] := hm 34 10 _ rfl

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,35] := hm 34 11 _ rfl

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-9,-35] := hm 34 12 _ rfl

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,11] := hm 34 13 _ rfl

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,33] := hm 34 14 _ rfl

private theorem h832 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-11,-33] := hm 34 15 _ rfl

private theorem h834 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,31] := hm 34 17 _ rfl

private theorem h835 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-13,-31] := hm 34 18 _ rfl

private theorem h836 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,6,125,126,127,128] := hm 34 19 _ rfl

private theorem h838 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-125] := hm 34 21 _ rfl

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-126] := hm 34 22 _ rfl

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-127] := hm 34 23 _ rfl

private theorem h841 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-128] := hm 35 0 _ rfl

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,38,124,126,127,128] := hm 35 2 _ rfl

private theorem h848 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,10,124,125,127,128] := hm 35 7 _ rfl

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,12,124,125,126,128] := hm 35 13 _ rfl

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-126] := hm 35 17 _ rfl

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-124] := hm 35 21 _ rfl

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-125] := hm 35 22 _ rfl

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-126] := hm 35 23 _ rfl

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-32,-127] := hm 36 0 _ rfl

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,7] := hm 36 1 _ rfl

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-7,-39] := hm 36 3 _ rfl

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,9] := hm 36 4 _ rfl

private theorem h870 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,37] := hm 36 5 _ rfl

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-9,-37] := hm 36 6 _ rfl

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,11] := hm 36 7 _ rfl

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,35] := hm 36 8 _ rfl

private theorem h874 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-11,-35] := hm 36 9 _ rfl

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,33] := hm 36 11 _ rfl

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-13,-33] := hm 36 12 _ rfl

private theorem h878 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,8,130,131,132] := hm 36 13 _ rfl

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-130] := hm 36 15 _ rfl

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-131] := hm 36 16 _ rfl

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-132] := hm 36 17 _ rfl

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,10,129,131,132] := hm 36 18 _ rfl

private theorem h888 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,12,129,130,132] := hm 36 23 _ rfl

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-129] := hm 37 6 _ rfl

private theorem h896 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-130] := hm 37 7 _ rfl

private theorem h897 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-34,-131] := hm 37 8 _ rfl

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,9] := hm 37 9 _ rfl

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-9,-39] := hm 37 11 _ rfl

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,11] := hm 37 12 _ rfl

private theorem h902 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,37] := hm 37 13 _ rfl

private theorem h903 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-11,-37] := hm 37 14 _ rfl

private theorem h905 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,35] := hm 37 16 _ rfl

private theorem h906 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-13,-35] := hm 37 17 _ rfl

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,10,134,135] := hm 37 18 _ rfl

private theorem h909 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-134] := hm 37 20 _ rfl

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-135] := hm 37 21 _ rfl

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,12,133,135] := hm 37 22 _ rfl

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,36,133,134] := hm 38 3 _ rfl

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-133] := hm 38 4 _ rfl

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-36,-134] := hm 38 5 _ rfl

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,11] := hm 38 6 _ rfl

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-11,-39] := hm 38 8 _ rfl

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,37] := hm 38 10 _ rfl

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-13,-37] := hm 38 11 _ rfl

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,12,137] := hm 38 12 _ rfl

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-137] := hm 38 14 _ rfl

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,38,136] := hm 38 16 _ rfl

private theorem h930 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38,-136] := hm 38 17 _ rfl

private theorem h933 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-13,-39] := hm 38 20 _ rfl

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h1 hm _s0 v0

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [13] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h7 hm _s0 v0

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h10 hm _s0 v0

private theorem h939 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h22 hm _s0 v0

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h26 hm v0 _s0

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h44 hm v0 _s0

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,43,44,45,46] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 40 := fun arg => h940 hm arg
  have _s1 : ¬p 46 := fun arg => h941 hm arg
  exact h46 hm _s0 v0 v1 v2 v3 v4 _s1

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h49 hm v0 _s0 _s1

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-17] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h54 hm v0 _s0 v1

private theorem h945 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h57 hm v0 v1 _s0

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h60 hm _s0 v0 v1

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-49] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h63 hm v0 _s0 v1

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h66 hm v0 _s0 v1

private theorem h949 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h72 hm v0 v1 _s0

private theorem h950 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h75 hm _s0 v0 v1

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h76 hm _s0 v0 v1

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-51] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h83 hm v0 _s0 v1

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-52] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h84 hm v0 _s0 v1

private theorem h954 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h87 hm v0 _s0 v1

private theorem h955 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-7] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h96 hm v0 v1 _s0

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h99 hm _s0 v0 v1

private theorem h957 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h100 hm _s0 v0 v1

private theorem h958 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h101 hm _s0 v0 v1

private theorem h959 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-54] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h114 hm v0 _s0 v1

private theorem h960 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-55] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h115 hm v0 _s0 v1

private theorem h961 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-56] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h116 hm v0 _s0 v1

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h119 hm v0 _s0 v1

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-9] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h131 hm v0 v1 _s0

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h134 hm _s0 v0 v1

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h135 hm _s0 v0 v1

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h136 hm _s0 v0 v1

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-58] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h158 hm v0 _s0 v1

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-59] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h159 hm v0 _s0 v1

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-60] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h160 hm v0 _s0 v1

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-61] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h164 hm v0 _s0 v1

private theorem h973 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-11] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h179 hm v0 v1 _s0

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h182 hm _s0 v0 v1

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h183 hm _s0 v0 v1

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h184 hm _s0 v0 v1

private theorem h977 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-63] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h217 hm v0 _s0 v1

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-64] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h218 hm v0 _s0 v1

private theorem h981 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-65] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h219 hm v0 _s0 v1

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-66] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-67] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h224 hm v0 _s0 v1

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  have _s1 : p 14 := Classical.byContradiction (fun arg => h938 hm arg)
  exact h242 hm v0 _s0 _s1

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h245 hm _s0 v0 v1

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h246 hm _s0 v0 v1

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h247 hm _s0 v0 v1

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 74 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h250 hm _s0 v0 _s1

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-26] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h258 hm v0 v1 _s0

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-24] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h266 hm v0 v1 _s0

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-22] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h274 hm v0 v1 _s0

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h282 hm v0 v1 _s0

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18] := by
  intro v0 v1
  have _s0 : p 74 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h290 hm v0 v1 _s0

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h293 hm _s0 _s1 v0

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-27] := by
  intro v0
  have _s0 : ¬p 68 := fun arg => h997 hm arg
  exact h984 hm _s0 v0

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h294 hm _s0 _s1 v0

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h295 hm _s0 _s1 v0

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h296 hm _s0 _s1 v0

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h297 hm _s0 _s1 v0

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 15 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h298 hm _s0 _s1 v0

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h301 hm v0 _s0 v1

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h998 hm arg
  exact h303 hm v0 _s0

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-17] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h319 hm v0 _s0 v1

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,30,78,79,80,81,82] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 76 := fun arg => h1005 hm arg
  exact h321 hm v0 v1 _s0 v2 v3 v4 v5 v6

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h323 hm _s0 v0 v1

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h324 hm _s0 v0 v1

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h325 hm _s0 v0 v1

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h326 hm _s0 v0 v1

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h327 hm _s0 v0 v1

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,6,76,79,80,81,82] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 76 := fun arg => h1005 hm arg
  exact h336 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,26,76,79,80,81,82] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 76 := fun arg => h1005 hm arg
  exact h337 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,8,76,78,80,81,82] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 76 := fun arg => h1005 hm arg
  exact h344 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,24,76,78,80,81,82] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 76 := fun arg => h1005 hm arg
  exact h345 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,10,76,78,79,81,82] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 76 := fun arg => h1005 hm arg
  exact h352 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,22,76,78,79,81,82] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 76 := fun arg => h1005 hm arg
  exact h353 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,12,76,78,79,80,82] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 76 := fun arg => h1005 hm arg
  exact h360 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,20,76,78,79,80,82] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 76 := fun arg => h1005 hm arg
  exact h361 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,18,76,78,79,80,81] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 76 := fun arg => h1005 hm arg
  exact h369 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-76] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h370 hm _s0 v0 v1

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-78] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h372 hm _s0 v0 v1

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-79] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h373 hm _s0 v0 v1

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-80] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h374 hm _s0 v0 v1

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-81] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h375 hm _s0 v0 v1

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h378 hm v0 _s0 v1

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h998 hm arg
  exact h383 hm v0 _s0

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-19] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h396 hm v0 _s0 v1

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,32,84,86,87,88,89] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 84 := fun arg => h1028 hm arg
  exact h398 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-84] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h399 hm _s0 v0 v1

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h401 hm _s0 v0 v1

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h402 hm _s0 v0 v1

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h403 hm _s0 v0 v1

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h404 hm _s0 v0 v1

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,4,83,86,87,88,89] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 84 := fun arg => h1028 hm arg
  exact h405 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84,30,83,86,87,88,89] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 84 := fun arg => h1028 hm arg
  exact h406 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,8,83,84,87,88,89] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 84 := fun arg => h1028 hm arg
  exact h421 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,26,83,84,87,88,89] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 84 := fun arg => h1028 hm arg
  exact h422 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,10,83,84,86,88,89] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 84 := fun arg => h1028 hm arg
  exact h429 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,24,83,84,86,88,89] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 84 := fun arg => h1028 hm arg
  exact h430 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,12,83,84,86,87,89] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 84 := fun arg => h1028 hm arg
  exact h437 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,22,83,84,86,87,89] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 84 := fun arg => h1028 hm arg
  exact h438 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,20,83,84,86,87,88] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 84 := fun arg => h1028 hm arg
  exact h446 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-83] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h447 hm _s0 v0 v1

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-84] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h448 hm _s0 v0 v1

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-86] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h450 hm _s0 v0 v1

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-87] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h451 hm _s0 v0 v1

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-88] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h452 hm _s0 v0 v1

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h455 hm v0 _s0 v1

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h998 hm arg
  exact h463 hm v0 _s0

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-21] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h473 hm v0 _s0 v1

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,34,91,92,94,95,96] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 92 := fun arg => h1051 hm arg
  exact h475 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h476 hm _s0 v0 v1

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h477 hm _s0 v0 v1

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h479 hm _s0 v0 v1

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-95] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h480 hm _s0 v0 v1

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h481 hm _s0 v0 v1

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,4,90,92,94,95,96] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 92 := fun arg => h1051 hm arg
  exact h482 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,32,90,92,94,95,96] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 92 := fun arg => h1051 hm arg
  exact h483 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,6,90,91,94,95,96] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 92 := fun arg => h1051 hm arg
  exact h490 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,30,90,91,94,95,96] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 92 := fun arg => h1051 hm arg
  exact h491 hm v0 v1 v2 v3 _s0 v4 v5 v6

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,10,90,91,92,95,96] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 92 := fun arg => h1051 hm arg
  exact h506 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,26,90,91,92,95,96] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 92 := fun arg => h1051 hm arg
  exact h507 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,12,90,91,92,94,96] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 92 := fun arg => h1051 hm arg
  exact h514 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,24,90,91,92,94,96] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 92 := fun arg => h1051 hm arg
  exact h515 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,22,90,91,92,94,95] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 92 := fun arg => h1051 hm arg
  exact h523 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-90] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h524 hm _s0 v0 v1

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-91] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h525 hm _s0 v0 v1

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-92] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h526 hm _s0 v0 v1

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-94] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h528 hm _s0 v0 v1

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-95] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h529 hm _s0 v0 v1

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h532 hm v0 _s0 v1

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h998 hm arg
  exact h543 hm v0 _s0

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-23] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h550 hm v0 _s0 v1

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,36,98,99,100,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 100 := fun arg => h1074 hm arg
  exact h552 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h553 hm _s0 v0 v1

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h554 hm _s0 v0 v1

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h555 hm _s0 v0 v1

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h557 hm _s0 v0 v1

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h558 hm _s0 v0 v1

private theorem h1082 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,4,97,99,100,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 100 := fun arg => h1074 hm arg
  exact h559 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,34,97,99,100,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 100 := fun arg => h1074 hm arg
  exact h560 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,6,97,98,100,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 100 := fun arg => h1074 hm arg
  exact h567 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,32,97,98,100,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 100 := fun arg => h1074 hm arg
  exact h568 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,8,97,98,99,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 100 := fun arg => h1074 hm arg
  exact h575 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,30,97,98,99,102,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 100 := fun arg => h1074 hm arg
  exact h576 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,12,97,98,99,100,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 100 := fun arg => h1074 hm arg
  exact h591 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,26,97,98,99,100,103] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 100 := fun arg => h1074 hm arg
  exact h592 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,24,97,98,99,100,102] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 100 := fun arg => h1074 hm arg
  exact h600 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-97] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h601 hm _s0 v0 v1

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-98] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h602 hm _s0 v0 v1

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-99] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h603 hm _s0 v0 v1

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-100] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h604 hm _s0 v0 v1

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-102] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h606 hm _s0 v0 v1

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [104,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  exact h609 hm v0 _s0 v1

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h998 hm arg
  exact h623 hm v0 _s0

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-25] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h627 hm v0 _s0 v1

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,38,105,106,107,108,110] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 108 := fun arg => h1097 hm arg
  exact h629 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h630 hm _s0 v0 v1

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h631 hm _s0 v0 v1

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h632 hm _s0 v0 v1

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-108] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h633 hm _s0 v0 v1

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-110] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  exact h635 hm _s0 v0 v1

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,4,104,106,107,108,110] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 108 := fun arg => h1097 hm arg
  exact h636 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,36,104,106,107,108,110] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 108 := fun arg => h1097 hm arg
  exact h637 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,6,104,105,107,108,110] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 108 := fun arg => h1097 hm arg
  exact h644 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,34,104,105,107,108,110] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 108 := fun arg => h1097 hm arg
  exact h645 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,8,104,105,106,108,110] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 108 := fun arg => h1097 hm arg
  exact h652 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,32,104,105,106,108,110] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 108 := fun arg => h1097 hm arg
  exact h653 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,10,104,105,106,107,110] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 108 := fun arg => h1097 hm arg
  exact h660 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,30,104,105,106,107,110] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 108 := fun arg => h1097 hm arg
  exact h661 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,26,104,105,106,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 108 := fun arg => h1097 hm arg
  exact h677 hm v0 v1 v2 v3 v4 v5 v6 _s0

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-104] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h678 hm _s0 v0 v1

private theorem h1115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-105] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h679 hm _s0 v0 v1

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-106] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h680 hm _s0 v0 v1

private theorem h1117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-107] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h681 hm _s0 v0 v1

private theorem h1118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-108] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h682 hm _s0 v0 v1

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h936 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h686 hm v0 _s0 _s1

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117] := by
  intro v0
  have _s0 : ¬p 26 := fun arg => h998 hm arg
  exact h703 hm v0 _s0

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h707 hm _s0 _s1 v0

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h708 hm _s0 _s1 v0

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h709 hm _s0 _s1 v0

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h710 hm _s0 _s1 v0

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h8 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h711 hm _s0 _s1 v0

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38] := by
  intro v0 v1
  have _s0 : p 110 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h715 hm v0 v1 _s0

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36] := by
  intro v0 v1
  have _s0 : p 110 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h723 hm v0 v1 _s0

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34] := by
  intro v0 v1
  have _s0 : p 110 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h731 hm v0 v1 _s0

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-32] := by
  intro v0 v1
  have _s0 : p 110 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h739 hm v0 v1 _s0

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30] := by
  intro v0 v1
  have _s0 : p 110 := Classical.byContradiction (fun arg => h1119 hm arg)
  exact h747 hm v0 v1 _s0

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-3] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h763 hm v0 v1 _s0

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-29] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h778 hm v0 _s0 v1

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-119] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h781 hm v0 _s0 v1

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-120] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h782 hm v0 _s0 v1

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-121] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h783 hm v0 _s0 v1

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-122] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h784 hm v0 _s0 v1

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-123] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h785 hm v0 _s0 v1

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-118] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h816 hm _s0 v0 v1

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-119] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h817 hm _s0 v0 v1

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-120] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h818 hm _s0 v0 v1

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-121] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h819 hm _s0 v0 v1

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-122] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h820 hm _s0 v0 v1

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-5] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h823 hm v0 v1 _s0

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-31] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h835 hm v0 _s0 v1

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-125] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h838 hm v0 _s0 v1

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-126] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h839 hm v0 _s0 v1

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-127] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h840 hm v0 _s0 v1

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-128] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h841 hm v0 _s0 v1

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-124] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h862 hm _s0 v0 v1

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-125] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h863 hm _s0 v0 v1

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-126] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h864 hm _s0 v0 v1

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-127] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h865 hm _s0 v0 v1

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-7] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h868 hm v0 v1 _s0

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-33] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h877 hm v0 _s0 v1

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-130] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h880 hm v0 _s0 v1

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-131] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h881 hm v0 _s0 v1

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-132] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h882 hm v0 _s0 v1

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-129] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h895 hm _s0 v0 v1

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-130] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h896 hm _s0 v0 v1

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-131] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h897 hm _s0 v0 v1

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [133,-9] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h900 hm v0 v1 _s0

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-35] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h906 hm v0 _s0 v1

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-134] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h909 hm v0 _s0 v1

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-135] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h910 hm v0 _s0 v1

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-133] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h917 hm _s0 v0 v1

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-134] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h918 hm _s0 v0 v1

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [136,-11] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h921 hm v0 v1 _s0

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-37] := by
  intro v0 v1
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  exact h924 hm v0 _s0 v1

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-137] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h927 hm v0 _s0 v1

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-136] := by
  intro v0 v1
  have _s0 : p 13 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h930 hm _s0 v0 v1

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138] := by
  intro v0
  have _s0 : p 12 := Classical.byContradiction (fun arg => h937 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h939 hm arg)
  exact h933 hm v0 _s0 _s1

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33,-9,119,10,123,118] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 114 := fun arg => h1124 hm arg
  have _s1 : ¬p 113 := fun arg => h1123 hm arg
  have _s2 : ¬p 30 := fun arg => h698 hm _s0 v1 arg
  have _s3 : ¬p 121 := fun arg => h774 hm arg _s2
  have _s4 : ¬p 6 := fun arg => h695 hm _s1 arg v0
  have _s5 : p 120 := Classical.byContradiction (fun arg => h772 hm arg v1 v0)
  have _s6 : ¬p 119 := fun arg => h767 hm arg _s4
  exact h800 hm _s5 v3 v5 v2 _s6 _s3 v4

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-35,36,10,123,118] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 112 := fun arg => h1122 hm arg
  have _s1 : ¬p 114 := fun arg => h1124 hm arg
  have _s2 : ¬p 4 := fun arg => h692 hm _s0 arg v1
  have _s3 : ¬p 123 := fun arg => h821 hm arg _s2
  have _s4 : ¬p 118 := fun arg => h764 hm arg _s2
  have _s5 : ¬p 30 := fun arg => h698 hm _s1 v0 arg
  have _s6 : p 125 := Classical.byContradiction (fun arg => h829 hm arg v0 v1)
  have _s7 : ¬p 121 := fun arg => h774 hm arg _s5
  have _s8 : ¬p 127 := fun arg => h834 hm arg _s5
  have _s9 : ¬p 32 := fun arg => h1172 hm arg v0 _s4 v3 v4 v5
  have _s10 : ¬p 120 := fun arg => h771 hm arg _s9
  have _s11 : ¬p 126 := fun arg => h831 hm arg _s9
  have _s12 : ¬p 119 := fun arg => h794 hm arg v2 v5 _s4 _s10 _s7 v4
  have _s13 : p 124 := Classical.byContradiction (fun arg => h848 hm _s6 v3 _s3 arg _s11 _s8)
  have _s14 : ¬p 6 := fun arg => h769 hm _s12 arg v1
  exact h824 hm _s13 _s14

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-35,-11,-137] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 112 := fun arg => h1122 hm arg
  have _s1 : ¬p 111 := fun arg => h1121 hm arg
  have _s2 : ¬p 115 := fun arg => h1125 hm arg
  have _s3 : p 36 := Classical.byContradiction (fun arg => h923 hm v3 arg)
  have _s4 : p 133 := Classical.byContradiction (fun arg => h903 hm arg v2 _s3)
  have _s5 : ¬p 35 := fun arg => h1166 hm arg _s4
  have _s6 : ¬p 9 := fun arg => h1163 hm arg _s4
  have _s7 : ¬p 28 := fun arg => h701 hm _s2 v2 arg
  have _s8 : ¬p 122 := fun arg => h777 hm arg _s7
  have _s9 : ¬p 2 := fun arg => h689 hm _s1 arg _s3
  have _s10 : ¬p 117 := fun arg => h761 hm arg _s9
  have _s11 : ¬p 8 := fun arg => h1173 hm arg v1 _s5 _s6 _s8 _s10
  have _s12 : ¬p 129 := fun arg => h869 hm arg _s11
  have _s13 : ¬p 125 := fun arg => h827 hm arg _s11
  have _s14 : ¬p 120 := fun arg => h770 hm arg _s11
  have _s15 : ¬p 4 := fun arg => h692 hm _s0 arg v1
  have _s16 : ¬p 123 := fun arg => h821 hm arg _s15
  have _s17 : ¬p 118 := fun arg => h764 hm arg _s15
  have _s18 : p 130 := Classical.byContradiction (fun arg => h874 hm arg v2 v1)
  have _s19 : ¬p 11 := fun arg => h1169 hm arg v3
  have _s20 : ¬p 30 := fun arg => h775 hm v0 v2 arg
  have _s21 : ¬p 119 := fun arg => h794 hm arg _s5 _s10 _s17 _s14 v0 _s8
  have _s22 : ¬p 127 := fun arg => h834 hm arg _s20
  have _s23 : ¬p 6 := fun arg => h769 hm _s21 arg v1
  have _s24 : ¬p 124 := fun arg => h824 hm arg _s23
  have _s25 : ¬p 128 := fun arg => h866 hm arg _s23
  have _s26 : ¬p 126 := fun arg => h854 hm arg _s19 _s16 _s24 _s13 _s22
  have _s27 : p 131 := Classical.byContradiction (fun arg => h888 hm _s18 _s19 _s25 _s12 arg)
  have _s28 : ¬p 32 := fun arg => h832 hm _s26 v2 arg
  exact h876 hm _s27 _s28

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-11,-137] := by
  intro v0 v1 v2
  have _s0 : ¬p 111 := fun arg => h1121 hm arg
  have _s1 : ¬p 73 := fun arg => h1003 hm arg
  have _s2 : ¬p 115 := fun arg => h1125 hm arg
  have _s3 : ¬p 112 := fun arg => h1122 hm arg
  have _s4 : ¬p 71 := fun arg => h1001 hm arg
  have _s5 : p 36 := Classical.byContradiction (fun arg => h923 hm v2 arg)
  have _s6 : p 133 := Classical.byContradiction (fun arg => h903 hm arg v1 _s5)
  have _s7 : ¬p 35 := fun arg => h1166 hm arg _s6
  have _s8 : ¬p 9 := fun arg => h1163 hm arg _s6
  have _s9 : ¬p 28 := fun arg => h701 hm _s2 v1 arg
  have _s10 : ¬p 122 := fun arg => h777 hm arg _s9
  have _s11 : ¬p 16 := fun arg => h239 hm _s1 v1 arg
  have _s12 : ¬p 55 := fun arg => h92 hm arg _s11
  have _s13 : ¬p 2 := fun arg => h689 hm _s0 arg _s5
  have _s14 : ¬p 117 := fun arg => h761 hm arg _s13
  have _s15 : ¬p 54 := fun arg => h88 hm arg _s13
  have _s16 : ¬p 11 := fun arg => h1169 hm arg v2
  have _s17 : ¬p 4 := fun arg => h692 hm _s3 arg v0
  have _s18 : p 130 := Classical.byContradiction (fun arg => h874 hm arg v1 v0)
  have _s19 : ¬p 118 := fun arg => h764 hm arg _s17
  have _s20 : ¬p 7 := fun arg => h1156 hm arg _s18
  have _s21 : ¬p 8 := fun arg => h1173 hm arg v0 _s7 _s8 _s10 _s14
  have _s22 : ¬p 120 := fun arg => h770 hm arg _s21
  have _s23 : p 121 := Classical.byContradiction (fun arg => h1174 hm arg v0 v1 v2)
  have _s24 : p 119 := Classical.byContradiction (fun arg => h807 hm _s23 _s16 _s14 _s19 arg _s22 _s10)
  have _s25 : p 6 := Classical.byContradiction (fun arg => h767 hm _s24 arg)
  have _s26 : p 56 := Classical.byContradiction (fun arg => h955 hm arg _s25)
  have _s27 : ¬p 20 := fun arg => h233 hm _s4 _s25 arg
  have _s28 : p 53 := Classical.byContradiction (fun arg => h112 hm _s26 _s20 arg _s15 _s12)
  exact h86 hm _s28 _s27

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,-137] := by
  intro v0 v1
  have _s0 : ¬p 111 := fun arg => h1121 hm arg
  have _s1 : ¬p 73 := fun arg => h1003 hm arg
  have _s2 : ¬p 115 := fun arg => h1125 hm arg
  have _s3 : ¬p 72 := fun arg => h1002 hm arg
  have _s4 : ¬p 114 := fun arg => h1124 hm arg
  have _s5 : ¬p 70 := fun arg => h1000 hm arg
  have _s6 : p 36 := Classical.byContradiction (fun arg => h923 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h689 hm _s0 arg _s6
  have _s8 : ¬p 117 := fun arg => h761 hm arg _s7
  have _s9 : ¬p 58 := fun arg => h120 hm arg _s7
  have _s10 : ¬p 11 := fun arg => h1169 hm arg v1
  have _s11 : p 10 := Classical.byContradiction (fun arg => h919 hm v0 arg)
  have _s12 : ¬p 37 := fun arg => h1170 hm arg v0
  have _s13 : ¬p 16 := fun arg => h239 hm _s1 _s11 arg
  have _s14 : ¬p 28 := fun arg => h701 hm _s2 _s11 arg
  have _s15 : p 133 := Classical.byContradiction (fun arg => h903 hm arg _s11 _s6)
  have _s16 : ¬p 60 := fun arg => h127 hm arg _s13
  have _s17 : ¬p 122 := fun arg => h777 hm arg _s14
  have _s18 : ¬p 9 := fun arg => h1163 hm arg _s15
  have _s19 : ¬p 34 := fun arg => h1175 hm arg _s11 v1
  have _s20 : ¬p 125 := fun arg => h828 hm arg _s19
  have _s21 : ¬p 130 := fun arg => h873 hm arg _s19
  have _s22 : ¬p 134 := fun arg => h905 hm arg _s19
  have _s23 : p 132 := Classical.byContradiction (fun arg => h911 hm _s15 _s10 arg _s22)
  have _s24 : p 8 := Classical.byContradiction (fun arg => h898 hm _s23 arg)
  have _s25 : p 61 := Classical.byContradiction (fun arg => h963 hm arg _s24)
  have _s26 : ¬p 18 := fun arg => h236 hm _s3 _s24 arg
  have _s27 : ¬p 30 := fun arg => h698 hm _s4 _s24 arg
  have _s28 : p 129 := Classical.byContradiction (fun arg => h871 hm arg _s24 _s6)
  have _s29 : ¬p 59 := fun arg => h124 hm arg _s26
  have _s30 : ¬p 127 := fun arg => h834 hm arg _s27
  have _s31 : p 57 := Classical.byContradiction (fun arg => h156 hm _s25 _s18 arg _s9 _s29 _s16)
  have _s32 : p 22 := Classical.byContradiction (fun arg => h118 hm _s31 arg)
  have _s33 : ¬p 4 := fun arg => h230 hm _s5 arg _s32
  have _s34 : ¬p 118 := fun arg => h764 hm arg _s33
  have _s35 : ¬p 123 := fun arg => h821 hm arg _s33
  have _s36 : ¬p 32 := fun arg => h1172 hm arg _s24 _s34 _s18 _s17 _s8
  have _s37 : ¬p 126 := fun arg => h831 hm arg _s36
  have _s38 : ¬p 131 := fun arg => h876 hm arg _s36
  have _s39 : ¬p 124 := fun arg => h843 hm arg _s12 _s35 _s20 _s37 _s30
  have _s40 : p 128 := Classical.byContradiction (fun arg => h883 hm _s28 _s18 arg _s21 _s38)
  have _s41 : ¬p 6 := fun arg => h826 hm _s39 arg _s6
  exact h866 hm _s40 _s41

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,119,123,-137] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 111 := fun arg => h1121 hm arg
  have _s1 : p 36 := Classical.byContradiction (fun arg => h923 hm v3 arg)
  have _s2 : ¬p 4 := fun arg => h766 hm v1 arg _s1
  have _s3 : ¬p 42 := fun arg => h31 hm arg _s2
  have _s4 : ¬p 135 := fun arg => h1176 hm arg v3
  have _s5 : ¬p 10 := fun arg => h1167 hm _s4 arg
  have _s6 : ¬p 130 := fun arg => h872 hm arg _s5
  have _s7 : ¬p 45 := fun arg => h40 hm arg _s5
  have _s8 : ¬p 2 := fun arg => h689 hm _s0 arg _s1
  have _s9 : ¬p 117 := fun arg => h761 hm arg _s8
  have _s10 : ¬p 41 := fun arg => h28 hm arg _s8
  have _s11 : ¬p 43 := fun arg => h34 hm arg v0
  have _s12 : ¬p 128 := fun arg => h866 hm arg v0
  have _s13 : p 44 := Classical.byContradiction (fun arg => h942 hm _s10 _s3 _s11 arg _s7)
  have _s14 : p 8 := Classical.byContradiction (fun arg => h37 hm _s13 arg)
  have _s15 : ¬p 9 := fun arg => h38 hm _s13 arg
  have _s16 : p 129 := Classical.byContradiction (fun arg => h871 hm arg _s14 _s1)
  have _s17 : ¬p 32 := fun arg => h1172 hm arg _s14 v1 _s15 v2 _s9
  have _s18 : p 131 := Classical.byContradiction (fun arg => h883 hm _s16 _s15 _s12 _s6 arg)
  exact h876 hm _s18 _s17

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,123,-137] := by
  intro v0 v1 v2
  have _s0 : ¬p 111 := fun arg => h1121 hm arg
  have _s1 : ¬p 71 := fun arg => h1001 hm arg
  have _s2 : ¬p 135 := fun arg => h1176 hm arg v2
  have _s3 : ¬p 10 := fun arg => h1167 hm _s2 arg
  have _s4 : ¬p 45 := fun arg => h40 hm arg _s3
  have _s5 : p 36 := Classical.byContradiction (fun arg => h923 hm v2 arg)
  have _s6 : ¬p 2 := fun arg => h689 hm _s0 arg _s5
  have _s7 : ¬p 54 := fun arg => h88 hm arg _s6
  have _s8 : ¬p 41 := fun arg => h28 hm arg _s6
  have _s9 : ¬p 4 := fun arg => h766 hm v0 arg _s5
  have _s10 : ¬p 42 := fun arg => h31 hm arg _s9
  have _s11 : ¬p 55 := fun arg => h91 hm arg _s9
  have _s12 : p 6 := Classical.byContradiction (fun arg => h1177 hm arg v0 v1 v2)
  have _s13 : p 56 := Classical.byContradiction (fun arg => h955 hm arg _s12)
  have _s14 : ¬p 20 := fun arg => h233 hm _s1 _s12 arg
  have _s15 : ¬p 53 := fun arg => h86 hm arg _s14
  have _s16 : p 7 := Classical.byContradiction (fun arg => h112 hm _s13 arg _s15 _s7 _s11)
  have _s17 : ¬p 43 := fun arg => h35 hm arg _s16
  have _s18 : ¬p 129 := fun arg => h1155 hm _s16 arg
  have _s19 : p 44 := Classical.byContradiction (fun arg => h942 hm _s8 _s10 _s17 arg _s4)
  have _s20 : ¬p 8 := fun arg => h871 hm _s18 arg _s5
  exact h37 hm _s19 _s20

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-137] := by
  intro v0 v1
  have _s0 : ¬p 111 := fun arg => h1121 hm arg
  have _s1 : ¬p 112 := fun arg => h1122 hm arg
  have _s2 : ¬p 135 := fun arg => h1176 hm arg v1
  have _s3 : p 37 := Classical.byContradiction (fun arg => h929 hm v1 arg _s2)
  have _s4 : ¬p 105 := fun arg => h1101 hm _s3 arg
  have _s5 : ¬p 10 := fun arg => h1167 hm _s2 arg
  have _s6 : ¬p 133 := fun arg => h901 hm arg _s5
  have _s7 : ¬p 121 := fun arg => h773 hm arg _s5
  have _s8 : ¬p 45 := fun arg => h40 hm arg _s5
  have _s9 : p 36 := Classical.byContradiction (fun arg => h923 hm v1 arg)
  have _s10 : ¬p 2 := fun arg => h689 hm _s0 arg _s9
  have _s11 : ¬p 117 := fun arg => h761 hm arg _s10
  have _s12 : ¬p 41 := fun arg => h28 hm arg _s10
  have _s13 : p 118 := Classical.byContradiction (fun arg => h1178 hm arg v0 v1)
  have _s14 : p 4 := Classical.byContradiction (fun arg => h764 hm _s13 arg)
  have _s15 : ¬p 34 := fun arg => h692 hm _s1 _s14 arg
  have _s16 : ¬p 32 := fun arg => h615 hm _s4 _s14 arg
  have _s17 : ¬p 119 := fun arg => h768 hm arg _s15
  have _s18 : ¬p 134 := fun arg => h905 hm arg _s15
  have _s19 : ¬p 120 := fun arg => h771 hm arg _s16
  have _s20 : p 5 := Classical.byContradiction (fun arg => h786 hm _s13 arg _s11 _s17 _s19 _s7 v0)
  have _s21 : ¬p 42 := fun arg => h32 hm arg _s20
  have _s22 : ¬p 124 := fun arg => h1145 hm _s20 arg
  have _s23 : ¬p 6 := fun arg => h826 hm _s22 arg _s9
  have _s24 : ¬p 43 := fun arg => h34 hm arg _s23
  have _s25 : p 44 := Classical.byContradiction (fun arg => h942 hm _s12 _s21 _s24 arg _s8)
  have _s26 : p 8 := Classical.byContradiction (fun arg => h37 hm _s25 arg)
  have _s27 : ¬p 9 := fun arg => h38 hm _s25 arg
  have _s28 : p 132 := Classical.byContradiction (fun arg => h1161 hm arg _s26)
  exact h907 hm _s28 _s27 _s6 _s18

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,-137] := by
  intro v0 v1
  have _s0 : ¬p 111 := fun arg => h1121 hm arg
  have _s1 : ¬p 70 := fun arg => h1000 hm arg
  have _s2 : p 122 := Classical.byContradiction (fun arg => h1179 hm arg v1)
  have _s3 : p 28 := Classical.byContradiction (fun arg => h777 hm _s2 arg)
  have _s4 : p 75 := Classical.byContradiction (fun arg => h1004 hm arg _s3)
  have _s5 : ¬p 17 := fun arg => h1022 hm arg _s4
  have _s6 : p 36 := Classical.byContradiction (fun arg => h923 hm v1 arg)
  have _s7 : ¬p 2 := fun arg => h689 hm _s0 arg _s6
  have _s8 : ¬p 49 := fun arg => h55 hm arg _s7
  have _s9 : ¬p 48 := fun arg => h59 hm arg _s5 _s8
  have _s10 : ¬p 16 := fun arg => h944 hm _s9 arg
  have _s11 : ¬p 81 := fun arg => h318 hm arg _s10
  have _s12 : ¬p 135 := fun arg => h1176 hm arg v1
  have _s13 : p 37 := Classical.byContradiction (fun arg => h929 hm v1 arg _s12)
  have _s14 : ¬p 107 := fun arg => h1103 hm _s13 arg
  have _s15 : ¬p 8 := fun arg => h621 hm _s14 arg _s3
  have _s16 : ¬p 79 := fun arg => h311 hm arg _s15
  have _s17 : ¬p 109 := fun arg => h1104 hm _s13 arg
  have _s18 : ¬p 24 := fun arg => h1098 hm _s17 arg
  have _s19 : ¬p 77 := fun arg => h306 hm arg _s18
  have _s20 : ¬p 10 := fun arg => h1167 hm _s12 arg
  have _s21 : ¬p 80 := fun arg => h314 hm arg _s20
  have _s22 : p 4 := Classical.byContradiction (fun arg => h764 hm v0 arg)
  have _s23 : ¬p 29 := fun arg => h1139 hm arg v0
  have _s24 : ¬p 22 := fun arg => h230 hm _s1 _s22 arg
  have _s25 : p 78 := Classical.byContradiction (fun arg => h1007 hm _s4 _s23 _s19 arg _s16 _s21 _s11)
  exact h309 hm _s25 _s24

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137] := by
  intro v0
  have _s0 : ¬p 111 := fun arg => h1121 hm arg
  have _s1 : ¬p 71 := fun arg => h1001 hm arg
  have _s2 : p 36 := Classical.byContradiction (fun arg => h923 hm v0 arg)
  have _s3 : ¬p 2 := fun arg => h689 hm _s0 arg _s2
  have _s4 : ¬p 41 := fun arg => h28 hm arg _s3
  have _s5 : ¬p 49 := fun arg => h55 hm arg _s3
  have _s6 : ¬p 54 := fun arg => h88 hm arg _s3
  have _s7 : ¬p 135 := fun arg => h1176 hm arg v0
  have _s8 : ¬p 10 := fun arg => h1167 hm _s7 arg
  have _s9 : p 37 := Classical.byContradiction (fun arg => h929 hm v0 arg _s7)
  have _s10 : ¬p 45 := fun arg => h40 hm arg _s8
  have _s11 : ¬p 107 := fun arg => h1103 hm _s9 arg
  have _s12 : p 122 := Classical.byContradiction (fun arg => h1179 hm arg v0)
  have _s13 : p 28 := Classical.byContradiction (fun arg => h777 hm _s12 arg)
  have _s14 : p 75 := Classical.byContradiction (fun arg => h1004 hm arg _s13)
  have _s15 : ¬p 8 := fun arg => h621 hm _s11 arg _s13
  have _s16 : ¬p 17 := fun arg => h1022 hm arg _s14
  have _s17 : ¬p 44 := fun arg => h37 hm arg _s15
  have _s18 : ¬p 48 := fun arg => h59 hm arg _s16 _s5
  have _s19 : ¬p 16 := fun arg => h944 hm _s18 arg
  have _s20 : ¬p 55 := fun arg => h92 hm arg _s19
  have _s21 : ¬p 118 := fun arg => h1180 hm arg v0
  have _s22 : ¬p 4 := fun arg => h766 hm _s21 arg _s2
  have _s23 : ¬p 42 := fun arg => h31 hm arg _s22
  have _s24 : p 43 := Classical.byContradiction (fun arg => h942 hm _s4 _s23 arg _s17 _s10)
  have _s25 : p 6 := Classical.byContradiction (fun arg => h34 hm _s24 arg)
  have _s26 : ¬p 7 := fun arg => h35 hm _s24 arg
  have _s27 : p 56 := Classical.byContradiction (fun arg => h955 hm arg _s25)
  have _s28 : ¬p 20 := fun arg => h233 hm _s1 _s25 arg
  have _s29 : p 53 := Classical.byContradiction (fun arg => h112 hm _s27 _s26 arg _s6 _s20)
  exact h86 hm _s29 _s28

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 136 := fun arg => h1181 hm arg
  exact h1168 hm _s0 v0

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1182 hm arg
  exact h21 hm v0 _s0

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1182 hm arg
  exact h608 hm v0 _s0

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1182 hm arg
  exact h765 hm v0 _s0

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1182 hm arg
  exact h825 hm v0 _s0

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1182 hm arg
  exact h870 hm v0 _s0

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1182 hm arg
  exact h902 hm v0 _s0

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,55,42,46,120,5] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 71 := fun arg => h1001 hm arg
  have _s1 : ¬p 133 := fun arg => h1188 hm arg
  have _s2 : ¬p 55 := fun arg => h91 hm arg v5
  have _s3 : ¬p 42 := fun arg => h31 hm arg v5
  have _s4 : p 56 := Classical.byContradiction (fun arg => h955 hm arg v0)
  have _s5 : ¬p 20 := fun arg => h233 hm _s0 v0 arg
  have _s6 : ¬p 34 := fun arg => h769 hm v4 v0 arg
  have _s7 : ¬p 53 := fun arg => h86 hm arg _s5
  have _s8 : ¬p 134 := fun arg => h905 hm arg _s6
  have _s9 : p 7 := Classical.byContradiction (fun arg => h112 hm _s4 arg _s7 v1 _s2)
  have _s10 : ¬p 43 := fun arg => h35 hm arg _s9
  have _s11 : p 44 := Classical.byContradiction (fun arg => h942 hm v2 _s3 _s10 arg v3)
  have _s12 : p 8 := Classical.byContradiction (fun arg => h37 hm _s11 arg)
  have _s13 : ¬p 9 := fun arg => h38 hm _s11 arg
  have _s14 : p 132 := Classical.byContradiction (fun arg => h1161 hm arg _s12)
  exact h907 hm _s14 _s13 _s1 _s8

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,80,81,82,23,5] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 115 := fun arg => h1125 hm arg
  have _s1 : ¬p 16 := fun arg => h1006 hm v3 arg
  have _s2 : ¬p 60 := fun arg => h127 hm arg _s1
  have _s3 : ¬p 78 := fun arg => h309 hm arg v4
  have _s4 : ¬p 57 := fun arg => h118 hm arg v4
  have _s5 : ¬p 77 := fun arg => h305 hm arg v5
  have _s6 : ¬p 59 := fun arg => h123 hm arg v5
  have _s7 : ¬p 42 := fun arg => h31 hm arg v5
  have _s8 : p 28 := Classical.byContradiction (fun arg => h300 hm v0 arg)
  have _s9 : p 29 := Classical.byContradiction (fun arg => h1007 hm v0 arg _s5 _s3 v1 v2 v3)
  have _s10 : ¬p 10 := fun arg => h701 hm _s0 arg _s8
  have _s11 : ¬p 117 := fun arg => h1138 hm _s9 arg
  have _s12 : ¬p 119 := fun arg => h1140 hm _s9 arg
  have _s13 : ¬p 45 := fun arg => h40 hm arg _s10
  have _s14 : ¬p 2 := fun arg => h1131 hm _s11 arg
  have _s15 : ¬p 41 := fun arg => h28 hm arg _s14
  have _s16 : ¬p 54 := fun arg => h88 hm arg _s14
  have _s17 : ¬p 58 := fun arg => h120 hm arg _s14
  have _s18 : ¬p 6 := fun arg => h1189 hm arg _s16 _s15 _s13 _s12 v5
  have _s19 : ¬p 43 := fun arg => h34 hm arg _s18
  have _s20 : p 44 := Classical.byContradiction (fun arg => h942 hm _s15 _s7 _s19 arg _s13)
  have _s21 : p 8 := Classical.byContradiction (fun arg => h37 hm _s20 arg)
  have _s22 : ¬p 9 := fun arg => h38 hm _s20 arg
  have _s23 : p 61 := Classical.byContradiction (fun arg => h963 hm arg _s21)
  exact h156 hm _s23 _s22 _s4 _s17 _s6 _s2

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,49] := by
  intro v0 v1
  have _s0 : p 2 := Classical.byContradiction (fun arg => h28 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h29 hm v0 arg
  have _s2 : p 49 := Classical.byContradiction (fun arg => h945 hm arg _s0)
  exact h61 hm _s2 _s1 v1

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 136 := fun arg => h1181 hm arg
  have _s1 : p 10 := Classical.byContradiction (fun arg => h40 hm v0 arg)
  have _s2 : ¬p 11 := fun arg => h41 hm v0 arg
  have _s3 : p 135 := Classical.byContradiction (fun arg => h1167 hm arg _s1)
  exact h925 hm _s3 _s2 _s0

private theorem h1193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,80,61,58,60] := by
  intro v0 v1 v2 v3 v4
  have _s0 : p 8 := Classical.byContradiction (fun arg => h37 hm v0 arg)
  have _s1 : ¬p 9 := fun arg => h38 hm v0 arg
  have _s2 : p 61 := Classical.byContradiction (fun arg => h963 hm arg _s0)
  have _s3 : ¬p 20 := fun arg => h313 hm v1 _s0 arg
  have _s4 : p 58 := Classical.byContradiction (fun arg => h156 hm _s2 _s1 v3 arg v4 v2)
  exact h121 hm _s4 _s3

private theorem h1194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,81,56] := by
  intro v0 v1 v2
  have _s0 : ¬p 71 := fun arg => h1001 hm arg
  have _s1 : ¬p 113 := fun arg => h1123 hm arg
  have _s2 : ¬p 129 := fun arg => h1187 hm arg
  have _s3 : p 6 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s4 : ¬p 7 := fun arg => h35 hm v0 arg
  have _s5 : p 56 := Classical.byContradiction (fun arg => h955 hm arg _s3)
  have _s6 : ¬p 20 := fun arg => h233 hm _s0 _s3 arg
  have _s7 : ¬p 32 := fun arg => h695 hm _s1 _s3 arg
  have _s8 : p 128 := Classical.byContradiction (fun arg => h1153 hm arg _s3)
  have _s9 : ¬p 53 := fun arg => h86 hm arg _s6
  have _s10 : ¬p 131 := fun arg => h876 hm arg _s7
  have _s11 : p 54 := Classical.byContradiction (fun arg => h112 hm _s5 _s4 _s9 arg v2)
  have _s12 : p 130 := Classical.byContradiction (fun arg => h878 hm _s8 _s4 _s2 arg _s10)
  have _s13 : p 18 := Classical.byContradiction (fun arg => h89 hm _s11 arg)
  have _s14 : p 10 := Classical.byContradiction (fun arg => h872 hm _s12 arg)
  exact h316 hm v1 _s14 _s13

private theorem h1195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,82,23,5] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 45 := fun arg => h1192 hm arg
  have _s1 : ¬p 114 := fun arg => h1124 hm arg
  have _s2 : ¬p 133 := fun arg => h1188 hm arg
  have _s3 : ¬p 115 := fun arg => h1125 hm arg
  have _s4 : ¬p 124 := fun arg => h1186 hm arg
  have _s5 : ¬p 16 := fun arg => h1006 hm v1 arg
  have _s6 : ¬p 48 := fun arg => h53 hm arg _s5
  have _s7 : ¬p 41 := fun arg => h1191 hm arg _s6
  have _s8 : ¬p 60 := fun arg => h127 hm arg _s5
  have _s9 : ¬p 78 := fun arg => h309 hm arg v2
  have _s10 : ¬p 57 := fun arg => h118 hm arg v2
  have _s11 : ¬p 123 := fun arg => h821 hm arg v3
  have _s12 : ¬p 77 := fun arg => h305 hm arg v3
  have _s13 : ¬p 59 := fun arg => h123 hm arg v3
  have _s14 : ¬p 55 := fun arg => h91 hm arg v3
  have _s15 : ¬p 42 := fun arg => h31 hm arg v3
  have _s16 : ¬p 43 := fun arg => h1194 hm arg v0 _s14
  have _s17 : p 44 := Classical.byContradiction (fun arg => h942 hm _s7 _s15 _s16 arg _s0)
  have _s18 : p 8 := Classical.byContradiction (fun arg => h37 hm _s17 arg)
  have _s19 : ¬p 9 := fun arg => h38 hm _s17 arg
  have _s20 : p 79 := Classical.byContradiction (fun arg => h1193 hm _s17 arg _s8 _s10 _s13)
  have _s21 : ¬p 30 := fun arg => h698 hm _s1 _s18 arg
  have _s22 : p 132 := Classical.byContradiction (fun arg => h1161 hm arg _s18)
  have _s23 : p 134 := Classical.byContradiction (fun arg => h907 hm _s22 _s19 _s2 arg)
  have _s24 : p 75 := Classical.byContradiction (fun arg => h1017 hm _s20 _s19 arg _s12 _s9 v0 v1)
  have _s25 : ¬p 127 := fun arg => h834 hm arg _s21
  have _s26 : p 34 := Classical.byContradiction (fun arg => h905 hm _s23 arg)
  have _s27 : p 28 := Classical.byContradiction (fun arg => h300 hm _s24 arg)
  have _s28 : p 125 := Classical.byContradiction (fun arg => h829 hm arg _s18 _s26)
  have _s29 : ¬p 10 := fun arg => h701 hm _s3 arg _s27
  have _s30 : p 126 := Classical.byContradiction (fun arg => h848 hm _s28 _s19 _s11 _s4 arg _s25)
  exact h830 hm _s30 _s29

private theorem h1196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,23,5] := by
  intro v0 v1 v2
  have _s0 : ¬p 72 := fun arg => h1002 hm arg
  have _s1 : ¬p 45 := fun arg => h1192 hm arg
  have _s2 : ¬p 42 := fun arg => h31 hm arg v2
  have _s3 : ¬p 16 := fun arg => h1006 hm v0 arg
  have _s4 : ¬p 48 := fun arg => h53 hm arg _s3
  have _s5 : ¬p 41 := fun arg => h1191 hm arg _s4
  have _s6 : p 80 := Classical.byContradiction (fun arg => h1195 hm arg v0 v1 v2)
  have _s7 : p 10 := Classical.byContradiction (fun arg => h314 hm _s6 arg)
  have _s8 : p 18 := Classical.byContradiction (fun arg => h315 hm _s6 arg)
  have _s9 : p 11 := Classical.byContradiction (fun arg => h42 hm _s1 _s7 arg)
  have _s10 : ¬p 8 := fun arg => h236 hm _s0 arg _s8
  have _s11 : ¬p 65 := fun arg => h982 hm _s9 arg
  have _s12 : ¬p 44 := fun arg => h37 hm arg _s10
  have _s13 : ¬p 6 := fun arg => h173 hm _s11 arg _s8
  have _s14 : p 43 := Classical.byContradiction (fun arg => h942 hm _s5 _s2 arg _s12 _s1)
  exact h34 hm _s14 _s13

private theorem h1197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-3,23,5] := by
  intro v0 v1 v2
  have _s0 : ¬p 73 := fun arg => h1003 hm arg
  have _s1 : ¬p 72 := fun arg => h1002 hm arg
  have _s2 : p 81 := Classical.byContradiction (fun arg => h1196 hm arg v1 v2)
  have _s3 : p 16 := Classical.byContradiction (fun arg => h318 hm _s2 arg)
  have _s4 : ¬p 10 := fun arg => h239 hm _s0 arg _s3
  have _s5 : ¬p 80 := fun arg => h314 hm arg _s4
  have _s6 : ¬p 55 := fun arg => h91 hm arg v2
  have _s7 : ¬p 43 := fun arg => h1194 hm arg _s5 _s6
  have _s8 : p 48 := Classical.byContradiction (fun arg => h944 hm arg _s3)
  have _s9 : ¬p 3 := fun arg => h947 hm arg _s8
  have _s10 : ¬p 57 := fun arg => h118 hm arg v1
  have _s11 : ¬p 59 := fun arg => h123 hm arg v2
  have _s12 : ¬p 52 := fun arg => h70 hm arg v2
  have _s13 : p 51 := Classical.byContradiction (fun arg => h69 hm arg v0 _s3)
  have _s14 : p 50 := Classical.byContradiction (fun arg => h77 hm _s13 _s9 arg _s12)
  have _s15 : p 18 := Classical.byContradiction (fun arg => h65 hm _s14 arg)
  have _s16 : ¬p 8 := fun arg => h236 hm _s1 arg _s15
  have _s17 : p 54 := Classical.byContradiction (fun arg => h90 hm arg v0 _s15)
  have _s18 : ¬p 61 := fun arg => h129 hm arg _s16
  have _s19 : ¬p 7 := fun arg => h960 hm arg _s17
  have _s20 : ¬p 6 := fun arg => h36 hm _s7 arg _s19
  have _s21 : ¬p 56 := fun arg => h94 hm arg _s20
  have _s22 : ¬p 60 := fun arg => h126 hm arg _s20
  have _s23 : p 53 := Classical.byContradiction (fun arg => h102 hm _s17 _s9 arg _s6 _s21)
  have _s24 : ¬p 58 := fun arg => h138 hm arg _s9 _s10 _s11 _s22 _s18
  have _s25 : p 20 := Classical.byContradiction (fun arg => h86 hm _s23 arg)
  exact h122 hm _s24 v0 _s25

private theorem h1198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [23,5] := by
  intro v0 v1
  have _s0 : ¬p 73 := fun arg => h1003 hm arg
  have _s1 : ¬p 45 := fun arg => h1192 hm arg
  have _s2 : ¬p 59 := fun arg => h123 hm arg v1
  have _s3 : ¬p 55 := fun arg => h91 hm arg v1
  have _s4 : ¬p 42 := fun arg => h31 hm arg v1
  have _s5 : ¬p 57 := fun arg => h118 hm arg v0
  have _s6 : p 81 := Classical.byContradiction (fun arg => h1196 hm arg v0 v1)
  have _s7 : p 16 := Classical.byContradiction (fun arg => h318 hm _s6 arg)
  have _s8 : p 48 := Classical.byContradiction (fun arg => h944 hm arg _s7)
  have _s9 : ¬p 10 := fun arg => h239 hm _s0 arg _s7
  have _s10 : ¬p 80 := fun arg => h314 hm arg _s9
  have _s11 : ¬p 43 := fun arg => h1194 hm arg _s10 _s3
  have _s12 : ¬p 2 := fun arg => h1197 hm arg v0 v1
  have _s13 : ¬p 41 := fun arg => h28 hm arg _s12
  have _s14 : ¬p 49 := fun arg => h55 hm arg _s12
  have _s15 : p 44 := Classical.byContradiction (fun arg => h942 hm _s13 _s4 _s11 arg _s1)
  have _s16 : p 17 := Classical.byContradiction (fun arg => h59 hm _s8 arg _s14)
  have _s17 : p 8 := Classical.byContradiction (fun arg => h37 hm _s15 arg)
  have _s18 : ¬p 79 := fun arg => h1025 hm _s16 arg
  have _s19 : p 61 := Classical.byContradiction (fun arg => h963 hm arg _s17)
  have _s20 : p 60 := Classical.byContradiction (fun arg => h1193 hm _s15 _s18 arg _s5 _s2)
  have _s21 : ¬p 7 := fun arg => h155 hm arg _s16 _s19
  have _s22 : p 6 := Classical.byContradiction (fun arg => h126 hm _s20 arg)
  exact h36 hm _s11 _s22 _s21

private theorem h1199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,5] := by
  intro v0 v1
  have _s0 : ¬p 114 := fun arg => h1124 hm arg
  have _s1 : ¬p 133 := fun arg => h1188 hm arg
  have _s2 : ¬p 124 := fun arg => h1186 hm arg
  have _s3 : ¬p 45 := fun arg => h1192 hm arg
  have _s4 : ¬p 115 := fun arg => h1125 hm arg
  have _s5 : ¬p 113 := fun arg => h1123 hm arg
  have _s6 : ¬p 118 := fun arg => h1185 hm arg
  have _s7 : p 22 := Classical.byContradiction (fun arg => h1198 hm arg v1)
  have _s8 : p 57 := Classical.byContradiction (fun arg => h962 hm arg _s7)
  have _s9 : ¬p 9 := fun arg => h968 hm arg _s8
  have _s10 : ¬p 123 := fun arg => h821 hm arg v1
  have _s11 : ¬p 30 := fun arg => h698 hm _s0 v0 arg
  have _s12 : p 132 := Classical.byContradiction (fun arg => h1161 hm arg v0)
  have _s13 : ¬p 121 := fun arg => h774 hm arg _s11
  have _s14 : ¬p 127 := fun arg => h834 hm arg _s11
  have _s15 : p 134 := Classical.byContradiction (fun arg => h907 hm _s12 _s9 _s1 arg)
  have _s16 : p 34 := Classical.byContradiction (fun arg => h905 hm _s15 arg)
  have _s17 : p 125 := Classical.byContradiction (fun arg => h829 hm arg v0 _s16)
  have _s18 : p 126 := Classical.byContradiction (fun arg => h848 hm _s17 _s9 _s10 _s2 arg _s14)
  have _s19 : p 10 := Classical.byContradiction (fun arg => h830 hm _s18 arg)
  have _s20 : p 32 := Classical.byContradiction (fun arg => h831 hm _s18 arg)
  have _s21 : p 11 := Classical.byContradiction (fun arg => h42 hm _s3 _s19 arg)
  have _s22 : ¬p 28 := fun arg => h701 hm _s4 _s19 arg
  have _s23 : ¬p 6 := fun arg => h695 hm _s5 arg _s20
  have _s24 : p 120 := Classical.byContradiction (fun arg => h772 hm arg v0 _s20)
  have _s25 : ¬p 63 := fun arg => h980 hm _s21 arg
  have _s26 : ¬p 33 := fun arg => h858 hm _s21 arg _s17
  have _s27 : ¬p 122 := fun arg => h777 hm arg _s22
  have _s28 : ¬p 119 := fun arg => h767 hm arg _s23
  have _s29 : ¬p 2 := fun arg => h167 hm _s25 arg _s7
  have _s30 : p 117 := Classical.byContradiction (fun arg => h801 hm _s24 _s26 arg _s6 _s28 _s13 _s27)
  exact h761 hm _s30 _s29

private theorem h1200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,5] := by
  intro v0 v1
  have _s0 : ¬p 45 := fun arg => h1192 hm arg
  have _s1 : ¬p 69 := fun arg => h999 hm arg
  have _s2 : ¬p 73 := fun arg => h1003 hm arg
  have _s3 : ¬p 8 := fun arg => h1199 hm arg v1
  have _s4 : ¬p 66 := fun arg => h174 hm arg _s3
  have _s5 : ¬p 44 := fun arg => h37 hm arg _s3
  have _s6 : p 22 := Classical.byContradiction (fun arg => h1198 hm arg v1)
  have _s7 : ¬p 64 := fun arg => h168 hm arg v1
  have _s8 : ¬p 52 := fun arg => h70 hm arg v1
  have _s9 : ¬p 42 := fun arg => h31 hm arg v1
  have _s10 : p 41 := Classical.byContradiction (fun arg => h942 hm arg _s9 v0 _s5 _s0)
  have _s11 : p 2 := Classical.byContradiction (fun arg => h28 hm _s10 arg)
  have _s12 : ¬p 3 := fun arg => h29 hm _s10 arg
  have _s13 : p 48 := Classical.byContradiction (fun arg => h1191 hm _s10 arg)
  have _s14 : ¬p 24 := fun arg => h227 hm _s1 _s11 arg
  have _s15 : p 63 := Classical.byContradiction (fun arg => h167 hm arg _s11 _s6)
  have _s16 : p 16 := Classical.byContradiction (fun arg => h53 hm _s13 arg)
  have _s17 : ¬p 62 := fun arg => h163 hm arg _s14
  have _s18 : ¬p 10 := fun arg => h239 hm _s2 arg _s16
  have _s19 : p 51 := Classical.byContradiction (fun arg => h69 hm arg _s11 _s16)
  have _s20 : ¬p 67 := fun arg => h177 hm arg _s18
  have _s21 : p 50 := Classical.byContradiction (fun arg => h77 hm _s19 _s12 arg _s8)
  have _s22 : p 65 := Classical.byContradiction (fun arg => h187 hm _s15 _s12 _s17 _s7 arg _s4 _s20)
  have _s23 : p 18 := Classical.byContradiction (fun arg => h65 hm _s21 arg)
  have _s24 : p 6 := Classical.byContradiction (fun arg => h171 hm _s22 arg)
  have _s25 : p 54 := Classical.byContradiction (fun arg => h90 hm arg _s11 _s23)
  have _s26 : p 7 := Classical.byContradiction (fun arg => h36 hm v0 _s24 arg)
  exact h960 hm _s26 _s25

private theorem h1201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : ¬p 133 := fun arg => h1188 hm arg
  have _s1 : ¬p 113 := fun arg => h1123 hm arg
  have _s2 : ¬p 129 := fun arg => h1187 hm arg
  have _s3 : p 22 := Classical.byContradiction (fun arg => h1198 hm arg v0)
  have _s4 : p 102 := Classical.byContradiction (fun arg => h1075 hm arg _s3)
  have _s5 : ¬p 35 := fun arg => h1081 hm arg _s4
  have _s6 : ¬p 8 := fun arg => h1199 hm arg v0
  have _s7 : ¬p 132 := fun arg => h898 hm arg _s6
  have _s8 : ¬p 134 := fun arg => h916 hm arg _s5 _s7 _s0
  have _s9 : ¬p 34 := fun arg => h1162 hm _s8 arg
  have _s10 : ¬p 130 := fun arg => h873 hm arg _s9
  have _s11 : p 43 := Classical.byContradiction (fun arg => h1200 hm arg v0)
  have _s12 : p 6 := Classical.byContradiction (fun arg => h34 hm _s11 arg)
  have _s13 : ¬p 7 := fun arg => h35 hm _s11 arg
  have _s14 : ¬p 32 := fun arg => h695 hm _s1 _s12 arg
  have _s15 : p 128 := Classical.byContradiction (fun arg => h1153 hm arg _s12)
  have _s16 : ¬p 131 := fun arg => h876 hm arg _s14
  exact h878 hm _s15 _s13 _s2 _s10 _s16

private theorem h1202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1201 hm arg)
  exact h949 hm v0 _s0

private theorem h1203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1201 hm arg)
  have _s1 : ¬p 70 := fun arg => h1000 hm arg
  exact h230 hm _s1 _s0 v0

private theorem h1204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1201 hm arg)
  have _s1 : ¬p 112 := fun arg => h1122 hm arg
  exact h692 hm _s1 _s0 v0

private theorem h1205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124] := by
  intro v0
  have _s0 : p 4 := Classical.byContradiction (fun arg => h1201 hm arg)
  exact h1143 hm v0 _s0

private theorem h1206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20] := by
  intro v0
  have _s0 : p 52 := Classical.byContradiction (fun arg => h1202 hm arg)
  exact h951 hm v0 _s0

private theorem h1207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1203 hm arg
  exact h14 hm v0 _s0

private theorem h1208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1203 hm arg
  exact h118 hm v0 _s0

private theorem h1209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1203 hm arg
  exact h166 hm v0 _s0

private theorem h1210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1203 hm arg
  exact h309 hm v0 _s0

private theorem h1211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1203 hm arg
  exact h389 hm v0 _s0

private theorem h1212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1203 hm arg
  exact h469 hm v0 _s0

private theorem h1213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1203 hm arg
  exact h549 hm v0 _s0

private theorem h1214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1204 hm arg
  exact h20 hm v0 _s0

private theorem h1215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1204 hm arg
  exact h531 hm v0 _s0

private theorem h1216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1204 hm arg
  exact h611 hm v0 _s0

private theorem h1217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1204 hm arg
  exact h768 hm v0 _s0

private theorem h1218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1204 hm arg
  exact h828 hm v0 _s0

private theorem h1219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1204 hm arg
  exact h873 hm v0 _s0

private theorem h1220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1204 hm arg
  exact h905 hm v0 _s0

private theorem h1221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 123 := Classical.byContradiction (fun arg => h1205 hm arg)
  exact h1149 hm v0 _s0

private theorem h1222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19,-7] := by
  intro v0 v1
  have _s0 : ¬p 71 := fun arg => h1001 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h1201 hm arg)
  have _s2 : ¬p 130 := fun arg => h1219 hm arg
  have _s3 : ¬p 129 := fun arg => h1187 hm arg
  have _s4 : ¬p 113 := fun arg => h1123 hm arg
  have _s5 : p 52 := Classical.byContradiction (fun arg => h1202 hm arg)
  have _s6 : ¬p 57 := fun arg => h1208 hm arg
  have _s7 : ¬p 45 := fun arg => h1192 hm arg
  have _s8 : ¬p 32 := fun arg => h695 hm _s4 v1 arg
  have _s9 : ¬p 131 := fun arg => h876 hm arg _s8
  have _s10 : p 128 := Classical.byContradiction (fun arg => h1153 hm arg v1)
  have _s11 : p 7 := Classical.byContradiction (fun arg => h878 hm _s10 arg _s3 _s2 _s9)
  have _s12 : ¬p 55 := fun arg => h961 hm _s11 arg
  have _s13 : ¬p 16 := fun arg => h93 hm _s12 _s1 arg
  have _s14 : ¬p 48 := fun arg => h53 hm arg _s13
  have _s15 : ¬p 41 := fun arg => h1191 hm arg _s14
  have _s16 : ¬p 60 := fun arg => h127 hm arg _s13
  have _s17 : ¬p 51 := fun arg => h68 hm arg _s13
  have _s18 : ¬p 43 := fun arg => h35 hm arg _s11
  have _s19 : ¬p 20 := fun arg => h233 hm _s0 v1 arg
  have _s20 : ¬p 79 := fun arg => h312 hm arg _s19
  have _s21 : ¬p 50 := fun arg => h65 hm arg v0
  have _s22 : ¬p 59 := fun arg => h124 hm arg v0
  have _s23 : p 5 := Classical.byContradiction (fun arg => h81 hm _s5 arg _s21 _s17)
  have _s24 : ¬p 44 := fun arg => h1193 hm arg _s20 _s16 _s6 _s22
  have _s25 : ¬p 42 := fun arg => h32 hm arg _s23
  exact h942 hm _s15 _s25 _s18 _s24 _s7

private theorem h1223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7] := by
  intro v0
  have _s0 : ¬p 71 := fun arg => h1001 hm arg
  have _s1 : ¬p 113 := fun arg => h1123 hm arg
  have _s2 : ¬p 130 := fun arg => h1219 hm arg
  have _s3 : ¬p 129 := fun arg => h1187 hm arg
  have _s4 : ¬p 72 := fun arg => h1002 hm arg
  have _s5 : p 4 := Classical.byContradiction (fun arg => h1201 hm arg)
  have _s6 : ¬p 57 := fun arg => h1208 hm arg
  have _s7 : ¬p 20 := fun arg => h233 hm _s0 v0 arg
  have _s8 : ¬p 32 := fun arg => h695 hm _s1 v0 arg
  have _s9 : p 128 := Classical.byContradiction (fun arg => h1153 hm arg v0)
  have _s10 : ¬p 58 := fun arg => h121 hm arg _s7
  have _s11 : ¬p 131 := fun arg => h876 hm arg _s8
  have _s12 : p 7 := Classical.byContradiction (fun arg => h878 hm _s9 arg _s3 _s2 _s11)
  have _s13 : ¬p 55 := fun arg => h961 hm _s12 arg
  have _s14 : ¬p 16 := fun arg => h93 hm _s13 _s5 arg
  have _s15 : ¬p 60 := fun arg => h127 hm arg _s14
  have _s16 : p 18 := Classical.byContradiction (fun arg => h1222 hm arg v0)
  have _s17 : p 50 := Classical.byContradiction (fun arg => h948 hm arg _s16)
  have _s18 : ¬p 8 := fun arg => h236 hm _s4 arg _s16
  have _s19 : p 59 := Classical.byContradiction (fun arg => h125 hm arg _s5 _s16)
  have _s20 : ¬p 5 := fun arg => h952 hm arg _s17
  have _s21 : ¬p 61 := fun arg => h129 hm arg _s18
  exact h144 hm _s19 _s20 _s6 _s10 _s15 _s21

private theorem h1224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1223 hm arg
  exact h4 hm v0 _s0

private theorem h1225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1223 hm arg
  exact h34 hm v0 _s0

private theorem h1226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1223 hm arg
  exact h94 hm v0 _s0

private theorem h1227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1223 hm arg
  exact h126 hm v0 _s0

private theorem h1228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1223 hm arg
  exact h171 hm v0 _s0

private theorem h1229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1223 hm arg
  exact h385 hm v0 _s0

private theorem h1230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1223 hm arg
  exact h539 hm v0 _s0

private theorem h1231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1223 hm arg
  exact h616 hm v0 _s0

private theorem h1232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129] := by
  intro v0
  have _s0 : ¬p 6 := fun arg => h1223 hm arg
  exact h866 hm v0 _s0

private theorem h1233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6,3] := by
  intro v0 v1
  have _s0 : p 52 := Classical.byContradiction (fun arg => h1202 hm arg)
  have _s1 : ¬p 72 := fun arg => h1002 hm arg
  have _s2 : p 4 := Classical.byContradiction (fun arg => h1201 hm arg)
  have _s3 : ¬p 60 := fun arg => h1227 hm arg
  have _s4 : ¬p 57 := fun arg => h1208 hm arg
  have _s5 : ¬p 58 := fun arg => h120 hm arg v1
  have _s6 : ¬p 51 := fun arg => h67 hm arg v1
  have _s7 : p 50 := Classical.byContradiction (fun arg => h81 hm _s0 v0 arg _s6)
  have _s8 : p 18 := Classical.byContradiction (fun arg => h65 hm _s7 arg)
  have _s9 : ¬p 8 := fun arg => h236 hm _s1 arg _s8
  have _s10 : p 59 := Classical.byContradiction (fun arg => h125 hm arg _s2 _s8)
  have _s11 : ¬p 61 := fun arg => h129 hm arg _s9
  exact h144 hm _s10 v0 _s4 _s5 _s3 _s11

private theorem h1234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 134 := fun arg => h1220 hm arg
  have _s1 : ¬p 133 := fun arg => h1188 hm arg
  have _s2 : p 8 := Classical.byContradiction (fun arg => h37 hm v0 arg)
  have _s3 : ¬p 9 := fun arg => h38 hm v0 arg
  have _s4 : p 132 := Classical.byContradiction (fun arg => h1161 hm arg _s2)
  exact h907 hm _s4 _s3 _s1 _s0

private theorem h1235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3] := by
  intro v0
  have _s0 : ¬p 44 := fun arg => h1234 hm arg
  have _s1 : ¬p 43 := fun arg => h1225 hm arg
  have _s2 : ¬p 45 := fun arg => h1192 hm arg
  have _s3 : ¬p 41 := fun arg => h28 hm arg v0
  have _s4 : p 5 := Classical.byContradiction (fun arg => h1233 hm arg v0)
  have _s5 : p 42 := Classical.byContradiction (fun arg => h942 hm _s3 arg _s1 _s0 _s2)
  exact h32 hm _s5 _s4

private theorem h1236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1235 hm arg)
  exact h945 hm v0 _s0

private theorem h1237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1235 hm arg)
  have _s1 : ¬p 69 := fun arg => h999 hm arg
  exact h227 hm _s1 _s0 v0

private theorem h1238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118] := by
  intro v0
  have _s0 : p 2 := Classical.byContradiction (fun arg => h1235 hm arg)
  exact h1131 hm v0 _s0

private theorem h1239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18] := by
  intro v0
  have _s0 : p 49 := Classical.byContradiction (fun arg => h1236 hm arg)
  exact h946 hm v0 _s0

private theorem h1240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1237 hm arg
  exact h15 hm v0 _s0

private theorem h1241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1237 hm arg
  exact h163 hm v0 _s0

private theorem h1242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1237 hm arg
  exact h306 hm v0 _s0

private theorem h1243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1237 hm arg
  exact h466 hm v0 _s0

private theorem h1244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1237 hm arg
  exact h546 hm v0 _s0

private theorem h1245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1237 hm arg
  exact h626 hm v0 _s0

private theorem h1246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : p 117 := Classical.byContradiction (fun arg => h1238 hm arg)
  exact h1138 hm v0 _s0

private theorem h1247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19,6] := by
  intro v0 v1
  have _s0 : p 52 := Classical.byContradiction (fun arg => h1202 hm arg)
  have _s1 : ¬p 73 := fun arg => h1003 hm arg
  have _s2 : ¬p 56 := fun arg => h1226 hm arg
  have _s3 : p 123 := Classical.byContradiction (fun arg => h1205 hm arg)
  have _s4 : ¬p 125 := fun arg => h1218 hm arg
  have _s5 : ¬p 124 := fun arg => h1186 hm arg
  have _s6 : p 4 := Classical.byContradiction (fun arg => h1201 hm arg)
  have _s7 : ¬p 114 := fun arg => h1124 hm arg
  have _s8 : ¬p 65 := fun arg => h1228 hm arg
  have _s9 : ¬p 63 := fun arg => h1209 hm arg
  have _s10 : ¬p 62 := fun arg => h1241 hm arg
  have _s11 : ¬p 50 := fun arg => h65 hm arg v0
  have _s12 : ¬p 54 := fun arg => h89 hm arg v0
  have _s13 : p 51 := Classical.byContradiction (fun arg => h81 hm _s0 v1 _s11 arg)
  have _s14 : p 16 := Classical.byContradiction (fun arg => h68 hm _s13 arg)
  have _s15 : ¬p 10 := fun arg => h239 hm _s1 arg _s14
  have _s16 : p 55 := Classical.byContradiction (fun arg => h93 hm arg _s6 _s14)
  have _s17 : ¬p 67 := fun arg => h177 hm arg _s15
  have _s18 : ¬p 126 := fun arg => h830 hm arg _s15
  have _s19 : p 53 := Classical.byContradiction (fun arg => h107 hm _s16 v1 arg _s12 _s2)
  have _s20 : p 127 := Classical.byContradiction (fun arg => h836 hm _s3 v1 _s5 _s4 _s18 arg)
  have _s21 : p 20 := Classical.byContradiction (fun arg => h86 hm _s19 arg)
  have _s22 : p 30 := Classical.byContradiction (fun arg => h834 hm _s20 arg)
  have _s23 : p 64 := Classical.byContradiction (fun arg => h170 hm arg _s6 _s21)
  have _s24 : ¬p 8 := fun arg => h698 hm _s7 arg _s22
  have _s25 : p 66 := Classical.byContradiction (fun arg => h194 hm _s23 v1 _s10 _s9 _s8 arg _s17)
  exact h174 hm _s25 _s24

private theorem h1248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,67,6] := by
  intro v0 v1 v2
  have _s0 : ¬p 45 := fun arg => h1192 hm arg
  have _s1 : ¬p 62 := fun arg => h1241 hm arg
  have _s2 : ¬p 63 := fun arg => h1209 hm arg
  have _s3 : ¬p 65 := fun arg => h1228 hm arg
  have _s4 : p 67 := Classical.byContradiction (fun arg => h194 hm v0 v2 _s1 _s2 _s3 v1 arg)
  have _s5 : ¬p 11 := fun arg => h981 hm arg v0
  have _s6 : p 10 := Classical.byContradiction (fun arg => h177 hm _s4 arg)
  exact h42 hm _s0 _s6 _s5

private theorem h1249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [6] := by
  intro v0
  have _s0 : ¬p 72 := fun arg => h1002 hm arg
  have _s1 : ¬p 60 := fun arg => h1227 hm arg
  have _s2 : ¬p 19 := fun arg => h1206 hm arg
  have _s3 : ¬p 57 := fun arg => h1208 hm arg
  have _s4 : p 4 := Classical.byContradiction (fun arg => h1201 hm arg)
  have _s5 : p 18 := Classical.byContradiction (fun arg => h1247 hm arg v0)
  have _s6 : ¬p 8 := fun arg => h236 hm _s0 arg _s5
  have _s7 : p 59 := Classical.byContradiction (fun arg => h125 hm arg _s4 _s5)
  have _s8 : ¬p 61 := fun arg => h129 hm arg _s6
  have _s9 : ¬p 66 := fun arg => h174 hm arg _s6
  have _s10 : p 58 := Classical.byContradiction (fun arg => h145 hm _s7 _s2 _s3 arg _s1 _s8)
  have _s11 : p 20 := Classical.byContradiction (fun arg => h121 hm _s10 arg)
  have _s12 : p 64 := Classical.byContradiction (fun arg => h170 hm arg _s4 _s11)
  exact h1248 hm _s12 _s9 v0

private theorem h1250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h1249 hm arg)
  exact h32 hm v0 _s0

private theorem h1251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h1249 hm arg)
  exact h952 hm _s0 v0

private theorem h1252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h1249 hm arg)
  exact h953 hm _s0 v0

private theorem h1253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h1249 hm arg)
  exact h1147 hm _s0 v0

private theorem h1254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : p 5 := Classical.byContradiction (fun arg => h1249 hm arg)
  exact h1148 hm _s0 v0

private theorem h1255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : ¬p 42 := fun arg => h1250 hm arg
  have _s1 : ¬p 45 := fun arg => h1192 hm arg
  have _s2 : ¬p 43 := fun arg => h1225 hm arg
  have _s3 : ¬p 44 := fun arg => h1234 hm arg
  exact h942 hm v0 _s0 _s2 _s3 _s1

private theorem h1256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19] := by
  intro v0
  have _s0 : ¬p 50 := fun arg => h1251 hm arg
  exact h948 hm _s0 v0

private theorem h1257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-17] := by
  intro v0
  have _s0 : ¬p 51 := fun arg => h1252 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h1235 hm arg)
  exact h69 hm _s0 _s1 v0

private theorem h1258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 127 := fun arg => h1254 hm arg
  exact h1144 hm _s0 v0

private theorem h1259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h1255 hm arg)
  exact h29 hm _s0 v0

private theorem h1260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h1255 hm arg)
  exact h1191 hm _s0 v0

private theorem h1261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h1256 hm arg
  exact h89 hm v0 _s0

private theorem h1262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h1256 hm arg
  exact h124 hm v0 _s0

private theorem h1263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h1256 hm arg
  exact h315 hm v0 _s0

private theorem h1264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 18 := fun arg => h1256 hm arg
  exact h395 hm v0 _s0

private theorem h1265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1257 hm arg
  exact h92 hm v0 _s0

private theorem h1266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1257 hm arg
  exact h175 hm v0 _s0

private theorem h1267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 16 := fun arg => h1257 hm arg
  exact h318 hm v0 _s0

private theorem h1268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : p 48 := Classical.byContradiction (fun arg => h1260 hm arg)
  have _s1 : ¬p 16 := fun arg => h1257 hm arg
  exact h53 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1268 hm)

theorem decoded : (numeric data).relabel (decode 6 12) = specification 6 12 [] := by rfl

theorem covered : (specification 6 12 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 6 12) unsat

#print axioms covered

end Green28R06.Pair06x12

