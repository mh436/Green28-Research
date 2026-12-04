import Resolution
import Encoding

open Std.Sat

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Green28R06.Pair08x09

private def chunk0 : List (List Int) :=
  [[-2,1],
   [-4,3],
   [-6,5],
   [-8,7],
   [-10,9],
   [-12,11],
   [-14,13],
   [-16,15],
   [-18,17],
   [2],
   [18],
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
   [20],
   [38],
   [-39,1]]

private def chunk1 : List (List Int) :=
  [[-39,-2],
   [39,-1,2],
   [-40,3],
   [-40,-4],
   [40,-3,4],
   [-41,5],
   [-41,-6],
   [41,-5,6],
   [-42,7],
   [-42,-8],
   [42,-7,8],
   [-43,9],
   [-43,-10],
   [43,-9,10],
   [-44,11],
   [-44,-12],
   [44,-11,12],
   [-45,13],
   [-45,-14],
   [45,-13,14],
   [-46,15],
   [-46,-16],
   [46,-15,16],
   [-47,17]]

private def chunk2 : List (List Int) :=
  [[-47,-18],
   [47,-17,18],
   [39,40,41,42,43,44,45,46,47],
   [-48,1],
   [-48,19],
   [48,-1,-19],
   [-48,2],
   [-48,20],
   [-49,1],
   [-49,21],
   [49,-1,-21],
   [-50,3],
   [-50,19],
   [50,-3,-19],
   [-49,2,50],
   [-49,22,50],
   [-2,-22,-50],
   [-50,4,49],
   [-50,20,49],
   [-4,-20,-49],
   [-51,1],
   [-51,23],
   [51,-1,-23],
   [-52,3]]

private def chunk3 : List (List Int) :=
  [[-52,21],
   [52,-3,-21],
   [-53,5],
   [-53,19],
   [53,-5,-19],
   [-51,2,52,53],
   [-51,24,52,53],
   [-2,-24,-52],
   [-2,-24,-53],
   [-52,4,51,53],
   [-52,22,51,53],
   [-4,-22,-51],
   [-4,-22,-53],
   [-53,6,51,52],
   [-53,20,51,52],
   [-6,-20,-51],
   [-6,-20,-52],
   [-54,1],
   [-54,25],
   [54,-1,-25],
   [-55,3],
   [-55,23],
   [55,-3,-23],
   [-56,5]]

private def chunk4 : List (List Int) :=
  [[-56,21],
   [56,-5,-21],
   [-57,7],
   [-57,19],
   [57,-7,-19],
   [-54,2,55,56,57],
   [-54,26,55,56,57],
   [-2,-26,-55],
   [-2,-26,-56],
   [-2,-26,-57],
   [-55,4,54,56,57],
   [-55,24,54,56,57],
   [-4,-24,-54],
   [-4,-24,-56],
   [-4,-24,-57],
   [-56,6,54,55,57],
   [-56,22,54,55,57],
   [-6,-22,-54],
   [-6,-22,-55],
   [-6,-22,-57],
   [-57,8,54,55,56],
   [-57,20,54,55,56],
   [-8,-20,-54],
   [-8,-20,-55]]

private def chunk5 : List (List Int) :=
  [[-8,-20,-56],
   [-58,1],
   [-58,27],
   [58,-1,-27],
   [-59,3],
   [-59,25],
   [59,-3,-25],
   [-60,5],
   [-60,23],
   [60,-5,-23],
   [-61,7],
   [-61,21],
   [61,-7,-21],
   [-62,9],
   [-62,19],
   [62,-9,-19],
   [-58,2,59,60,61,62],
   [-58,28,59,60,61,62],
   [-2,-28,-59],
   [-2,-28,-60],
   [-2,-28,-61],
   [-2,-28,-62],
   [-59,4,58,60,61,62],
   [-59,26,58,60,61,62]]

private def chunk6 : List (List Int) :=
  [[-4,-26,-58],
   [-4,-26,-60],
   [-4,-26,-61],
   [-4,-26,-62],
   [-60,6,58,59,61,62],
   [-60,24,58,59,61,62],
   [-6,-24,-58],
   [-6,-24,-59],
   [-6,-24,-61],
   [-6,-24,-62],
   [-61,8,58,59,60,62],
   [-61,22,58,59,60,62],
   [-8,-22,-58],
   [-8,-22,-59],
   [-8,-22,-60],
   [-8,-22,-62],
   [-62,10,58,59,60,61],
   [-62,20,58,59,60,61],
   [-10,-20,-58],
   [-10,-20,-59],
   [-10,-20,-60],
   [-10,-20,-61],
   [-63,1],
   [-63,29]]

private def chunk7 : List (List Int) :=
  [[63,-1,-29],
   [-64,3],
   [-64,27],
   [64,-3,-27],
   [-65,5],
   [-65,25],
   [65,-5,-25],
   [-66,7],
   [-66,23],
   [66,-7,-23],
   [-67,9],
   [-67,21],
   [67,-9,-21],
   [-68,11],
   [-68,19],
   [68,-11,-19],
   [-63,2,64,65,66,67,68],
   [-63,30,64,65,66,67,68],
   [-2,-30,-64],
   [-2,-30,-65],
   [-2,-30,-66],
   [-2,-30,-67],
   [-2,-30,-68],
   [-64,4,63,65,66,67,68]]

private def chunk8 : List (List Int) :=
  [[-64,28,63,65,66,67,68],
   [-4,-28,-63],
   [-4,-28,-65],
   [-4,-28,-66],
   [-4,-28,-67],
   [-4,-28,-68],
   [-65,6,63,64,66,67,68],
   [-65,26,63,64,66,67,68],
   [-6,-26,-63],
   [-6,-26,-64],
   [-6,-26,-66],
   [-6,-26,-67],
   [-6,-26,-68],
   [-66,8,63,64,65,67,68],
   [-66,24,63,64,65,67,68],
   [-8,-24,-63],
   [-8,-24,-64],
   [-8,-24,-65],
   [-8,-24,-67],
   [-8,-24,-68],
   [-67,10,63,64,65,66,68],
   [-67,22,63,64,65,66,68],
   [-10,-22,-63],
   [-10,-22,-64]]

private def chunk9 : List (List Int) :=
  [[-10,-22,-65],
   [-10,-22,-66],
   [-10,-22,-68],
   [-68,12,63,64,65,66,67],
   [-68,20,63,64,65,66,67],
   [-12,-20,-63],
   [-12,-20,-64],
   [-12,-20,-65],
   [-12,-20,-66],
   [-12,-20,-67],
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
   [-73,23]]

private def chunk10 : List (List Int) :=
  [[73,-9,-23],
   [-74,11],
   [-74,21],
   [74,-11,-21],
   [-75,13],
   [-75,19],
   [75,-13,-19],
   [-69,2,70,71,72,73,74,75],
   [-69,32,70,71,72,73,74,75],
   [-2,-32,-70],
   [-2,-32,-71],
   [-2,-32,-72],
   [-2,-32,-73],
   [-2,-32,-74],
   [-2,-32,-75],
   [-70,4,69,71,72,73,74,75],
   [-70,30,69,71,72,73,74,75],
   [-4,-30,-69],
   [-4,-30,-71],
   [-4,-30,-72],
   [-4,-30,-73],
   [-4,-30,-74],
   [-4,-30,-75],
   [-71,6,69,70,72,73,74,75]]

private def chunk11 : List (List Int) :=
  [[-71,28,69,70,72,73,74,75],
   [-6,-28,-69],
   [-6,-28,-70],
   [-6,-28,-72],
   [-6,-28,-73],
   [-6,-28,-74],
   [-6,-28,-75],
   [-72,8,69,70,71,73,74,75],
   [-72,26,69,70,71,73,74,75],
   [-8,-26,-69],
   [-8,-26,-70],
   [-8,-26,-71],
   [-8,-26,-73],
   [-8,-26,-74],
   [-8,-26,-75],
   [-73,10,69,70,71,72,74,75],
   [-73,24,69,70,71,72,74,75],
   [-10,-24,-69],
   [-10,-24,-70],
   [-10,-24,-71],
   [-10,-24,-72],
   [-10,-24,-74],
   [-10,-24,-75],
   [-74,12,69,70,71,72,73,75]]

private def chunk12 : List (List Int) :=
  [[-74,22,69,70,71,72,73,75],
   [-12,-22,-69],
   [-12,-22,-70],
   [-12,-22,-71],
   [-12,-22,-72],
   [-12,-22,-73],
   [-12,-22,-75],
   [-75,14,69,70,71,72,73,74],
   [-75,20,69,70,71,72,73,74],
   [-14,-20,-69],
   [-14,-20,-70],
   [-14,-20,-71],
   [-14,-20,-72],
   [-14,-20,-73],
   [-14,-20,-74],
   [-76,1],
   [-76,33],
   [76,-1,-33],
   [-77,3],
   [-77,31],
   [77,-3,-31],
   [-78,5],
   [-78,29],
   [78,-5,-29]]

private def chunk13 : List (List Int) :=
  [[-79,7],
   [-79,27],
   [79,-7,-27],
   [-80,9],
   [-80,25],
   [80,-9,-25],
   [-81,11],
   [-81,23],
   [81,-11,-23],
   [-82,13],
   [-82,21],
   [82,-13,-21],
   [-83,15],
   [-83,19],
   [83,-15,-19],
   [-76,2,77,78,79,80,81,82,83],
   [-76,34,77,78,79,80,81,82,83],
   [-2,-34,-77],
   [-2,-34,-78],
   [-2,-34,-79],
   [-2,-34,-80],
   [-2,-34,-81],
   [-2,-34,-82],
   [-2,-34,-83]]

private def chunk14 : List (List Int) :=
  [[-77,4,76,78,79,80,81,82,83],
   [-77,32,76,78,79,80,81,82,83],
   [-4,-32,-76],
   [-4,-32,-78],
   [-4,-32,-79],
   [-4,-32,-80],
   [-4,-32,-81],
   [-4,-32,-82],
   [-4,-32,-83],
   [-78,6,76,77,79,80,81,82,83],
   [-78,30,76,77,79,80,81,82,83],
   [-6,-30,-76],
   [-6,-30,-77],
   [-6,-30,-79],
   [-6,-30,-80],
   [-6,-30,-81],
   [-6,-30,-82],
   [-6,-30,-83],
   [-79,8,76,77,78,80,81,82,83],
   [-79,28,76,77,78,80,81,82,83],
   [-8,-28,-76],
   [-8,-28,-77],
   [-8,-28,-78],
   [-8,-28,-80]]

private def chunk15 : List (List Int) :=
  [[-8,-28,-81],
   [-8,-28,-82],
   [-8,-28,-83],
   [-80,10,76,77,78,79,81,82,83],
   [-80,26,76,77,78,79,81,82,83],
   [-10,-26,-76],
   [-10,-26,-77],
   [-10,-26,-78],
   [-10,-26,-79],
   [-10,-26,-81],
   [-10,-26,-82],
   [-10,-26,-83],
   [-81,12,76,77,78,79,80,82,83],
   [-81,24,76,77,78,79,80,82,83],
   [-12,-24,-76],
   [-12,-24,-77],
   [-12,-24,-78],
   [-12,-24,-79],
   [-12,-24,-80],
   [-12,-24,-82],
   [-12,-24,-83],
   [-82,14,76,77,78,79,80,81,83],
   [-82,22,76,77,78,79,80,81,83],
   [-14,-22,-76]]

private def chunk16 : List (List Int) :=
  [[-14,-22,-77],
   [-14,-22,-78],
   [-14,-22,-79],
   [-14,-22,-80],
   [-14,-22,-81],
   [-14,-22,-83],
   [-83,16,76,77,78,79,80,81,82],
   [-83,20,76,77,78,79,80,81,82],
   [-16,-20,-76],
   [-16,-20,-77],
   [-16,-20,-78],
   [-16,-20,-79],
   [-16,-20,-80],
   [-16,-20,-81],
   [-16,-20,-82],
   [-84,1],
   [-84,35],
   [84,-1,-35],
   [-85,3],
   [-85,33],
   [85,-3,-33],
   [-86,5],
   [-86,31],
   [86,-5,-31]]

private def chunk17 : List (List Int) :=
  [[-87,7],
   [-87,29],
   [87,-7,-29],
   [-88,9],
   [-88,27],
   [88,-9,-27],
   [-89,11],
   [-89,25],
   [89,-11,-25],
   [-90,13],
   [-90,23],
   [90,-13,-23],
   [-91,15],
   [-91,21],
   [91,-15,-21],
   [-92,17],
   [-92,19],
   [92,-17,-19],
   [-84,2,85,86,87,88,89,90,91,92],
   [-84,36,85,86,87,88,89,90,91,92],
   [-2,-36,-85],
   [-2,-36,-86],
   [-2,-36,-87],
   [-2,-36,-88]]

private def chunk18 : List (List Int) :=
  [[-2,-36,-89],
   [-2,-36,-90],
   [-2,-36,-91],
   [-2,-36,-92],
   [-85,4,84,86,87,88,89,90,91,92],
   [-85,34,84,86,87,88,89,90,91,92],
   [-4,-34,-84],
   [-4,-34,-86],
   [-4,-34,-87],
   [-4,-34,-88],
   [-4,-34,-89],
   [-4,-34,-90],
   [-4,-34,-91],
   [-4,-34,-92],
   [-86,6,84,85,87,88,89,90,91,92],
   [-86,32,84,85,87,88,89,90,91,92],
   [-6,-32,-84],
   [-6,-32,-85],
   [-6,-32,-87],
   [-6,-32,-88],
   [-6,-32,-89],
   [-6,-32,-90],
   [-6,-32,-91],
   [-6,-32,-92]]

private def chunk19 : List (List Int) :=
  [[-87,8,84,85,86,88,89,90,91,92],
   [-87,30,84,85,86,88,89,90,91,92],
   [-8,-30,-84],
   [-8,-30,-85],
   [-8,-30,-86],
   [-8,-30,-88],
   [-8,-30,-89],
   [-8,-30,-90],
   [-8,-30,-91],
   [-8,-30,-92],
   [-88,10,84,85,86,87,89,90,91,92],
   [-88,28,84,85,86,87,89,90,91,92],
   [-10,-28,-84],
   [-10,-28,-85],
   [-10,-28,-86],
   [-10,-28,-87],
   [-10,-28,-89],
   [-10,-28,-90],
   [-10,-28,-91],
   [-10,-28,-92],
   [-89,12,84,85,86,87,88,90,91,92],
   [-89,26,84,85,86,87,88,90,91,92],
   [-12,-26,-84],
   [-12,-26,-85]]

private def chunk20 : List (List Int) :=
  [[-12,-26,-86],
   [-12,-26,-87],
   [-12,-26,-88],
   [-12,-26,-90],
   [-12,-26,-91],
   [-12,-26,-92],
   [-90,14,84,85,86,87,88,89,91,92],
   [-90,24,84,85,86,87,88,89,91,92],
   [-14,-24,-84],
   [-14,-24,-85],
   [-14,-24,-86],
   [-14,-24,-87],
   [-14,-24,-88],
   [-14,-24,-89],
   [-14,-24,-91],
   [-14,-24,-92],
   [-91,16,84,85,86,87,88,89,90,92],
   [-91,22,84,85,86,87,88,89,90,92],
   [-16,-22,-84],
   [-16,-22,-85],
   [-16,-22,-86],
   [-16,-22,-87],
   [-16,-22,-88],
   [-16,-22,-89]]

private def chunk21 : List (List Int) :=
  [[-16,-22,-90],
   [-16,-22,-92],
   [-92,18,84,85,86,87,88,89,90,91],
   [-92,20,84,85,86,87,88,89,90,91],
   [-18,-20,-84],
   [-18,-20,-85],
   [-18,-20,-86],
   [-18,-20,-87],
   [-18,-20,-88],
   [-18,-20,-89],
   [-18,-20,-90],
   [-18,-20,-91],
   [-93,1],
   [-93,37],
   [93,-1,-37],
   [-94,3],
   [-94,35],
   [94,-3,-35],
   [-95,5],
   [-95,33],
   [95,-5,-33],
   [-96,7],
   [-96,31],
   [96,-7,-31]]

private def chunk22 : List (List Int) :=
  [[-97,9],
   [-97,29],
   [97,-9,-29],
   [-98,11],
   [-98,27],
   [98,-11,-27],
   [-99,13],
   [-99,25],
   [99,-13,-25],
   [-100,15],
   [-100,23],
   [100,-15,-23],
   [-101,17],
   [-101,21],
   [101,-17,-21],
   [-93,2,94,95,96,97,98,99,100,101],
   [-93,38,94,95,96,97,98,99,100,101],
   [-2,-38,-94],
   [-2,-38,-95],
   [-2,-38,-96],
   [-2,-38,-97],
   [-2,-38,-98],
   [-2,-38,-99],
   [-2,-38,-100]]

private def chunk23 : List (List Int) :=
  [[-2,-38,-101],
   [-94,4,93,95,96,97,98,99,100,101],
   [-94,36,93,95,96,97,98,99,100,101],
   [-4,-36,-93],
   [-4,-36,-95],
   [-4,-36,-96],
   [-4,-36,-97],
   [-4,-36,-98],
   [-4,-36,-99],
   [-4,-36,-100],
   [-4,-36,-101],
   [-95,6,93,94,96,97,98,99,100,101],
   [-95,34,93,94,96,97,98,99,100,101],
   [-6,-34,-93],
   [-6,-34,-94],
   [-6,-34,-96],
   [-6,-34,-97],
   [-6,-34,-98],
   [-6,-34,-99],
   [-6,-34,-100],
   [-6,-34,-101],
   [-96,8,93,94,95,97,98,99,100,101],
   [-96,32,93,94,95,97,98,99,100,101],
   [-8,-32,-93]]

private def chunk24 : List (List Int) :=
  [[-8,-32,-94],
   [-8,-32,-95],
   [-8,-32,-97],
   [-8,-32,-98],
   [-8,-32,-99],
   [-8,-32,-100],
   [-8,-32,-101],
   [-97,10,93,94,95,96,98,99,100,101],
   [-97,30,93,94,95,96,98,99,100,101],
   [-10,-30,-93],
   [-10,-30,-94],
   [-10,-30,-95],
   [-10,-30,-96],
   [-10,-30,-98],
   [-10,-30,-99],
   [-10,-30,-100],
   [-10,-30,-101],
   [-98,12,93,94,95,96,97,99,100,101],
   [-98,28,93,94,95,96,97,99,100,101],
   [-12,-28,-93],
   [-12,-28,-94],
   [-12,-28,-95],
   [-12,-28,-96],
   [-12,-28,-97]]

private def chunk25 : List (List Int) :=
  [[-12,-28,-99],
   [-12,-28,-100],
   [-12,-28,-101],
   [-99,14,93,94,95,96,97,98,100,101],
   [-99,26,93,94,95,96,97,98,100,101],
   [-14,-26,-93],
   [-14,-26,-94],
   [-14,-26,-95],
   [-14,-26,-96],
   [-14,-26,-97],
   [-14,-26,-98],
   [-14,-26,-100],
   [-14,-26,-101],
   [-100,16,93,94,95,96,97,98,99,101],
   [-100,24,93,94,95,96,97,98,99,101],
   [-16,-24,-93],
   [-16,-24,-94],
   [-16,-24,-95],
   [-16,-24,-96],
   [-16,-24,-97],
   [-16,-24,-98],
   [-16,-24,-99],
   [-16,-24,-101],
   [-101,18,93,94,95,96,97,98,99,100]]

private def chunk26 : List (List Int) :=
  [[-101,22,93,94,95,96,97,98,99,100],
   [-18,-22,-93],
   [-18,-22,-94],
   [-18,-22,-95],
   [-18,-22,-96],
   [-18,-22,-97],
   [-18,-22,-98],
   [-18,-22,-99],
   [-18,-22,-100],
   [-102,3],
   [-102,37],
   [102,-3,-37],
   [-103,5],
   [-103,35],
   [103,-5,-35],
   [-104,7],
   [-104,33],
   [104,-7,-33],
   [-105,9],
   [-105,31],
   [105,-9,-31],
   [-106,11],
   [-106,29],
   [106,-11,-29]]

private def chunk27 : List (List Int) :=
  [[-107,13],
   [-107,27],
   [107,-13,-27],
   [-108,15],
   [-108,25],
   [108,-15,-25],
   [-109,17],
   [-109,23],
   [109,-17,-23],
   [-102,4,103,104,105,106,107,108,109],
   [-102,38,103,104,105,106,107,108,109],
   [-4,-38,-103],
   [-4,-38,-104],
   [-4,-38,-105],
   [-4,-38,-106],
   [-4,-38,-107],
   [-4,-38,-108],
   [-4,-38,-109],
   [-103,6,102,104,105,106,107,108,109],
   [-103,36,102,104,105,106,107,108,109],
   [-6,-36,-102],
   [-6,-36,-104],
   [-6,-36,-105],
   [-6,-36,-106]]

private def chunk28 : List (List Int) :=
  [[-6,-36,-107],
   [-6,-36,-108],
   [-6,-36,-109],
   [-104,8,102,103,105,106,107,108,109],
   [-104,34,102,103,105,106,107,108,109],
   [-8,-34,-102],
   [-8,-34,-103],
   [-8,-34,-105],
   [-8,-34,-106],
   [-8,-34,-107],
   [-8,-34,-108],
   [-8,-34,-109],
   [-105,10,102,103,104,106,107,108,109],
   [-105,32,102,103,104,106,107,108,109],
   [-10,-32,-102],
   [-10,-32,-103],
   [-10,-32,-104],
   [-10,-32,-106],
   [-10,-32,-107],
   [-10,-32,-108],
   [-10,-32,-109],
   [-106,12,102,103,104,105,107,108,109],
   [-106,30,102,103,104,105,107,108,109],
   [-12,-30,-102]]

private def chunk29 : List (List Int) :=
  [[-12,-30,-103],
   [-12,-30,-104],
   [-12,-30,-105],
   [-12,-30,-107],
   [-12,-30,-108],
   [-12,-30,-109],
   [-107,14,102,103,104,105,106,108,109],
   [-107,28,102,103,104,105,106,108,109],
   [-14,-28,-102],
   [-14,-28,-103],
   [-14,-28,-104],
   [-14,-28,-105],
   [-14,-28,-106],
   [-14,-28,-108],
   [-14,-28,-109],
   [-108,16,102,103,104,105,106,107,109],
   [-108,26,102,103,104,105,106,107,109],
   [-16,-26,-102],
   [-16,-26,-103],
   [-16,-26,-104],
   [-16,-26,-105],
   [-16,-26,-106],
   [-16,-26,-107],
   [-16,-26,-109]]

private def chunk30 : List (List Int) :=
  [[-109,18,102,103,104,105,106,107,108],
   [-109,24,102,103,104,105,106,107,108],
   [-18,-24,-102],
   [-18,-24,-103],
   [-18,-24,-104],
   [-18,-24,-105],
   [-18,-24,-106],
   [-18,-24,-107],
   [-18,-24,-108],
   [-110,5],
   [-110,37],
   [110,-5,-37],
   [-111,7],
   [-111,35],
   [111,-7,-35],
   [-112,9],
   [-112,33],
   [112,-9,-33],
   [-113,11],
   [-113,31],
   [113,-11,-31],
   [-114,13],
   [-114,29],
   [114,-13,-29]]

private def chunk31 : List (List Int) :=
  [[-115,15],
   [-115,27],
   [115,-15,-27],
   [-116,17],
   [-116,25],
   [116,-17,-25],
   [-110,6,111,112,113,114,115,116],
   [-110,38,111,112,113,114,115,116],
   [-6,-38,-111],
   [-6,-38,-112],
   [-6,-38,-113],
   [-6,-38,-114],
   [-6,-38,-115],
   [-6,-38,-116],
   [-111,8,110,112,113,114,115,116],
   [-111,36,110,112,113,114,115,116],
   [-8,-36,-110],
   [-8,-36,-112],
   [-8,-36,-113],
   [-8,-36,-114],
   [-8,-36,-115],
   [-8,-36,-116],
   [-112,10,110,111,113,114,115,116],
   [-112,34,110,111,113,114,115,116]]

private def chunk32 : List (List Int) :=
  [[-10,-34,-110],
   [-10,-34,-111],
   [-10,-34,-113],
   [-10,-34,-114],
   [-10,-34,-115],
   [-10,-34,-116],
   [-113,12,110,111,112,114,115,116],
   [-113,32,110,111,112,114,115,116],
   [-12,-32,-110],
   [-12,-32,-111],
   [-12,-32,-112],
   [-12,-32,-114],
   [-12,-32,-115],
   [-12,-32,-116],
   [-114,14,110,111,112,113,115,116],
   [-114,30,110,111,112,113,115,116],
   [-14,-30,-110],
   [-14,-30,-111],
   [-14,-30,-112],
   [-14,-30,-113],
   [-14,-30,-115],
   [-14,-30,-116],
   [-115,16,110,111,112,113,114,116],
   [-115,28,110,111,112,113,114,116]]

private def chunk33 : List (List Int) :=
  [[-16,-28,-110],
   [-16,-28,-111],
   [-16,-28,-112],
   [-16,-28,-113],
   [-16,-28,-114],
   [-16,-28,-116],
   [-116,18,110,111,112,113,114,115],
   [-116,26,110,111,112,113,114,115],
   [-18,-26,-110],
   [-18,-26,-111],
   [-18,-26,-112],
   [-18,-26,-113],
   [-18,-26,-114],
   [-18,-26,-115],
   [-117,7],
   [-117,37],
   [117,-7,-37],
   [-118,9],
   [-118,35],
   [118,-9,-35],
   [-119,11],
   [-119,33],
   [119,-11,-33],
   [-120,13]]

private def chunk34 : List (List Int) :=
  [[-120,31],
   [120,-13,-31],
   [-121,15],
   [-121,29],
   [121,-15,-29],
   [-122,17],
   [-122,27],
   [122,-17,-27],
   [-117,8,118,119,120,121,122],
   [-117,38,118,119,120,121,122],
   [-8,-38,-118],
   [-8,-38,-119],
   [-8,-38,-120],
   [-8,-38,-121],
   [-8,-38,-122],
   [-118,10,117,119,120,121,122],
   [-118,36,117,119,120,121,122],
   [-10,-36,-117],
   [-10,-36,-119],
   [-10,-36,-120],
   [-10,-36,-121],
   [-10,-36,-122],
   [-119,12,117,118,120,121,122],
   [-119,34,117,118,120,121,122]]

private def chunk35 : List (List Int) :=
  [[-12,-34,-117],
   [-12,-34,-118],
   [-12,-34,-120],
   [-12,-34,-121],
   [-12,-34,-122],
   [-120,14,117,118,119,121,122],
   [-120,32,117,118,119,121,122],
   [-14,-32,-117],
   [-14,-32,-118],
   [-14,-32,-119],
   [-14,-32,-121],
   [-14,-32,-122],
   [-121,16,117,118,119,120,122],
   [-121,30,117,118,119,120,122],
   [-16,-30,-117],
   [-16,-30,-118],
   [-16,-30,-119],
   [-16,-30,-120],
   [-16,-30,-122],
   [-122,18,117,118,119,120,121],
   [-122,28,117,118,119,120,121],
   [-18,-28,-117],
   [-18,-28,-118],
   [-18,-28,-119]]

private def chunk36 : List (List Int) :=
  [[-18,-28,-120],
   [-18,-28,-121],
   [-123,9],
   [-123,37],
   [123,-9,-37],
   [-124,11],
   [-124,35],
   [124,-11,-35],
   [-125,13],
   [-125,33],
   [125,-13,-33],
   [-126,15],
   [-126,31],
   [126,-15,-31],
   [-127,17],
   [-127,29],
   [127,-17,-29],
   [-123,10,124,125,126,127],
   [-123,38,124,125,126,127],
   [-10,-38,-124],
   [-10,-38,-125],
   [-10,-38,-126],
   [-10,-38,-127],
   [-124,12,123,125,126,127]]

private def chunk37 : List (List Int) :=
  [[-124,36,123,125,126,127],
   [-12,-36,-123],
   [-12,-36,-125],
   [-12,-36,-126],
   [-12,-36,-127],
   [-125,14,123,124,126,127],
   [-125,34,123,124,126,127],
   [-14,-34,-123],
   [-14,-34,-124],
   [-14,-34,-126],
   [-14,-34,-127],
   [-126,16,123,124,125,127],
   [-126,32,123,124,125,127],
   [-16,-32,-123],
   [-16,-32,-124],
   [-16,-32,-125],
   [-16,-32,-127],
   [-127,18,123,124,125,126],
   [-127,30,123,124,125,126],
   [-18,-30,-123],
   [-18,-30,-124],
   [-18,-30,-125],
   [-18,-30,-126],
   [-128,11]]

private def chunk38 : List (List Int) :=
  [[-128,37],
   [128,-11,-37],
   [-129,13],
   [-129,35],
   [129,-13,-35],
   [-130,15],
   [-130,33],
   [130,-15,-33],
   [-131,17],
   [-131,31],
   [131,-17,-31],
   [-128,12,129,130,131],
   [-128,38,129,130,131],
   [-12,-38,-129],
   [-12,-38,-130],
   [-12,-38,-131],
   [-129,14,128,130,131],
   [-129,36,128,130,131],
   [-14,-36,-128],
   [-14,-36,-130],
   [-14,-36,-131],
   [-130,16,128,129,131],
   [-130,34,128,129,131],
   [-16,-34,-128]]

private def chunk39 : List (List Int) :=
  [[-16,-34,-129],
   [-16,-34,-131],
   [-131,18,128,129,130],
   [-131,32,128,129,130],
   [-18,-32,-128],
   [-18,-32,-129],
   [-18,-32,-130],
   [-132,13],
   [-132,37],
   [132,-13,-37],
   [-133,15],
   [-133,35],
   [133,-15,-35],
   [-134,17],
   [-134,33],
   [134,-17,-33],
   [-132,14,133,134],
   [-132,38,133,134],
   [-14,-38,-133],
   [-14,-38,-134],
   [-133,16,132,134],
   [-133,36,132,134],
   [-16,-36,-132],
   [-16,-36,-134]]

private def chunk40 : List (List Int) :=
  [[-134,18,132,133],
   [-134,34,132,133],
   [-18,-34,-132],
   [-18,-34,-133],
   [-135,15],
   [-135,37],
   [135,-15,-37],
   [-136,17],
   [-136,35],
   [136,-17,-35],
   [-135,16,136],
   [-135,38,136],
   [-16,-38,-136],
   [-136,18,135],
   [-136,36,135],
   [-18,-36,-135],
   [-137,17],
   [-137,37],
   [137,-17,-37],
   [-137,18],
   [-137,38]]

def data : Chunked := [chunk0,chunk1,chunk2,chunk3,chunk4,chunk5,chunk6,chunk7,chunk8,chunk9,chunk10,chunk11,chunk12,chunk13,chunk14,chunk15,chunk16,chunk17,chunk18,chunk19,chunk20,chunk21,chunk22,chunk23,chunk24,chunk25,chunk26,chunk27,chunk28,chunk29,chunk30,chunk31,chunk32,chunk33,chunk34,chunk35,chunk36,chunk37,chunk38,chunk39,chunk40]

private theorem h1 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,1] := hm 0 0 _ rfl

private theorem h6 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,11] := hm 0 5 _ rfl

private theorem h7 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,13] := hm 0 6 _ rfl

private theorem h8 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,15] := hm 0 7 _ rfl

private theorem h9 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,17] := hm 0 8 _ rfl

private theorem h10 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [2] := hm 0 9 _ rfl

private theorem h11 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [18] := hm 0 10 _ rfl

private theorem h12 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-20,19] := hm 0 11 _ rfl

private theorem h13 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,21] := hm 0 12 _ rfl

private theorem h17 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,29] := hm 0 16 _ rfl

private theorem h21 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-38,37] := hm 0 20 _ rfl

private theorem h22 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [20] := hm 0 21 _ rfl

private theorem h23 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [38] := hm 0 22 _ rfl

private theorem h25 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39,-2] := hm 1 0 _ rfl

private theorem h27 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,3] := hm 1 2 _ rfl

private theorem h28 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40,-4] := hm 1 3 _ rfl

private theorem h29 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,-3,4] := hm 1 4 _ rfl

private theorem h30 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,5] := hm 1 5 _ rfl

private theorem h31 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,-6] := hm 1 6 _ rfl

private theorem h32 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [41,-5,6] := hm 1 7 _ rfl

private theorem h33 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,7] := hm 1 8 _ rfl

private theorem h34 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,-8] := hm 1 9 _ rfl

private theorem h35 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42,-7,8] := hm 1 10 _ rfl

private theorem h36 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,9] := hm 1 11 _ rfl

private theorem h37 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,-10] := hm 1 12 _ rfl

private theorem h39 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,11] := hm 1 14 _ rfl

private theorem h40 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44,-12] := hm 1 15 _ rfl

private theorem h42 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,13] := hm 1 17 _ rfl

private theorem h43 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45,-14] := hm 1 18 _ rfl

private theorem h44 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,-13,14] := hm 1 19 _ rfl

private theorem h45 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,15] := hm 1 20 _ rfl

private theorem h46 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46,-16] := hm 1 21 _ rfl

private theorem h49 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47,-18] := hm 2 0 _ rfl

private theorem h51 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [39,40,41,42,43,44,45,46,47] := hm 2 2 _ rfl

private theorem h54 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48,-1,-19] := hm 2 5 _ rfl

private theorem h58 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49,21] := hm 2 9 _ rfl

private theorem h59 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-1,-21] := hm 2 10 _ rfl

private theorem h62 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3,-19] := hm 2 13 _ rfl

private theorem h65 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-22,-50] := hm 2 16 _ rfl

private theorem h66 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-50,4,49] := hm 2 17 _ rfl

private theorem h68 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-20,-49] := hm 2 19 _ rfl

private theorem h70 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-51,23] := hm 2 21 _ rfl

private theorem h71 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-1,-23] := hm 2 22 _ rfl

private theorem h73 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52,21] := hm 3 0 _ rfl

private theorem h77 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5,-19] := hm 3 4 _ rfl

private theorem h80 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-52] := hm 3 7 _ rfl

private theorem h81 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-24,-53] := hm 3 8 _ rfl

private theorem h86 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-53,6,51,52] := hm 3 13 _ rfl

private theorem h88 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-51] := hm 3 15 _ rfl

private theorem h89 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-20,-52] := hm 3 16 _ rfl

private theorem h91 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,25] := hm 3 18 _ rfl

private theorem h92 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-1,-25] := hm 3 19 _ rfl

private theorem h93 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,3] := hm 3 20 _ rfl

private theorem h94 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55,23] := hm 3 21 _ rfl

private theorem h97 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56,21] := hm 4 0 _ rfl

private theorem h99 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,7] := hm 4 2 _ rfl

private theorem h101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-7,-19] := hm 4 4 _ rfl

private theorem h103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-54,26,55,56,57] := hm 4 6 _ rfl

private theorem h104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-55] := hm 4 7 _ rfl

private theorem h105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-56] := hm 4 8 _ rfl

private theorem h106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-26,-57] := hm 4 9 _ rfl

private theorem h117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-57,8,54,55,56] := hm 4 20 _ rfl

private theorem h119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-54] := hm 4 22 _ rfl

private theorem h120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-55] := hm 4 23 _ rfl

private theorem h121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-20,-56] := hm 5 0 _ rfl

private theorem h123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-58,27] := hm 5 2 _ rfl

private theorem h124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-1,-27] := hm 5 3 _ rfl

private theorem h126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-59,25] := hm 5 5 _ rfl

private theorem h129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-60,23] := hm 5 8 _ rfl

private theorem h132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61,21] := hm 5 11 _ rfl

private theorem h134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,9] := hm 5 13 _ rfl

private theorem h136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-9,-19] := hm 5 15 _ rfl

private theorem h139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-59] := hm 5 18 _ rfl

private theorem h140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-60] := hm 5 19 _ rfl

private theorem h141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-61] := hm 5 20 _ rfl

private theorem h142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-28,-62] := hm 5 21 _ rfl

private theorem h161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62,10,58,59,60,61] := hm 6 16 _ rfl

private theorem h163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-58] := hm 6 18 _ rfl

private theorem h164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-59] := hm 6 19 _ rfl

private theorem h165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-60] := hm 6 20 _ rfl

private theorem h166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-20,-61] := hm 6 21 _ rfl

private theorem h168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63,29] := hm 6 23 _ rfl

private theorem h169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-1,-29] := hm 7 0 _ rfl

private theorem h171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-64,27] := hm 7 2 _ rfl

private theorem h174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-65,25] := hm 7 5 _ rfl

private theorem h176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-66,7] := hm 7 7 _ rfl

private theorem h180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67,21] := hm 7 11 _ rfl

private theorem h182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,11] := hm 7 13 _ rfl

private theorem h184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-11,-19] := hm 7 15 _ rfl

private theorem h187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-64] := hm 7 18 _ rfl

private theorem h188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-65] := hm 7 19 _ rfl

private theorem h189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-66] := hm 7 20 _ rfl

private theorem h190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-67] := hm 7 21 _ rfl

private theorem h191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-30,-68] := hm 7 22 _ rfl

private theorem h220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68,12,63,64,65,66,67] := hm 9 3 _ rfl

private theorem h222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-63] := hm 9 5 _ rfl

private theorem h223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-64] := hm 9 6 _ rfl

private theorem h224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-65] := hm 9 7 _ rfl

private theorem h225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-66] := hm 9 8 _ rfl

private theorem h226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-20,-67] := hm 9 9 _ rfl

private theorem h228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,31] := hm 9 11 _ rfl

private theorem h229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-1,-31] := hm 9 12 _ rfl

private theorem h230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,3] := hm 9 13 _ rfl

private theorem h231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70,29] := hm 9 14 _ rfl

private theorem h233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,5] := hm 9 16 _ rfl

private theorem h234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-71,27] := hm 9 17 _ rfl

private theorem h237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,25] := hm 9 20 _ rfl

private theorem h238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72,-7,-25] := hm 9 21 _ rfl

private theorem h239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,9] := hm 9 22 _ rfl

private theorem h240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73,23] := hm 9 23 _ rfl

private theorem h243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74,21] := hm 10 2 _ rfl

private theorem h245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,13] := hm 10 4 _ rfl

private theorem h247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-13,-19] := hm 10 6 _ rfl

private theorem h249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69,32,70,71,72,73,74,75] := hm 10 8 _ rfl

private theorem h250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-70] := hm 10 9 _ rfl

private theorem h251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-71] := hm 10 10 _ rfl

private theorem h252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-72] := hm 10 11 _ rfl

private theorem h253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-73] := hm 10 12 _ rfl

private theorem h254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-74] := hm 10 13 _ rfl

private theorem h255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-32,-75] := hm 10 14 _ rfl

private theorem h272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-72,8,69,70,71,73,74,75] := hm 11 7 _ rfl

private theorem h296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75,14,69,70,71,72,73,74] := hm 12 7 _ rfl

private theorem h298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-69] := hm 12 9 _ rfl

private theorem h299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-70] := hm 12 10 _ rfl

private theorem h300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-71] := hm 12 11 _ rfl

private theorem h301 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-72] := hm 12 12 _ rfl

private theorem h302 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-73] := hm 12 13 _ rfl

private theorem h303 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-20,-74] := hm 12 14 _ rfl

private theorem h305 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,33] := hm 12 16 _ rfl

private theorem h306 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-1,-33] := hm 12 17 _ rfl

private theorem h307 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,3] := hm 12 18 _ rfl

private theorem h308 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77,31] := hm 12 19 _ rfl

private theorem h309 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [77,-3,-31] := hm 12 20 _ rfl

private theorem h310 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,5] := hm 12 21 _ rfl

private theorem h311 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78,29] := hm 12 22 _ rfl

private theorem h313 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,7] := hm 13 0 _ rfl

private theorem h315 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79,-7,-27] := hm 13 2 _ rfl

private theorem h316 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,9] := hm 13 3 _ rfl

private theorem h317 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80,25] := hm 13 4 _ rfl

private theorem h318 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [80,-9,-25] := hm 13 5 _ rfl

private theorem h319 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,11] := hm 13 6 _ rfl

private theorem h320 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81,23] := hm 13 7 _ rfl

private theorem h323 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82,21] := hm 13 10 _ rfl

private theorem h325 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83,15] := hm 13 12 _ rfl

private theorem h327 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-15,-19] := hm 13 14 _ rfl

private theorem h329 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-76,34,77,78,79,80,81,82,83] := hm 13 16 _ rfl

private theorem h330 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-77] := hm 13 17 _ rfl

private theorem h331 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-78] := hm 13 18 _ rfl

private theorem h332 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-79] := hm 13 19 _ rfl

private theorem h333 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-80] := hm 13 20 _ rfl

private theorem h334 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-81] := hm 13 21 _ rfl

private theorem h335 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-82] := hm 13 22 _ rfl

private theorem h336 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-34,-83] := hm 13 23 _ rfl

private theorem h355 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-79,8,76,77,78,80,81,82,83] := hm 14 18 _ rfl

private theorem h393 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-76] := hm 16 8 _ rfl

private theorem h394 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-77] := hm 16 9 _ rfl

private theorem h395 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-78] := hm 16 10 _ rfl

private theorem h396 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-79] := hm 16 11 _ rfl

private theorem h397 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-80] := hm 16 12 _ rfl

private theorem h398 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-81] := hm 16 13 _ rfl

private theorem h399 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-20,-82] := hm 16 14 _ rfl

private theorem h402 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-1,-35] := hm 16 17 _ rfl

private theorem h405 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [85,-3,-33] := hm 16 20 _ rfl

private theorem h408 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [86,-5,-31] := hm 16 23 _ rfl

private theorem h411 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [87,-7,-29] := hm 17 2 _ rfl

private theorem h414 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [88,-9,-27] := hm 17 5 _ rfl

private theorem h417 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [89,-11,-25] := hm 17 8 _ rfl

private theorem h420 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [90,-13,-23] := hm 17 11 _ rfl

private theorem h426 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92,-17,-19] := hm 17 17 _ rfl

private theorem h429 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-85] := hm 17 20 _ rfl

private theorem h430 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-86] := hm 17 21 _ rfl

private theorem h431 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-87] := hm 17 22 _ rfl

private theorem h432 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-88] := hm 17 23 _ rfl

private theorem h433 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-89] := hm 18 0 _ rfl

private theorem h434 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-90] := hm 18 1 _ rfl

private theorem h435 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-91] := hm 18 2 _ rfl

private theorem h436 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-36,-92] := hm 18 3 _ rfl

private theorem h446 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34,-92] := hm 18 13 _ rfl

private theorem h456 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32,-92] := hm 18 23 _ rfl

private theorem h466 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30,-92] := hm 19 9 _ rfl

private theorem h476 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28,-92] := hm 19 19 _ rfl

private theorem h486 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26,-92] := hm 20 5 _ rfl

private theorem h496 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24,-92] := hm 20 15 _ rfl

private theorem h506 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22,-92] := hm 21 1 _ rfl

private theorem h509 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-84] := hm 21 4 _ rfl

private theorem h510 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-85] := hm 21 5 _ rfl

private theorem h511 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-86] := hm 21 6 _ rfl

private theorem h512 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-87] := hm 21 7 _ rfl

private theorem h513 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-88] := hm 21 8 _ rfl

private theorem h514 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-89] := hm 21 9 _ rfl

private theorem h515 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-90] := hm 21 10 _ rfl

private theorem h516 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-20,-91] := hm 21 11 _ rfl

private theorem h519 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93,-1,-37] := hm 21 14 _ rfl

private theorem h521 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94,35] := hm 21 16 _ rfl

private theorem h525 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [95,-5,-33] := hm 21 20 _ rfl

private theorem h528 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [96,-7,-31] := hm 21 23 _ rfl

private theorem h531 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [97,-9,-29] := hm 22 2 _ rfl

private theorem h534 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [98,-11,-27] := hm 22 5 _ rfl

private theorem h537 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [99,-13,-25] := hm 22 8 _ rfl

private theorem h540 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [100,-15,-23] := hm 22 11 _ rfl

private theorem h543 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-17,-21] := hm 22 14 _ rfl

private theorem h547 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-95] := hm 22 18 _ rfl

private theorem h548 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-96] := hm 22 19 _ rfl

private theorem h549 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-97] := hm 22 20 _ rfl

private theorem h550 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-98] := hm 22 21 _ rfl

private theorem h551 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-99] := hm 22 22 _ rfl

private theorem h552 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-100] := hm 22 23 _ rfl

private theorem h553 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-2,-38,-101] := hm 23 0 _ rfl

private theorem h566 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34,-93] := hm 23 13 _ rfl

private theorem h576 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32,-93] := hm 23 23 _ rfl

private theorem h586 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30,-93] := hm 24 9 _ rfl

private theorem h596 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28,-93] := hm 24 19 _ rfl

private theorem h606 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26,-93] := hm 25 5 _ rfl

private theorem h616 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24,-93] := hm 25 15 _ rfl

private theorem h636 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-3,-37] := hm 26 11 _ rfl

private theorem h638 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103,35] := hm 26 13 _ rfl

private theorem h644 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,31] := hm 26 19 _ rfl

private theorem h646 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,11] := hm 26 21 _ rfl

private theorem h649 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,13] := hm 27 0 _ rfl

private theorem h652 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,15] := hm 27 3 _ rfl

private theorem h657 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-17,-23] := hm 27 8 _ rfl

private theorem h658 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,4,103,104,105,106,107,108,109] := hm 27 9 _ rfl

private theorem h661 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-104] := hm 27 12 _ rfl

private theorem h662 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-105] := hm 27 13 _ rfl

private theorem h663 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-106] := hm 27 14 _ rfl

private theorem h664 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-107] := hm 27 15 _ rfl

private theorem h665 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-108] := hm 27 16 _ rfl

private theorem h666 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-38,-109] := hm 27 17 _ rfl

private theorem h676 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,8,102,103,105,106,107,108,109] := hm 28 3 _ rfl

private theorem h677 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,34,102,103,105,106,107,108,109] := hm 28 4 _ rfl

private theorem h685 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,10,102,103,104,106,107,108,109] := hm 28 12 _ rfl

private theorem h686 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,32,102,103,104,106,107,108,109] := hm 28 13 _ rfl

private theorem h694 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,12,102,103,104,105,107,108,109] := hm 28 21 _ rfl

private theorem h695 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,30,102,103,104,105,107,108,109] := hm 28 22 _ rfl

private theorem h703 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,14,102,103,104,105,106,108,109] := hm 29 6 _ rfl

private theorem h704 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,28,102,103,104,105,106,108,109] := hm 29 7 _ rfl

private theorem h712 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,16,102,103,104,105,106,107,109] := hm 29 15 _ rfl

private theorem h713 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,26,102,103,104,105,106,107,109] := hm 29 16 _ rfl

private theorem h722 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,24,102,103,104,105,106,107,108] := hm 30 1 _ rfl

private theorem h723 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-24,-102] := hm 30 2 _ rfl

private theorem h725 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-24,-104] := hm 30 4 _ rfl

private theorem h726 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-24,-105] := hm 30 5 _ rfl

private theorem h727 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-24,-106] := hm 30 6 _ rfl

private theorem h728 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-24,-107] := hm 30 7 _ rfl

private theorem h729 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-24,-108] := hm 30 8 _ rfl

private theorem h730 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,5] := hm 30 9 _ rfl

private theorem h732 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-5,-37] := hm 30 11 _ rfl

private theorem h734 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111,35] := hm 30 13 _ rfl

private theorem h736 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,9] := hm 30 15 _ rfl

private theorem h737 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,33] := hm 30 16 _ rfl

private theorem h739 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,11] := hm 30 18 _ rfl

private theorem h740 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,31] := hm 30 19 _ rfl

private theorem h741 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [113,-11,-31] := hm 30 20 _ rfl

private theorem h742 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,13] := hm 30 21 _ rfl

private theorem h745 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,15] := hm 31 0 _ rfl

private theorem h746 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,27] := hm 31 1 _ rfl

private theorem h749 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,25] := hm 31 4 _ rfl

private theorem h750 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-17,-25] := hm 31 5 _ rfl

private theorem h751 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,6,111,112,113,114,115,116] := hm 31 6 _ rfl

private theorem h754 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-112] := hm 31 9 _ rfl

private theorem h755 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-113] := hm 31 10 _ rfl

private theorem h756 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-114] := hm 31 11 _ rfl

private theorem h757 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-115] := hm 31 12 _ rfl

private theorem h758 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-38,-116] := hm 31 13 _ rfl

private theorem h767 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,10,110,111,113,114,115,116] := hm 31 22 _ rfl

private theorem h768 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,34,110,111,113,114,115,116] := hm 31 23 _ rfl

private theorem h775 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,12,110,111,112,114,115,116] := hm 32 6 _ rfl

private theorem h776 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,32,110,111,112,114,115,116] := hm 32 7 _ rfl

private theorem h783 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,14,110,111,112,113,115,116] := hm 32 14 _ rfl

private theorem h784 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,30,110,111,112,113,115,116] := hm 32 15 _ rfl

private theorem h791 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,16,110,111,112,113,114,116] := hm 32 22 _ rfl

private theorem h792 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,28,110,111,112,113,114,116] := hm 32 23 _ rfl

private theorem h800 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,26,110,111,112,113,114,115] := hm 33 7 _ rfl

private theorem h801 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-110] := hm 33 8 _ rfl

private theorem h803 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-112] := hm 33 10 _ rfl

private theorem h804 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-113] := hm 33 11 _ rfl

private theorem h805 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-114] := hm 33 12 _ rfl

private theorem h806 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-26,-115] := hm 33 13 _ rfl

private theorem h809 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-7,-37] := hm 33 16 _ rfl

private theorem h811 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118,35] := hm 33 18 _ rfl

private theorem h813 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,11] := hm 33 20 _ rfl

private theorem h814 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,33] := hm 33 21 _ rfl

private theorem h816 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,13] := hm 33 23 _ rfl

private theorem h817 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,31] := hm 34 0 _ rfl

private theorem h819 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,15] := hm 34 2 _ rfl

private theorem h820 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,29] := hm 34 3 _ rfl

private theorem h823 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,27] := hm 34 6 _ rfl

private theorem h824 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-17,-27] := hm 34 7 _ rfl

private theorem h825 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,8,118,119,120,121,122] := hm 34 8 _ rfl

private theorem h828 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-119] := hm 34 11 _ rfl

private theorem h829 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-120] := hm 34 12 _ rfl

private theorem h830 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-121] := hm 34 13 _ rfl

private theorem h831 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-38,-122] := hm 34 14 _ rfl

private theorem h839 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,12,117,118,120,121,122] := hm 34 22 _ rfl

private theorem h840 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,34,117,118,120,121,122] := hm 34 23 _ rfl

private theorem h846 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,14,117,118,119,121,122] := hm 35 5 _ rfl

private theorem h847 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,32,117,118,119,121,122] := hm 35 6 _ rfl

private theorem h853 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,16,117,118,119,120,122] := hm 35 12 _ rfl

private theorem h854 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,30,117,118,119,120,122] := hm 35 13 _ rfl

private theorem h861 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,28,117,118,119,120,121] := hm 35 20 _ rfl

private theorem h862 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-28,-117] := hm 35 21 _ rfl

private theorem h864 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-28,-119] := hm 35 23 _ rfl

private theorem h865 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-28,-120] := hm 36 0 _ rfl

private theorem h866 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-28,-121] := hm 36 1 _ rfl

private theorem h867 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,9] := hm 36 2 _ rfl

private theorem h869 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-9,-37] := hm 36 4 _ rfl

private theorem h871 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124,35] := hm 36 6 _ rfl

private theorem h873 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,13] := hm 36 8 _ rfl

private theorem h876 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,15] := hm 36 11 _ rfl

private theorem h880 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,29] := hm 36 15 _ rfl

private theorem h881 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-17,-29] := hm 36 16 _ rfl

private theorem h882 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,10,124,125,126,127] := hm 36 17 _ rfl

private theorem h885 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-125] := hm 36 20 _ rfl

private theorem h886 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-126] := hm 36 21 _ rfl

private theorem h887 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-38,-127] := hm 36 22 _ rfl

private theorem h894 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,14,123,124,126,127] := hm 37 5 _ rfl

private theorem h895 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,34,123,124,126,127] := hm 37 6 _ rfl

private theorem h900 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,16,123,124,125,127] := hm 37 11 _ rfl

private theorem h901 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,32,123,124,125,127] := hm 37 12 _ rfl

private theorem h907 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,30,123,124,125,126] := hm 37 18 _ rfl

private theorem h908 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-30,-123] := hm 37 19 _ rfl

private theorem h910 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-30,-125] := hm 37 21 _ rfl

private theorem h911 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-30,-126] := hm 37 22 _ rfl

private theorem h912 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,11] := hm 37 23 _ rfl

private theorem h914 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-11,-37] := hm 38 1 _ rfl

private theorem h916 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129,35] := hm 38 3 _ rfl

private theorem h918 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,15] := hm 38 5 _ rfl

private theorem h919 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,33] := hm 38 6 _ rfl

private theorem h922 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,31] := hm 38 9 _ rfl

private theorem h923 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-17,-31] := hm 38 10 _ rfl

private theorem h924 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,12,129,130,131] := hm 38 11 _ rfl

private theorem h927 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-130] := hm 38 14 _ rfl

private theorem h928 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-38,-131] := hm 38 15 _ rfl

private theorem h934 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,16,128,129,131] := hm 38 21 _ rfl

private theorem h935 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,34,128,129,131] := hm 38 22 _ rfl

private theorem h940 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,32,128,129,130] := hm 39 3 _ rfl

private theorem h941 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-32,-128] := hm 39 4 _ rfl

private theorem h943 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-32,-130] := hm 39 6 _ rfl

private theorem h944 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,13] := hm 39 7 _ rfl

private theorem h946 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-13,-37] := hm 39 9 _ rfl

private theorem h948 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133,35] := hm 39 11 _ rfl

private theorem h951 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,33] := hm 39 14 _ rfl

private theorem h952 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-17,-33] := hm 39 15 _ rfl

private theorem h953 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,14,133,134] := hm 39 16 _ rfl

private theorem h956 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-38,-134] := hm 39 19 _ rfl

private theorem h962 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,34,132,133] := hm 40 1 _ rfl

private theorem h963 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-18,-34,-132] := hm 40 2 _ rfl

private theorem h965 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,15] := hm 40 4 _ rfl

private theorem h967 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-15,-37] := hm 40 6 _ rfl

private theorem h969 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136,35] := hm 40 8 _ rfl

private theorem h971 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,16,136] := hm 40 10 _ rfl

private theorem h979 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137,-17,-37] := hm 40 18 _ rfl

private theorem h982 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [1] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h1 hm _s0 v0

private theorem h983 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [17] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h9 hm _s0 v0

private theorem h984 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [19] := by
  intro v0
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h12 hm _s0 v0

private theorem h985 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [37] := by
  intro v0
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h21 hm _s0 v0

private theorem h986 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-39] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h25 hm v0 _s0

private theorem h987 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-47] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h49 hm v0 _s0

private theorem h988 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [40,41,42,43,44,45,46] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 38 := fun arg => h986 hm arg
  have _s1 : ¬p 46 := fun arg => h987 hm arg
  exact h51 hm _s0 v0 v1 v2 v3 v4 v5 v6 _s1

private theorem h989 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [48] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h982 hm arg)
  have _s1 : p 18 := Classical.byContradiction (fun arg => h984 hm arg)
  exact h54 hm v0 _s0 _s1

private theorem h990 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [49,-21] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h59 hm v0 _s0 v1

private theorem h991 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [50,-3] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h984 hm arg)
  exact h62 hm v0 v1 _s0

private theorem h992 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22,-50] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h65 hm _s0 v0 v1

private theorem h993 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-49] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h68 hm v0 _s0 v1

private theorem h994 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [51,-23] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h71 hm v0 _s0 v1

private theorem h995 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [53,-5] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h984 hm arg)
  exact h77 hm v0 v1 _s0

private theorem h996 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-52] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h80 hm _s0 v0 v1

private theorem h997 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-53] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h81 hm _s0 v0 v1

private theorem h998 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-51] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h88 hm v0 _s0 v1

private theorem h999 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-52] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h89 hm v0 _s0 v1

private theorem h1000 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54,-25] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h92 hm v0 _s0 v1

private theorem h1001 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57,-7] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h984 hm arg)
  exact h101 hm v0 v1 _s0

private theorem h1002 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-55] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h104 hm _s0 v0 v1

private theorem h1003 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-56] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h105 hm _s0 v0 v1

private theorem h1004 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-57] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h106 hm _s0 v0 v1

private theorem h1005 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-54] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h119 hm v0 _s0 v1

private theorem h1006 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-55] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h120 hm v0 _s0 v1

private theorem h1007 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-56] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h121 hm v0 _s0 v1

private theorem h1008 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58,-27] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h124 hm v0 _s0 v1

private theorem h1009 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [62,-9] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h984 hm arg)
  exact h136 hm v0 v1 _s0

private theorem h1010 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-59] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h139 hm _s0 v0 v1

private theorem h1011 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-60] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h140 hm _s0 v0 v1

private theorem h1012 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-61] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h141 hm _s0 v0 v1

private theorem h1013 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-62] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h142 hm _s0 v0 v1

private theorem h1014 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-58] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h163 hm v0 _s0 v1

private theorem h1015 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-59] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h164 hm v0 _s0 v1

private theorem h1016 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-60] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h165 hm v0 _s0 v1

private theorem h1017 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-61] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h166 hm v0 _s0 v1

private theorem h1018 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [63,-29] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h169 hm v0 _s0 v1

private theorem h1019 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [68,-11] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h984 hm arg)
  exact h184 hm v0 v1 _s0

private theorem h1020 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-64] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h187 hm _s0 v0 v1

private theorem h1021 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-65] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h188 hm _s0 v0 v1

private theorem h1022 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-66] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h189 hm _s0 v0 v1

private theorem h1023 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-67] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h190 hm _s0 v0 v1

private theorem h1024 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-68] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h191 hm _s0 v0 v1

private theorem h1025 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-63] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h222 hm v0 _s0 v1

private theorem h1026 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-64] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h223 hm v0 _s0 v1

private theorem h1027 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-65] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h224 hm v0 _s0 v1

private theorem h1028 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-66] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h225 hm v0 _s0 v1

private theorem h1029 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-67] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h226 hm v0 _s0 v1

private theorem h1030 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [69,-31] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h229 hm v0 _s0 v1

private theorem h1031 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [75,-13] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h984 hm arg)
  exact h247 hm v0 v1 _s0

private theorem h1032 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-70] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h250 hm _s0 v0 v1

private theorem h1033 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-71] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h251 hm _s0 v0 v1

private theorem h1034 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-72] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h252 hm _s0 v0 v1

private theorem h1035 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-73] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h253 hm _s0 v0 v1

private theorem h1036 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-74] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h254 hm _s0 v0 v1

private theorem h1037 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-75] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h255 hm _s0 v0 v1

private theorem h1038 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-69] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h298 hm v0 _s0 v1

private theorem h1039 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-70] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h299 hm v0 _s0 v1

private theorem h1040 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-71] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h300 hm v0 _s0 v1

private theorem h1041 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-72] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h301 hm v0 _s0 v1

private theorem h1042 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-73] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h302 hm v0 _s0 v1

private theorem h1043 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-74] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h303 hm v0 _s0 v1

private theorem h1044 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76,-33] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h306 hm v0 _s0 v1

private theorem h1045 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [83,-15] := by
  intro v0 v1
  have _s0 : p 18 := Classical.byContradiction (fun arg => h984 hm arg)
  exact h327 hm v0 v1 _s0

private theorem h1046 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-77] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h330 hm _s0 v0 v1

private theorem h1047 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-78] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h331 hm _s0 v0 v1

private theorem h1048 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-79] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h332 hm _s0 v0 v1

private theorem h1049 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-80] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h333 hm _s0 v0 v1

private theorem h1050 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-81] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h334 hm _s0 v0 v1

private theorem h1051 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-82] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h335 hm _s0 v0 v1

private theorem h1052 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-83] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h336 hm _s0 v0 v1

private theorem h1053 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-76] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h393 hm v0 _s0 v1

private theorem h1054 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-77] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h394 hm v0 _s0 v1

private theorem h1055 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-78] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h395 hm v0 _s0 v1

private theorem h1056 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-79] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h396 hm v0 _s0 v1

private theorem h1057 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-80] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h397 hm v0 _s0 v1

private theorem h1058 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-81] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h398 hm v0 _s0 v1

private theorem h1059 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-82] := by
  intro v0 v1
  have _s0 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h399 hm v0 _s0 v1

private theorem h1060 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [84,-35] := by
  intro v0 v1
  have _s0 : p 0 := Classical.byContradiction (fun arg => h982 hm arg)
  exact h402 hm v0 _s0 v1

private theorem h1061 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [92] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h983 hm arg)
  have _s1 : p 18 := Classical.byContradiction (fun arg => h984 hm arg)
  exact h426 hm v0 _s0 _s1

private theorem h1062 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-85] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h429 hm _s0 v0 v1

private theorem h1063 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-86] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h430 hm _s0 v0 v1

private theorem h1064 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-87] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h431 hm _s0 v0 v1

private theorem h1065 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-88] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h432 hm _s0 v0 v1

private theorem h1066 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-89] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h433 hm _s0 v0 v1

private theorem h1067 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-90] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h434 hm _s0 v0 v1

private theorem h1068 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36,-91] := by
  intro v0 v1
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  exact h435 hm _s0 v0 v1

private theorem h1069 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-36] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 91 := Classical.byContradiction (fun arg => h1061 hm arg)
  exact h436 hm _s0 v0 _s1

private theorem h1070 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-34] := by
  intro v0 v1
  have _s0 : p 91 := Classical.byContradiction (fun arg => h1061 hm arg)
  exact h446 hm v0 v1 _s0

private theorem h1071 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-32] := by
  intro v0 v1
  have _s0 : p 91 := Classical.byContradiction (fun arg => h1061 hm arg)
  exact h456 hm v0 v1 _s0

private theorem h1072 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-30] := by
  intro v0 v1
  have _s0 : p 91 := Classical.byContradiction (fun arg => h1061 hm arg)
  exact h466 hm v0 v1 _s0

private theorem h1073 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-28] := by
  intro v0 v1
  have _s0 : p 91 := Classical.byContradiction (fun arg => h1061 hm arg)
  exact h476 hm v0 v1 _s0

private theorem h1074 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-26] := by
  intro v0 v1
  have _s0 : p 91 := Classical.byContradiction (fun arg => h1061 hm arg)
  exact h486 hm v0 v1 _s0

private theorem h1075 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-24] := by
  intro v0 v1
  have _s0 : p 91 := Classical.byContradiction (fun arg => h1061 hm arg)
  exact h496 hm v0 v1 _s0

private theorem h1076 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-22] := by
  intro v0 v1
  have _s0 : p 91 := Classical.byContradiction (fun arg => h1061 hm arg)
  exact h506 hm v0 v1 _s0

private theorem h1077 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-84] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h509 hm _s0 _s1 v0

private theorem h1078 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-35] := by
  intro v0
  have _s0 : ¬p 83 := fun arg => h1077 hm arg
  exact h1060 hm _s0 v0

private theorem h1079 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-85] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h510 hm _s0 _s1 v0

private theorem h1080 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-86] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h511 hm _s0 _s1 v0

private theorem h1081 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-87] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h512 hm _s0 _s1 v0

private theorem h1082 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-88] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h513 hm _s0 _s1 v0

private theorem h1083 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-89] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h514 hm _s0 _s1 v0

private theorem h1084 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-90] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h515 hm _s0 _s1 v0

private theorem h1085 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-91] := by
  intro v0
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  have _s1 : p 19 := Classical.byContradiction (fun arg => h22 hm arg)
  exact h516 hm _s0 _s1 v0

private theorem h1086 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [93] := by
  intro v0
  have _s0 : p 0 := Classical.byContradiction (fun arg => h982 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h519 hm v0 _s0 _s1

private theorem h1087 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-94] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1078 hm arg
  exact h521 hm v0 _s0

private theorem h1088 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [101,-21] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h983 hm arg)
  exact h543 hm v0 _s0 v1

private theorem h1089 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-95] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h547 hm _s0 _s1 v0

private theorem h1090 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-96] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h548 hm _s0 _s1 v0

private theorem h1091 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-97] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h549 hm _s0 _s1 v0

private theorem h1092 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-98] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h550 hm _s0 _s1 v0

private theorem h1093 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-99] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h551 hm _s0 _s1 v0

private theorem h1094 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-100] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h552 hm _s0 _s1 v0

private theorem h1095 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-101] := by
  intro v0
  have _s0 : p 1 := Classical.byContradiction (fun arg => h10 hm arg)
  have _s1 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h553 hm _s0 _s1 v0

private theorem h1096 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-21] := by
  intro v0
  have _s0 : ¬p 100 := fun arg => h1095 hm arg
  exact h1088 hm _s0 v0

private theorem h1097 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-22] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1096 hm arg
  exact h13 hm v0 _s0

private theorem h1098 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-49] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1096 hm arg
  exact h58 hm v0 _s0

private theorem h1099 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-52] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1096 hm arg
  exact h73 hm v0 _s0

private theorem h1100 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-56] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1096 hm arg
  exact h97 hm v0 _s0

private theorem h1101 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-61] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1096 hm arg
  exact h132 hm v0 _s0

private theorem h1102 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-67] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1096 hm arg
  exact h180 hm v0 _s0

private theorem h1103 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-74] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1096 hm arg
  exact h243 hm v0 _s0

private theorem h1104 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-82] := by
  intro v0
  have _s0 : ¬p 20 := fun arg => h1096 hm arg
  exact h323 hm v0 _s0

private theorem h1105 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-34] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h1086 hm arg)
  exact h566 hm v0 v1 _s0

private theorem h1106 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-32] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h1086 hm arg)
  exact h576 hm v0 v1 _s0

private theorem h1107 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-30] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h1086 hm arg)
  exact h586 hm v0 v1 _s0

private theorem h1108 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-28] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h1086 hm arg)
  exact h596 hm v0 v1 _s0

private theorem h1109 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-26] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h1086 hm arg)
  exact h606 hm v0 v1 _s0

private theorem h1110 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16,-24] := by
  intro v0 v1
  have _s0 : p 92 := Classical.byContradiction (fun arg => h1086 hm arg)
  exact h616 hm v0 v1 _s0

private theorem h1111 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [102,-3] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h636 hm v0 v1 _s0

private theorem h1112 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-103] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1078 hm arg
  exact h638 hm v0 _s0

private theorem h1113 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [109,-23] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h983 hm arg)
  exact h657 hm v0 _s0 v1

private theorem h1114 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-102,4,104,105,106,107,108,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h658 hm v0 v1 _s0 v2 v3 v4 v5 v6 v7

private theorem h1115 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-104] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h661 hm v0 _s0 v1

private theorem h1116 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-105] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h662 hm v0 _s0 v1

private theorem h1117 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-106] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h663 hm v0 _s0 v1

private theorem h1118 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-107] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h664 hm v0 _s0 v1

private theorem h1119 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-108] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h665 hm v0 _s0 v1

private theorem h1120 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-4,-109] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h666 hm v0 _s0 v1

private theorem h1121 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,8,102,105,106,107,108,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h676 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1122 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-104,34,102,105,106,107,108,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h677 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1123 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,10,102,104,106,107,108,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h685 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1124 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105,32,102,104,106,107,108,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h686 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1125 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,12,102,104,105,107,108,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h694 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1126 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106,30,102,104,105,107,108,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h695 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1127 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,14,102,104,105,106,108,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h703 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1128 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107,28,102,104,105,106,108,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h704 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1129 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,16,102,104,105,106,107,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h712 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1130 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108,26,102,104,105,106,107,109] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h713 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1131 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-109,24,102,104,105,106,107,108] := by
  intro v0 v1 v2 v3 v4 v5 v6 v7
  have _s0 : ¬p 102 := fun arg => h1112 hm arg
  exact h722 hm v0 v1 v2 _s0 v3 v4 v5 v6 v7

private theorem h1132 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-102] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h723 hm _s0 v0 v1

private theorem h1133 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-104] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h725 hm _s0 v0 v1

private theorem h1134 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-105] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h726 hm _s0 v0 v1

private theorem h1135 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-106] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h727 hm _s0 v0 v1

private theorem h1136 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-107] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h728 hm _s0 v0 v1

private theorem h1137 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-24,-108] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h729 hm _s0 v0 v1

private theorem h1138 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110,-5] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h732 hm v0 v1 _s0

private theorem h1139 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-111] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1078 hm arg
  exact h734 hm v0 _s0

private theorem h1140 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116,-25] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h983 hm arg)
  exact h750 hm v0 _s0 v1

private theorem h1141 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-110,6,112,113,114,115,116] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1139 hm arg
  exact h751 hm v0 v1 _s0 v2 v3 v4 v5 v6

private theorem h1142 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-112] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h754 hm v0 _s0 v1

private theorem h1143 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-113] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h755 hm v0 _s0 v1

private theorem h1144 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-114] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h756 hm v0 _s0 v1

private theorem h1145 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-115] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h757 hm v0 _s0 v1

private theorem h1146 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6,-116] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h758 hm v0 _s0 v1

private theorem h1147 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,10,110,113,114,115,116] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1139 hm arg
  exact h767 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1148 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112,34,110,113,114,115,116] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1139 hm arg
  exact h768 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1149 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,12,110,112,114,115,116] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1139 hm arg
  exact h775 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1150 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113,32,110,112,114,115,116] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1139 hm arg
  exact h776 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1151 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,14,110,112,113,115,116] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1139 hm arg
  exact h783 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1152 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114,30,110,112,113,115,116] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1139 hm arg
  exact h784 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1153 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,16,110,112,113,114,116] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1139 hm arg
  exact h791 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1154 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115,28,110,112,113,114,116] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1139 hm arg
  exact h792 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1155 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-116,26,110,112,113,114,115] := by
  intro v0 v1 v2 v3 v4 v5 v6
  have _s0 : ¬p 110 := fun arg => h1139 hm arg
  exact h800 hm v0 v1 v2 _s0 v3 v4 v5 v6

private theorem h1156 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-110] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h801 hm _s0 v0 v1

private theorem h1157 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-112] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h803 hm _s0 v0 v1

private theorem h1158 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-113] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h804 hm _s0 v0 v1

private theorem h1159 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-114] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h805 hm _s0 v0 v1

private theorem h1160 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26,-115] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h806 hm _s0 v0 v1

private theorem h1161 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117,-7] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h809 hm v0 v1 _s0

private theorem h1162 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-118] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1078 hm arg
  exact h811 hm v0 _s0

private theorem h1163 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122,-27] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h983 hm arg)
  exact h824 hm v0 _s0 v1

private theorem h1164 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-117,8,119,120,121,122] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 117 := fun arg => h1162 hm arg
  exact h825 hm v0 v1 _s0 v2 v3 v4 v5

private theorem h1165 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-119] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h828 hm v0 _s0 v1

private theorem h1166 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-120] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h829 hm v0 _s0 v1

private theorem h1167 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-121] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h830 hm v0 _s0 v1

private theorem h1168 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8,-122] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h831 hm v0 _s0 v1

private theorem h1169 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,12,117,120,121,122] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 117 := fun arg => h1162 hm arg
  exact h839 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1170 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119,34,117,120,121,122] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 117 := fun arg => h1162 hm arg
  exact h840 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1171 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,14,117,119,121,122] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 117 := fun arg => h1162 hm arg
  exact h846 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1172 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120,32,117,119,121,122] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 117 := fun arg => h1162 hm arg
  exact h847 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1173 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,16,117,119,120,122] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 117 := fun arg => h1162 hm arg
  exact h853 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1174 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121,30,117,119,120,122] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 117 := fun arg => h1162 hm arg
  exact h854 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1175 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-122,28,117,119,120,121] := by
  intro v0 v1 v2 v3 v4 v5
  have _s0 : ¬p 117 := fun arg => h1162 hm arg
  exact h861 hm v0 v1 v2 _s0 v3 v4 v5

private theorem h1176 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-117] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h862 hm _s0 v0 v1

private theorem h1177 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-119] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h864 hm _s0 v0 v1

private theorem h1178 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-120] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h865 hm _s0 v0 v1

private theorem h1179 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28,-121] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h866 hm _s0 v0 v1

private theorem h1180 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [123,-9] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h869 hm v0 v1 _s0

private theorem h1181 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-124] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1078 hm arg
  exact h871 hm v0 _s0

private theorem h1182 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [127,-29] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h983 hm arg)
  exact h881 hm v0 _s0 v1

private theorem h1183 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123,10,125,126,127] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 123 := fun arg => h1181 hm arg
  exact h882 hm v0 v1 _s0 v2 v3 v4

private theorem h1184 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-125] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h885 hm v0 _s0 v1

private theorem h1185 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-126] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h886 hm v0 _s0 v1

private theorem h1186 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10,-127] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h887 hm v0 _s0 v1

private theorem h1187 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,14,123,126,127] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 123 := fun arg => h1181 hm arg
  exact h894 hm v0 v1 v2 _s0 v3 v4

private theorem h1188 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125,34,123,126,127] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 123 := fun arg => h1181 hm arg
  exact h895 hm v0 v1 v2 _s0 v3 v4

private theorem h1189 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,16,123,125,127] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 123 := fun arg => h1181 hm arg
  exact h900 hm v0 v1 v2 _s0 v3 v4

private theorem h1190 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126,32,123,125,127] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 123 := fun arg => h1181 hm arg
  exact h901 hm v0 v1 v2 _s0 v3 v4

private theorem h1191 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127,30,123,125,126] := by
  intro v0 v1 v2 v3 v4
  have _s0 : ¬p 123 := fun arg => h1181 hm arg
  exact h907 hm v0 v1 v2 _s0 v3 v4

private theorem h1192 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-123] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h908 hm _s0 v0 v1

private theorem h1193 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-125] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h910 hm _s0 v0 v1

private theorem h1194 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30,-126] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h911 hm _s0 v0 v1

private theorem h1195 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [128,-11] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h914 hm v0 v1 _s0

private theorem h1196 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-129] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1078 hm arg
  exact h916 hm v0 _s0

private theorem h1197 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [131,-31] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h983 hm arg)
  exact h923 hm v0 _s0 v1

private theorem h1198 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,12,130,131] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 128 := fun arg => h1196 hm arg
  exact h924 hm v0 v1 _s0 v2 v3

private theorem h1199 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-130] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h927 hm v0 _s0 v1

private theorem h1200 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12,-131] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h928 hm v0 _s0 v1

private theorem h1201 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,16,128,131] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 128 := fun arg => h1196 hm arg
  exact h934 hm v0 v1 v2 _s0 v3

private theorem h1202 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130,34,128,131] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 128 := fun arg => h1196 hm arg
  exact h935 hm v0 v1 v2 _s0 v3

private theorem h1203 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131,32,128,130] := by
  intro v0 v1 v2 v3
  have _s0 : ¬p 128 := fun arg => h1196 hm arg
  exact h940 hm v0 v1 v2 _s0 v3

private theorem h1204 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-128] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h941 hm _s0 v0 v1

private theorem h1205 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32,-130] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h943 hm _s0 v0 v1

private theorem h1206 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [132,-13] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h946 hm v0 v1 _s0

private theorem h1207 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-133] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1078 hm arg
  exact h948 hm v0 _s0

private theorem h1208 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [134,-33] := by
  intro v0 v1
  have _s0 : p 16 := Classical.byContradiction (fun arg => h983 hm arg)
  exact h952 hm v0 _s0 v1

private theorem h1209 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,14,134] := by
  intro v0 v1 v2
  have _s0 : ¬p 132 := fun arg => h1207 hm arg
  exact h953 hm v0 v1 _s0 v2

private theorem h1210 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14,-134] := by
  intro v0 v1
  have _s0 : p 37 := Classical.byContradiction (fun arg => h23 hm arg)
  exact h956 hm v0 _s0 v1

private theorem h1211 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134,34,132] := by
  intro v0 v1 v2
  have _s0 : ¬p 132 := fun arg => h1207 hm arg
  exact h962 hm v0 v1 v2 _s0

private theorem h1212 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34,-132] := by
  intro v0 v1
  have _s0 : p 17 := Classical.byContradiction (fun arg => h11 hm arg)
  exact h963 hm _s0 v0 v1

private theorem h1213 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [135,-15] := by
  intro v0 v1
  have _s0 : p 36 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h967 hm v0 v1 _s0

private theorem h1214 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-136] := by
  intro v0
  have _s0 : ¬p 34 := fun arg => h1078 hm arg
  exact h969 hm v0 _s0

private theorem h1215 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135,16] := by
  intro v0 v1
  have _s0 : ¬p 135 := fun arg => h1214 hm arg
  exact h971 hm v0 v1 _s0

private theorem h1216 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [137] := by
  intro v0
  have _s0 : p 16 := Classical.byContradiction (fun arg => h983 hm arg)
  have _s1 : p 36 := Classical.byContradiction (fun arg => h985 hm arg)
  exact h979 hm v0 _s0 _s1

private theorem h1217 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-40] := by
  intro v0
  have _s0 : ¬p 48 := fun arg => h1098 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h27 hm v0 arg)
  have _s2 : ¬p 3 := fun arg => h28 hm v0 arg
  have _s3 : p 49 := Classical.byContradiction (fun arg => h991 hm arg _s1)
  exact h66 hm _s3 _s2 _s0

private theorem h1218 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,51] := by
  intro v0 v1
  have _s0 : ¬p 51 := fun arg => h1099 hm arg
  have _s1 : p 4 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s2 : ¬p 5 := fun arg => h31 hm v0 arg
  have _s3 : p 52 := Classical.byContradiction (fun arg => h995 hm arg _s1)
  exact h86 hm _s3 _s2 v1 _s0

private theorem h1219 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,121,122,120,119] := by
  intro v0 v1 v2 v3 v4
  have _s0 : p 6 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s1 : ¬p 7 := fun arg => h34 hm v0 arg
  have _s2 : p 116 := Classical.byContradiction (fun arg => h1161 hm arg _s0)
  exact h1164 hm _s2 _s1 v4 v3 v1 v2

private theorem h1220 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128,-132,-135] := by
  intro v0 v1 v2
  have _s0 : ¬p 99 := fun arg => h1094 hm arg
  have _s1 : ¬p 98 := fun arg => h1093 hm arg
  have _s2 : ¬p 97 := fun arg => h1092 hm arg
  have _s3 : ¬p 39 := fun arg => h1217 hm arg
  have _s4 : ¬p 60 := fun arg => h1101 hm arg
  have _s5 : p 15 := Classical.byContradiction (fun arg => h1215 hm v2 arg)
  have _s6 : ¬p 75 := fun arg => h1053 hm _s5 arg
  have _s7 : ¬p 32 := fun arg => h1044 hm _s6 arg
  have _s8 : ¬p 133 := fun arg => h951 hm arg _s7
  have _s9 : p 13 := Classical.byContradiction (fun arg => h1209 hm v1 arg _s8)
  have _s10 : ¬p 68 := fun arg => h1038 hm _s9 arg
  have _s11 : ¬p 30 := fun arg => h1030 hm _s10 arg
  have _s12 : ¬p 130 := fun arg => h922 hm arg _s11
  have _s13 : ¬p 119 := fun arg => h817 hm arg _s11
  have _s14 : p 12 := Classical.byContradiction (fun arg => h944 hm v1 arg)
  have _s15 : ¬p 24 := fun arg => h537 hm _s1 _s14 arg
  have _s16 : ¬p 58 := fun arg => h126 hm arg _s15
  have _s17 : ¬p 44 := fun arg => h43 hm arg _s9
  have _s18 : p 14 := Classical.byContradiction (fun arg => h965 hm v2 arg)
  have _s19 : ¬p 22 := fun arg => h540 hm _s0 _s18 arg
  have _s20 : ¬p 50 := fun arg => h70 hm arg _s19
  have _s21 : ¬p 40 := fun arg => h1218 hm arg _s20
  have _s22 : ¬p 129 := fun arg => h919 hm arg _s7
  have _s23 : ¬p 118 := fun arg => h814 hm arg _s7
  have _s24 : ¬p 59 := fun arg => h129 hm arg _s19
  have _s25 : ¬p 45 := fun arg => h46 hm arg _s5
  have _s26 : p 10 := Classical.byContradiction (fun arg => h912 hm v0 arg)
  have _s27 : p 11 := Classical.byContradiction (fun arg => h1198 hm v0 arg _s22 _s12)
  have _s28 : ¬p 26 := fun arg => h534 hm _s2 _s26 arg
  have _s29 : ¬p 43 := fun arg => h40 hm arg _s27
  have _s30 : ¬p 62 := fun arg => h1025 hm _s27 arg
  have _s31 : ¬p 57 := fun arg => h123 hm arg _s28
  have _s32 : ¬p 121 := fun arg => h823 hm arg _s28
  have _s33 : ¬p 28 := fun arg => h1018 hm _s30 arg
  have _s34 : ¬p 120 := fun arg => h820 hm arg _s33
  have _s35 : ¬p 41 := fun arg => h1219 hm arg _s34 _s32 _s13 _s23
  have _s36 : p 42 := Classical.byContradiction (fun arg => h988 hm _s3 _s21 _s35 arg _s29 _s17 _s25)
  have _s37 : p 8 := Classical.byContradiction (fun arg => h36 hm _s36 arg)
  have _s38 : ¬p 9 := fun arg => h37 hm _s36 arg
  have _s39 : p 61 := Classical.byContradiction (fun arg => h1009 hm arg _s37)
  exact h161 hm _s39 _s38 _s31 _s16 _s24 _s4

private theorem h1221 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43,59,60] := by
  intro v0 v1 v2
  have _s0 : ¬p 87 := fun arg => h1082 hm arg
  have _s1 : ¬p 60 := fun arg => h1101 hm arg
  have _s2 : p 8 := Classical.byContradiction (fun arg => h36 hm v0 arg)
  have _s3 : ¬p 9 := fun arg => h37 hm v0 arg
  have _s4 : p 61 := Classical.byContradiction (fun arg => h1009 hm arg _s2)
  have _s5 : ¬p 26 := fun arg => h414 hm _s0 _s2 arg
  have _s6 : p 57 := Classical.byContradiction (fun arg => h161 hm _s4 _s3 arg v1 v2 _s1)
  exact h123 hm _s6 _s5

private theorem h1222 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132,-135] := by
  intro v0 v1
  have _s0 : ¬p 99 := fun arg => h1094 hm arg
  have _s1 : ¬p 98 := fun arg => h1093 hm arg
  have _s2 : ¬p 39 := fun arg => h1217 hm arg
  have _s3 : ¬p 55 := fun arg => h1100 hm arg
  have _s4 : p 14 := Classical.byContradiction (fun arg => h965 hm v1 arg)
  have _s5 : ¬p 22 := fun arg => h540 hm _s0 _s4 arg
  have _s6 : ¬p 50 := fun arg => h70 hm arg _s5
  have _s7 : ¬p 40 := fun arg => h1218 hm arg _s6
  have _s8 : p 15 := Classical.byContradiction (fun arg => h1215 hm v1 arg)
  have _s9 : ¬p 75 := fun arg => h1053 hm _s8 arg
  have _s10 : ¬p 32 := fun arg => h1044 hm _s9 arg
  have _s11 : ¬p 133 := fun arg => h951 hm arg _s10
  have _s12 : ¬p 59 := fun arg => h129 hm arg _s5
  have _s13 : ¬p 54 := fun arg => h94 hm arg _s5
  have _s14 : ¬p 45 := fun arg => h46 hm arg _s8
  have _s15 : p 12 := Classical.byContradiction (fun arg => h944 hm v0 arg)
  have _s16 : p 13 := Classical.byContradiction (fun arg => h1209 hm v0 arg _s11)
  have _s17 : ¬p 24 := fun arg => h537 hm _s1 _s15 arg
  have _s18 : ¬p 44 := fun arg => h43 hm arg _s16
  have _s19 : ¬p 53 := fun arg => h91 hm arg _s17
  have _s20 : ¬p 58 := fun arg => h126 hm arg _s17
  have _s21 : ¬p 127 := fun arg => h1220 hm arg v0 v1
  have _s22 : ¬p 10 := fun arg => h1195 hm _s21 arg
  have _s23 : ¬p 43 := fun arg => h39 hm arg _s22
  have _s24 : ¬p 42 := fun arg => h1221 hm arg _s20 _s12
  have _s25 : p 41 := Classical.byContradiction (fun arg => h988 hm _s2 _s7 arg _s24 _s23 _s18 _s14)
  have _s26 : p 6 := Classical.byContradiction (fun arg => h33 hm _s25 arg)
  have _s27 : ¬p 7 := fun arg => h34 hm _s25 arg
  have _s28 : p 56 := Classical.byContradiction (fun arg => h1001 hm arg _s26)
  exact h117 hm _s28 _s27 _s19 _s13 _s3

private theorem h1223 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-42,54,55] := by
  intro v0 v1 v2
  have _s0 : ¬p 55 := fun arg => h1100 hm arg
  have _s1 : p 6 := Classical.byContradiction (fun arg => h33 hm v0 arg)
  have _s2 : ¬p 7 := fun arg => h34 hm v0 arg
  have _s3 : p 56 := Classical.byContradiction (fun arg => h1001 hm arg _s1)
  exact h117 hm _s3 _s2 v1 v2 _s0

private theorem h1224 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25,43,-135] := by
  intro v0 v1 v2
  have _s0 : ¬p 99 := fun arg => h1094 hm arg
  have _s1 : ¬p 39 := fun arg => h1217 hm arg
  have _s2 : ¬p 97 := fun arg => h1092 hm arg
  have _s3 : ¬p 73 := fun arg => h1103 hm arg
  have _s4 : ¬p 131 := fun arg => h1222 hm arg v2
  have _s5 : ¬p 12 := fun arg => h1206 hm _s4 arg
  have _s6 : ¬p 74 := fun arg => h245 hm arg _s5
  have _s7 : ¬p 44 := fun arg => h42 hm arg _s5
  have _s8 : p 14 := Classical.byContradiction (fun arg => h965 hm v2 arg)
  have _s9 : ¬p 22 := fun arg => h540 hm _s0 _s8 arg
  have _s10 : ¬p 50 := fun arg => h70 hm arg _s9
  have _s11 : ¬p 40 := fun arg => h1218 hm arg _s10
  have _s12 : p 15 := Classical.byContradiction (fun arg => h1215 hm v2 arg)
  have _s13 : ¬p 75 := fun arg => h1053 hm _s12 arg
  have _s14 : ¬p 32 := fun arg => h1044 hm _s13 arg
  have _s15 : ¬p 129 := fun arg => h919 hm arg _s14
  have _s16 : ¬p 72 := fun arg => h240 hm arg _s9
  have _s17 : ¬p 54 := fun arg => h94 hm arg _s9
  have _s18 : ¬p 76 := fun arg => h1054 hm _s12 arg
  have _s19 : ¬p 45 := fun arg => h46 hm arg _s12
  have _s20 : ¬p 53 := fun arg => h91 hm arg v0
  have _s21 : ¬p 71 := fun arg => h237 hm arg v0
  have _s22 : ¬p 41 := fun arg => h1223 hm arg _s20 _s17
  have _s23 : p 43 := Classical.byContradiction (fun arg => h988 hm _s1 _s11 _s22 v1 arg _s7 _s19)
  have _s24 : p 10 := Classical.byContradiction (fun arg => h39 hm _s23 arg)
  have _s25 : ¬p 11 := fun arg => h40 hm _s23 arg
  have _s26 : ¬p 26 := fun arg => h534 hm _s2 _s24 arg
  have _s27 : p 127 := Classical.byContradiction (fun arg => h1195 hm arg _s24)
  have _s28 : ¬p 70 := fun arg => h234 hm arg _s26
  have _s29 : p 130 := Classical.byContradiction (fun arg => h1198 hm _s27 _s25 _s15 arg)
  have _s30 : ¬p 31 := fun arg => h1204 hm arg _s27
  have _s31 : p 30 := Classical.byContradiction (fun arg => h922 hm _s29 arg)
  have _s32 : p 68 := Classical.byContradiction (fun arg => h1030 hm arg _s31)
  have _s33 : ¬p 2 := fun arg => h309 hm _s18 arg _s31
  have _s34 : p 69 := Classical.byContradiction (fun arg => h249 hm _s32 _s30 arg _s28 _s21 _s16 _s3 _s6)
  exact h230 hm _s34 _s33

private theorem h1225 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [43,-135] := by
  intro v0 v1
  have _s0 : ¬p 99 := fun arg => h1094 hm arg
  have _s1 : ¬p 88 := fun arg => h1083 hm arg
  have _s2 : ¬p 39 := fun arg => h1217 hm arg
  have _s3 : ¬p 131 := fun arg => h1222 hm arg v1
  have _s4 : ¬p 12 := fun arg => h1206 hm _s3 arg
  have _s5 : ¬p 113 := fun arg => h742 hm arg _s4
  have _s6 : ¬p 44 := fun arg => h42 hm arg _s4
  have _s7 : p 14 := Classical.byContradiction (fun arg => h965 hm v1 arg)
  have _s8 : ¬p 22 := fun arg => h540 hm _s0 _s7 arg
  have _s9 : ¬p 50 := fun arg => h70 hm arg _s8
  have _s10 : ¬p 40 := fun arg => h1218 hm arg _s9
  have _s11 : p 15 := Classical.byContradiction (fun arg => h1215 hm v1 arg)
  have _s12 : ¬p 75 := fun arg => h1053 hm _s11 arg
  have _s13 : ¬p 32 := fun arg => h1044 hm _s12 arg
  have _s14 : ¬p 111 := fun arg => h737 hm arg _s13
  have _s15 : ¬p 78 := fun arg => h1056 hm _s11 arg
  have _s16 : ¬p 45 := fun arg => h46 hm arg _s11
  have _s17 : p 24 := Classical.byContradiction (fun arg => h1224 hm arg v0 v1)
  have _s18 : ¬p 10 := fun arg => h417 hm _s1 arg _s17
  have _s19 : p 115 := Classical.byContradiction (fun arg => h1140 hm arg _s17)
  have _s20 : ¬p 43 := fun arg => h39 hm arg _s18
  have _s21 : ¬p 112 := fun arg => h739 hm arg _s18
  have _s22 : ¬p 5 := fun arg => h1146 hm arg _s19
  have _s23 : p 41 := Classical.byContradiction (fun arg => h988 hm _s2 _s10 arg v0 _s20 _s6 _s16)
  have _s24 : ¬p 4 := fun arg => h32 hm _s10 arg _s22
  have _s25 : p 6 := Classical.byContradiction (fun arg => h33 hm _s23 arg)
  have _s26 : ¬p 109 := fun arg => h730 hm arg _s24
  have _s27 : p 56 := Classical.byContradiction (fun arg => h1001 hm arg _s25)
  have _s28 : ¬p 26 := fun arg => h315 hm _s15 _s25 arg
  have _s29 : ¬p 25 := fun arg => h1004 hm arg _s27
  have _s30 : ¬p 114 := fun arg => h746 hm arg _s28
  exact h1155 hm _s19 _s29 _s26 _s14 _s21 _s5 _s30

private theorem h1226 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-135] := by
  intro v0
  have _s0 : ¬p 99 := fun arg => h1094 hm arg
  have _s1 : p 14 := Classical.byContradiction (fun arg => h965 hm v0 arg)
  have _s2 : p 15 := Classical.byContradiction (fun arg => h1215 hm v0 arg)
  have _s3 : ¬p 22 := fun arg => h540 hm _s0 _s1 arg
  have _s4 : ¬p 79 := fun arg => h1057 hm _s2 arg
  have _s5 : ¬p 59 := fun arg => h129 hm arg _s3
  have _s6 : p 42 := Classical.byContradiction (fun arg => h1225 hm arg v0)
  have _s7 : p 8 := Classical.byContradiction (fun arg => h36 hm _s6 arg)
  have _s8 : p 58 := Classical.byContradiction (fun arg => h1221 hm _s6 arg _s5)
  have _s9 : ¬p 24 := fun arg => h318 hm _s4 _s7 arg
  exact h126 hm _s8 _s9

private theorem h1227 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-15] := by
  intro v0
  have _s0 : ¬p 134 := fun arg => h1226 hm arg
  exact h1213 hm _s0 v0

private theorem h1228 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-16] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h1227 hm arg
  exact h8 hm v0 _s0

private theorem h1229 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-46] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h1227 hm arg
  exact h45 hm v0 _s0

private theorem h1230 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-83] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h1227 hm arg
  exact h325 hm v0 _s0

private theorem h1231 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-108] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h1227 hm arg
  exact h652 hm v0 _s0

private theorem h1232 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-115] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h1227 hm arg
  exact h745 hm v0 _s0

private theorem h1233 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-121] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h1227 hm arg
  exact h819 hm v0 _s0

private theorem h1234 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-126] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h1227 hm arg
  exact h876 hm v0 _s0

private theorem h1235 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-130] := by
  intro v0
  have _s0 : ¬p 14 := fun arg => h1227 hm arg
  exact h918 hm v0 _s0

private theorem h1236 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-43] := by
  intro v0
  have _s0 : ¬p 96 := fun arg => h1091 hm arg
  have _s1 : ¬p 125 := fun arg => h1234 hm arg
  have _s2 : ¬p 89 := fun arg => h1084 hm arg
  have _s3 : ¬p 98 := fun arg => h1093 hm arg
  have _s4 : p 8 := Classical.byContradiction (fun arg => h36 hm v0 arg)
  have _s5 : ¬p 9 := fun arg => h37 hm v0 arg
  have _s6 : ¬p 28 := fun arg => h531 hm _s0 _s4 arg
  have _s7 : p 122 := Classical.byContradiction (fun arg => h1180 hm arg _s4)
  have _s8 : ¬p 126 := fun arg => h880 hm arg _s6
  have _s9 : p 124 := Classical.byContradiction (fun arg => h1183 hm _s7 _s5 arg _s1 _s8)
  have _s10 : p 12 := Classical.byContradiction (fun arg => h873 hm _s9 arg)
  have _s11 : ¬p 22 := fun arg => h420 hm _s2 _s10 arg
  have _s12 : ¬p 24 := fun arg => h537 hm _s3 _s10 arg
  have _s13 : ¬p 59 := fun arg => h129 hm arg _s11
  have _s14 : ¬p 58 := fun arg => h126 hm arg _s12
  exact h1221 hm v0 _s14 _s13

private theorem h1237 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-55] := by
  intro v0
  have _s0 : ¬p 39 := fun arg => h1217 hm arg
  have _s1 : p 2 := Classical.byContradiction (fun arg => h93 hm v0 arg)
  have _s2 : p 22 := Classical.byContradiction (fun arg => h94 hm v0 arg)
  have _s3 : p 3 := Classical.byContradiction (fun arg => h29 hm _s0 _s1 arg)
  have _s4 : p 108 := Classical.byContradiction (fun arg => h1113 hm arg _s2)
  exact h1120 hm _s3 _s4

private theorem h1238 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-41,116] := by
  intro v0 v1
  have _s0 : ¬p 85 := fun arg => h1080 hm arg
  have _s1 : ¬p 94 := fun arg => h1089 hm arg
  have _s2 : ¬p 89 := fun arg => h1084 hm arg
  have _s3 : ¬p 114 := fun arg => h1232 hm arg
  have _s4 : p 4 := Classical.byContradiction (fun arg => h30 hm v0 arg)
  have _s5 : ¬p 5 := fun arg => h31 hm v0 arg
  have _s6 : p 50 := Classical.byContradiction (fun arg => h1218 hm v0 arg)
  have _s7 : ¬p 30 := fun arg => h408 hm _s0 _s4 arg
  have _s8 : ¬p 32 := fun arg => h525 hm _s1 _s4 arg
  have _s9 : p 109 := Classical.byContradiction (fun arg => h1138 hm arg _s4)
  have _s10 : p 22 := Classical.byContradiction (fun arg => h70 hm _s6 arg)
  have _s11 : ¬p 112 := fun arg => h740 hm arg _s7
  have _s12 : ¬p 111 := fun arg => h737 hm arg _s8
  have _s13 : ¬p 12 := fun arg => h420 hm _s2 arg _s10
  have _s14 : p 113 := Classical.byContradiction (fun arg => h1141 hm _s9 _s5 _s12 _s11 arg _s3 v1)
  exact h742 hm _s14 _s13

private theorem h1239 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [45,25] := by
  intro v0 v1
  have _s0 : ¬p 54 := fun arg => h1237 hm arg
  have _s1 : ¬p 39 := fun arg => h1217 hm arg
  have _s2 : ¬p 42 := fun arg => h1236 hm arg
  have _s3 : ¬p 45 := fun arg => h1229 hm arg
  have _s4 : ¬p 97 := fun arg => h1092 hm arg
  have _s5 : ¬p 129 := fun arg => h1235 hm arg
  have _s6 : ¬p 85 := fun arg => h1080 hm arg
  have _s7 : ¬p 95 := fun arg => h1090 hm arg
  have _s8 : ¬p 66 := fun arg => h1102 hm arg
  have _s9 : ¬p 114 := fun arg => h1232 hm arg
  have _s10 : ¬p 96 := fun arg => h1091 hm arg
  have _s11 : ¬p 115 := fun arg => h749 hm arg v1
  have _s12 : ¬p 40 := fun arg => h1238 hm arg _s11
  have _s13 : ¬p 53 := fun arg => h91 hm arg v1
  have _s14 : ¬p 41 := fun arg => h1223 hm arg _s13 _s0
  have _s15 : ¬p 64 := fun arg => h174 hm arg v1
  have _s16 : p 43 := Classical.byContradiction (fun arg => h988 hm _s1 _s12 _s14 _s2 arg v0 _s3)
  have _s17 : p 10 := Classical.byContradiction (fun arg => h39 hm _s16 arg)
  have _s18 : ¬p 11 := fun arg => h40 hm _s16 arg
  have _s19 : p 67 := Classical.byContradiction (fun arg => h1019 hm arg _s17)
  have _s20 : ¬p 26 := fun arg => h534 hm _s4 _s17 arg
  have _s21 : p 127 := Classical.byContradiction (fun arg => h1195 hm arg _s17)
  have _s22 : ¬p 63 := fun arg => h171 hm arg _s20
  have _s23 : p 130 := Classical.byContradiction (fun arg => h1198 hm _s21 _s18 _s5 arg)
  have _s24 : ¬p 31 := fun arg => h1204 hm arg _s21
  have _s25 : p 30 := Classical.byContradiction (fun arg => h922 hm _s23 arg)
  have _s26 : p 68 := Classical.byContradiction (fun arg => h1030 hm arg _s25)
  have _s27 : ¬p 4 := fun arg => h408 hm _s6 arg _s25
  have _s28 : ¬p 6 := fun arg => h528 hm _s7 arg _s25
  have _s29 : p 112 := Classical.byContradiction (fun arg => h741 hm arg _s17 _s25)
  have _s30 : ¬p 13 := fun arg => h1038 hm arg _s26
  have _s31 : ¬p 109 := fun arg => h730 hm arg _s27
  have _s32 : ¬p 65 := fun arg => h176 hm arg _s28
  have _s33 : ¬p 12 := fun arg => h44 hm v0 arg _s30
  have _s34 : p 62 := Classical.byContradiction (fun arg => h220 hm _s19 _s18 arg _s22 _s15 _s32 _s8)
  have _s35 : ¬p 113 := fun arg => h742 hm arg _s33
  have _s36 : p 28 := Classical.byContradiction (fun arg => h168 hm _s34 arg)
  have _s37 : p 111 := Classical.byContradiction (fun arg => h1150 hm _s29 _s24 _s31 arg _s35 _s9 _s11)
  have _s38 : ¬p 8 := fun arg => h531 hm _s10 arg _s36
  exact h736 hm _s37 _s38

private theorem h1240 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [25] := by
  intro v0
  have _s0 : ¬p 89 := fun arg => h1084 hm arg
  have _s1 : ¬p 84 := fun arg => h1079 hm arg
  have _s2 : ¬p 94 := fun arg => h1089 hm arg
  have _s3 : ¬p 73 := fun arg => h1103 hm arg
  have _s4 : ¬p 82 := fun arg => h1230 hm arg
  have _s5 : ¬p 81 := fun arg => h1104 hm arg
  have _s6 : ¬p 95 := fun arg => h1090 hm arg
  have _s7 : ¬p 71 := fun arg => h237 hm arg v0
  have _s8 : ¬p 79 := fun arg => h317 hm arg v0
  have _s9 : p 44 := Classical.byContradiction (fun arg => h1239 hm arg v0)
  have _s10 : p 12 := Classical.byContradiction (fun arg => h42 hm _s9 arg)
  have _s11 : ¬p 13 := fun arg => h43 hm _s9 arg
  have _s12 : p 74 := Classical.byContradiction (fun arg => h1031 hm arg _s10)
  have _s13 : ¬p 22 := fun arg => h420 hm _s0 _s10 arg
  have _s14 : p 131 := Classical.byContradiction (fun arg => h1206 hm arg _s10)
  have _s15 : ¬p 72 := fun arg => h240 hm arg _s13
  have _s16 : ¬p 80 := fun arg => h320 hm arg _s13
  have _s17 : p 133 := Classical.byContradiction (fun arg => h1209 hm _s14 _s11 arg)
  have _s18 : ¬p 33 := fun arg => h1212 hm arg _s14
  have _s19 : p 32 := Classical.byContradiction (fun arg => h951 hm _s17 arg)
  have _s20 : p 75 := Classical.byContradiction (fun arg => h1044 hm arg _s19)
  have _s21 : ¬p 2 := fun arg => h405 hm _s1 arg _s19
  have _s22 : ¬p 4 := fun arg => h525 hm _s2 arg _s19
  have _s23 : ¬p 69 := fun arg => h230 hm arg _s21
  have _s24 : ¬p 76 := fun arg => h307 hm arg _s21
  have _s25 : ¬p 70 := fun arg => h233 hm arg _s22
  have _s26 : ¬p 77 := fun arg => h310 hm arg _s22
  have _s27 : p 68 := Classical.byContradiction (fun arg => h296 hm _s12 _s11 arg _s23 _s25 _s7 _s15 _s3)
  have _s28 : p 78 := Classical.byContradiction (fun arg => h329 hm _s20 _s18 _s24 _s26 arg _s8 _s16 _s5 _s4)
  have _s29 : p 30 := Classical.byContradiction (fun arg => h228 hm _s27 arg)
  have _s30 : p 6 := Classical.byContradiction (fun arg => h313 hm _s28 arg)
  exact h528 hm _s6 _s30 _s29

private theorem h1241 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [54] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h1240 hm arg)
  exact h1000 hm v0 _s0

private theorem h1242 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-11] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h1240 hm arg)
  have _s1 : ¬p 88 := fun arg => h1083 hm arg
  exact h417 hm _s1 v0 _s0

private theorem h1243 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-13] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h1240 hm arg)
  have _s1 : ¬p 98 := fun arg => h1093 hm arg
  exact h537 hm _s1 v0 _s0

private theorem h1244 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [116] := by
  intro v0
  have _s0 : p 24 := Classical.byContradiction (fun arg => h1240 hm arg)
  exact h1140 hm v0 _s0

private theorem h1245 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-8] := by
  intro v0
  have _s0 : p 53 := Classical.byContradiction (fun arg => h1241 hm arg)
  exact h1005 hm v0 _s0

private theorem h1246 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-12] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h1242 hm arg
  exact h6 hm v0 _s0

private theorem h1247 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-44] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h1242 hm arg
  exact h39 hm v0 _s0

private theorem h1248 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-68] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h1242 hm arg
  exact h182 hm v0 _s0

private theorem h1249 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-81] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h1242 hm arg
  exact h319 hm v0 _s0

private theorem h1250 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-106] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h1242 hm arg
  exact h646 hm v0 _s0

private theorem h1251 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-113] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h1242 hm arg
  exact h739 hm v0 _s0

private theorem h1252 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-119] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h1242 hm arg
  exact h813 hm v0 _s0

private theorem h1253 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-128] := by
  intro v0
  have _s0 : ¬p 10 := fun arg => h1242 hm arg
  exact h912 hm v0 _s0

private theorem h1254 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-14] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1243 hm arg
  exact h7 hm v0 _s0

private theorem h1255 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-45] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1243 hm arg
  exact h42 hm v0 _s0

private theorem h1256 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-75] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1243 hm arg
  exact h245 hm v0 _s0

private theorem h1257 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-107] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1243 hm arg
  exact h649 hm v0 _s0

private theorem h1258 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-114] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1243 hm arg
  exact h742 hm v0 _s0

private theorem h1259 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-120] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1243 hm arg
  exact h816 hm v0 _s0

private theorem h1260 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-125] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1243 hm arg
  exact h873 hm v0 _s0

private theorem h1261 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-132] := by
  intro v0
  have _s0 : ¬p 12 := fun arg => h1243 hm arg
  exact h944 hm v0 _s0

private theorem h1262 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-6] := by
  intro v0
  have _s0 : p 115 := Classical.byContradiction (fun arg => h1244 hm arg)
  exact h1146 hm v0 _s0

private theorem h1263 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [42] := by
  intro v0
  have _s0 : ¬p 7 := fun arg => h1245 hm arg
  have _s1 : ¬p 44 := fun arg => h1255 hm arg
  have _s2 : ¬p 43 := fun arg => h1247 hm arg
  have _s3 : ¬p 39 := fun arg => h1217 hm arg
  have _s4 : ¬p 42 := fun arg => h1236 hm arg
  have _s5 : ¬p 45 := fun arg => h1229 hm arg
  have _s6 : p 53 := Classical.byContradiction (fun arg => h1241 hm arg)
  have _s7 : ¬p 55 := fun arg => h1100 hm arg
  have _s8 : ¬p 54 := fun arg => h1237 hm arg
  have _s9 : ¬p 6 := fun arg => h35 hm v0 arg _s0
  have _s10 : p 40 := Classical.byContradiction (fun arg => h988 hm _s3 arg v0 _s4 _s2 _s1 _s5)
  have _s11 : ¬p 56 := fun arg => h99 hm arg _s9
  have _s12 : p 4 := Classical.byContradiction (fun arg => h30 hm _s10 arg)
  have _s13 : p 25 := Classical.byContradiction (fun arg => h103 hm _s6 arg _s8 _s7 _s11)
  have _s14 : p 109 := Classical.byContradiction (fun arg => h1138 hm arg _s12)
  exact h1156 hm _s13 _s14

private theorem h1264 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [7] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h1263 hm arg)
  exact h33 hm _s0 v0

private theorem h1265 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [122] := by
  intro v0
  have _s0 : p 41 := Classical.byContradiction (fun arg => h1263 hm arg)
  have _s1 : ¬p 120 := fun arg => h1233 hm arg
  have _s2 : ¬p 118 := fun arg => h1252 hm arg
  have _s3 : ¬p 119 := fun arg => h1259 hm arg
  exact h1219 hm _s0 _s1 v0 _s3 _s2

private theorem h1266 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [57] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1264 hm arg)
  exact h1001 hm v0 _s0

private theorem h1267 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [72] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1264 hm arg)
  have _s1 : p 24 := Classical.byContradiction (fun arg => h1240 hm arg)
  exact h238 hm v0 _s0 _s1

private theorem h1268 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-29] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1264 hm arg)
  have _s1 : ¬p 86 := fun arg => h1081 hm arg
  exact h411 hm _s1 _s0 v0

private theorem h1269 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-31] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1264 hm arg)
  have _s1 : ¬p 95 := fun arg => h1090 hm arg
  exact h528 hm _s1 _s0 v0

private theorem h1270 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [117] := by
  intro v0
  have _s0 : p 6 := Classical.byContradiction (fun arg => h1264 hm arg)
  exact h1161 hm v0 _s0

private theorem h1271 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [27] := by
  intro v0
  have _s0 : p 121 := Classical.byContradiction (fun arg => h1265 hm arg)
  exact h823 hm _s0 v0

private theorem h1272 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-26] := by
  intro v0
  have _s0 : p 56 := Classical.byContradiction (fun arg => h1266 hm arg)
  exact h1004 hm v0 _s0

private theorem h1273 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-32] := by
  intro v0
  have _s0 : p 71 := Classical.byContradiction (fun arg => h1267 hm arg)
  exact h1034 hm v0 _s0

private theorem h1274 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-30] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1268 hm arg
  exact h17 hm v0 _s0

private theorem h1275 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-63] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1268 hm arg
  exact h168 hm v0 _s0

private theorem h1276 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-70] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1268 hm arg
  exact h231 hm v0 _s0

private theorem h1277 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-78] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1268 hm arg
  exact h311 hm v0 _s0

private theorem h1278 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-127] := by
  intro v0
  have _s0 : ¬p 28 := fun arg => h1268 hm arg
  exact h880 hm v0 _s0

private theorem h1279 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-69] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1269 hm arg
  exact h228 hm v0 _s0

private theorem h1280 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-77] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1269 hm arg
  exact h308 hm v0 _s0

private theorem h1281 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-105] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1269 hm arg
  exact h644 hm v0 _s0

private theorem h1282 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-131] := by
  intro v0
  have _s0 : ¬p 30 := fun arg => h1269 hm arg
  exact h922 hm v0 _s0

private theorem h1283 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-28] := by
  intro v0
  have _s0 : p 116 := Classical.byContradiction (fun arg => h1270 hm arg)
  exact h1176 hm v0 _s0

private theorem h1284 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [58] := by
  intro v0
  have _s0 : p 26 := Classical.byContradiction (fun arg => h1271 hm arg)
  exact h1008 hm v0 _s0

private theorem h1285 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-9] := by
  intro v0
  have _s0 : p 26 := Classical.byContradiction (fun arg => h1271 hm arg)
  have _s1 : ¬p 87 := fun arg => h1082 hm arg
  exact h414 hm _s1 v0 _s0

private theorem h1286 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [79] := by
  intro v0
  have _s0 : p 26 := Classical.byContradiction (fun arg => h1271 hm arg)
  have _s1 : p 6 := Classical.byContradiction (fun arg => h1264 hm arg)
  exact h315 hm v0 _s1 _s0

private theorem h1287 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-10] := by
  intro v0
  have _s0 : p 57 := Classical.byContradiction (fun arg => h1284 hm arg)
  exact h1014 hm v0 _s0

private theorem h1288 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-62] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1285 hm arg
  exact h134 hm v0 _s0

private theorem h1289 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-73] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1285 hm arg
  exact h239 hm v0 _s0

private theorem h1290 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-80] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1285 hm arg
  exact h316 hm v0 _s0

private theorem h1291 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-112] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1285 hm arg
  exact h736 hm v0 _s0

private theorem h1292 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-123] := by
  intro v0
  have _s0 : ¬p 8 := fun arg => h1285 hm arg
  exact h867 hm v0 _s0

private theorem h1293 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-34] := by
  intro v0
  have _s0 : p 78 := Classical.byContradiction (fun arg => h1286 hm arg)
  exact h1048 hm v0 _s0

private theorem h1294 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [76] := by
  intro v0
  have _s0 : p 78 := Classical.byContradiction (fun arg => h1286 hm arg)
  have _s1 : ¬p 7 := fun arg => h1245 hm arg
  have _s2 : ¬p 76 := fun arg => h1280 hm arg
  have _s3 : ¬p 77 := fun arg => h1277 hm arg
  have _s4 : ¬p 79 := fun arg => h1290 hm arg
  have _s5 : ¬p 80 := fun arg => h1249 hm arg
  have _s6 : ¬p 81 := fun arg => h1104 hm arg
  have _s7 : ¬p 82 := fun arg => h1230 hm arg
  exact h355 hm _s0 _s1 v0 _s2 _s3 _s4 _s5 _s6 _s7

private theorem h1295 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [71] := by
  intro v0
  have _s0 : ¬p 72 := fun arg => h1289 hm arg
  have _s1 : ¬p 7 := fun arg => h1245 hm arg
  have _s2 : p 71 := Classical.byContradiction (fun arg => h1267 hm arg)
  have _s3 : ¬p 69 := fun arg => h1276 hm arg
  have _s4 : ¬p 68 := fun arg => h1279 hm arg
  have _s5 : ¬p 73 := fun arg => h1103 hm arg
  have _s6 : ¬p 74 := fun arg => h1256 hm arg
  exact h272 hm _s2 _s1 _s4 _s3 v0 _s0 _s5 _s6

private theorem h1296 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [110] := by
  intro v0
  have _s0 : ¬p 111 := fun arg => h1291 hm arg
  have _s1 : ¬p 114 := fun arg => h1232 hm arg
  have _s2 : ¬p 25 := fun arg => h1272 hm arg
  have _s3 : ¬p 112 := fun arg => h1251 hm arg
  have _s4 : ¬p 113 := fun arg => h1258 hm arg
  have _s5 : p 115 := Classical.byContradiction (fun arg => h1244 hm arg)
  exact h1155 hm _s5 _s2 v0 _s0 _s3 _s4 _s1

private theorem h1297 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [-134] := by
  intro v0
  have _s0 : ¬p 33 := fun arg => h1293 hm arg
  have _s1 : ¬p 131 := fun arg => h1261 hm arg
  exact h1211 hm v0 _s0 _s1

private theorem h1298 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [33] := by
  intro v0
  have _s0 : p 75 := Classical.byContradiction (fun arg => h1294 hm arg)
  exact h305 hm _s0 v0

private theorem h1299 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [5] := by
  intro v0
  have _s0 : p 70 := Classical.byContradiction (fun arg => h1295 hm arg)
  exact h233 hm _s0 v0

private theorem h1300 {p : Nat → Prop} (hm : BaseModel data p) : Deny p [] := by
  have _s0 : ¬p 133 := fun arg => h1297 hm arg
  have _s1 : p 32 := Classical.byContradiction (fun arg => h1298 hm arg)
  exact h1208 hm _s0 _s1

theorem unsat : (numeric data).Unsat := unsat_of_resolution data (fun _ hm => h1300 hm)

theorem decoded : (numeric data).relabel (decode 8 9) = specification 8 9 [] := by rfl

theorem covered : (specification 8 9 []).Unsat :=
  decoded ▸ CNF.unsat_relabel (decode 8 9) unsat

#print axioms covered

end Green28R06.Pair08x09

