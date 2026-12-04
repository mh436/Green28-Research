import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair07x11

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
   [-34,33],
   [-36,35],
   [-38,37],
   [-40,39],
   [18],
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
   [-48,15],
   [-48,-16],
   [48,-15,16]]

private def chunk2 : List (List Int) :=
  [[41,42,43,44,45,46,47,48],
   [-49,1],
   [-49,17],
   [49,-1,-17],
   [-49,2],
   [-49,18],
   [-50,1],
   [-50,19],
   [50,-1,-19],
   [-51,3],
   [-51,17],
   [51,-3,-17],
   [-50,2,51],
   [-50,20,51],
   [-2,-20,-51],
   [-51,4,50],
   [-51,18,50],
   [-4,-18,-50],
   [-52,1],
   [-52,21],
   [52,-1,-21],
   [-53,3],
   [-53,19],
   [53,-3,-19]]

private def chunk3 : List (List Int) :=
  [[-54,5],
   [-54,17],
   [54,-5,-17],
   [-52,2,53,54],
   [-52,22,53,54],
   [-2,-22,-53],
   [-2,-22,-54],
   [-53,4,52,54],
   [-53,20,52,54],
   [-4,-20,-52],
   [-4,-20,-54],
   [-54,6,52,53],
   [-54,18,52,53],
   [-6,-18,-52],
   [-6,-18,-53],
   [-55,1],
   [-55,23],
   [55,-1,-23],
   [-56,3],
   [-56,21],
   [56,-3,-21],
   [-57,5],
   [-57,19],
   [57,-5,-19]]

private def chunk4 : List (List Int) :=
  [[-58,7],
   [-58,17],
   [58,-7,-17],
   [-55,2,56,57,58],
   [-55,24,56,57,58],
   [-2,-24,-56],
   [-2,-24,-57],
   [-2,-24,-58],
   [-56,4,55,57,58],
   [-56,22,55,57,58],
   [-4,-22,-55],
   [-4,-22,-57],
   [-4,-22,-58],
   [-57,6,55,56,58],
   [-57,20,55,56,58],
   [-6,-20,-55],
   [-6,-20,-56],
   [-6,-20,-58],
   [-58,8,55,56,57],
   [-58,18,55,56,57],
   [-8,-18,-55],
   [-8,-18,-56],
   [-8,-18,-57],
   [-59,1]]

private def chunk5 : List (List Int) :=
  [[-59,25],
   [59,-1,-25],
   [-60,3],
   [-60,23],
   [60,-3,-23],
   [-61,5],
   [-61,21],
   [61,-5,-21],
   [-62,7],
   [-62,19],
   [62,-7,-19],
   [-63,9],
   [-63,17],
   [63,-9,-17],
   [-59,2,60,61,62,63],
   [-59,26,60,61,62,63],
   [-2,-26,-60],
   [-2,-26,-61],
   [-2,-26,-62],
   [-2,-26,-63],
   [-60,4,59,61,62,63],
   [-60,24,59,61,62,63],
   [-4,-24,-59],
   [-4,-24,-61]]

private def chunk6 : List (List Int) :=
  [[-4,-24,-62],
   [-4,-24,-63],
   [-61,6,59,60,62,63],
   [-61,22,59,60,62,63],
   [-6,-22,-59],
   [-6,-22,-60],
   [-6,-22,-62],
   [-6,-22,-63],
   [-62,8,59,60,61,63],
   [-62,20,59,60,61,63],
   [-8,-20,-59],
   [-8,-20,-60],
   [-8,-20,-61],
   [-8,-20,-63],
   [-63,10,59,60,61,62],
   [-63,18,59,60,61,62],
   [-10,-18,-59],
   [-10,-18,-60],
   [-10,-18,-61],
   [-10,-18,-62],
   [-64,1],
   [-64,27],
   [64,-1,-27],
   [-65,3]]

private def chunk7 : List (List Int) :=
  [[-65,25],
   [65,-3,-25],
   [-66,5],
   [-66,23],
   [66,-5,-23],
   [-67,7],
   [-67,21],
   [67,-7,-21],
   [-68,9],
   [-68,19],
   [68,-9,-19],
   [-69,11],
   [-69,17],
   [69,-11,-17],
   [-64,2,65,66,67,68,69],
   [-64,28,65,66,67,68,69],
   [-2,-28,-65],
   [-2,-28,-66],
   [-2,-28,-67],
   [-2,-28,-68],
   [-2,-28,-69],
   [-65,4,64,66,67,68,69],
   [-65,26,64,66,67,68,69],
   [-4,-26,-64]]

private def chunk8 : List (List Int) :=
  [[-4,-26,-66],
   [-4,-26,-67],
   [-4,-26,-68],
   [-4,-26,-69],
   [-66,6,64,65,67,68,69],
   [-66,24,64,65,67,68,69],
   [-6,-24,-64],
   [-6,-24,-65],
   [-6,-24,-67],
   [-6,-24,-68],
   [-6,-24,-69],
   [-67,8,64,65,66,68,69],
   [-67,22,64,65,66,68,69],
   [-8,-22,-64],
   [-8,-22,-65],
   [-8,-22,-66],
   [-8,-22,-68],
   [-8,-22,-69],
   [-68,10,64,65,66,67,69],
   [-68,20,64,65,66,67,69],
   [-10,-20,-64],
   [-10,-20,-65],
   [-10,-20,-66],
   [-10,-20,-67]]

private def chunk9 : List (List Int) :=
  [[-10,-20,-69],
   [-69,12,64,65,66,67,68],
   [-69,18,64,65,66,67,68],
   [-12,-18,-64],
   [-12,-18,-65],
   [-12,-18,-66],
   [-12,-18,-67],
   [-12,-18,-68],
   [-70,1],
   [-70,29],
   [70,-1,-29],
   [-71,3],
   [-71,27],
   [71,-3,-27],
   [-72,5],
   [-72,25],
   [72,-5,-25],
   [-73,7],
   [-73,23],
   [73,-7,-23],
   [-74,9],
   [-74,21],
   [74,-9,-21],
   [-75,11]]

private def chunk10 : List (List Int) :=
  [[-75,19],
   [75,-11,-19],
   [-76,13],
   [-76,17],
   [76,-13,-17],
   [-70,2,71,72,73,74,75,76],
   [-70,30,71,72,73,74,75,76],
   [-2,-30,-71],
   [-2,-30,-72],
   [-2,-30,-73],
   [-2,-30,-74],
   [-2,-30,-75],
   [-2,-30,-76],
   [-71,4,70,72,73,74,75,76],
   [-71,28,70,72,73,74,75,76],
   [-4,-28,-70],
   [-4,-28,-72],
   [-4,-28,-73],
   [-4,-28,-74],
   [-4,-28,-75],
   [-4,-28,-76],
   [-72,6,70,71,73,74,75,76],
   [-72,26,70,71,73,74,75,76],
   [-6,-26,-70]]

private def chunk11 : List (List Int) :=
  [[-6,-26,-71],
   [-6,-26,-73],
   [-6,-26,-74],
   [-6,-26,-75],
   [-6,-26,-76],
   [-73,8,70,71,72,74,75,76],
   [-73,24,70,71,72,74,75,76],
   [-8,-24,-70],
   [-8,-24,-71],
   [-8,-24,-72],
   [-8,-24,-74],
   [-8,-24,-75],
   [-8,-24,-76],
   [-74,10,70,71,72,73,75,76],
   [-74,22,70,71,72,73,75,76],
   [-10,-22,-70],
   [-10,-22,-71],
   [-10,-22,-72],
   [-10,-22,-73],
   [-10,-22,-75],
   [-10,-22,-76],
   [-75,12,70,71,72,73,74,76],
   [-75,20,70,71,72,73,74,76],
   [-12,-20,-70]]

private def chunk12 : List (List Int) :=
  [[-12,-20,-71],
   [-12,-20,-72],
   [-12,-20,-73],
   [-12,-20,-74],
   [-12,-20,-76],
   [-76,14,70,71,72,73,74,75],
   [-76,18,70,71,72,73,74,75],
   [-14,-18,-70],
   [-14,-18,-71],
   [-14,-18,-72],
   [-14,-18,-73],
   [-14,-18,-74],
   [-14,-18,-75],
   [-77,1],
   [-77,31],
   [77,-1,-31],
   [-78,3],
   [-78,29],
   [78,-3,-29],
   [-79,5],
   [-79,27],
   [79,-5,-27],
   [-80,7],
   [-80,25]]

private def chunk13 : List (List Int) :=
  [[80,-7,-25],
   [-81,9],
   [-81,23],
   [81,-9,-23],
   [-82,11],
   [-82,21],
   [82,-11,-21],
   [-83,13],
   [-83,19],
   [83,-13,-19],
   [-84,15],
   [-84,17],
   [84,-15,-17],
   [-77,2,78,79,80,81,82,83,84],
   [-77,32,78,79,80,81,82,83,84],
   [-2,-32,-78],
   [-2,-32,-79],
   [-2,-32,-80],
   [-2,-32,-81],
   [-2,-32,-82],
   [-2,-32,-83],
   [-2,-32,-84],
   [-78,4,77,79,80,81,82,83,84],
   [-78,30,77,79,80,81,82,83,84]]

private def chunk14 : List (List Int) :=
  [[-4,-30,-77],
   [-4,-30,-79],
   [-4,-30,-80],
   [-4,-30,-81],
   [-4,-30,-82],
   [-4,-30,-83],
   [-4,-30,-84],
   [-79,6,77,78,80,81,82,83,84],
   [-79,28,77,78,80,81,82,83,84],
   [-6,-28,-77],
   [-6,-28,-78],
   [-6,-28,-80],
   [-6,-28,-81],
   [-6,-28,-82],
   [-6,-28,-83],
   [-6,-28,-84],
   [-80,8,77,78,79,81,82,83,84],
   [-80,26,77,78,79,81,82,83,84],
   [-8,-26,-77],
   [-8,-26,-78],
   [-8,-26,-79],
   [-8,-26,-81],
   [-8,-26,-82],
   [-8,-26,-83]]

private def chunk15 : List (List Int) :=
  [[-8,-26,-84],
   [-81,10,77,78,79,80,82,83,84],
   [-81,24,77,78,79,80,82,83,84],
   [-10,-24,-77],
   [-10,-24,-78],
   [-10,-24,-79],
   [-10,-24,-80],
   [-10,-24,-82],
   [-10,-24,-83],
   [-10,-24,-84],
   [-82,12,77,78,79,80,81,83,84],
   [-82,22,77,78,79,80,81,83,84],
   [-12,-22,-77],
   [-12,-22,-78],
   [-12,-22,-79],
   [-12,-22,-80],
   [-12,-22,-81],
   [-12,-22,-83],
   [-12,-22,-84],
   [-83,14,77,78,79,80,81,82,84],
   [-83,20,77,78,79,80,81,82,84],
   [-14,-20,-77],
   [-14,-20,-78],
   [-14,-20,-79]]

private def chunk16 : List (List Int) :=
  [[-14,-20,-80],
   [-14,-20,-81],
   [-14,-20,-82],
   [-14,-20,-84],
   [-84,16,77,78,79,80,81,82,83],
   [-84,18,77,78,79,80,81,82,83],
   [-16,-18,-77],
   [-16,-18,-78],
   [-16,-18,-79],
   [-16,-18,-80],
   [-16,-18,-81],
   [-16,-18,-82],
   [-16,-18,-83],
   [-85,1],
   [-85,33],
   [85,-1,-33],
   [-86,3],
   [-86,31],
   [86,-3,-31],
   [-87,5],
   [-87,29],
   [87,-5,-29],
   [-88,7],
   [-88,27]]

private def chunk17 : List (List Int) :=
  [[88,-7,-27],
   [-89,9],
   [-89,25],
   [89,-9,-25],
   [-90,11],
   [-90,23],
   [90,-11,-23],
   [-91,13],
   [-91,21],
   [91,-13,-21],
   [-92,15],
   [-92,19],
   [92,-15,-19],
   [-85,2,86,87,88,89,90,91,92],
   [-85,34,86,87,88,89,90,91,92],
   [-2,-34,-86],
   [-2,-34,-87],
   [-2,-34,-88],
   [-2,-34,-89],
   [-2,-34,-90],
   [-2,-34,-91],
   [-2,-34,-92],
   [-86,4,85,87,88,89,90,91,92],
   [-86,32,85,87,88,89,90,91,92]]

private def chunk18 : List (List Int) :=
  [[-4,-32,-85],
   [-4,-32,-87],
   [-4,-32,-88],
   [-4,-32,-89],
   [-4,-32,-90],
   [-4,-32,-91],
   [-4,-32,-92],
   [-87,6,85,86,88,89,90,91,92],
   [-87,30,85,86,88,89,90,91,92],
   [-6,-30,-85],
   [-6,-30,-86],
   [-6,-30,-88],
   [-6,-30,-89],
   [-6,-30,-90],
   [-6,-30,-91],
   [-6,-30,-92],
   [-88,8,85,86,87,89,90,91,92],
   [-88,28,85,86,87,89,90,91,92],
   [-8,-28,-85],
   [-8,-28,-86],
   [-8,-28,-87],
   [-8,-28,-89],
   [-8,-28,-90],
   [-8,-28,-91]]

private def chunk19 : List (List Int) :=
  [[-8,-28,-92],
   [-89,10,85,86,87,88,90,91,92],
   [-89,26,85,86,87,88,90,91,92],
   [-10,-26,-85],
   [-10,-26,-86],
   [-10,-26,-87],
   [-10,-26,-88],
   [-10,-26,-90],
   [-10,-26,-91],
   [-10,-26,-92],
   [-90,12,85,86,87,88,89,91,92],
   [-90,24,85,86,87,88,89,91,92],
   [-12,-24,-85],
   [-12,-24,-86],
   [-12,-24,-87],
   [-12,-24,-88],
   [-12,-24,-89],
   [-12,-24,-91],
   [-12,-24,-92],
   [-91,14,85,86,87,88,89,90,92],
   [-91,22,85,86,87,88,89,90,92],
   [-14,-22,-85],
   [-14,-22,-86],
   [-14,-22,-87]]

private def chunk20 : List (List Int) :=
  [[-14,-22,-88],
   [-14,-22,-89],
   [-14,-22,-90],
   [-14,-22,-92],
   [-92,16,85,86,87,88,89,90,91],
   [-92,20,85,86,87,88,89,90,91],
   [-16,-20,-85],
   [-16,-20,-86],
   [-16,-20,-87],
   [-16,-20,-88],
   [-16,-20,-89],
   [-16,-20,-90],
   [-16,-20,-91],
   [-93,1],
   [-93,35],
   [93,-1,-35],
   [-94,3],
   [-94,33],
   [94,-3,-33],
   [-95,5],
   [-95,31],
   [95,-5,-31],
   [-96,7],
   [-96,29]]

private def chunk21 : List (List Int) :=
  [[96,-7,-29],
   [-97,9],
   [-97,27],
   [97,-9,-27],
   [-98,11],
   [-98,25],
   [98,-11,-25],
   [-99,13],
   [-99,23],
   [99,-13,-23],
   [-100,15],
   [-100,21],
   [100,-15,-21],
   [-93,2,94,95,96,97,98,99,100],
   [-93,36,94,95,96,97,98,99,100],
   [-2,-36,-94],
   [-2,-36,-95],
   [-2,-36,-96],
   [-2,-36,-97],
   [-2,-36,-98],
   [-2,-36,-99],
   [-2,-36,-100],
   [-94,4,93,95,96,97,98,99,100],
   [-94,34,93,95,96,97,98,99,100]]

private def chunk22 : List (List Int) :=
  [[-4,-34,-93],
   [-4,-34,-95],
   [-4,-34,-96],
   [-4,-34,-97],
   [-4,-34,-98],
   [-4,-34,-99],
   [-4,-34,-100],
   [-95,6,93,94,96,97,98,99,100],
   [-95,32,93,94,96,97,98,99,100],
   [-6,-32,-93],
   [-6,-32,-94],
   [-6,-32,-96],
   [-6,-32,-97],
   [-6,-32,-98],
   [-6,-32,-99],
   [-6,-32,-100],
   [-96,8,93,94,95,97,98,99,100],
   [-96,30,93,94,95,97,98,99,100],
   [-8,-30,-93],
   [-8,-30,-94],
   [-8,-30,-95],
   [-8,-30,-97],
   [-8,-30,-98],
   [-8,-30,-99]]

private def chunk23 : List (List Int) :=
  [[-8,-30,-100],
   [-97,10,93,94,95,96,98,99,100],
   [-97,28,93,94,95,96,98,99,100],
   [-10,-28,-93],
   [-10,-28,-94],
   [-10,-28,-95],
   [-10,-28,-96],
   [-10,-28,-98],
   [-10,-28,-99],
   [-10,-28,-100],
   [-98,12,93,94,95,96,97,99,100],
   [-98,26,93,94,95,96,97,99,100],
   [-12,-26,-93],
   [-12,-26,-94],
   [-12,-26,-95],
   [-12,-26,-96],
   [-12,-26,-97],
   [-12,-26,-99],
   [-12,-26,-100],
   [-99,14,93,94,95,96,97,98,100],
   [-99,24,93,94,95,96,97,98,100],
   [-14,-24,-93],
   [-14,-24,-94],
   [-14,-24,-95]]

private def chunk24 : List (List Int) :=
  [[-14,-24,-96],
   [-14,-24,-97],
   [-14,-24,-98],
   [-14,-24,-100],
   [-100,16,93,94,95,96,97,98,99],
   [-100,22,93,94,95,96,97,98,99],
   [-16,-22,-93],
   [-16,-22,-94],
   [-16,-22,-95],
   [-16,-22,-96],
   [-16,-22,-97],
   [-16,-22,-98],
   [-16,-22,-99],
   [-101,1],
   [-101,37],
   [101,-1,-37],
   [-102,3],
   [-102,35],
   [102,-3,-35],
   [-103,5],
   [-103,33],
   [103,-5,-33],
   [-104,7],
   [-104,31]]

private def chunk25 : List (List Int) :=
  [[104,-7,-31],
   [-105,9],
   [-105,29],
   [105,-9,-29],
   [-106,11],
   [-106,27],
   [106,-11,-27],
   [-107,13],
   [-107,25],
   [107,-13,-25],
   [-108,15],
   [-108,23],
   [108,-15,-23],
   [-101,2,102,103,104,105,106,107,108],
   [-101,38,102,103,104,105,106,107,108],
   [-2,-38,-102],
   [-2,-38,-103],
   [-2,-38,-104],
   [-2,-38,-105],
   [-2,-38,-106],
   [-2,-38,-107],
   [-2,-38,-108],
   [-102,4,101,103,104,105,106,107,108],
   [-102,36,101,103,104,105,106,107,108]]

private def chunk26 : List (List Int) :=
  [[-4,-36,-101],
   [-4,-36,-103],
   [-4,-36,-104],
   [-4,-36,-105],
   [-4,-36,-106],
   [-4,-36,-107],
   [-4,-36,-108],
   [-103,6,101,102,104,105,106,107,108],
   [-103,34,101,102,104,105,106,107,108],
   [-6,-34,-101],
   [-6,-34,-102],
   [-6,-34,-104],
   [-6,-34,-105],
   [-6,-34,-106],
   [-6,-34,-107],
   [-6,-34,-108],
   [-104,8,101,102,103,105,106,107,108],
   [-104,32,101,102,103,105,106,107,108],
   [-8,-32,-101],
   [-8,-32,-102],
   [-8,-32,-103],
   [-8,-32,-105],
   [-8,-32,-106],
   [-8,-32,-107]]

private def chunk27 : List (List Int) :=
  [[-8,-32,-108],
   [-105,10,101,102,103,104,106,107,108],
   [-105,30,101,102,103,104,106,107,108],
   [-10,-30,-101],
   [-10,-30,-102],
   [-10,-30,-103],
   [-10,-30,-104],
   [-10,-30,-106],
   [-10,-30,-107],
   [-10,-30,-108],
   [-106,12,101,102,103,104,105,107,108],
   [-106,28,101,102,103,104,105,107,108],
   [-12,-28,-101],
   [-12,-28,-102],
   [-12,-28,-103],
   [-12,-28,-104],
   [-12,-28,-105],
   [-12,-28,-107],
   [-12,-28,-108],
   [-107,14,101,102,103,104,105,106,108],
   [-107,26,101,102,103,104,105,106,108],
   [-14,-26,-101],
   [-14,-26,-102],
   [-14,-26,-103]]

private def chunk28 : List (List Int) :=
  [[-14,-26,-104],
   [-14,-26,-105],
   [-14,-26,-106],
   [-14,-26,-108],
   [-108,16,101,102,103,104,105,106,107],
   [-108,24,101,102,103,104,105,106,107],
   [-16,-24,-101],
   [-16,-24,-102],
   [-16,-24,-103],
   [-16,-24,-104],
   [-16,-24,-105],
   [-16,-24,-106],
   [-16,-24,-107],
   [-109,1],
   [-109,39],
   [109,-1,-39],
   [-110,3],
   [-110,37],
   [110,-3,-37],
   [-111,5],
   [-111,35],
   [111,-5,-35],
   [-112,7],
   [-112,33]]

private def chunk29 : List (List Int) :=
  [[112,-7,-33],
   [-113,9],
   [-113,31],
   [113,-9,-31],
   [-114,11],
   [-114,29],
   [114,-11,-29],
   [-115,13],
   [-115,27],
   [115,-13,-27],
   [-116,15],
   [-116,25],
   [116,-15,-25],
   [-109,2,110,111,112,113,114,115,116],
   [-109,40,110,111,112,113,114,115,116],
   [-2,-40,-110],
   [-2,-40,-111],
   [-2,-40,-112],
   [-2,-40,-113],
   [-2,-40,-114],
   [-2,-40,-115],
   [-2,-40,-116],
   [-110,4,109,111,112,113,114,115,116],
   [-110,38,109,111,112,113,114,115,116]]

private def chunk30 : List (List Int) :=
  [[-4,-38,-109],
   [-4,-38,-111],
   [-4,-38,-112],
   [-4,-38,-113],
   [-4,-38,-114],
   [-4,-38,-115],
   [-4,-38,-116],
   [-111,6,109,110,112,113,114,115,116],
   [-111,36,109,110,112,113,114,115,116],
   [-6,-36,-109],
   [-6,-36,-110],
   [-6,-36,-112],
   [-6,-36,-113],
   [-6,-36,-114],
   [-6,-36,-115],
   [-6,-36,-116],
   [-112,8,109,110,111,113,114,115,116],
   [-112,34,109,110,111,113,114,115,116],
   [-8,-34,-109],
   [-8,-34,-110],
   [-8,-34,-111],
   [-8,-34,-113],
   [-8,-34,-114],
   [-8,-34,-115]]

private def chunk31 : List (List Int) :=
  [[-8,-34,-116],
   [-113,10,109,110,111,112,114,115,116],
   [-113,32,109,110,111,112,114,115,116],
   [-10,-32,-109],
   [-10,-32,-110],
   [-10,-32,-111],
   [-10,-32,-112],
   [-10,-32,-114],
   [-10,-32,-115],
   [-10,-32,-116],
   [-114,12,109,110,111,112,113,115,116],
   [-114,30,109,110,111,112,113,115,116],
   [-12,-30,-109],
   [-12,-30,-110],
   [-12,-30,-111],
   [-12,-30,-112],
   [-12,-30,-113],
   [-12,-30,-115],
   [-12,-30,-116],
   [-115,14,109,110,111,112,113,114,116],
   [-115,28,109,110,111,112,113,114,116],
   [-14,-28,-109],
   [-14,-28,-110],
   [-14,-28,-111]]

private def chunk32 : List (List Int) :=
  [[-14,-28,-112],
   [-14,-28,-113],
   [-14,-28,-114],
   [-14,-28,-116],
   [-116,16,109,110,111,112,113,114,115],
   [-116,26,109,110,111,112,113,114,115],
   [-16,-26,-109],
   [-16,-26,-110],
   [-16,-26,-111],
   [-16,-26,-112],
   [-16,-26,-113],
   [-16,-26,-114],
   [-16,-26,-115],
   [-117,3],
   [-117,39],
   [117,-3,-39],
   [-118,5],
   [-118,37],
   [118,-5,-37],
   [-119,7],
   [-119,35],
   [119,-7,-35],
   [-120,9],
   [-120,33]]

private def chunk33 : List (List Int) :=
  [[120,-9,-33],
   [-121,11],
   [-121,31],
   [121,-11,-31],
   [-122,13],
   [-122,29],
   [122,-13,-29],
   [-123,15],
   [-123,27],
   [123,-15,-27],
   [-117,4,118,119,120,121,122,123],
   [-117,40,118,119,120,121,122,123],
   [-4,-40,-118],
   [-4,-40,-119],
   [-4,-40,-120],
   [-4,-40,-121],
   [-4,-40,-122],
   [-4,-40,-123],
   [-118,6,117,119,120,121,122,123],
   [-118,38,117,119,120,121,122,123],
   [-6,-38,-117],
   [-6,-38,-119],
   [-6,-38,-120],
   [-6,-38,-121]]

private def chunk34 : List (List Int) :=
  [[-6,-38,-122],
   [-6,-38,-123],
   [-119,8,117,118,120,121,122,123],
   [-119,36,117,118,120,121,122,123],
   [-8,-36,-117],
   [-8,-36,-118],
   [-8,-36,-120],
   [-8,-36,-121],
   [-8,-36,-122],
   [-8,-36,-123],
   [-120,10,117,118,119,121,122,123],
   [-120,34,117,118,119,121,122,123],
   [-10,-34,-117],
   [-10,-34,-118],
   [-10,-34,-119],
   [-10,-34,-121],
   [-10,-34,-122],
   [-10,-34,-123],
   [-121,12,117,118,119,120,122,123],
   [-121,32,117,118,119,120,122,123],
   [-12,-32,-117],
   [-12,-32,-118],
   [-12,-32,-119],
   [-12,-32,-120]]

private def chunk35 : List (List Int) :=
  [[-12,-32,-122],
   [-12,-32,-123],
   [-122,14,117,118,119,120,121,123],
   [-122,30,117,118,119,120,121,123],
   [-14,-30,-117],
   [-14,-30,-118],
   [-14,-30,-119],
   [-14,-30,-120],
   [-14,-30,-121],
   [-14,-30,-123],
   [-123,16,117,118,119,120,121,122],
   [-123,28,117,118,119,120,121,122],
   [-16,-28,-117],
   [-16,-28,-118],
   [-16,-28,-119],
   [-16,-28,-120],
   [-16,-28,-121],
   [-16,-28,-122],
   [-124,5],
   [-124,39],
   [124,-5,-39],
   [-125,7],
   [-125,37],
   [125,-7,-37]]

private def chunk36 : List (List Int) :=
  [[-126,9],
   [-126,35],
   [126,-9,-35],
   [-127,11],
   [-127,33],
   [127,-11,-33],
   [-128,13],
   [-128,31],
   [128,-13,-31],
   [-129,15],
   [-129,29],
   [129,-15,-29],
   [-124,6,125,126,127,128,129],
   [-124,40,125,126,127,128,129],
   [-6,-40,-125],
   [-6,-40,-126],
   [-6,-40,-127],
   [-6,-40,-128],
   [-6,-40,-129],
   [-125,8,124,126,127,128,129],
   [-125,38,124,126,127,128,129],
   [-8,-38,-124],
   [-8,-38,-126],
   [-8,-38,-127]]

private def chunk37 : List (List Int) :=
  [[-8,-38,-128],
   [-8,-38,-129],
   [-126,10,124,125,127,128,129],
   [-126,36,124,125,127,128,129],
   [-10,-36,-124],
   [-10,-36,-125],
   [-10,-36,-127],
   [-10,-36,-128],
   [-10,-36,-129],
   [-127,12,124,125,126,128,129],
   [-127,34,124,125,126,128,129],
   [-12,-34,-124],
   [-12,-34,-125],
   [-12,-34,-126],
   [-12,-34,-128],
   [-12,-34,-129],
   [-128,14,124,125,126,127,129],
   [-128,32,124,125,126,127,129],
   [-14,-32,-124],
   [-14,-32,-125],
   [-14,-32,-126],
   [-14,-32,-127],
   [-14,-32,-129],
   [-129,16,124,125,126,127,128]]

private def chunk38 : List (List Int) :=
  [[-129,30,124,125,126,127,128],
   [-16,-30,-124],
   [-16,-30,-125],
   [-16,-30,-126],
   [-16,-30,-127],
   [-16,-30,-128],
   [-130,7],
   [-130,39],
   [130,-7,-39],
   [-131,9],
   [-131,37],
   [131,-9,-37],
   [-132,11],
   [-132,35],
   [132,-11,-35],
   [-133,13],
   [-133,33],
   [133,-13,-33],
   [-134,15],
   [-134,31],
   [134,-15,-31],
   [-130,8,131,132,133,134],
   [-130,40,131,132,133,134],
   [-8,-40,-131]]

private def chunk39 : List (List Int) :=
  [[-8,-40,-132],
   [-8,-40,-133],
   [-8,-40,-134],
   [-131,10,130,132,133,134],
   [-131,38,130,132,133,134],
   [-10,-38,-130],
   [-10,-38,-132],
   [-10,-38,-133],
   [-10,-38,-134],
   [-132,12,130,131,133,134],
   [-132,36,130,131,133,134],
   [-12,-36,-130],
   [-12,-36,-131],
   [-12,-36,-133],
   [-12,-36,-134],
   [-133,14,130,131,132,134],
   [-133,34,130,131,132,134],
   [-14,-34,-130],
   [-14,-34,-131],
   [-14,-34,-132],
   [-14,-34,-134],
   [-134,16,130,131,132,133],
   [-134,32,130,131,132,133],
   [-16,-32,-130]]

private def chunk40 : List (List Int) :=
  [[-16,-32,-131],
   [-16,-32,-132],
   [-16,-32,-133],
   [-135,9],
   [-135,39],
   [135,-9,-39],
   [-136,11],
   [-136,37],
   [136,-11,-37],
   [-137,13],
   [-137,35],
   [137,-13,-35],
   [-138,15],
   [-138,33],
   [138,-15,-33],
   [-135,10,136,137,138],
   [-135,40,136,137,138],
   [-10,-40,-136],
   [-10,-40,-137],
   [-10,-40,-138],
   [-136,12,135,137,138],
   [-136,38,135,137,138],
   [-12,-38,-135],
   [-12,-38,-137]]

private def chunk41 : List (List Int) :=
  [[-12,-38,-138],
   [-137,14,135,136,138],
   [-137,36,135,136,138],
   [-14,-36,-135],
   [-14,-36,-136],
   [-14,-36,-138],
   [-138,16,135,136,137],
   [-138,34,135,136,137],
   [-16,-34,-135],
   [-16,-34,-136],
   [-16,-34,-137],
   [-139,11],
   [-139,39],
   [139,-11,-39],
   [-140,13],
   [-140,37],
   [140,-13,-37],
   [-141,15],
   [-141,35],
   [141,-15,-35],
   [-139,12,140,141],
   [-139,40,140,141],
   [-12,-40,-140],
   [-12,-40,-141]]

private def chunk42 : List (List Int) :=
  [[-140,14,139,141],
   [-140,38,139,141],
   [-14,-38,-139],
   [-14,-38,-141],
   [-141,16,139,140],
   [-141,36,139,140],
   [-16,-36,-139],
   [-16,-36,-140],
   [-142,13],
   [-142,39],
   [142,-13,-39],
   [-143,15],
   [-143,37],
   [143,-15,-37],
   [-142,14,143],
   [-142,40,143],
   [-14,-40,-143],
   [-143,16,142],
   [-143,38,142],
   [-16,-38,-142],
   [-144,15],
   [-144,39],
   [144,-15,-39],
   [-144,16]]

private def chunk43 : List (List Int) :=
  [[-144,40]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36,chunk37,chunk38,chunk39,chunk40,chunk41,chunk42,chunk43]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [16] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 10 _ rfl

private theorem h14 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,23] := hm 0 13 _ rfl

private theorem h15 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,25] := hm 0 14 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,39] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 22 _ rfl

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

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-9,10] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,11] := hm 1 15 _ rfl

private theorem h41 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-12] := hm 1 16 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,13] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-14] := hm 1 19 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [47,-13,14] := hm 1 20 _ rfl

private theorem h47 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48,-16] := hm 1 22 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,42,43,44,45,46,47,48] := hm 2 0 _ rfl

private theorem h52 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-17] := hm 2 3 _ rfl

private theorem h56 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,19] := hm 2 7 _ rfl

private theorem h57 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-1,-19] := hm 2 8 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,3] := hm 2 9 _ rfl

private theorem h60 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3,-17] := hm 2 11 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,20,51] := hm 2 13 _ rfl

private theorem h63 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-20,-51] := hm 2 14 _ rfl

private theorem h64 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,4,50] := hm 2 15 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-18,-50] := hm 2 17 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,21] := hm 2 19 _ rfl

private theorem h69 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-1,-21] := hm 2 20 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,3] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,19] := hm 2 22 _ rfl

private theorem h72 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-3,-19] := hm 2 23 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,5] := hm 3 0 _ rfl

private theorem h75 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-5,-17] := hm 3 2 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,22,53,54] := hm 3 4 _ rfl

private theorem h78 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-53] := hm 3 5 _ rfl

private theorem h79 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-54] := hm 3 6 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,4,52,54] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,20,52,54] := hm 3 8 _ rfl

private theorem h84 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,6,52,53] := hm 3 11 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-52] := hm 3 13 _ rfl

private theorem h87 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-18,-53] := hm 3 14 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,23] := hm 3 16 _ rfl

private theorem h90 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-1,-23] := hm 3 17 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,3] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,21] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [56,-3,-21] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,5] := hm 3 21 _ rfl

private theorem h96 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-5,-19] := hm 3 23 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,7] := hm 4 0 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-7,-17] := hm 4 2 _ rfl

private theorem h102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-56] := hm 4 5 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-57] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-58] := hm 4 7 _ rfl

private theorem h111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,20,55,56,58] := hm 4 14 _ rfl

private theorem h115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,8,55,56,57] := hm 4 18 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-55] := hm 4 20 _ rfl

private theorem h118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-56] := hm 4 21 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-18,-57] := hm 4 22 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,25] := hm 5 0 _ rfl

private theorem h122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-1,-25] := hm 5 1 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,3] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,23] := hm 5 3 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,5] := hm 5 5 _ rfl

private theorem h127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,21] := hm 5 6 _ rfl

private theorem h128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [61,-5,-21] := hm 5 7 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,7] := hm 5 8 _ rfl

private theorem h130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,19] := hm 5 9 _ rfl

private theorem h131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-7,-19] := hm 5 10 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,9] := hm 5 11 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-9,-17] := hm 5 13 _ rfl

private theorem h137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-60] := hm 5 16 _ rfl

private theorem h138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-61] := hm 5 17 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-62] := hm 5 18 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-63] := hm 5 19 _ rfl

private theorem h147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,6,59,60,62,63] := hm 6 2 _ rfl

private theorem h159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,10,59,60,61,62] := hm 6 14 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-59] := hm 6 16 _ rfl

private theorem h162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-60] := hm 6 17 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-61] := hm 6 18 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-18,-62] := hm 6 19 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,27] := hm 6 21 _ rfl

private theorem h167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-1,-27] := hm 6 22 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,25] := hm 7 0 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,5] := hm 7 2 _ rfl

private theorem h172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,23] := hm 7 3 _ rfl

private theorem h173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [66,-5,-23] := hm 7 4 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,7] := hm 7 5 _ rfl

private theorem h175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,21] := hm 7 6 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [67,-7,-21] := hm 7 7 _ rfl

private theorem h178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,19] := hm 7 9 _ rfl

private theorem h179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-9,-19] := hm 7 10 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,11] := hm 7 11 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-11,-17] := hm 7 13 _ rfl

private theorem h185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-65] := hm 7 16 _ rfl

private theorem h186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-66] := hm 7 17 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-67] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-68] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-69] := hm 7 20 _ rfl

private theorem h205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,22,64,65,66,68,69] := hm 8 12 _ rfl

private theorem h218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,12,64,65,66,67,68] := hm 9 1 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-64] := hm 9 3 _ rfl

private theorem h221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-65] := hm 9 4 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-66] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-67] := hm 9 6 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-18,-68] := hm 9 7 _ rfl

private theorem h227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-1,-29] := hm 9 10 _ rfl

private theorem h232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,25] := hm 9 15 _ rfl

private theorem h235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,23] := hm 9 18 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [74,-9,-21] := hm 9 22 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,13] := hm 10 2 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-13,-17] := hm 10 4 _ rfl

private theorem h248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-71] := hm 10 7 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-72] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-73] := hm 10 9 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-74] := hm 10 10 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-75] := hm 10 11 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-76] := hm 10 12 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-70] := hm 12 7 _ rfl

private theorem h297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-71] := hm 12 8 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-72] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-73] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-74] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-18,-75] := hm 12 12 _ rfl

private theorem h304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-1,-31] := hm 12 15 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [78,-3,-29] := hm 12 18 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-5,-27] := hm 12 21 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [81,-9,-23] := hm 13 3 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [82,-11,-21] := hm 13 6 _ rfl

private theorem h322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-13,-19] := hm 13 9 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-15,-17] := hm 13 12 _ rfl

private theorem h328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-78] := hm 13 15 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-79] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-80] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-81] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-82] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-83] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-84] := hm 13 21 _ rfl

private theorem h343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30,-84] := hm 14 6 _ rfl

private theorem h352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28,-84] := hm 14 15 _ rfl

private theorem h361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26,-84] := hm 15 0 _ rfl

private theorem h370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24,-84] := hm 15 9 _ rfl

private theorem h379 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22,-84] := hm 15 18 _ rfl

private theorem h388 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-84] := hm 16 3 _ rfl

private theorem h391 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-77] := hm 16 6 _ rfl

private theorem h392 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-78] := hm 16 7 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-79] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-80] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-81] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-82] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-18,-83] := hm 16 12 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,33] := hm 16 14 _ rfl

private theorem h400 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-1,-33] := hm 16 15 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86,31] := hm 16 17 _ rfl

private theorem h404 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,5] := hm 16 19 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,29] := hm 16 20 _ rfl

private theorem h406 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-5,-29] := hm 16 21 _ rfl

private theorem h407 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,7] := hm 16 22 _ rfl

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,27] := hm 16 23 _ rfl

private theorem h409 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-7,-27] := hm 17 0 _ rfl

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,25] := hm 17 2 _ rfl

private theorem h413 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,11] := hm 17 4 _ rfl

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,23] := hm 17 5 _ rfl

private theorem h416 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,13] := hm 17 7 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,21] := hm 17 8 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,19] := hm 17 11 _ rfl

private theorem h421 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-15,-19] := hm 17 12 _ rfl

private theorem h423 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,34,86,87,88,89,90,91,92] := hm 17 14 _ rfl

private theorem h425 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-87] := hm 17 16 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-88] := hm 17 17 _ rfl

private theorem h427 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-89] := hm 17 18 _ rfl

private theorem h428 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-90] := hm 17 19 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-91] := hm 17 20 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-92] := hm 17 21 _ rfl

private theorem h440 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,6,85,86,88,89,90,91,92] := hm 18 7 _ rfl

private theorem h441 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,30,85,86,88,89,90,91,92] := hm 18 8 _ rfl

private theorem h449 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,8,85,86,87,89,90,91,92] := hm 18 16 _ rfl

private theorem h450 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,28,85,86,87,89,90,91,92] := hm 18 17 _ rfl

private theorem h458 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,10,85,86,87,88,90,91,92] := hm 19 1 _ rfl

private theorem h459 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,26,85,86,87,88,90,91,92] := hm 19 2 _ rfl

private theorem h467 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,12,85,86,87,88,89,91,92] := hm 19 10 _ rfl

private theorem h468 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,24,85,86,87,88,89,91,92] := hm 19 11 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,14,85,86,87,88,89,90,92] := hm 19 19 _ rfl

private theorem h477 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,22,85,86,87,88,89,90,92] := hm 19 20 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,20,85,86,87,88,89,90,91] := hm 20 5 _ rfl

private theorem h487 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-85] := hm 20 6 _ rfl

private theorem h489 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-87] := hm 20 8 _ rfl

private theorem h490 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-88] := hm 20 9 _ rfl

private theorem h491 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-89] := hm 20 10 _ rfl

private theorem h492 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-90] := hm 20 11 _ rfl

private theorem h493 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-91] := hm 20 12 _ rfl

private theorem h495 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,35] := hm 20 14 _ rfl

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-1,-35] := hm 20 15 _ rfl

private theorem h497 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,3] := hm 20 16 _ rfl

private theorem h498 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,33] := hm 20 17 _ rfl

private theorem h499 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [94,-3,-33] := hm 20 18 _ rfl

private theorem h501 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95,31] := hm 20 20 _ rfl

private theorem h504 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,29] := hm 20 23 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,9] := hm 21 1 _ rfl

private theorem h507 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,27] := hm 21 2 _ rfl

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,25] := hm 21 5 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,13] := hm 21 7 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,23] := hm 21 8 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-13,-23] := hm 21 9 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,21] := hm 21 11 _ rfl

private theorem h517 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-15,-21] := hm 21 12 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,36,94,95,96,97,98,99,100] := hm 21 14 _ rfl

private theorem h520 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-94] := hm 21 15 _ rfl

private theorem h522 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-96] := hm 21 17 _ rfl

private theorem h523 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-97] := hm 21 18 _ rfl

private theorem h524 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-98] := hm 21 19 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-99] := hm 21 20 _ rfl

private theorem h526 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-100] := hm 21 21 _ rfl

private theorem h527 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,4,93,95,96,97,98,99,100] := hm 21 22 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,34,93,95,96,97,98,99,100] := hm 21 23 _ rfl

private theorem h545 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,8,93,94,95,97,98,99,100] := hm 22 16 _ rfl

private theorem h546 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,30,93,94,95,97,98,99,100] := hm 22 17 _ rfl

private theorem h554 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,10,93,94,95,96,98,99,100] := hm 23 1 _ rfl

private theorem h555 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,28,93,94,95,96,98,99,100] := hm 23 2 _ rfl

private theorem h563 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,12,93,94,95,96,97,99,100] := hm 23 10 _ rfl

private theorem h564 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,26,93,94,95,96,97,99,100] := hm 23 11 _ rfl

private theorem h572 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,14,93,94,95,96,97,98,100] := hm 23 19 _ rfl

private theorem h573 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,24,93,94,95,96,97,98,100] := hm 23 20 _ rfl

private theorem h582 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,22,93,94,95,96,97,98,99] := hm 24 5 _ rfl

private theorem h583 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-93] := hm 24 6 _ rfl

private theorem h584 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-94] := hm 24 7 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-96] := hm 24 9 _ rfl

private theorem h587 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-97] := hm 24 10 _ rfl

private theorem h588 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-98] := hm 24 11 _ rfl

private theorem h589 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-99] := hm 24 12 _ rfl

private theorem h591 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,37] := hm 24 14 _ rfl

private theorem h592 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-1,-37] := hm 24 15 _ rfl

private theorem h595 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-3,-35] := hm 24 18 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,5] := hm 24 19 _ rfl

private theorem h597 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,33] := hm 24 20 _ rfl

private theorem h598 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [103,-5,-33] := hm 24 21 _ rfl

private theorem h600 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,31] := hm 24 23 _ rfl

private theorem h602 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,9] := hm 25 1 _ rfl

private theorem h605 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,11] := hm 25 4 _ rfl

private theorem h607 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [106,-11,-27] := hm 25 6 _ rfl

private theorem h609 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,25] := hm 25 8 _ rfl

private theorem h612 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,23] := hm 25 11 _ rfl

private theorem h613 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-15,-23] := hm 25 12 _ rfl

private theorem h615 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,38,102,103,104,105,106,107,108] := hm 25 14 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-102] := hm 25 15 _ rfl

private theorem h617 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-103] := hm 25 16 _ rfl

private theorem h619 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-105] := hm 25 18 _ rfl

private theorem h620 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-106] := hm 25 19 _ rfl

private theorem h621 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-107] := hm 25 20 _ rfl

private theorem h622 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-108] := hm 25 21 _ rfl

private theorem h623 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,4,101,103,104,105,106,107,108] := hm 25 22 _ rfl

private theorem h624 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,36,101,103,104,105,106,107,108] := hm 25 23 _ rfl

private theorem h632 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,6,101,102,104,105,106,107,108] := hm 26 7 _ rfl

private theorem h633 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,34,101,102,104,105,106,107,108] := hm 26 8 _ rfl

private theorem h650 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,10,101,102,103,104,106,107,108] := hm 27 1 _ rfl

private theorem h651 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,30,101,102,103,104,106,107,108] := hm 27 2 _ rfl

private theorem h659 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,12,101,102,103,104,105,107,108] := hm 27 10 _ rfl

private theorem h660 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,28,101,102,103,104,105,107,108] := hm 27 11 _ rfl

private theorem h668 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,14,101,102,103,104,105,106,108] := hm 27 19 _ rfl

private theorem h669 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,26,101,102,103,104,105,106,108] := hm 27 20 _ rfl

private theorem h678 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,24,101,102,103,104,105,106,107] := hm 28 5 _ rfl

private theorem h679 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-101] := hm 28 6 _ rfl

private theorem h680 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-102] := hm 28 7 _ rfl

private theorem h681 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-103] := hm 28 8 _ rfl

private theorem h683 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-105] := hm 28 10 _ rfl

private theorem h684 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-106] := hm 28 11 _ rfl

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-107] := hm 28 12 _ rfl

private theorem h688 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-1,-39] := hm 28 15 _ rfl

private theorem h691 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-3,-37] := hm 28 18 _ rfl

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [111,-5,-35] := hm 28 21 _ rfl

private theorem h697 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [112,-7,-33] := hm 29 0 _ rfl

private theorem h699 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,31] := hm 29 2 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [114,-11,-29] := hm 29 6 _ rfl

private theorem h706 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [115,-13,-27] := hm 29 9 _ rfl

private theorem h709 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-15,-25] := hm 29 12 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-110] := hm 29 15 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-111] := hm 29 16 _ rfl

private theorem h714 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-112] := hm 29 17 _ rfl

private theorem h716 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-114] := hm 29 19 _ rfl

private theorem h717 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-115] := hm 29 20 _ rfl

private theorem h718 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-40,-116] := hm 29 21 _ rfl

private theorem h721 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-109] := hm 30 0 _ rfl

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36,-109] := hm 30 9 _ rfl

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34,-109] := hm 30 18 _ rfl

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30,-109] := hm 31 12 _ rfl

private theorem h766 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-28,-109] := hm 31 21 _ rfl

private theorem h782 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,3] := hm 32 13 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-3,-39] := hm 32 15 _ rfl

private theorem h786 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,37] := hm 32 17 _ rfl

private theorem h787 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [118,-5,-37] := hm 32 18 _ rfl

private theorem h789 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,35] := hm 32 20 _ rfl

private theorem h790 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [119,-7,-35] := hm 32 21 _ rfl

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,33] := hm 32 23 _ rfl

private theorem h793 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [120,-9,-33] := hm 33 0 _ rfl

private theorem h795 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,31] := hm 33 2 _ rfl

private theorem h797 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,13] := hm 33 4 _ rfl

private theorem h798 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,29] := hm 33 5 _ rfl

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,27] := hm 33 8 _ rfl

private theorem h802 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-15,-27] := hm 33 9 _ rfl

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,4,118,119,120,121,122,123] := hm 33 10 _ rfl

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-118] := hm 33 12 _ rfl

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-119] := hm 33 13 _ rfl

private theorem h807 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-120] := hm 33 14 _ rfl

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-122] := hm 33 16 _ rfl

private theorem h810 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-40,-123] := hm 33 17 _ rfl

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,6,117,119,120,121,122,123] := hm 33 18 _ rfl

private theorem h812 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,38,117,119,120,121,122,123] := hm 33 19 _ rfl

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,8,117,118,120,121,122,123] := hm 34 2 _ rfl

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,36,117,118,120,121,122,123] := hm 34 3 _ rfl

private theorem h827 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,10,117,118,119,121,122,123] := hm 34 10 _ rfl

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,34,117,118,119,121,122,123] := hm 34 11 _ rfl

private theorem h843 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,14,117,118,119,120,121,123] := hm 35 2 _ rfl

private theorem h844 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,30,117,118,119,120,121,123] := hm 35 3 _ rfl

private theorem h852 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,28,117,118,119,120,121,122] := hm 35 11 _ rfl

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-117] := hm 35 12 _ rfl

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-118] := hm 35 13 _ rfl

private theorem h855 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-119] := hm 35 14 _ rfl

private theorem h856 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-120] := hm 35 15 _ rfl

private theorem h858 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-28,-122] := hm 35 17 _ rfl

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-5,-39] := hm 35 20 _ rfl

private theorem h863 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,37] := hm 35 22 _ rfl

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,35] := hm 36 1 _ rfl

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [126,-9,-35] := hm 36 2 _ rfl

private theorem h868 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,11] := hm 36 3 _ rfl

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,33] := hm 36 4 _ rfl

private theorem h872 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,31] := hm 36 7 _ rfl

private theorem h875 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,29] := hm 36 10 _ rfl

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-15,-29] := hm 36 11 _ rfl

private theorem h877 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,6,125,126,127,128,129] := hm 36 12 _ rfl

private theorem h879 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-125] := hm 36 14 _ rfl

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-126] := hm 36 15 _ rfl

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-127] := hm 36 16 _ rfl

private theorem h883 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-40,-129] := hm 36 18 _ rfl

private theorem h884 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,8,124,126,127,128,129] := hm 36 19 _ rfl

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,38,124,126,127,128,129] := hm 36 20 _ rfl

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-126] := hm 36 22 _ rfl

private theorem h891 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,10,124,125,127,128,129] := hm 37 2 _ rfl

private theorem h892 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,36,124,125,127,128,129] := hm 37 3 _ rfl

private theorem h898 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,12,124,125,126,128,129] := hm 37 9 _ rfl

private theorem h899 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,34,124,125,126,128,129] := hm 37 10 _ rfl

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-34,-124] := hm 37 11 _ rfl

private theorem h913 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,30,124,125,126,127,128] := hm 38 0 _ rfl

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30,-124] := hm 38 1 _ rfl

private theorem h915 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30,-125] := hm 38 2 _ rfl

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30,-126] := hm 38 3 _ rfl

private theorem h917 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-30,-127] := hm 38 4 _ rfl

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,7] := hm 38 6 _ rfl

private theorem h921 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-7,-39] := hm 38 8 _ rfl

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,9] := hm 38 9 _ rfl

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,37] := hm 38 10 _ rfl

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-9,-37] := hm 38 11 _ rfl

private theorem h925 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,11] := hm 38 12 _ rfl

private theorem h926 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,35] := hm 38 13 _ rfl

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-11,-35] := hm 38 14 _ rfl

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,13] := hm 38 15 _ rfl

private theorem h929 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,33] := hm 38 16 _ rfl

private theorem h932 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,31] := hm 38 19 _ rfl

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,8,131,132,133,134] := hm 38 21 _ rfl

private theorem h936 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-131] := hm 38 23 _ rfl

private theorem h937 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-132] := hm 39 0 _ rfl

private theorem h938 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-40,-133] := hm 39 1 _ rfl

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,10,130,132,133,134] := hm 39 3 _ rfl

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,38,130,132,133,134] := hm 39 4 _ rfl

private theorem h942 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-130] := hm 39 5 _ rfl

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,12,130,131,133,134] := hm 39 9 _ rfl

private theorem h947 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,36,130,131,133,134] := hm 39 10 _ rfl

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,14,130,131,132,134] := hm 39 15 _ rfl

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,34,130,131,132,134] := hm 39 16 _ rfl

private theorem h964 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,9] := hm 40 3 _ rfl

private theorem h966 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-9,-39] := hm 40 5 _ rfl

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,11] := hm 40 6 _ rfl

private theorem h968 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,37] := hm 40 7 _ rfl

private theorem h970 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,13] := hm 40 9 _ rfl

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,35] := hm 40 10 _ rfl

private theorem h972 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-13,-35] := hm 40 11 _ rfl

private theorem h974 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,33] := hm 40 13 _ rfl

private theorem h975 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-15,-33] := hm 40 14 _ rfl

private theorem h976 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,10,136,137,138] := hm 40 15 _ rfl

private theorem h978 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-136] := hm 40 17 _ rfl

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-137] := hm 40 18 _ rfl

private theorem h980 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-40,-138] := hm 40 19 _ rfl

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-135] := hm 40 22 _ rfl

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,14,135,136,138] := hm 41 1 _ rfl

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137,36,135,136,138] := hm 41 2 _ rfl

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,34,135,136,137] := hm 41 7 _ rfl

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-34,-135] := hm 41 8 _ rfl

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-34,-136] := hm 41 9 _ rfl

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-34,-137] := hm 41 10 _ rfl

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,11] := hm 41 11 _ rfl

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139,-11,-39] := hm 41 13 _ rfl

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,13] := hm 41 14 _ rfl

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,37] := hm 41 15 _ rfl

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [140,-13,-37] := hm 41 16 _ rfl

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141,35] := hm 41 18 _ rfl

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141,-15,-35] := hm 41 19 _ rfl

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-139,12,140,141] := hm 41 20 _ rfl

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-140] := hm 41 22 _ rfl

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-40,-141] := hm 41 23 _ rfl

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140,14,139,141] := hm 42 0 _ rfl

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-141,36,139,140] := hm 42 5 _ rfl

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-36,-139] := hm 42 6 _ rfl

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-36,-140] := hm 42 7 _ rfl

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,13] := hm 42 8 _ rfl

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142,-13,-39] := hm 42 10 _ rfl

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,37] := hm 42 12 _ rfl

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [143,-15,-37] := hm 42 13 _ rfl

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142,14,143] := hm 42 14 _ rfl

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-40,-143] := hm 42 16 _ rfl

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143,38,142] := hm 42 18 _ rfl

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-38,-142] := hm 42 19 _ rfl

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144,-15,-39] := hm 42 22 _ rfl

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h1 hm _s0 v0

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [15] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h8 hm _s0 v0

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h11 hm _s0 v0

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39] := by
  intro v0
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h22 hm _s0 v0

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h26 hm v0 _s0

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-48] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h47 hm v0 _s0

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,43,44,45,46,47] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 40 := fun arg => h1038 hm arg
  have _s1 : ¬p 47 := fun arg => h1039 hm arg
  exact h49 hm _s0 v0 v1 v2 v3 v4 v5 _s1

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h1036 hm arg)
  exact h52 hm v0 _s0 _s1

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-19] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h57 hm v0 _s0 v1

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-3] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1036 hm arg)
  exact h60 hm v0 v1 _s0

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-51] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h63 hm _s0 v0 v1

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-50] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h66 hm v0 _s0 v1

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h69 hm v0 _s0 v1

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-5] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1036 hm arg)
  exact h75 hm v0 v1 _s0

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h78 hm _s0 v0 v1

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-54] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h79 hm _s0 v0 v1

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-52] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h86 hm v0 _s0 v1

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-53] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h87 hm v0 _s0 v1

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [55,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h90 hm v0 _s0 v1

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-7] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1036 hm arg)
  exact h99 hm v0 v1 _s0

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h102 hm _s0 v0 v1

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h103 hm _s0 v0 v1

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-58] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h104 hm _s0 v0 v1

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-55] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h117 hm v0 _s0 v1

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-56] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h118 hm v0 _s0 v1

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-57] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h119 hm v0 _s0 v1

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [59,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h122 hm v0 _s0 v1

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-9] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1036 hm arg)
  exact h134 hm v0 v1 _s0

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h137 hm _s0 v0 v1

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h138 hm _s0 v0 v1

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h139 hm _s0 v0 v1

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-63] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h140 hm _s0 v0 v1

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-59] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h161 hm v0 _s0 v1

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-60] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h162 hm v0 _s0 v1

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-61] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h163 hm v0 _s0 v1

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-62] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h164 hm v0 _s0 v1

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [64,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h167 hm v0 _s0 v1

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-11] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1036 hm arg)
  exact h182 hm v0 v1 _s0

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h185 hm _s0 v0 v1

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h186 hm _s0 v0 v1

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h187 hm _s0 v0 v1

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h188 hm _s0 v0 v1

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-69] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h189 hm _s0 v0 v1

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-64] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h220 hm v0 _s0 v1

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-65] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h221 hm v0 _s0 v1

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-66] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h222 hm v0 _s0 v1

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-67] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h223 hm v0 _s0 v1

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-68] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h224 hm v0 _s0 v1

private theorem h1082 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [70,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h227 hm v0 _s0 v1

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-13] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h1036 hm arg)
  exact h245 hm v0 v1 _s0

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h248 hm _s0 v0 v1

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h249 hm _s0 v0 v1

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h251 hm _s0 v0 v1

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h252 hm _s0 v0 v1

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-76] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h253 hm _s0 v0 v1

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-70] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h296 hm v0 _s0 v1

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-71] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h297 hm v0 _s0 v1

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-72] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h298 hm v0 _s0 v1

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-73] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-74] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h300 hm v0 _s0 v1

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-75] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h301 hm v0 _s0 v1

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h304 hm v0 _s0 v1

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  have _s1 : p 16 := Classical.byContradiction (fun arg => h1036 hm arg)
  exact h325 hm v0 _s0 _s1

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h328 hm _s0 v0 v1

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h329 hm _s0 v0 v1

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h333 hm _s0 v0 v1

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 83 := Classical.byContradiction (fun arg => h1097 hm arg)
  exact h334 hm _s0 v0 _s1

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-30] := by
  intro v0 v1
  have _s0 : p 83 := Classical.byContradiction (fun arg => h1097 hm arg)
  exact h343 hm v0 v1 _s0

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-28] := by
  intro v0 v1
  have _s0 : p 83 := Classical.byContradiction (fun arg => h1097 hm arg)
  exact h352 hm v0 v1 _s0

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-26] := by
  intro v0 v1
  have _s0 : p 83 := Classical.byContradiction (fun arg => h1097 hm arg)
  exact h361 hm v0 v1 _s0

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-24] := by
  intro v0 v1
  have _s0 : p 83 := Classical.byContradiction (fun arg => h1097 hm arg)
  exact h370 hm v0 v1 _s0

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-22] := by
  intro v0 v1
  have _s0 : p 83 := Classical.byContradiction (fun arg => h1097 hm arg)
  exact h379 hm v0 v1 _s0

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20] := by
  intro v0 v1
  have _s0 : p 83 := Classical.byContradiction (fun arg => h1097 hm arg)
  exact h388 hm v0 v1 _s0

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h391 hm _s0 _s1 v0

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : ¬p 76 := fun arg => h1111 hm arg
  exact h1096 hm _s0 v0

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h392 hm _s0 _s1 v0

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h393 hm _s0 _s1 v0

private theorem h1115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h394 hm _s0 _s1 v0

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h395 hm _s0 _s1 v0

private theorem h1117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h396 hm _s0 _s1 v0

private theorem h1118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 17 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h397 hm _s0 _s1 v0

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h400 hm v0 _s0 v1

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1112 hm arg
  exact h402 hm v0 _s0

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-19] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  exact h421 hm v0 _s0 v1

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85,34,87,88,89,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h423 hm v0 v1 _s0 v2 v3 v4 v5 v6 v7

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h425 hm _s0 v0 v1

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h426 hm _s0 v0 v1

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h427 hm _s0 v0 v1

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h428 hm _s0 v0 v1

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h429 hm _s0 v0 v1

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-92] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h430 hm _s0 v0 v1

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,6,85,88,89,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h440 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87,30,85,88,89,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h441 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,8,85,87,89,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h449 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88,28,85,87,89,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h450 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,10,85,87,88,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h458 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89,26,85,87,88,90,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h459 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,12,85,87,88,89,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h467 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90,24,85,87,88,89,91,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h468 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,14,85,87,88,89,90,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h476 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91,22,85,87,88,89,90,92] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h477 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-92,20,85,87,88,89,90,91] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 85 := fun arg => h1120 hm arg
  exact h486 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-85] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h487 hm _s0 v0 v1

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-87] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h489 hm _s0 v0 v1

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-88] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h490 hm _s0 v0 v1

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-89] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h491 hm _s0 v0 v1

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-90] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h492 hm _s0 v0 v1

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,-91] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h493 hm _s0 v0 v1

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h496 hm v0 _s0 v1

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1112 hm arg
  exact h501 hm v0 _s0

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-21] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  exact h517 hm v0 _s0 v1

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-93,36,94,96,97,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h519 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-94] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h520 hm _s0 v0 v1

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-96] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h522 hm _s0 v0 v1

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-97] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h523 hm _s0 v0 v1

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-98] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h524 hm _s0 v0 v1

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-99] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h525 hm _s0 v0 v1

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-100] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h526 hm _s0 v0 v1

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,4,93,96,97,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h527 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,34,93,96,97,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h528 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,8,93,94,97,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h545 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96,30,93,94,97,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h546 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,10,93,94,96,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h554 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97,28,93,94,96,98,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h555 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,12,93,94,96,97,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h563 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98,26,93,94,96,97,99,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h564 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,14,93,94,96,97,98,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h572 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99,24,93,94,96,97,98,100] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h573 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100,22,93,94,96,97,98,99] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 94 := fun arg => h1147 hm arg
  exact h582 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-93] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h583 hm _s0 v0 v1

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-94] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h584 hm _s0 v0 v1

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-96] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h586 hm _s0 v0 v1

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-97] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h587 hm _s0 v0 v1

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-98] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h588 hm _s0 v0 v1

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-99] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h589 hm _s0 v0 v1

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-37] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  exact h592 hm v0 _s0 v1

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1112 hm arg
  exact h600 hm v0 _s0

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [108,-23] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  exact h613 hm v0 _s0 v1

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101,38,102,103,105,106,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h615 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-102] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h616 hm _s0 v0 v1

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-103] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h617 hm _s0 v0 v1

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-105] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h619 hm _s0 v0 v1

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-106] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h620 hm _s0 v0 v1

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-107] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h621 hm _s0 v0 v1

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-108] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  exact h622 hm _s0 v0 v1

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,4,101,103,105,106,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h623 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,36,101,103,105,106,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h624 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,6,101,102,105,106,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h632 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,34,101,102,105,106,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h633 hm v0 v1 v2 v3 _s0 v4 v5 v6 v7

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,10,101,102,103,106,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h650 hm v0 v1 v2 v3 v4 _s0 v5 v6 v7

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,30,101,102,103,106,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h651 hm v0 v1 v2 v3 v4 _s0 v5 v6 v7

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,12,101,102,103,105,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h659 hm v0 v1 v2 v3 v4 _s0 v5 v6 v7

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,28,101,102,103,105,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h660 hm v0 v1 v2 v3 v4 _s0 v5 v6 v7

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,14,101,102,103,105,106,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h668 hm v0 v1 v2 v3 v4 _s0 v5 v6 v7

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,26,101,102,103,105,106,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h669 hm v0 v1 v2 v3 v4 _s0 v5 v6 v7

private theorem h1193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,24,101,102,103,105,106,107] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 103 := fun arg => h1174 hm arg
  exact h678 hm v0 v1 v2 v3 v4 _s0 v5 v6 v7

private theorem h1194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-101] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h679 hm _s0 v0 v1

private theorem h1195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-102] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h680 hm _s0 v0 v1

private theorem h1196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-103] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h681 hm _s0 v0 v1

private theorem h1197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-105] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h683 hm _s0 v0 v1

private theorem h1198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-106] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h684 hm _s0 v0 v1

private theorem h1199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-107] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h685 hm _s0 v0 v1

private theorem h1200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h1034 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h1037 hm arg)
  exact h688 hm v0 _s0 _s1

private theorem h1201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1112 hm arg
  exact h699 hm v0 _s0

private theorem h1202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-25] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  exact h709 hm v0 _s0 v1

private theorem h1203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h712 hm _s0 _s1 v0

private theorem h1204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h713 hm _s0 _s1 v0

private theorem h1205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h714 hm _s0 _s1 v0

private theorem h1206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h716 hm _s0 _s1 v0

private theorem h1207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h717 hm _s0 _s1 v0

private theorem h1208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h9 hm arg)
  have _s1 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h718 hm _s0 _s1 v0

private theorem h1209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-25] := by
  intro v0
  have _s0 : ¬p 115 := fun arg => h1208 hm arg
  exact h1202 hm _s0 v0

private theorem h1210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1209 hm arg
  exact h15 hm v0 _s0

private theorem h1211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1209 hm arg
  exact h121 hm v0 _s0

private theorem h1212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1209 hm arg
  exact h169 hm v0 _s0

private theorem h1213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1209 hm arg
  exact h232 hm v0 _s0

private theorem h1214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1209 hm arg
  exact h411 hm v0 _s0

private theorem h1215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1209 hm arg
  exact h510 hm v0 _s0

private theorem h1216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 24 := fun arg => h1209 hm arg
  exact h609 hm v0 _s0

private theorem h1217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38] := by
  intro v0 v1
  have _s0 : p 108 := Classical.byContradiction (fun arg => h1200 hm arg)
  exact h721 hm v0 v1 _s0

private theorem h1218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-36] := by
  intro v0 v1
  have _s0 : p 108 := Classical.byContradiction (fun arg => h1200 hm arg)
  exact h730 hm v0 v1 _s0

private theorem h1219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-34] := by
  intro v0 v1
  have _s0 : p 108 := Classical.byContradiction (fun arg => h1200 hm arg)
  exact h739 hm v0 v1 _s0

private theorem h1220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-30] := by
  intro v0 v1
  have _s0 : p 108 := Classical.byContradiction (fun arg => h1200 hm arg)
  exact h757 hm v0 v1 _s0

private theorem h1221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-28] := by
  intro v0 v1
  have _s0 : p 108 := Classical.byContradiction (fun arg => h1200 hm arg)
  exact h766 hm v0 v1 _s0

private theorem h1222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-3] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1037 hm arg)
  exact h784 hm v0 v1 _s0

private theorem h1223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1112 hm arg
  exact h795 hm v0 _s0

private theorem h1224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-27] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  exact h802 hm v0 _s0 v1

private theorem h1225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,4,118,119,120,122,123] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1223 hm arg
  exact h803 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-118] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h805 hm v0 _s0 v1

private theorem h1227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-119] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h806 hm v0 _s0 v1

private theorem h1228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-120] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h807 hm v0 _s0 v1

private theorem h1229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-122] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h809 hm v0 _s0 v1

private theorem h1230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-123] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h810 hm v0 _s0 v1

private theorem h1231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,6,117,119,120,122,123] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1223 hm arg
  exact h811 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,38,117,119,120,122,123] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1223 hm arg
  exact h812 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,8,117,118,120,122,123] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1223 hm arg
  exact h819 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,36,117,118,120,122,123] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1223 hm arg
  exact h820 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,10,117,118,119,122,123] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1223 hm arg
  exact h827 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,34,117,118,119,122,123] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1223 hm arg
  exact h828 hm v0 v1 v2 v3 v4 _s0 v5 v6

private theorem h1237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,14,117,118,119,120,123] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1223 hm arg
  exact h843 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,30,117,118,119,120,123] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1223 hm arg
  exact h844 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,28,117,118,119,120,122] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 120 := fun arg => h1223 hm arg
  exact h852 hm v0 v1 v2 v3 v4 v5 _s0 v6

private theorem h1240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-117] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h853 hm _s0 v0 v1

private theorem h1241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-118] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h854 hm _s0 v0 v1

private theorem h1242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-119] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h855 hm _s0 v0 v1

private theorem h1243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-120] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h856 hm _s0 v0 v1

private theorem h1244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-122] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h858 hm _s0 v0 v1

private theorem h1245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [124,-5] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1037 hm arg)
  exact h861 hm v0 v1 _s0

private theorem h1246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1112 hm arg
  exact h872 hm v0 _s0

private theorem h1247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [129,-29] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  exact h876 hm v0 _s0 v1

private theorem h1248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,6,125,126,127,129] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 127 := fun arg => h1246 hm arg
  exact h877 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-125] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h879 hm v0 _s0 v1

private theorem h1250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-126] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h880 hm v0 _s0 v1

private theorem h1251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-127] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h881 hm v0 _s0 v1

private theorem h1252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-129] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h883 hm v0 _s0 v1

private theorem h1253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,8,124,126,127,129] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 127 := fun arg => h1246 hm arg
  exact h884 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,38,124,126,127,129] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 127 := fun arg => h1246 hm arg
  exact h885 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,10,124,125,127,129] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 127 := fun arg => h1246 hm arg
  exact h891 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,36,124,125,127,129] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 127 := fun arg => h1246 hm arg
  exact h892 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,12,124,125,126,129] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 127 := fun arg => h1246 hm arg
  exact h898 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,34,124,125,126,129] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 127 := fun arg => h1246 hm arg
  exact h899 hm v0 v1 v2 v3 v4 _s0 v5

private theorem h1259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,30,124,125,126,127] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 127 := fun arg => h1246 hm arg
  exact h913 hm v0 v1 v2 v3 v4 v5 _s0

private theorem h1260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-124] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h914 hm _s0 v0 v1

private theorem h1261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-125] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h915 hm _s0 v0 v1

private theorem h1262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-126] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h916 hm _s0 v0 v1

private theorem h1263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-127] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h917 hm _s0 v0 v1

private theorem h1264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130,-7] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1037 hm arg)
  exact h921 hm v0 v1 _s0

private theorem h1265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1112 hm arg
  exact h932 hm v0 _s0

private theorem h1266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,8,131,132,133] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 133 := fun arg => h1265 hm arg
  exact h934 hm v0 v1 v2 v3 v4 _s0

private theorem h1267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-131] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h936 hm v0 _s0 v1

private theorem h1268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-132] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h937 hm v0 _s0 v1

private theorem h1269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-133] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h938 hm v0 _s0 v1

private theorem h1270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,10,130,132,133] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 133 := fun arg => h1265 hm arg
  exact h940 hm v0 v1 v2 v3 v4 _s0

private theorem h1271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,38,130,132,133] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 133 := fun arg => h1265 hm arg
  exact h941 hm v0 v1 v2 v3 v4 _s0

private theorem h1272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,12,130,131,133] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 133 := fun arg => h1265 hm arg
  exact h946 hm v0 v1 v2 v3 v4 _s0

private theorem h1273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,36,130,131,133] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 133 := fun arg => h1265 hm arg
  exact h947 hm v0 v1 v2 v3 v4 _s0

private theorem h1274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,14,130,131,132] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 133 := fun arg => h1265 hm arg
  exact h952 hm v0 v1 v2 v3 v4 _s0

private theorem h1275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,34,130,131,132] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 133 := fun arg => h1265 hm arg
  exact h953 hm v0 v1 v2 v3 v4 _s0

private theorem h1276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-9] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1037 hm arg)
  exact h966 hm v0 v1 _s0

private theorem h1277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [138,-33] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  exact h975 hm v0 _s0 v1

private theorem h1278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-136] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h978 hm v0 _s0 v1

private theorem h1279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-137] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h979 hm v0 _s0 v1

private theorem h1280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-138] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h980 hm v0 _s0 v1

private theorem h1281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-135] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h993 hm _s0 v0 v1

private theorem h1282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-136] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h994 hm _s0 v0 v1

private theorem h1283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-137] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h995 hm _s0 v0 v1

private theorem h1284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [139,-11] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1037 hm arg)
  exact h998 hm v0 v1 _s0

private theorem h1285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141,-35] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  exact h1004 hm v0 _s0 v1

private theorem h1286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-140] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h1007 hm v0 _s0 v1

private theorem h1287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-141] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h1008 hm v0 _s0 v1

private theorem h1288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-139] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h1015 hm _s0 v0 v1

private theorem h1289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-140] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h1016 hm _s0 v0 v1

private theorem h1290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [142,-13] := by
  intro v0 v1
  have _s0 : p 38 := Classical.byContradiction (fun arg => h1037 hm arg)
  exact h1019 hm v0 v1 _s0

private theorem h1291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [143,-37] := by
  intro v0 v1
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  exact h1022 hm v0 _s0 v1

private theorem h1292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-143] := by
  intro v0 v1
  have _s0 : p 39 := Classical.byContradiction (fun arg => h24 hm arg)
  exact h1025 hm v0 _s0 v1

private theorem h1293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,-142] := by
  intro v0 v1
  have _s0 : p 15 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h1028 hm _s0 v0 v1

private theorem h1294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [144] := by
  intro v0
  have _s0 : p 14 := Classical.byContradiction (fun arg => h1035 hm arg)
  have _s1 : p 38 := Classical.byContradiction (fun arg => h1037 hm arg)
  exact h1031 hm v0 _s0 _s1

private theorem h1295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,-13,-143] := by
  intro v0 v1 v2
  have _s0 : ¬p 109 := fun arg => h1203 hm arg
  have _s1 : ¬p 82 := fun arg => h1118 hm arg
  have _s2 : ¬p 114 := fun arg => h1207 hm arg
  have _s3 : ¬p 110 := fun arg => h1204 hm arg
  have _s4 : ¬p 58 := fun arg => h1211 hm arg
  have _s5 : ¬p 64 := fun arg => h1212 hm arg
  have _s6 : ¬p 88 := fun arg => h1214 hm arg
  have _s7 : p 36 := Classical.byContradiction (fun arg => h1021 hm v2 arg)
  have _s8 : p 139 := Classical.byContradiction (fun arg => h1001 hm arg v1 _s7)
  have _s9 : ¬p 11 := fun arg => h1286 hm arg _s8
  have _s10 : ¬p 26 := fun arg => h706 hm _s2 v1 arg
  have _s11 : ¬p 87 := fun arg => h408 hm arg _s10
  have _s12 : ¬p 63 := fun arg => h166 hm arg _s10
  have _s13 : ¬p 18 := fun arg => h322 hm _s1 v1 arg
  have _s14 : ¬p 91 := fun arg => h420 hm arg _s13
  have _s15 : ¬p 67 := fun arg => h178 hm arg _s13
  have _s16 : ¬p 61 := fun arg => h130 hm arg _s13
  have _s17 : ¬p 2 := fun arg => h691 hm _s0 arg _s7
  have _s18 : ¬p 59 := fun arg => h123 hm arg _s17
  have _s19 : ¬p 52 := fun arg => h70 hm arg _s17
  have _s20 : ¬p 13 := fun arg => h1292 hm arg v2
  have _s21 : p 92 := Classical.byContradiction (fun arg => h1146 hm arg v0)
  have _s22 : ¬p 4 := fun arg => h694 hm _s3 arg v0
  have _s23 : p 136 := Classical.byContradiction (fun arg => h972 hm arg v1 v0)
  have _s24 : ¬p 21 := fun arg => h1167 hm arg _s21
  have _s25 : ¬p 53 := fun arg => h73 hm arg _s22
  have _s26 : ¬p 60 := fun arg => h126 hm arg _s22
  have _s27 : ¬p 65 := fun arg => h171 hm arg _s22
  have _s28 : ¬p 86 := fun arg => h404 hm arg _s22
  have _s29 : ¬p 9 := fun arg => h1279 hm arg _s23
  have _s30 : ¬p 33 := fun arg => h1283 hm arg _s23
  have _s31 : ¬p 51 := fun arg => h77 hm arg _s24 _s19 _s25
  have _s32 : ¬p 62 := fun arg => h159 hm arg _s29 _s4 _s18 _s26 _s16
  have _s33 : ¬p 20 := fun arg => h1046 hm _s31 arg
  have _s34 : ¬p 8 := fun arg => h1061 hm _s32 arg
  have _s35 : ¬p 66 := fun arg => h175 hm arg _s33
  have _s36 : ¬p 90 := fun arg => h417 hm arg _s33
  have _s37 : ¬p 134 := fun arg => h964 hm arg _s34
  have _s38 : ¬p 68 := fun arg => h218 hm arg _s9 _s12 _s5 _s27 _s35 _s15
  have _s39 : ¬p 10 := fun arg => h1071 hm _s38 arg
  have _s40 : ¬p 89 := fun arg => h413 hm arg _s39
  have _s41 : ¬p 135 := fun arg => h967 hm arg _s39
  have _s42 : ¬p 84 := fun arg => h1122 hm arg _s30 _s28 _s11 _s6 _s40 _s36 _s14
  have _s43 : p 137 := Classical.byContradiction (fun arg => h986 hm _s23 _s20 _s37 _s41 arg)
  have _s44 : ¬p 32 := fun arg => h1119 hm _s42 arg
  exact h974 hm _s43 _s44

private theorem h1296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13,-143] := by
  intro v0 v1
  have _s0 : ¬p 109 := fun arg => h1203 hm arg
  have _s1 : ¬p 82 := fun arg => h1118 hm arg
  have _s2 : ¬p 114 := fun arg => h1207 hm arg
  have _s3 : ¬p 81 := fun arg => h1117 hm arg
  have _s4 : ¬p 113 := fun arg => h1206 hm arg
  have _s5 : ¬p 64 := fun arg => h1212 hm arg
  have _s6 : ¬p 97 := fun arg => h1215 hm arg
  have _s7 : p 36 := Classical.byContradiction (fun arg => h1021 hm v1 arg)
  have _s8 : ¬p 2 := fun arg => h691 hm _s0 arg _s7
  have _s9 : ¬p 93 := fun arg => h497 hm arg _s8
  have _s10 : p 100 := Classical.byContradiction (fun arg => h1173 hm arg _s7)
  have _s11 : ¬p 23 := fun arg => h1194 hm arg _s10
  have _s12 : ¬p 13 := fun arg => h1292 hm arg v1
  have _s13 : ¬p 18 := fun arg => h322 hm _s1 v0 arg
  have _s14 : ¬p 26 := fun arg => h706 hm _s2 v0 arg
  have _s15 : p 139 := Classical.byContradiction (fun arg => h1001 hm arg v0 _s7)
  have _s16 : ¬p 67 := fun arg => h178 hm arg _s13
  have _s17 : ¬p 63 := fun arg => h166 hm arg _s14
  have _s18 : ¬p 96 := fun arg => h507 hm arg _s14
  have _s19 : ¬p 11 := fun arg => h1286 hm arg _s15
  have _s20 : ¬p 34 := fun arg => h1295 hm arg v0 v1
  have _s21 : ¬p 92 := fun arg => h495 hm arg _s20
  have _s22 : ¬p 140 := fun arg => h1003 hm arg _s20
  have _s23 : p 138 := Classical.byContradiction (fun arg => h1009 hm _s15 _s12 arg _s22)
  have _s24 : p 10 := Classical.byContradiction (fun arg => h996 hm _s23 arg)
  have _s25 : p 68 := Classical.byContradiction (fun arg => h1071 hm arg _s24)
  have _s26 : ¬p 20 := fun arg => h319 hm _s3 _s24 arg
  have _s27 : ¬p 28 := fun arg => h703 hm _s4 _s24 arg
  have _s28 : ¬p 66 := fun arg => h175 hm arg _s26
  have _s29 : ¬p 99 := fun arg => h516 hm arg _s26
  have _s30 : ¬p 95 := fun arg => h504 hm arg _s27
  have _s31 : p 65 := Classical.byContradiction (fun arg => h218 hm _s25 _s19 _s17 _s5 arg _s28 _s16)
  have _s32 : ¬p 98 := fun arg => h1165 hm arg _s11 _s21 _s9 _s30 _s18 _s6 _s29
  have _s33 : p 22 := Classical.byContradiction (fun arg => h172 hm _s31 arg)
  exact h514 hm _s32 v0 _s33

private theorem h1297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,57,-143] := by
  intro v0 v1 v2
  have _s0 : ¬p 109 := fun arg => h1203 hm arg
  have _s1 : ¬p 12 := fun arg => h1296 hm arg v2
  have _s2 : ¬p 141 := fun arg => h1017 hm arg _s1
  have _s3 : p 37 := Classical.byContradiction (fun arg => h1027 hm v2 arg _s2)
  have _s4 : ¬p 107 := fun arg => h1182 hm _s3 arg
  have _s5 : ¬p 22 := fun arg => h1175 hm _s4 arg
  have _s6 : ¬p 54 := fun arg => h89 hm arg _s5
  have _s7 : p 36 := Classical.byContradiction (fun arg => h1021 hm v2 arg)
  have _s8 : ¬p 2 := fun arg => h691 hm _s0 arg _s7
  have _s9 : ¬p 55 := fun arg => h91 hm arg _s8
  have _s10 : p 6 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s11 : ¬p 7 := fun arg => h35 hm v0 arg
  have _s12 : p 57 := Classical.byContradiction (fun arg => h1053 hm arg _s10)
  exact h115 hm _s12 _s11 _s6 _s9 v1

private theorem h1298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,52,53] := by
  intro v0 v1 v2
  have _s0 : p 4 := Classical.byContradiction (fun arg => h31 hm v0 arg)
  have _s1 : ¬p 5 := fun arg => h32 hm v0 arg
  have _s2 : p 53 := Classical.byContradiction (fun arg => h1047 hm arg _s0)
  exact h84 hm _s2 _s1 v1 v2

private theorem h1299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11,141,-143] := by
  intro v0 v1 v2
  have _s0 : ¬p 109 := fun arg => h1203 hm arg
  have _s1 : ¬p 81 := fun arg => h1117 hm arg
  have _s2 : ¬p 34 := fun arg => h1285 hm v1 arg
  have _s3 : ¬p 131 := fun arg => h926 hm arg _s2
  have _s4 : ¬p 12 := fun arg => h1296 hm arg v2
  have _s5 : ¬p 141 := fun arg => h1017 hm arg _s4
  have _s6 : p 37 := Classical.byContradiction (fun arg => h1027 hm v2 arg _s5)
  have _s7 : ¬p 139 := fun arg => h999 hm arg _s4
  have _s8 : ¬p 132 := fun arg => h928 hm arg _s4
  have _s9 : ¬p 46 := fun arg => h43 hm arg _s4
  have _s10 : p 36 := Classical.byContradiction (fun arg => h1021 hm v2 arg)
  have _s11 : ¬p 2 := fun arg => h691 hm _s0 arg _s10
  have _s12 : ¬p 52 := fun arg => h70 hm arg _s11
  have _s13 : ¬p 41 := fun arg => h28 hm arg _s11
  have _s14 : ¬p 20 := fun arg => h319 hm _s1 v0 arg
  have _s15 : p 138 := Classical.byContradiction (fun arg => h1284 hm arg v0)
  have _s16 : ¬p 51 := fun arg => h68 hm arg _s14
  have _s17 : p 11 := Classical.byContradiction (fun arg => h1005 hm _s15 arg _s7 v1)
  have _s18 : ¬p 45 := fun arg => h41 hm arg _s17
  have _s19 : ¬p 134 := fun arg => h983 hm _s17 _s6 arg
  have _s20 : ¬p 8 := fun arg => h1276 hm _s19 arg
  have _s21 : ¬p 44 := fun arg => h37 hm arg _s20
  have _s22 : ¬p 130 := fun arg => h922 hm arg _s20
  have _s23 : ¬p 42 := fun arg => h1298 hm arg _s16 _s12
  have _s24 : p 43 := Classical.byContradiction (fun arg => h1040 hm _s13 _s23 arg _s21 _s18 _s9)
  have _s25 : p 6 := Classical.byContradiction (fun arg => h34 hm _s24 arg)
  have _s26 : ¬p 7 := fun arg => h35 hm _s24 arg
  have _s27 : p 129 := Classical.byContradiction (fun arg => h1264 hm arg _s25)
  exact h1266 hm _s27 _s26 _s22 _s3 _s8

private theorem h1300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,45,132,-143] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 12 := fun arg => h1296 hm arg v3
  have _s1 : ¬p 141 := fun arg => h1017 hm arg _s0
  have _s2 : p 37 := Classical.byContradiction (fun arg => h1027 hm v3 arg _s1)
  have _s3 : ¬p 132 := fun arg => h928 hm arg _s0
  have _s4 : p 6 := Classical.byContradiction (fun arg => h34 hm v0 arg)
  have _s5 : ¬p 7 := fun arg => h35 hm v0 arg
  have _s6 : p 129 := Classical.byContradiction (fun arg => h1264 hm arg _s4)
  have _s7 : p 130 := Classical.byContradiction (fun arg => h1266 hm _s6 _s5 arg v2 _s3)
  have _s8 : ¬p 9 := fun arg => h942 hm arg _s2 _s6
  have _s9 : p 8 := Classical.byContradiction (fun arg => h922 hm _s7 arg)
  exact h39 hm v1 _s9 _s8

private theorem h1301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,119,-143] := by
  intro v0 v1 v2
  have _s0 : ¬p 109 := fun arg => h1203 hm arg
  have _s1 : ¬p 78 := fun arg => h1114 hm arg
  have _s2 : ¬p 12 := fun arg => h1296 hm arg v2
  have _s3 : ¬p 141 := fun arg => h1017 hm arg _s2
  have _s4 : p 37 := Classical.byContradiction (fun arg => h1027 hm v2 arg _s3)
  have _s5 : ¬p 102 := fun arg => h1178 hm _s4 arg
  have _s6 : ¬p 121 := fun arg => h797 hm arg _s2
  have _s7 : p 36 := Classical.byContradiction (fun arg => h1021 hm v2 arg)
  have _s8 : ¬p 2 := fun arg => h691 hm _s0 arg _s7
  have _s9 : ¬p 116 := fun arg => h782 hm arg _s8
  have _s10 : p 4 := Classical.byContradiction (fun arg => h31 hm v0 arg)
  have _s11 : ¬p 5 := fun arg => h32 hm v0 arg
  have _s12 : ¬p 26 := fun arg => h310 hm _s1 _s10 arg
  have _s13 : p 117 := Classical.byContradiction (fun arg => h787 hm arg _s10 _s7)
  have _s14 : ¬p 32 := fun arg => h598 hm _s5 _s10 arg
  have _s15 : ¬p 122 := fun arg => h801 hm arg _s12
  have _s16 : ¬p 119 := fun arg => h792 hm arg _s14
  exact h1231 hm _s13 _s11 _s9 v1 _s16 _s6 _s15

private theorem h1302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,141,-143] := by
  intro v0 v1 v2
  have _s0 : ¬p 109 := fun arg => h1203 hm arg
  have _s1 : ¬p 34 := fun arg => h1285 hm v1 arg
  have _s2 : ¬p 118 := fun arg => h789 hm arg _s1
  have _s3 : ¬p 42 := fun arg => h1301 hm arg _s2 v2
  have _s4 : ¬p 10 := fun arg => h1299 hm arg v1 v2
  have _s5 : ¬p 45 := fun arg => h40 hm arg _s4
  have _s6 : ¬p 131 := fun arg => h926 hm arg _s1
  have _s7 : ¬p 12 := fun arg => h1296 hm arg v2
  have _s8 : ¬p 46 := fun arg => h43 hm arg _s7
  have _s9 : p 36 := Classical.byContradiction (fun arg => h1021 hm v2 arg)
  have _s10 : ¬p 2 := fun arg => h691 hm _s0 arg _s9
  have _s11 : ¬p 41 := fun arg => h28 hm arg _s10
  have _s12 : ¬p 43 := fun arg => h1300 hm arg v0 _s6 v2
  exact h1040 hm _s11 _s3 _s12 v0 _s5 _s8

private theorem h1303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [141,-143] := by
  intro v0 v1
  have _s0 : ¬p 111 := fun arg => h1205 hm arg
  have _s1 : ¬p 12 := fun arg => h1296 hm arg v1
  have _s2 : ¬p 136 := fun arg => h970 hm arg _s1
  have _s3 : ¬p 132 := fun arg => h928 hm arg _s1
  have _s4 : p 36 := Classical.byContradiction (fun arg => h1021 hm v1 arg)
  have _s5 : ¬p 34 := fun arg => h1285 hm v0 arg
  have _s6 : ¬p 131 := fun arg => h926 hm arg _s5
  have _s7 : ¬p 10 := fun arg => h1299 hm arg v0 v1
  have _s8 : ¬p 135 := fun arg => h967 hm arg _s7
  have _s9 : p 44 := Classical.byContradiction (fun arg => h1302 hm arg v0 v1)
  have _s10 : p 8 := Classical.byContradiction (fun arg => h37 hm _s9 arg)
  have _s11 : ¬p 9 := fun arg => h38 hm _s9 arg
  have _s12 : p 130 := Classical.byContradiction (fun arg => h924 hm arg _s10 _s4)
  have _s13 : p 134 := Classical.byContradiction (fun arg => h1276 hm arg _s10)
  have _s14 : p 129 := Classical.byContradiction (fun arg => h1270 hm _s12 _s11 arg _s6 _s3)
  have _s15 : p 137 := Classical.byContradiction (fun arg => h976 hm _s13 _s11 _s8 _s2 arg)
  have _s16 : p 6 := Classical.byContradiction (fun arg => h919 hm _s14 arg)
  have _s17 : p 32 := Classical.byContradiction (fun arg => h974 hm _s15 arg)
  exact h697 hm _s0 _s16 _s17

private theorem h1304 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-143] := by
  intro v0 v1
  have _s0 : ¬p 109 := fun arg => h1203 hm arg
  have _s1 : ¬p 110 := fun arg => h1204 hm arg
  have _s2 : ¬p 58 := fun arg => h1211 hm arg
  have _s3 : p 140 := Classical.byContradiction (fun arg => h1303 hm arg v1)
  have _s4 : p 34 := Classical.byContradiction (fun arg => h1003 hm _s3 arg)
  have _s5 : ¬p 4 := fun arg => h694 hm _s1 arg _s4
  have _s6 : ¬p 56 := fun arg => h94 hm arg _s5
  have _s7 : ¬p 43 := fun arg => h1297 hm arg _s6 v1
  have _s8 : ¬p 60 := fun arg => h126 hm arg _s5
  have _s9 : ¬p 12 := fun arg => h1296 hm arg v1
  have _s10 : ¬p 141 := fun arg => h1017 hm arg _s9
  have _s11 : p 37 := Classical.byContradiction (fun arg => h1027 hm v1 arg _s10)
  have _s12 : p 36 := Classical.byContradiction (fun arg => h1021 hm v1 arg)
  have _s13 : ¬p 2 := fun arg => h691 hm _s0 arg _s12
  have _s14 : ¬p 59 := fun arg => h123 hm arg _s13
  have _s15 : p 8 := Classical.byContradiction (fun arg => h37 hm v0 arg)
  have _s16 : ¬p 9 := fun arg => h38 hm v0 arg
  have _s17 : p 62 := Classical.byContradiction (fun arg => h1061 hm arg _s15)
  have _s18 : p 125 := Classical.byContradiction (fun arg => h867 hm arg _s15 _s4)
  have _s19 : p 61 := Classical.byContradiction (fun arg => h159 hm _s17 _s16 _s2 _s14 _s8 arg)
  have _s20 : ¬p 7 := fun arg => h887 hm arg _s11 _s18
  have _s21 : p 6 := Classical.byContradiction (fun arg => h129 hm _s19 arg)
  exact h36 hm _s7 _s21 _s20

private theorem h1305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-143] := by
  intro v0
  have _s0 : ¬p 109 := fun arg => h1203 hm arg
  have _s1 : ¬p 110 := fun arg => h1204 hm arg
  have _s2 : ¬p 113 := fun arg => h1206 hm arg
  have _s3 : ¬p 97 := fun arg => h1215 hm arg
  have _s4 : p 36 := Classical.byContradiction (fun arg => h1021 hm v0 arg)
  have _s5 : ¬p 2 := fun arg => h691 hm _s0 arg _s4
  have _s6 : ¬p 41 := fun arg => h28 hm arg _s5
  have _s7 : ¬p 52 := fun arg => h70 hm arg _s5
  have _s8 : ¬p 93 := fun arg => h497 hm arg _s5
  have _s9 : ¬p 12 := fun arg => h1296 hm arg v0
  have _s10 : ¬p 46 := fun arg => h43 hm arg _s9
  have _s11 : ¬p 98 := fun arg => h512 hm arg _s9
  have _s12 : ¬p 141 := fun arg => h1017 hm arg _s9
  have _s13 : p 37 := Classical.byContradiction (fun arg => h1027 hm v0 arg _s12)
  have _s14 : ¬p 105 := fun arg => h1180 hm _s13 arg
  have _s15 : p 140 := Classical.byContradiction (fun arg => h1303 hm arg v0)
  have _s16 : p 34 := Classical.byContradiction (fun arg => h1003 hm _s15 arg)
  have _s17 : p 92 := Classical.byContradiction (fun arg => h1146 hm arg _s16)
  have _s18 : ¬p 4 := fun arg => h694 hm _s1 arg _s16
  have _s19 : ¬p 21 := fun arg => h1167 hm arg _s17
  have _s20 : ¬p 42 := fun arg => h31 hm arg _s18
  have _s21 : ¬p 53 := fun arg => h73 hm arg _s18
  have _s22 : ¬p 56 := fun arg => h94 hm arg _s18
  have _s23 : ¬p 51 := fun arg => h77 hm arg _s19 _s7 _s21
  have _s24 : ¬p 43 := fun arg => h1297 hm arg _s22 v0
  have _s25 : ¬p 20 := fun arg => h1046 hm _s23 arg
  have _s26 : ¬p 99 := fun arg => h516 hm arg _s25
  have _s27 : ¬p 44 := fun arg => h1304 hm arg v0
  have _s28 : p 45 := Classical.byContradiction (fun arg => h1040 hm _s6 _s20 _s24 _s27 arg _s10)
  have _s29 : p 10 := Classical.byContradiction (fun arg => h40 hm _s28 arg)
  have _s30 : ¬p 26 := fun arg => h607 hm _s14 _s29 arg
  have _s31 : ¬p 28 := fun arg => h703 hm _s2 _s29 arg
  have _s32 : p 138 := Classical.byContradiction (fun arg => h1284 hm arg _s29)
  have _s33 : ¬p 96 := fun arg => h507 hm arg _s30
  have _s34 : ¬p 95 := fun arg => h504 hm arg _s31
  have _s35 : ¬p 35 := fun arg => h1288 hm arg _s32
  exact h1149 hm _s17 _s35 _s8 _s34 _s33 _s3 _s11 _s26

private theorem h1306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-37] := by
  intro v0
  have _s0 : ¬p 142 := fun arg => h1305 hm arg
  exact h1291 hm _s0 v0

private theorem h1307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1306 hm arg
  exact h21 hm v0 _s0

private theorem h1308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1306 hm arg
  exact h591 hm v0 _s0

private theorem h1309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1306 hm arg
  exact h786 hm v0 _s0

private theorem h1310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1306 hm arg
  exact h863 hm v0 _s0

private theorem h1311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1306 hm arg
  exact h923 hm v0 _s0

private theorem h1312 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1306 hm arg
  exact h968 hm v0 _s0

private theorem h1313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-140] := by
  intro v0
  have _s0 : ¬p 36 := fun arg => h1306 hm arg
  exact h1000 hm v0 _s0

private theorem h1314 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9,-7,-35,45] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 110 := fun arg => h1204 hm arg
  have _s1 : ¬p 111 := fun arg => h1205 hm arg
  have _s2 : ¬p 80 := fun arg => h1116 hm arg
  have _s3 : ¬p 88 := fun arg => h1214 hm arg
  have _s4 : ¬p 64 := fun arg => h1212 hm arg
  have _s5 : p 118 := Classical.byContradiction (fun arg => h790 hm arg v1 v2)
  have _s6 : ¬p 27 := fun arg => h1242 hm arg _s5
  have _s7 : ¬p 3 := fun arg => h1227 hm arg _s5
  have _s8 : ¬p 32 := fun arg => h697 hm _s1 v1 arg
  have _s9 : ¬p 84 := fun arg => h399 hm arg _s8
  have _s10 : p 57 := Classical.byContradiction (fun arg => h1053 hm arg v1)
  have _s11 : p 140 := Classical.byContradiction (fun arg => h1285 hm arg v2)
  have _s12 : ¬p 11 := fun arg => h1287 hm arg _s11
  have _s13 : ¬p 4 := fun arg => h694 hm _s0 arg v2
  have _s14 : ¬p 86 := fun arg => h404 hm arg _s13
  have _s15 : ¬p 65 := fun arg => h171 hm arg _s13
  have _s16 : ¬p 56 := fun arg => h94 hm arg _s13
  have _s17 : ¬p 53 := fun arg => h73 hm arg _s13
  have _s18 : ¬p 42 := fun arg => h31 hm arg _s13
  have _s19 : p 92 := Classical.byContradiction (fun arg => h1146 hm arg v2)
  have _s20 : ¬p 21 := fun arg => h1167 hm arg _s19
  have _s21 : ¬p 22 := fun arg => h316 hm _s2 v0 arg
  have _s22 : p 9 := Classical.byContradiction (fun arg => h39 hm v3 v0 arg)
  have _s23 : ¬p 54 := fun arg => h89 hm arg _s21
  have _s24 : ¬p 89 := fun arg => h414 hm arg _s21
  have _s25 : ¬p 61 := fun arg => h1069 hm _s22 arg
  have _s26 : ¬p 136 := fun arg => h1279 hm _s22 arg
  have _s27 : ¬p 18 := fun arg => h131 hm _s25 v1 arg
  have _s28 : ¬p 12 := fun arg => h972 hm _s26 arg v2
  have _s29 : ¬p 49 := fun arg => h56 hm arg _s27
  have _s30 : ¬p 52 := fun arg => h71 hm arg _s27
  have _s31 : ¬p 67 := fun arg => h178 hm arg _s27
  have _s32 : ¬p 91 := fun arg => h420 hm arg _s27
  have _s33 : ¬p 46 := fun arg => h43 hm arg _s28
  have _s34 : ¬p 90 := fun arg => h416 hm arg _s28
  have _s35 : ¬p 50 := fun arg => h64 hm arg _s7 _s29
  have _s36 : ¬p 51 := fun arg => h77 hm arg _s20 _s30 _s17
  have _s37 : ¬p 87 := fun arg => h1132 hm arg _s6 _s9 _s14 _s3 _s24 _s34 _s32
  have _s38 : ¬p 2 := fun arg => h1043 hm _s35 arg
  have _s39 : ¬p 20 := fun arg => h1046 hm _s36 arg
  have _s40 : ¬p 26 := fun arg => h409 hm _s37 v1 arg
  have _s41 : ¬p 41 := fun arg => h28 hm arg _s38
  have _s42 : ¬p 55 := fun arg => h91 hm arg _s38
  have _s43 : ¬p 66 := fun arg => h175 hm arg _s39
  have _s44 : ¬p 63 := fun arg => h166 hm arg _s40
  have _s45 : p 7 := Classical.byContradiction (fun arg => h115 hm _s10 arg _s23 _s42 _s16)
  have _s46 : ¬p 68 := fun arg => h218 hm arg _s12 _s44 _s4 _s15 _s43 _s31
  have _s47 : ¬p 43 := fun arg => h35 hm arg _s45
  have _s48 : ¬p 10 := fun arg => h1071 hm _s46 arg
  have _s49 : p 45 := Classical.byContradiction (fun arg => h1040 hm _s41 _s18 _s47 v3 arg _s33)
  exact h40 hm _s49 _s48

private theorem h1315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : ¬p 142 := fun arg => h1305 hm arg
  have _s1 : p 12 := Classical.byContradiction (fun arg => h43 hm v0 arg)
  have _s2 : ¬p 13 := fun arg => h44 hm v0 arg
  have _s3 : p 141 := Classical.byContradiction (fun arg => h1290 hm arg _s1)
  exact h1023 hm _s3 _s2 _s0

private theorem h1316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [44,-7,-35,45] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 110 := fun arg => h1204 hm arg
  have _s1 : ¬p 46 := fun arg => h1315 hm arg
  have _s2 : ¬p 106 := fun arg => h1216 hm arg
  have _s3 : ¬p 100 := fun arg => h1308 hm arg
  have _s4 : ¬p 8 := fun arg => h1314 hm arg v1 v2 v3
  have _s5 : ¬p 104 := fun arg => h602 hm arg _s4
  have _s6 : p 118 := Classical.byContradiction (fun arg => h790 hm arg v1 v2)
  have _s7 : ¬p 3 := fun arg => h1227 hm arg _s6
  have _s8 : ¬p 4 := fun arg => h694 hm _s0 arg v2
  have _s9 : ¬p 102 := fun arg => h596 hm arg _s8
  have _s10 : ¬p 42 := fun arg => h31 hm arg _s8
  have _s11 : p 7 := Classical.byContradiction (fun arg => h36 hm v0 v1 arg)
  have _s12 : ¬p 54 := fun arg => h1057 hm _s11 arg
  have _s13 : ¬p 131 := fun arg => h1268 hm _s11 arg
  have _s14 : ¬p 22 := fun arg => h1052 hm _s12 arg
  have _s15 : ¬p 10 := fun arg => h927 hm _s13 arg v2
  have _s16 : ¬p 107 := fun arg => h612 hm arg _s14
  have _s17 : ¬p 45 := fun arg => h40 hm arg _s15
  have _s18 : ¬p 105 := fun arg => h605 hm arg _s15
  have _s19 : p 41 := Classical.byContradiction (fun arg => h1040 hm arg _s10 v0 v3 _s17 _s1)
  have _s20 : ¬p 101 := fun arg => h1183 hm arg _s7 _s3 _s9 _s5 _s18 _s2 _s16
  have _s21 : p 2 := Classical.byContradiction (fun arg => h28 hm _s19 arg)
  exact h595 hm _s20 _s21 v2

private theorem h1317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-7,-35,45] := by
  intro v0 v1 v2
  have _s0 : ¬p 111 := fun arg => h1205 hm arg
  have _s1 : ¬p 130 := fun arg => h1311 hm arg
  have _s2 : ¬p 81 := fun arg => h1117 hm arg
  have _s3 : ¬p 113 := fun arg => h1206 hm arg
  have _s4 : ¬p 97 := fun arg => h1215 hm arg
  have _s5 : ¬p 135 := fun arg => h1312 hm arg
  have _s6 : p 92 := Classical.byContradiction (fun arg => h1146 hm arg v1)
  have _s7 : ¬p 32 := fun arg => h697 hm _s0 v0 arg
  have _s8 : p 129 := Classical.byContradiction (fun arg => h1264 hm arg v0)
  have _s9 : ¬p 8 := fun arg => h1314 hm arg v0 v1 v2
  have _s10 : ¬p 93 := fun arg => h498 hm arg _s7
  have _s11 : ¬p 132 := fun arg => h929 hm arg _s7
  have _s12 : ¬p 137 := fun arg => h974 hm arg _s7
  have _s13 : ¬p 96 := fun arg => h506 hm arg _s9
  have _s14 : ¬p 134 := fun arg => h964 hm arg _s9
  have _s15 : p 43 := Classical.byContradiction (fun arg => h1316 hm arg v0 v1 v2)
  have _s16 : ¬p 7 := fun arg => h35 hm _s15 arg
  have _s17 : p 131 := Classical.byContradiction (fun arg => h1266 hm _s8 _s16 _s1 arg _s11)
  have _s18 : p 10 := Classical.byContradiction (fun arg => h925 hm _s17 arg)
  have _s19 : ¬p 20 := fun arg => h319 hm _s2 _s18 arg
  have _s20 : ¬p 28 := fun arg => h703 hm _s3 _s18 arg
  have _s21 : p 138 := Classical.byContradiction (fun arg => h1284 hm arg _s18)
  have _s22 : ¬p 99 := fun arg => h516 hm arg _s19
  have _s23 : ¬p 95 := fun arg => h504 hm arg _s20
  have _s24 : ¬p 35 := fun arg => h1288 hm arg _s21
  have _s25 : p 98 := Classical.byContradiction (fun arg => h1149 hm _s6 _s24 _s10 _s23 _s13 _s4 arg _s22)
  have _s26 : ¬p 136 := fun arg => h987 hm arg _s24 _s14 _s5 _s12
  have _s27 : p 12 := Classical.byContradiction (fun arg => h512 hm _s25 arg)
  exact h972 hm _s26 _s27 v1

private theorem h1318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11,130,67,-35] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 110 := fun arg => h1204 hm arg
  have _s1 : ¬p 130 := fun arg => h1311 hm arg
  have _s2 : ¬p 82 := fun arg => h1118 hm arg
  have _s3 : ¬p 114 := fun arg => h1207 hm arg
  have _s4 : ¬p 64 := fun arg => h1212 hm arg
  have _s5 : p 140 := Classical.byContradiction (fun arg => h1285 hm arg v3)
  have _s6 : ¬p 11 := fun arg => h1287 hm arg _s5
  have _s7 : ¬p 4 := fun arg => h694 hm _s0 arg v3
  have _s8 : ¬p 65 := fun arg => h171 hm arg _s7
  have _s9 : p 68 := Classical.byContradiction (fun arg => h1071 hm arg v0)
  have _s10 : p 131 := Classical.byContradiction (fun arg => h927 hm arg v0 v3)
  have _s11 : p 132 := Classical.byContradiction (fun arg => h1272 hm _s10 _s6 v1 _s1 arg)
  have _s12 : p 12 := Classical.byContradiction (fun arg => h928 hm _s11 arg)
  have _s13 : ¬p 18 := fun arg => h322 hm _s2 _s12 arg
  have _s14 : ¬p 26 := fun arg => h706 hm _s3 _s12 arg
  have _s15 : ¬p 67 := fun arg => h178 hm arg _s13
  have _s16 : ¬p 63 := fun arg => h166 hm arg _s14
  exact h218 hm _s9 _s6 _s16 _s4 _s8 v2 _s15

private theorem h1319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35,45] := by
  intro v0 v1
  have _s0 : ¬p 110 := fun arg => h1204 hm arg
  have _s1 : ¬p 46 := fun arg => h1315 hm arg
  have _s2 : ¬p 139 := fun arg => h1313 hm arg
  have _s3 : ¬p 88 := fun arg => h1214 hm arg
  have _s4 : ¬p 4 := fun arg => h694 hm _s0 arg v0
  have _s5 : p 140 := Classical.byContradiction (fun arg => h1285 hm arg v0)
  have _s6 : ¬p 42 := fun arg => h31 hm arg _s4
  have _s7 : ¬p 86 := fun arg => h404 hm arg _s4
  have _s8 : ¬p 6 := fun arg => h1317 hm arg v0 v1
  have _s9 : ¬p 43 := fun arg => h34 hm arg _s8
  have _s10 : ¬p 66 := fun arg => h174 hm arg _s8
  have _s11 : ¬p 87 := fun arg => h407 hm arg _s8
  have _s12 : ¬p 129 := fun arg => h919 hm arg _s8
  have _s13 : ¬p 10 := fun arg => h1318 hm arg _s12 _s10 v0
  have _s14 : ¬p 45 := fun arg => h40 hm arg _s13
  have _s15 : ¬p 89 := fun arg => h413 hm arg _s13
  have _s16 : ¬p 138 := fun arg => h996 hm arg _s13
  have _s17 : p 41 := Classical.byContradiction (fun arg => h1040 hm arg _s6 _s9 v1 _s14 _s1)
  have _s18 : p 35 := Classical.byContradiction (fun arg => h1014 hm _s5 arg _s16 _s2)
  have _s19 : p 2 := Classical.byContradiction (fun arg => h28 hm _s17 arg)
  have _s20 : ¬p 3 := fun arg => h29 hm _s17 arg
  have _s21 : ¬p 93 := fun arg => h1150 hm _s18 arg
  have _s22 : ¬p 99 := fun arg => h1155 hm _s18 arg
  have _s23 : p 50 := Classical.byContradiction (fun arg => h1043 hm arg _s19)
  have _s24 : ¬p 32 := fun arg => h499 hm _s21 _s19 arg
  have _s25 : ¬p 20 := fun arg => h1148 hm _s22 arg
  have _s26 : ¬p 19 := fun arg => h1044 hm arg _s23
  have _s27 : p 49 := Classical.byContradiction (fun arg => h64 hm _s23 _s20 arg)
  have _s28 : ¬p 84 := fun arg => h399 hm arg _s24
  have _s29 : ¬p 90 := fun arg => h417 hm arg _s25
  have _s30 : ¬p 91 := fun arg => h1139 hm arg _s26 _s28 _s7 _s11 _s3 _s15 _s29
  have _s31 : p 18 := Classical.byContradiction (fun arg => h56 hm _s27 arg)
  exact h1121 hm _s30 _s31

private theorem h1320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-3,85,-19,90,88] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 82 := fun arg => h1118 hm arg
  have _s1 : ¬p 77 := fun arg => h1113 hm arg
  have _s2 : ¬p 88 := fun arg => h1214 hm arg
  have _s3 : ¬p 12 := fun arg => h322 hm _s0 arg v2
  have _s4 : ¬p 90 := fun arg => h416 hm arg _s3
  have _s5 : p 91 := Classical.byContradiction (fun arg => h1121 hm arg v2)
  have _s6 : p 50 := Classical.byContradiction (fun arg => h1043 hm arg v0)
  have _s7 : ¬p 28 := fun arg => h307 hm _s1 v0 arg
  have _s8 : ¬p 19 := fun arg => h1044 hm arg _s6
  have _s9 : ¬p 86 := fun arg => h405 hm arg _s7
  exact h1139 hm _s5 _s8 v1 _s9 v4 _s2 v3 _s4

private theorem h1321 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3,52,46,44,45] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 46 := fun arg => h1315 hm arg
  have _s1 : ¬p 41 := fun arg => h28 hm arg v0
  have _s2 : ¬p 52 := fun arg => h70 hm arg v0
  have _s3 : p 42 := Classical.byContradiction (fun arg => h1040 hm _s1 arg v3 v4 v2 _s0)
  exact h1298 hm _s3 v1 _s2

private theorem h1322 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [52,-19,11,44,45] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 77 := fun arg => h1113 hm arg
  have _s1 : ¬p 124 := fun arg => h1310 hm arg
  have _s2 : p 49 := Classical.byContradiction (fun arg => h1042 hm arg v1)
  have _s3 : ¬p 3 := fun arg => h1045 hm arg _s2
  have _s4 : ¬p 126 := fun arg => h868 hm arg v2
  have _s5 : ¬p 45 := fun arg => h40 hm arg v2
  have _s6 : ¬p 34 := fun arg => h1319 hm arg v4
  have _s7 : ¬p 125 := fun arg => h866 hm arg _s6
  have _s8 : p 2 := Classical.byContradiction (fun arg => h1321 hm arg v0 _s5 v3 v4)
  have _s9 : ¬p 28 := fun arg => h307 hm _s0 _s8 arg
  have _s10 : p 52 := Classical.byContradiction (fun arg => h72 hm arg _s8 v1)
  have _s11 : ¬p 128 := fun arg => h875 hm arg _s9
  have _s12 : p 53 := Classical.byContradiction (fun arg => h80 hm _s10 _s3 v0 arg)
  have _s13 : ¬p 5 := fun arg => h1051 hm arg _s10
  have _s14 : ¬p 123 := fun arg => h1248 hm arg _s13 _s1 _s7 _s4 _s11
  have _s15 : p 4 := Classical.byContradiction (fun arg => h73 hm _s12 arg)
  exact h1245 hm _s14 _s15

private theorem h1323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138,34,45] := by
  intro v0 v1 v2
  have _s0 : ¬p 135 := fun arg => h1312 hm arg
  have _s1 : ¬p 34 := fun arg => h1319 hm arg v2
  have _s2 : ¬p 136 := fun arg => h971 hm arg _s1
  have _s3 : ¬p 9 := fun arg => h1280 hm arg v0
  have _s4 : p 134 := Classical.byContradiction (fun arg => h992 hm v0 v1 arg _s0 _s2)
  have _s5 : ¬p 8 := fun arg => h39 hm v2 arg _s3
  exact h964 hm _s4 _s5

private theorem h1324 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-19,11,7,45] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 46 := fun arg => h1315 hm arg
  have _s1 : ¬p 124 := fun arg => h1310 hm arg
  have _s2 : ¬p 126 := fun arg => h868 hm arg v1
  have _s3 : ¬p 89 := fun arg => h413 hm arg v1
  have _s4 : ¬p 45 := fun arg => h40 hm arg v1
  have _s5 : ¬p 87 := fun arg => h407 hm arg v2
  have _s6 : ¬p 43 := fun arg => h34 hm arg v2
  have _s7 : ¬p 34 := fun arg => h1319 hm arg v3
  have _s8 : ¬p 125 := fun arg => h866 hm arg _s7
  have _s9 : p 49 := Classical.byContradiction (fun arg => h1042 hm arg v0)
  have _s10 : p 91 := Classical.byContradiction (fun arg => h1121 hm arg v0)
  have _s11 : ¬p 33 := fun arg => h1128 hm arg _s10
  have _s12 : p 51 := Classical.byContradiction (fun arg => h1322 hm arg v0 v1 _s6 v3)
  have _s13 : ¬p 5 := fun arg => h1050 hm arg _s12
  have _s14 : ¬p 137 := fun arg => h1323 hm arg _s11 v3
  have _s15 : ¬p 32 := fun arg => h1277 hm _s14 arg
  have _s16 : ¬p 84 := fun arg => h399 hm arg _s15
  have _s17 : ¬p 2 := fun arg => h1320 hm arg _s16 v0 _s3 _s5
  have _s18 : ¬p 41 := fun arg => h28 hm arg _s17
  have _s19 : ¬p 50 := fun arg => h58 hm arg _s17
  have _s20 : p 42 := Classical.byContradiction (fun arg => h1040 hm _s18 arg _s6 v3 _s4 _s0)
  have _s21 : p 19 := Classical.byContradiction (fun arg => h62 hm _s9 arg _s19)
  have _s22 : p 4 := Classical.byContradiction (fun arg => h31 hm _s20 arg)
  have _s23 : ¬p 86 := fun arg => h1141 hm _s21 arg
  have _s24 : p 123 := Classical.byContradiction (fun arg => h1245 hm arg _s22)
  have _s25 : ¬p 28 := fun arg => h406 hm _s23 _s22 arg
  have _s26 : p 128 := Classical.byContradiction (fun arg => h1248 hm _s24 _s13 _s1 _s8 _s2 arg)
  exact h875 hm _s26 _s25

private theorem h1325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [3,46,7,45] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 46 := fun arg => h1315 hm arg
  have _s1 : ¬p 58 := fun arg => h1211 hm arg
  have _s2 : ¬p 61 := fun arg => h129 hm arg v2
  have _s3 : ¬p 43 := fun arg => h34 hm arg v2
  have _s4 : ¬p 41 := fun arg => h28 hm arg v0
  have _s5 : ¬p 59 := fun arg => h123 hm arg v0
  have _s6 : p 51 := Classical.byContradiction (fun arg => h1321 hm v0 arg v1 _s3 v3)
  have _s7 : p 42 := Classical.byContradiction (fun arg => h1040 hm _s4 arg _s3 v3 v1 _s0)
  have _s8 : p 20 := Classical.byContradiction (fun arg => h68 hm _s6 arg)
  have _s9 : ¬p 5 := fun arg => h1050 hm arg _s6
  have _s10 : p 4 := Classical.byContradiction (fun arg => h31 hm _s7 arg)
  have _s11 : p 60 := Classical.byContradiction (fun arg => h128 hm arg _s10 _s8)
  have _s12 : p 62 := Classical.byContradiction (fun arg => h147 hm _s11 _s9 _s1 _s5 _s2 arg)
  have _s13 : ¬p 9 := fun arg => h1068 hm arg _s11
  have _s14 : p 8 := Classical.byContradiction (fun arg => h132 hm _s12 arg)
  exact h39 hm v3 _s14 _s13

private theorem h1326 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [11,7,45] := by
  intro v0 v1 v2
  have _s0 : ¬p 77 := fun arg => h1113 hm arg
  have _s1 : ¬p 46 := fun arg => h1315 hm arg
  have _s2 : ¬p 124 := fun arg => h1310 hm arg
  have _s3 : ¬p 43 := fun arg => h34 hm arg v1
  have _s4 : ¬p 34 := fun arg => h1319 hm arg v2
  have _s5 : ¬p 125 := fun arg => h866 hm arg _s4
  have _s6 : ¬p 45 := fun arg => h40 hm arg v0
  have _s7 : ¬p 126 := fun arg => h868 hm arg v0
  have _s8 : ¬p 18 := fun arg => h1324 hm arg v0 v1 v2
  have _s9 : ¬p 49 := fun arg => h56 hm arg _s8
  have _s10 : p 2 := Classical.byContradiction (fun arg => h1325 hm arg _s6 v1 v2)
  have _s11 : p 50 := Classical.byContradiction (fun arg => h1043 hm arg _s10)
  have _s12 : ¬p 28 := fun arg => h307 hm _s0 _s10 arg
  have _s13 : p 3 := Classical.byContradiction (fun arg => h64 hm _s11 arg _s9)
  have _s14 : ¬p 128 := fun arg => h875 hm arg _s12
  have _s15 : ¬p 41 := fun arg => h29 hm arg _s13
  have _s16 : p 42 := Classical.byContradiction (fun arg => h1040 hm _s15 arg _s3 v2 _s6 _s1)
  have _s17 : p 4 := Classical.byContradiction (fun arg => h31 hm _s16 arg)
  have _s18 : ¬p 5 := fun arg => h32 hm _s16 arg
  have _s19 : p 123 := Classical.byContradiction (fun arg => h1245 hm arg _s17)
  exact h1248 hm _s19 _s18 _s2 _s5 _s7 _s14

private theorem h1327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-5,7,45] := by
  intro v0 v1 v2
  have _s0 : ¬p 81 := fun arg => h1117 hm arg
  have _s1 : ¬p 113 := fun arg => h1206 hm arg
  have _s2 : ¬p 139 := fun arg => h1313 hm arg
  have _s3 : ¬p 117 := fun arg => h1309 hm arg
  have _s4 : ¬p 46 := fun arg => h1315 hm arg
  have _s5 : p 10 := Classical.byContradiction (fun arg => h1326 hm arg v1 v2)
  have _s6 : p 138 := Classical.byContradiction (fun arg => h1284 hm arg _s5)
  have _s7 : ¬p 34 := fun arg => h1319 hm arg v2
  have _s8 : ¬p 140 := fun arg => h1003 hm arg _s7
  have _s9 : p 11 := Classical.byContradiction (fun arg => h1005 hm _s6 arg _s2 _s8)
  have _s10 : ¬p 45 := fun arg => h41 hm arg _s9
  have _s11 : p 2 := Classical.byContradiction (fun arg => h1325 hm arg _s10 v1 v2)
  have _s12 : p 50 := Classical.byContradiction (fun arg => h1043 hm arg _s11)
  have _s13 : ¬p 19 := fun arg => h1044 hm arg _s12
  have _s14 : ¬p 63 := fun arg => h1077 hm _s9 arg
  have _s15 : ¬p 26 := fun arg => h1070 hm _s14 arg
  have _s16 : ¬p 122 := fun arg => h801 hm arg _s15
  have _s17 : p 116 := Classical.byContradiction (fun arg => h1222 hm arg _s11)
  have _s18 : ¬p 65 := fun arg => h1079 hm _s9 arg
  have _s19 : ¬p 28 := fun arg => h703 hm _s1 _s5 arg
  have _s20 : ¬p 121 := fun arg => h798 hm arg _s19
  have _s21 : ¬p 20 := fun arg => h319 hm _s0 _s5 arg
  have _s22 : ¬p 55 := fun arg => h92 hm arg _s21
  have _s23 : ¬p 51 := fun arg => h68 hm arg _s21
  have _s24 : ¬p 57 := fun arg => h97 hm arg v1
  have _s25 : ¬p 43 := fun arg => h34 hm arg v1
  have _s26 : ¬p 118 := fun arg => h789 hm arg _s7
  have _s27 : p 123 := Classical.byContradiction (fun arg => h1245 hm arg v0)
  have _s28 : ¬p 22 := fun arg => h173 hm _s18 v0 arg
  have _s29 : ¬p 33 := fun arg => h900 hm _s9 arg _s27
  have _s30 : ¬p 54 := fun arg => h89 hm arg _s28
  have _s31 : ¬p 137 := fun arg => h1323 hm arg _s29 v2
  have _s32 : ¬p 56 := fun arg => h111 hm arg _s13 _s30 _s22 _s24
  have _s33 : ¬p 32 := fun arg => h1277 hm _s31 arg
  have _s34 : ¬p 18 := fun arg => h96 hm _s32 v0 arg
  have _s35 : ¬p 119 := fun arg => h792 hm arg _s33
  have _s36 : ¬p 52 := fun arg => h71 hm arg _s34
  have _s37 : p 3 := Classical.byContradiction (fun arg => h1225 hm _s17 arg _s3 _s26 _s35 _s20 _s16)
  have _s38 : ¬p 42 := fun arg => h1298 hm arg _s23 _s36
  have _s39 : ¬p 41 := fun arg => h29 hm arg _s37
  exact h1040 hm _s39 _s38 _s25 v2 _s10 _s4

private theorem h1328 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7,45] := by
  intro v0 v1
  have _s0 : ¬p 81 := fun arg => h1117 hm arg
  have _s1 : ¬p 139 := fun arg => h1313 hm arg
  have _s2 : ¬p 46 := fun arg => h1315 hm arg
  have _s3 : ¬p 34 := fun arg => h1319 hm arg v1
  have _s4 : ¬p 140 := fun arg => h1003 hm arg _s3
  have _s5 : ¬p 43 := fun arg => h34 hm arg v0
  have _s6 : p 10 := Classical.byContradiction (fun arg => h1326 hm arg v0 v1)
  have _s7 : ¬p 20 := fun arg => h319 hm _s0 _s6 arg
  have _s8 : p 138 := Classical.byContradiction (fun arg => h1284 hm arg _s6)
  have _s9 : ¬p 51 := fun arg => h68 hm arg _s7
  have _s10 : p 11 := Classical.byContradiction (fun arg => h1005 hm _s8 arg _s1 _s4)
  have _s11 : ¬p 45 := fun arg => h41 hm arg _s10
  have _s12 : p 2 := Classical.byContradiction (fun arg => h1325 hm arg _s11 v0 v1)
  have _s13 : p 50 := Classical.byContradiction (fun arg => h1043 hm arg _s12)
  have _s14 : ¬p 19 := fun arg => h1044 hm arg _s13
  have _s15 : ¬p 4 := fun arg => h1327 hm arg v0 v1
  have _s16 : ¬p 42 := fun arg => h31 hm arg _s15
  have _s17 : ¬p 53 := fun arg => h73 hm arg _s15
  have _s18 : p 41 := Classical.byContradiction (fun arg => h1040 hm arg _s16 _s5 v1 _s11 _s2)
  have _s19 : ¬p 52 := fun arg => h81 hm arg _s14 _s9 _s17
  have _s20 : ¬p 3 := fun arg => h29 hm _s18 arg
  have _s21 : ¬p 18 := fun arg => h72 hm _s19 _s12 arg
  have _s22 : p 49 := Classical.byContradiction (fun arg => h64 hm _s13 _s20 arg)
  exact h56 hm _s22 _s21

private theorem h1329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5,46,45] := by
  intro v0 v1 v2
  have _s0 : ¬p 111 := fun arg => h1205 hm arg
  have _s1 : ¬p 130 := fun arg => h1311 hm arg
  have _s2 : ¬p 46 := fun arg => h1315 hm arg
  have _s3 : p 6 := Classical.byContradiction (fun arg => h1328 hm arg v2)
  have _s4 : p 129 := Classical.byContradiction (fun arg => h1264 hm arg _s3)
  have _s5 : ¬p 34 := fun arg => h1319 hm arg v2
  have _s6 : ¬p 131 := fun arg => h926 hm arg _s5
  have _s7 : ¬p 32 := fun arg => h697 hm _s0 _s3 arg
  have _s8 : ¬p 132 := fun arg => h929 hm arg _s7
  have _s9 : p 7 := Classical.byContradiction (fun arg => h1266 hm _s4 arg _s1 _s6 _s8)
  have _s10 : ¬p 55 := fun arg => h1058 hm _s9 arg
  have _s11 : ¬p 43 := fun arg => h35 hm arg _s9
  have _s12 : ¬p 42 := fun arg => h31 hm arg v0
  have _s13 : ¬p 53 := fun arg => h73 hm arg v0
  have _s14 : p 41 := Classical.byContradiction (fun arg => h1040 hm arg _s12 _s11 v2 v1 _s2)
  have _s15 : p 2 := Classical.byContradiction (fun arg => h28 hm _s14 arg)
  have _s16 : ¬p 3 := fun arg => h29 hm _s14 arg
  have _s17 : p 50 := Classical.byContradiction (fun arg => h1043 hm arg _s15)
  have _s18 : ¬p 20 := fun arg => h93 hm _s10 _s15 arg
  have _s19 : p 49 := Classical.byContradiction (fun arg => h64 hm _s17 _s16 arg)
  have _s20 : ¬p 19 := fun arg => h1044 hm arg _s17
  have _s21 : ¬p 51 := fun arg => h68 hm arg _s18
  have _s22 : p 18 := Classical.byContradiction (fun arg => h56 hm _s19 arg)
  have _s23 : ¬p 52 := fun arg => h81 hm arg _s20 _s21 _s13
  exact h72 hm _s23 _s15 _s22

private theorem h1330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,50] := by
  intro v0 v1
  have _s0 : p 2 := Classical.byContradiction (fun arg => h28 hm v0 arg)
  have _s1 : ¬p 3 := fun arg => h29 hm v0 arg
  have _s2 : p 50 := Classical.byContradiction (fun arg => h1043 hm arg _s0)
  exact h64 hm _s2 _s1 v1

private theorem h1331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [46,45] := by
  intro v0 v1
  have _s0 : ¬p 111 := fun arg => h1205 hm arg
  have _s1 : ¬p 130 := fun arg => h1311 hm arg
  have _s2 : ¬p 78 := fun arg => h1114 hm arg
  have _s3 : ¬p 46 := fun arg => h1315 hm arg
  have _s4 : ¬p 81 := fun arg => h1117 hm arg
  have _s5 : ¬p 64 := fun arg => h1212 hm arg
  have _s6 : p 6 := Classical.byContradiction (fun arg => h1328 hm arg v1)
  have _s7 : p 129 := Classical.byContradiction (fun arg => h1264 hm arg _s6)
  have _s8 : ¬p 34 := fun arg => h1319 hm arg v1
  have _s9 : ¬p 131 := fun arg => h926 hm arg _s8
  have _s10 : ¬p 32 := fun arg => h697 hm _s0 _s6 arg
  have _s11 : ¬p 132 := fun arg => h929 hm arg _s10
  have _s12 : p 7 := Classical.byContradiction (fun arg => h1266 hm _s7 arg _s1 _s9 _s11)
  have _s13 : ¬p 54 := fun arg => h1057 hm _s12 arg
  have _s14 : ¬p 22 := fun arg => h1052 hm _s13 arg
  have _s15 : ¬p 65 := fun arg => h172 hm arg _s14
  have _s16 : ¬p 56 := fun arg => h1059 hm _s12 arg
  have _s17 : ¬p 43 := fun arg => h35 hm arg _s12
  have _s18 : p 4 := Classical.byContradiction (fun arg => h1329 hm arg v0 v1)
  have _s19 : p 53 := Classical.byContradiction (fun arg => h1047 hm arg _s18)
  have _s20 : ¬p 26 := fun arg => h310 hm _s2 _s18 arg
  have _s21 : ¬p 18 := fun arg => h96 hm _s16 _s18 arg
  have _s22 : ¬p 21 := fun arg => h1049 hm arg _s19
  have _s23 : ¬p 63 := fun arg => h166 hm arg _s20
  have _s24 : ¬p 49 := fun arg => h56 hm arg _s21
  have _s25 : ¬p 52 := fun arg => h71 hm arg _s21
  have _s26 : ¬p 67 := fun arg => h178 hm arg _s21
  have _s27 : ¬p 41 := fun arg => h1330 hm arg _s24
  have _s28 : p 42 := Classical.byContradiction (fun arg => h1040 hm _s27 arg _s17 v1 v0 _s3)
  have _s29 : p 51 := Classical.byContradiction (fun arg => h1298 hm _s28 arg _s25)
  have _s30 : p 20 := Classical.byContradiction (fun arg => h68 hm _s29 arg)
  have _s31 : ¬p 10 := fun arg => h319 hm _s4 arg _s30
  have _s32 : p 66 := Classical.byContradiction (fun arg => h176 hm arg _s6 _s30)
  have _s33 : ¬p 68 := fun arg => h180 hm arg _s31
  exact h205 hm _s32 _s22 _s23 _s5 _s15 _s26 _s33

private theorem h1332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45] := by
  intro v0
  have _s0 : ¬p 139 := fun arg => h1313 hm arg
  have _s1 : ¬p 34 := fun arg => h1319 hm arg v0
  have _s2 : ¬p 140 := fun arg => h1003 hm arg _s1
  have _s3 : p 45 := Classical.byContradiction (fun arg => h1331 hm arg v0)
  have _s4 : p 10 := Classical.byContradiction (fun arg => h40 hm _s3 arg)
  have _s5 : ¬p 11 := fun arg => h41 hm _s3 arg
  have _s6 : p 138 := Classical.byContradiction (fun arg => h1284 hm arg _s4)
  exact h1005 hm _s6 _s5 _s0 _s2

private theorem h1333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [9] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h1332 hm arg)
  exact h37 hm _s0 v0

private theorem h1334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 44 := Classical.byContradiction (fun arg => h1332 hm arg)
  exact h38 hm _s0 v0

private theorem h1335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h1333 hm arg)
  exact h1061 hm v0 _s0

private theorem h1336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-23] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h1333 hm arg)
  have _s1 : ¬p 80 := fun arg => h1116 hm arg
  exact h316 hm _s1 _s0 v0

private theorem h1337 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135] := by
  intro v0
  have _s0 : p 8 := Classical.byContradiction (fun arg => h1333 hm arg)
  exact h1276 hm v0 _s0

private theorem h1338 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1336 hm arg
  exact h14 hm v0 _s0

private theorem h1339 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1336 hm arg
  exact h89 hm v0 _s0

private theorem h1340 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1336 hm arg
  exact h124 hm v0 _s0

private theorem h1341 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1336 hm arg
  exact h172 hm v0 _s0

private theorem h1342 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1336 hm arg
  exact h235 hm v0 _s0

private theorem h1343 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1336 hm arg
  exact h414 hm v0 _s0

private theorem h1344 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1336 hm arg
  exact h513 hm v0 _s0

private theorem h1345 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : ¬p 22 := fun arg => h1336 hm arg
  exact h612 hm v0 _s0

private theorem h1346 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : p 134 := Classical.byContradiction (fun arg => h1337 hm arg)
  exact h1281 hm v0 _s0

private theorem h1347 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 78 := fun arg => h1114 hm arg
  have _s1 : ¬p 110 := fun arg => h1204 hm arg
  have _s2 : ¬p 81 := fun arg => h1117 hm arg
  have _s3 : p 134 := Classical.byContradiction (fun arg => h1337 hm arg)
  have _s4 : ¬p 135 := fun arg => h1312 hm arg
  have _s5 : ¬p 124 := fun arg => h1310 hm arg
  have _s6 : ¬p 46 := fun arg => h1315 hm arg
  have _s7 : p 8 := Classical.byContradiction (fun arg => h1333 hm arg)
  have _s8 : ¬p 77 := fun arg => h1113 hm arg
  have _s9 : ¬p 9 := fun arg => h1334 hm arg
  have _s10 : ¬p 117 := fun arg => h1309 hm arg
  have _s11 : p 4 := Classical.byContradiction (fun arg => h126 hm v0 arg)
  have _s12 : p 20 := Classical.byContradiction (fun arg => h127 hm v0 arg)
  have _s13 : ¬p 26 := fun arg => h310 hm _s0 _s11 arg
  have _s14 : ¬p 34 := fun arg => h694 hm _s1 _s11 arg
  have _s15 : p 123 := Classical.byContradiction (fun arg => h1245 hm arg _s11)
  have _s16 : p 51 := Classical.byContradiction (fun arg => h1046 hm arg _s12)
  have _s17 : ¬p 10 := fun arg => h319 hm _s2 arg _s12
  have _s18 : p 73 := Classical.byContradiction (fun arg => h239 hm arg _s7 _s12)
  have _s19 : ¬p 122 := fun arg => h801 hm arg _s13
  have _s20 : ¬p 118 := fun arg => h789 hm arg _s14
  have _s21 : ¬p 125 := fun arg => h866 hm arg _s14
  have _s22 : ¬p 136 := fun arg => h971 hm arg _s14
  have _s23 : ¬p 5 := fun arg => h1050 hm arg _s16
  have _s24 : ¬p 126 := fun arg => h868 hm arg _s17
  have _s25 : ¬p 13 := fun arg => h1094 hm arg _s18
  have _s26 : p 137 := Classical.byContradiction (fun arg => h976 hm _s3 _s9 _s4 _s22 arg)
  have _s27 : p 128 := Classical.byContradiction (fun arg => h1248 hm _s15 _s23 _s5 _s21 _s24 arg)
  have _s28 : ¬p 12 := fun arg => h45 hm _s6 arg _s25
  have _s29 : p 32 := Classical.byContradiction (fun arg => h974 hm _s26 arg)
  have _s30 : p 28 := Classical.byContradiction (fun arg => h875 hm _s27 arg)
  have _s31 : ¬p 121 := fun arg => h797 hm arg _s28
  have _s32 : p 119 := Classical.byContradiction (fun arg => h793 hm arg _s7 _s29)
  have _s33 : ¬p 2 := fun arg => h307 hm _s8 arg _s30
  have _s34 : p 116 := Classical.byContradiction (fun arg => h1235 hm _s32 _s9 arg _s10 _s20 _s31 _s19)
  exact h782 hm _s34 _s33

private theorem h1348 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62] := by
  intro v0
  have _s0 : ¬p 60 := fun arg => h1347 hm arg
  have _s1 : ¬p 58 := fun arg => h1211 hm arg
  have _s2 : p 62 := Classical.byContradiction (fun arg => h1335 hm arg)
  have _s3 : ¬p 59 := fun arg => h1340 hm arg
  have _s4 : ¬p 9 := fun arg => h1334 hm arg
  exact h159 hm _s2 _s4 _s1 _s3 _s0 v0

private theorem h1349 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 61 := Classical.byContradiction (fun arg => h1348 hm arg)
  exact h129 hm _s0 v0

private theorem h1350 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 61 := Classical.byContradiction (fun arg => h1348 hm arg)
  exact h130 hm _s0 v0

private theorem h1351 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1349 hm arg)
  exact h1053 hm v0 _s0

private theorem h1352 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-33] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1349 hm arg)
  have _s1 : ¬p 111 := fun arg => h1205 hm arg
  exact h697 hm _s1 _s0 v0

private theorem h1353 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [130] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1349 hm arg)
  exact h1264 hm v0 _s0

private theorem h1354 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1350 hm arg)
  exact h1042 hm v0 _s0

private theorem h1355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1350 hm arg)
  have _s1 : ¬p 82 := fun arg => h1118 hm arg
  exact h322 hm _s1 v0 _s0

private theorem h1356 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1350 hm arg)
  exact h1121 hm v0 _s0

private theorem h1357 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68] := by
  intro v0
  have _s0 : p 18 := Classical.byContradiction (fun arg => h1350 hm arg)
  have _s1 : p 8 := Classical.byContradiction (fun arg => h1333 hm arg)
  exact h179 hm v0 _s1 _s0

private theorem h1358 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1352 hm arg
  exact h399 hm v0 _s0

private theorem h1359 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1352 hm arg
  exact h498 hm v0 _s0

private theorem h1360 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1352 hm arg
  exact h597 hm v0 _s0

private theorem h1361 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1352 hm arg
  exact h792 hm v0 _s0

private theorem h1362 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1352 hm arg
  exact h869 hm v0 _s0

private theorem h1363 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1352 hm arg
  exact h929 hm v0 _s0

private theorem h1364 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-138] := by
  intro v0
  have _s0 : ¬p 32 := fun arg => h1352 hm arg
  exact h974 hm v0 _s0

private theorem h1365 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4] := by
  intro v0
  have _s0 : p 49 := Classical.byContradiction (fun arg => h1354 hm arg)
  exact h1045 hm v0 _s0

private theorem h1366 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1355 hm arg
  exact h7 hm v0 _s0

private theorem h1367 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1355 hm arg
  exact h243 hm v0 _s0

private theorem h1368 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1355 hm arg
  exact h416 hm v0 _s0

private theorem h1369 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1355 hm arg
  exact h797 hm v0 _s0

private theorem h1370 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-137] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1355 hm arg
  exact h970 hm v0 _s0

private theorem h1371 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-142] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1355 hm arg
  exact h1017 hm v0 _s0

private theorem h1372 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 67 := Classical.byContradiction (fun arg => h1357 hm arg)
  exact h1075 hm v0 _s0

private theorem h1373 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : p 67 := Classical.byContradiction (fun arg => h1357 hm arg)
  exact h1081 hm v0 _s0

private theorem h1374 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 137 := fun arg => h1364 hm arg
  have _s1 : ¬p 136 := fun arg => h1370 hm arg
  have _s2 : ¬p 135 := fun arg => h1312 hm arg
  have _s3 : ¬p 9 := fun arg => h1334 hm arg
  have _s4 : p 134 := Classical.byContradiction (fun arg => h1337 hm arg)
  exact h976 hm _s4 _s3 _s2 _s1 _s0

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1374 hm)

theorem decoded : (numeric data).relabel (decode 7 11) = specification 7 11 [] := by rfl

theorem covered : (specification 7 11 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 7 11) unsat

#print axioms covered

end Green28R06.Pair07x11

